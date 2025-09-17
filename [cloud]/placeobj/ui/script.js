window.addEventListener('message', function (event)
{
    if (event.data.action === "show") {
        document.getElementById("PlaceObj_Helper").classList.remove("hidden");
    } else if (event.data.action === "hide") {
        document.getElementById("PlaceObj_Helper").classList.add("hidden");
    }
});
