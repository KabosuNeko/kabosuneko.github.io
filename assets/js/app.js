const GREETINGS = {
    morning: [['Ohayou!', '...morning.'], ['Morning, camper.', 'five more minutes.'], ['Breakfast time.', 'already ate.']],
    afternoon: [['Konnichiwa!', 'hey.'], ['Nice weather today.', 'mm.'], ['Tea break?', 'sure.']],
    evening: [['Konbanwa!', 'evening.'], ['Campfire time.', "i'll get the wood."], ['Dinner smells good.', "it's curry noodles."]],
    night: [['Oyasumi...', 'night.'], ['Still up?', 'you too.'], ['Mata ashita!', 'see you.']]
};

const hour = new Date().getHours();
const pairs = GREETINGS[hour < 5 ? 'night' : hour < 11 ? 'morning' : hour < 17 ? 'afternoon' : hour < 22 ? 'evening' : 'night'];
const [hello, answer] = pairs[Math.floor(Math.random() * pairs.length)];
document.getElementById('nadeBubble').textContent = hello;
document.getElementById('rinBubble').textContent = answer;

let toastTimer;
document.querySelector('[data-copy-email]')?.addEventListener('click', async e => {
    if (e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
    e.preventDefault();
    const { href } = e.currentTarget;
    try {
        await navigator.clipboard.writeText(href.replace('mailto:', ''));
    } catch {
        location.href = href;
        return;
    }
    const toast = document.getElementById('copyToast');
    toast.textContent = 'Copied to clipboard';
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => { toast.textContent = ''; }, 2500);
});
