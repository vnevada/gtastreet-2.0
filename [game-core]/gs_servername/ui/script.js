window.addEventListener('message', function(event) {
    if (event.data.action === "toggle") {
        let element = document.querySelector('.server-text');
        if (event.data.show) {
            element.style.opacity = "1";
        } else {
            element.style.opacity = "0";
        }
    }
});