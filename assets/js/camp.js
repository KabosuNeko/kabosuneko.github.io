const OVERPASS = ['https://overpass-api.de/api/interpreter', 'https://overpass.openstreetmap.fr/api/interpreter'];
const SKY = {
    0: 'Clear sky', 1: 'Mostly clear', 2: 'Partly cloudy', 3: 'Overcast',
    45: 'Fog', 48: 'Freezing fog', 51: 'Light drizzle', 53: 'Drizzle', 55: 'Heavy drizzle',
    61: 'Light rain', 63: 'Rain', 65: 'Heavy rain', 66: 'Freezing rain', 67: 'Freezing rain',
    71: 'Light snow', 73: 'Snow', 75: 'Heavy snow', 77: 'Snow grains',
    80: 'Light showers', 81: 'Showers', 82: 'Violent showers', 85: 'Snow showers', 86: 'Snow showers',
    95: 'Thunderstorm', 96: 'Thunderstorm with hail', 99: 'Thunderstorm with hail'
};

const body = document.getElementById('campBody');
const radius = document.getElementById('campRadius');
let place = null;
let run = 0;

function el(tag, props = {}, ...children) {
    const node = Object.assign(document.createElement(tag), props);
    node.append(...children);
    return node;
}
const note = textContent => el('p', { textContent });
const link = (href, textContent) => el('a', { href, target: '_blank', rel: 'noopener', textContent });

async function getJson(url, ms) {
    const res = await fetch(url, { signal: AbortSignal.timeout(ms) });
    if (!res.ok) throw new Error(`http ${res.status}`);
    return res.json();
}

// Holds the visitor's rough location: keep it in sessionStorage, so it goes away with the tab.
async function cached(key, minutes, load) {
    try {
        const hit = JSON.parse(sessionStorage.getItem(key));
        if (hit && Date.now() - hit.time < minutes * 60000) return hit.data;
    } catch {}
    const data = await load();
    try { sessionStorage.setItem(key, JSON.stringify({ time: Date.now(), data })); } catch {}
    return data;
}

function locate() {
    return new Promise((resolve, reject) => {
        // Some browsers never answer when they have no location provider.
        setTimeout(reject, 15000);
        navigator.geolocation.getCurrentPosition(resolve, reject, { timeout: 15000, maximumAge: 600000 });
    });
}

function distanceKm(a, b) {
    const rad = Math.PI / 180;
    const s = Math.sin((b.lat - a.lat) * rad / 2) ** 2 +
        Math.cos(a.lat * rad) * Math.cos(b.lat * rad) * Math.sin((b.lon - a.lon) * rad / 2) ** 2;
    return Math.round(2 * 6371 * Math.asin(Math.sqrt(s)) * 10) / 10;
}

async function loadWeather({ roughLat, roughLon }) {
    const url = `https://api.open-meteo.com/v1/forecast?latitude=${roughLat}&longitude=${roughLon}` +
        '&current=temperature_2m,weather_code,wind_speed_10m' +
        '&daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max,precipitation_sum' +
        '&forecast_days=7&timezone=auto';
    const { current, daily } = await cached(url, 20, () => getJson(url, 8000));
    return {
        temp: current.temperature_2m,
        code: current.weather_code,
        wind: current.wind_speed_10m,
        days: daily.time.map((date, i) => ({
            name: new Date(`${date}T12:00`).toLocaleDateString('en', { weekday: 'short' }),
            code: daily.weather_code[i],
            max: daily.temperature_2m_max[i],
            min: daily.temperature_2m_min[i],
            rain: daily.precipitation_probability_max[i],
            sum: daily.precipitation_sum[i]
        }))
    };
}

async function askOverpass(query) {
    for (const server of [...OVERPASS]) {
        try {
            const answer = await getJson(`${server}?data=${encodeURIComponent(query)}`, 7000);
            // Overpass reports a timeout as a remark on a 200 answer.
            if (answer.remark) throw new Error(answer.remark);
            return answer.elements;
        } catch {
            OVERPASS.push(OVERPASS.shift());
        }
    }
    throw new Error('overpass unavailable');
}

async function loadCamps(from, meters) {
    const query = `[out:json][timeout:25];nwr["tourism"="camp_site"](around:${meters},${from.roughLat},${from.roughLon});out center 60;`;
    const found = await cached(query, 24 * 60, () => askOverpass(query));
    return found
        .map(site => ({
            name: site.tags.name || 'Unnamed camp site',
            km: distanceKm(from, site.center ?? site),
            url: `https://www.openstreetmap.org/${site.type}/${site.id}`
        }))
        .filter(site => site.km <= meters / 1000)
        .sort((a, b) => a.km - b.km)
        .slice(0, 20);
}

