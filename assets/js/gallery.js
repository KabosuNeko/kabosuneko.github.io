// Photo lightbox for the static gallery grid.
(function () {
    'use strict';

    var dialog = document.getElementById('lightbox');
    var grid = document.querySelector('.gallery-grid');
    if (!dialog || !grid) return;

    var photos = Array.prototype.slice.call(grid.querySelectorAll('img'));
    var image = document.getElementById('lightboxImg');
    var caption = document.getElementById('lightboxCaption');
    var current = 0;

    function show(index) {
        current = (index + photos.length) % photos.length;
        image.src = photos[current].src;
        image.alt = photos[current].alt;
        caption.textContent = (current + 1) + ' / ' + photos.length;
    }

    grid.addEventListener('click', function (e) {
        var item = e.target.closest('.gallery-item');
        if (!item) return;
        show(photos.indexOf(item.querySelector('img')));
        dialog.showModal();
    });

    dialog.addEventListener('click', function (e) {
        if (e.target.closest('.lightbox-prev')) show(current - 1);
        else if (e.target.closest('.lightbox-next')) show(current + 1);
        else if (!e.target.closest('.lightbox-img')) dialog.close();
    });

    // A swipe with one finger changes the photo; pinching and moving around a zoomed photo do not.
    var start = null;
    dialog.addEventListener('touchstart', function (e) {
        var zoomed = window.visualViewport && window.visualViewport.scale > 1.01;
        start = e.touches.length === 1 && !zoomed ? e.touches[0] : null;
    }, { passive: true });

    dialog.addEventListener('touchend', function (e) {
        if (!start) return;
        var x = e.changedTouches[0].clientX - start.clientX;
        var y = e.changedTouches[0].clientY - start.clientY;
        start = null;
        if (Math.abs(x) > 40 && Math.abs(x) > Math.abs(y)) show(current + (x < 0 ? 1 : -1));
    });

    dialog.addEventListener('keydown', function (e) {
        if (e.key === 'ArrowLeft') show(current - 1);
        if (e.key === 'ArrowRight') show(current + 1);
    });
})();
