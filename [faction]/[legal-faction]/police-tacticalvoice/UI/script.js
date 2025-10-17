// console.log("script.js loaded!");

// // force HUD visible when any message comes
// window.addEventListener("message", (event) => {
//     console.log("NUI message received:", event.data);

//     const container = document.getElementById("tactical-container");
//     container.style.display = "block"; // force visible

//     // show something in the UI
//     document.getElementById("tactical-room").innerText =
//         "ROOM: " + (event.data.room?.name || "NO ROOM");

//     const list = document.getElementById("tactical-players");
//     list.innerHTML = "";

//     if (event.data.players) {
//         event.data.players.forEach(p => {
//             const li = document.createElement("li");
//             li.innerText = `${p.name} (status ${p.status})`;
//             list.appendChild(li);
//         });
//     }
// });
