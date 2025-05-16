window.addEventListener('message', function (event) {
    var data = event.data;

    console.log(data.display)
    if (data.display == true) {
        document.getElementById('blindfold').style.backgroundImage = 'url(/blackscreen.png)';

    } else {
        document.getElementById('blindfold').style.backgroundImage = 'none';
    }
});