function verdict({ wind, days: [today] }) {
    if (today.sum >= 5 || today.rain >= 60) return 'Rain is likely. Bring a tarp.';
    if (today.min <= 8) return 'Cold night ahead. Pack a warmer bag.';
    if (wind >= 35) return 'Windy. Look for a sheltered pitch.';
    return 'Good night for a camp.';
}

function forecast(weather) {
    const { temp, code, wind, days } = weather;
    const range = day => `${Math.round(day.min)}–${Math.round(day.max)}°`;
    const headings = ['Day', 'Sky', 'Low–high', 'Rain'].map(textContent => el('th', { scope: 'col', textContent }));
    const rows = days.map(day => el('tr', {}, ...[day.name, SKY[day.code] || '', range(day), `${day.rain}%`]
        .map(textContent => el('td', { textContent }))));
    return [
        el('p', {},
            el('span', { className: 'camp-temp', textContent: `${Math.round(temp)}°C` }),
            el('span', { textContent: ` ${SKY[code] || `Weather code ${code}`}` })),
        el('p', { className: 'meta', textContent: `Rain today ${days[0].rain}% · ${range(days[0])}C · wind ${Math.round(wind)} km/h` }),
        el('p', { textContent: verdict(weather) }),
        el('h2', { textContent: `Next ${days.length} days` }),
        el('div', { className: 'table-scroll' },
            el('table', {}, el('thead', {}, el('tr', {}, ...headings)), el('tbody', {}, ...rows)))
    ];
}

function osmFallback() {
    return el('p', {},
        'OpenStreetMap did not answer just now: its Overpass instances get busy. ',
        link(`https://www.openstreetmap.org/#map=10/${place.roughLat}/${place.roughLon}`, 'Look it up on openstreetmap.org'),
        '.');
}

function campList(camps) {
    const within = `within ${radius.value / 1000} km`;
    if (!camps?.length) {
        return [
            el('h2', { textContent: `Camp sites ${within}` }),
            camps === undefined ? note('Looking for camp sites…')
                : camps === null ? osmFallback()
                    : note('Nothing mapped in OpenStreetMap at this radius. The map is thin outside cities.')
        ];
    }
    const rows = camps.map(({ name, km, url }) => {
        const row = link(url, '');
        row.className = 'row';
        row.append(el('span', { className: 'row-name', textContent: name }), el('span', { className: 'meta', textContent: `${km} km` }));
        return el('li', {}, row);
    });
    return [
        el('h2', { textContent: `${camps.length} camp site${camps.length === 1 ? '' : 's'} ${within}` }),
        el('ul', { className: 'rows' }, ...rows)
    ];
}

// undefined: still waiting. null: failed.
function render(weather, camps) {
    if (!weather && !camps) {
        if (weather === null && camps === null) {
            body.replaceChildren(note('Cannot reach the forecast right now.'), osmFallback());
        } else {
            body.replaceChildren(note('Checking the sky…'));
        }
        return;
    }
    body.replaceChildren(
        ...(weather ? forecast(weather) : weather === null ? [note('Cannot reach the forecast right now.')] : []),
        ...campList(camps),
        // Both licences require this line.
        el('p', { className: 'meta camp-credit' },
            link('https://www.openstreetmap.org/copyright', '© OpenStreetMap contributors'),
            ' · Weather: ',
            link('https://open-meteo.com/', 'Open-Meteo.com')));
}

function check() {
    const current = ++run;
    let weather, camps;
    const paint = () => {
        if (current !== run) return; // a late answer to an earlier lookup
        // Keeps a screen reader quiet until both answers are in.
        body.ariaBusy = weather === undefined || camps === undefined;
        render(weather, camps);
    };
    paint();
    loadWeather(place).catch(() => null).then(result => { weather = result; paint(); });
    loadCamps(place, radius.value).catch(() => null).then(result => { camps = result; paint(); });
}

document.getElementById('campLocate').addEventListener('click', async () => {
    const current = ++run;
    place = null; // a radius change must wait for the new place
    body.ariaBusy = true;
    body.replaceChildren(note('Looking for you…'));
    const found = await locate().catch(() => null);
    if (current !== run) return; // the button was pressed again meanwhile
    if (!found) {
        body.replaceChildren(note('Could not get your location.'));
        body.ariaBusy = false;
        return;
    }
    const { latitude: lat, longitude: lon } = found.coords;
    // Requests get two decimals, about 1 km, never the exact spot.
    place = { lat, lon, roughLat: lat.toFixed(2), roughLon: lon.toFixed(2) };
    check();
});

radius.addEventListener('change', () => { if (place) check(); });
