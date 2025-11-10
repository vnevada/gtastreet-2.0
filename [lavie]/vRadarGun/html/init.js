
$(document).ready(function(){
    const alarmSound = $("#alarm-sound")[0];

    window.addEventListener('message', function(event) {
        var data = event.data;

        switch(data.action) {
            case 'open':
                $('#lasergun').show();
                $('#speed').text('NAH').removeClass('alarm');
                $('#range').text('NAH');
                break;

            case 'close':
                $('#lasergun').hide();
                $('#speed').removeClass('alarm');
                if (alarmSound) {
                    alarmSound.pause();
                    alarmSound.currentTime = 0;
                }
                break;

            case 'update':
                $('#speed').removeClass('alarm');
                $('#speed').text(data.speed);

                if (typeof data.range === 'number') {
                    $('#range').text(data.range.toFixed(1));
                } else {
                    $('#range').text(data.range);
                }
                break;
            
            case 'alarm':
                $('#speed').text(data.speed).addClass('alarm');
                $('#range').text(data.range.toFixed(1));
                if (alarmSound) {
                    alarmSound.play();
                }
                break;
        }
    });
});
