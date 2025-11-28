function formatMessage(msg) {
    let formatted = msg
        .replace(/~w~/g, '</span><span class="text-white">')
        .replace(/~r~/g, '</span><span class="text-red">')
        .replace(/~g~/g, '</span><span class="text-green">')
        .replace(/~b~/g, '</span><span class="text-blue">')
        .replace(/~y~/g, '</span><span class="text-yellow">')
        .replace(/~o~/g, '</span><span class="text-orange">')
        .replace(/~c~/g, '</span><span class="text-grey">')
        .replace(/~m~/g, '</span><span class="text-purple">')
        .replace(/~s~/g, '</span><span class="text-white">'); 
    return '<span>' + formatted + '</span>';
}

window.addEventListener("message", (event) => {
    const data = event.data;

    if (data.action === "updateTactical") {
        const container = document.getElementById("tactical-container");
        
        if (!data.room || data.players.length === 0) {
            container.style.display = "none";
            return;
        }

        container.style.display = "block";
        document.getElementById("tactical-room").innerText = `${data.room} (${data.count})`;

        const list = document.getElementById("tactical-players");
        list.innerHTML = "";

        data.players.forEach(p => {
            const li = document.createElement("li");
            li.innerText = p.name;
            li.className = p.status === 1 ? "active" : "idle";
            list.appendChild(li);
        });
    } else if (data.action === "hideTactical") {
        document.getElementById("tactical-container").style.display = "none";
    } else if (data.action === "notification") {
        const container = document.getElementById("notification-container");
        const div = document.createElement("div");
        div.className = "notify-item";
        div.innerHTML = formatMessage(data.message);
        container.appendChild(div);
        
        setTimeout(() => {
            div.classList.add("fade-out");
            setTimeout(() => div.remove(), 500);
        }, 100);
    }
});