$(function() {
    window.addEventListener('message', function(event) {
        let item = event.data;

        if (item.type === "ui") {
            if (item.display) {
                $("#hud-container").show();
            } else {
                $("#hud-container").hide();
            }
        }

        if (item.type === "update") {
            // Update Camera Street Name (Dynamic)
            $("#cam-street-name").text(item.street);

            // Bottom Left Controls
            let zoomVal = Math.round(item.zoom);
            $("#bar-zoom").css("width", zoomVal + "%");
            $("#val-zoom").text(zoomVal + "%");

            let luxVal = Math.round(((item.brightness - 1.0) / 9.0) * 100);
            if (luxVal < 0) luxVal = 0;
            if (luxVal > 100) luxVal = 100;
            $("#bar-lux").css("width", luxVal + "%");
            $("#val-lux").text(luxVal + "%");

            // Right Middle Status
            $("#spotlight-status").text(item.spotlightActive ? "ON" : "OFF");
            $("#labels-status").text(item.show3DLabels ? "3D" : "OFF");

            // Vision Mode
            let visionText = "VISUAL";
            if (item.visionState === 1) {
                visionText = "NVG"; 
                $("body").css("color", "#aaffaa");
            } else if (item.visionState === 2) {
                visionText = "FLIR";
                $("body").css("color", "#ffffff");
            } else {
                $("body").css("color", "rgba(255, 255, 255, 0.95)");
            }
            $("#vision-mode").text(visionText);

            // Telemetry
            $("#tele-speed").text(item.heliSpeed);
            $("#tele-alt").text(item.heliAlt);
            
            let hdg = Math.round(item.heliHeading);
            let hdgStr = hdg.toString().padStart(3, '0');
            $("#tele-hdg").text(hdgStr);
            
            let camHdg = Math.round(item.camHeading);
            let camHdgStr = camHdg.toString().padStart(3, '0');
            $("#tele-cam-hdg").text(camHdgStr);

            $("#heli-arrow").css("transform", `rotate(${hdg}deg)`);
            $("#cam-arrow").css("transform", `rotate(${camHdg}deg)`);
        }

        if (item.type === "target") {
            if (item.active) {
                // Active Target Logic
                $(".crosshair").addClass("detected");
                $("#target-info-panel").show();
                $("#scanning-info").hide(); // HIDE Scanning info

                $("#v-model").text(item.model);
                $("#v-plate").text(item.plate);
                $("#v-speed").text(item.speed.split(" ")[0]); 
                $("#v-road").text(item.road);
                $("#v-heading").text(item.dir); // Set Heading

                if (item.isLocked) {
                    $("#target-info-panel").addClass("locked");
                    $(".crosshair").addClass("locked");
                } else {
                    $("#target-info-panel").removeClass("locked");
                    $(".crosshair").removeClass("locked");
                }

                if (item.lostSight) {
                    $("#lost-sight-warning").show();
                } else {
                    $("#lost-sight-warning").hide();
                }
            } else {
                // No Target Logic
                $(".crosshair").removeClass("detected").removeClass("locked");
                $("#target-info-panel").hide();
                $("#target-info-panel").removeClass("locked");
                $("#lost-sight-warning").hide();
                
                $("#scanning-info").show(); // SHOW Scanning info
            }
        }

        if (item.type === "pilot_ui") {
            if (item.display) {
                $("#pilot-hud").show();
            } else {
                $("#pilot-hud").hide();
            }
        }

        if (item.type === "pilot_update") {
            $("#pilot-speed").text(item.speed);
            $("#pilot-alt").text(item.alt);
            
            let hdg = Math.round(item.heading);
            let hdgStr = hdg.toString().padStart(3, '0');
            $("#pilot-hdg").text(hdgStr);

            $("#pilot-heli-arrow").css("transform", `rotate(${hdg}deg)`);
        }
    });
});