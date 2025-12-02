// State variables
let currentScale = localStorage.getItem('av_alpr_scale') ? parseFloat(localStorage.getItem('av_alpr_scale')) : 1.0;
let posX = localStorage.getItem('av_alpr_x') ? localStorage.getItem('av_alpr_x') : '20px';
let posY = localStorage.getItem('av_alpr_y') ? localStorage.getItem('av_alpr_y') : '20px';

// Initialize
const container = document.getElementById("container");
container.style.transform = `scale(${currentScale})`;
container.style.left = posX;
container.style.top = posY;

// Draggable Logic
let isDragging = false;
let dragOffsetX = 0;
let dragOffsetY = 0;
const header = document.getElementById("header-drag");

header.addEventListener('mousedown', (e) => {
    isDragging = true;
    const rect = container.getBoundingClientRect();
    dragOffsetX = e.clientX - rect.left;
    dragOffsetY = e.clientY - rect.top;
    header.style.cursor = 'grabbing';
});

window.addEventListener('mousemove', (e) => {
    if (isDragging) {
        let newLeft = e.clientX - dragOffsetX;
        let newTop = e.clientY - dragOffsetY;
        
        container.style.left = newLeft + 'px';
        container.style.top = newTop + 'px';
    }
});

window.addEventListener('mouseup', () => {
    if (isDragging) {
        isDragging = false;
        header.style.cursor = 'grab';
        localStorage.setItem('av_alpr_x', container.style.left);
        localStorage.setItem('av_alpr_y', container.style.top);
    }
});

// Scaling Logic
document.getElementById("btn-scale-up").addEventListener('click', () => {
    currentScale += 0.05;
    container.style.transform = `scale(${currentScale})`;
    localStorage.setItem('av_alpr_scale', currentScale);
});

document.getElementById("btn-scale-down").addEventListener('click', () => {
    if (currentScale > 0.5) {
        currentScale -= 0.05;
        container.style.transform = `scale(${currentScale})`;
        localStorage.setItem('av_alpr_scale', currentScale);
    }
});

document.getElementById("btn-save").addEventListener('click', () => {
    document.getElementById("edit-controls").style.display = "none";
    fetch(`https://${GetParentResourceName()}/closeEditMode`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json; charset=UTF-8',
        },
        body: JSON.stringify({})
    });
});

let lastScannedData = null;
let selectedLogData = null;

window.addEventListener('message', function(event) {
    const item = event.data;

    if (item.type === "ui") {
        document.getElementById("container").style.display = item.display ? "flex" : "none";
        if (!item.display) {
            document.getElementById("edit-controls").style.display = "none";
            fetch(`https://${GetParentResourceName()}/closeEditMode`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                },
                body: JSON.stringify({})
            });
        }
    }
    else if (item.type === "enterEditMode") {
        document.getElementById("edit-controls").style.display = "flex";
    }
    else if (item.type === "update") { // Data from client (latest scan)
        lastScannedData = item.data;
        updateSelectedVehiclePanel(item.data);
        updateCameraPlateVisual(item.data);
    }
    else if (item.type === "updateOwner") { // Owner update for current displayed
        document.getElementById("selected-owner").innerText = item.owner;
        if (lastScannedData && lastScannedData.plate === item.plate) { // Ensure it's the plate currently displayed
            lastScannedData.owner = item.owner;
        }
        if (selectedLogData && selectedLogData.plate === item.plate) {
            selectedLogData.owner = item.owner;
        }
    }
    else if (item.type === "lock") { // When lock button is pressed
        const panel = document.querySelector(".selected-vehicle-panel");
        if (panel) panel.classList.add("locked");
        
        if (lastScannedData) { // Lock always applies to the last scanned data
            addLog(lastScannedData);
            selectLogEntry(lastScannedData); // Make the locked one the selected one
        }
    }
    else if (item.type === "unlock") { // When unlock button is pressed
        const panel = document.querySelector(".selected-vehicle-panel");
        if (panel) panel.classList.remove("locked");
    }
    else if (item.type === "clearLog") {
        document.getElementById("log-list").innerHTML = "";
        selectedLogData = null; // Clear selected log data
        // Optionally clear selected vehicle panel as well, or show last scanned
        updateSelectedVehiclePanel({});
        updateSelectedPlateVisual({});
    }
});

function updateSelectedVehiclePanel(data) {
    document.getElementById("selected-plate").innerText = data.plate || "N/A";
    document.getElementById("selected-color").innerText = data.color || "N/A";
    document.getElementById("selected-model").innerText = data.model || "N/A";
    document.getElementById("selected-owner").innerText = data.owner || "Scanning...";
}

function updateCameraPlateVisual(data) {
    const visualText = document.getElementById("camera-visual-text");
    visualText.innerText = data.plate || "";
    
    const idx = (data.plateIndex !== undefined) ? data.plateIndex : 0;
    const visualContainer = document.getElementById("camera-plate-display").querySelector(".plate-visual");
    visualContainer.style.backgroundImage = `url('plates/${idx}.png')`;

    applyPlateTextColor(visualText, idx);
}

function updateSelectedPlateVisual(data) {
    const visualText = document.getElementById("selected-visual-text");
    visualText.innerText = data.plate || "";
    
    const idx = (data.plateIndex !== undefined) ? data.plateIndex : 0;
    const visualContainer = document.getElementById("selected-plate-display").querySelector(".plate-visual");
    visualContainer.style.backgroundImage = `url('plates/${idx}.png')`;

    applyPlateTextColor(visualText, idx);
}

function applyPlateTextColor(element, idx) {
    element.className = "plate-text";
    switch(idx) {
        case 0: // User: Default rgba(45, 62, 98)
            element.classList.add("plate-text-default-blue");
            break;
        case 1: // User: Yellow
            element.classList.add("plate-text-yellow");
            break;
        case 2: // User: Yellow
            element.classList.add("plate-text-yellow");
            break;
        case 3: // User: Default rgba(45, 62, 98)
            element.classList.add("plate-text-default-blue");
            break;
        case 4: // User: Default rgba(45, 62, 98)
            element.classList.add("plate-text-default-blue");
            break;
        case 5: // User: Default rgba(45, 62, 98)
            element.classList.add("plate-text-default-blue");
            break;
        default:
            element.classList.add("plate-text-default-blue"); // Fallback to new default color
    }
}

function addLog(data) {
    const list = document.getElementById("log-list");
    const div = document.createElement("div");
    div.className = "log-item";
    
    const timeStr = new Date().toLocaleTimeString([], {hour: '2-digit', minute:'2-digit', second:'2-digit'});

    div.innerHTML = `
        <span style="width: 35%">${data.plate || "N/A"}</span>
        <span style="width: 30%">${data.color || "Unknown"}</span>
        <span style="width: 35%">${timeStr}</span>
    `;

    // Store full data in a data attribute for easy retrieval
    div.dataset.logData = JSON.stringify(data);

    div.addEventListener('click', function() {
        selectLogEntry(JSON.parse(this.dataset.logData));
    });

    list.prepend(div);
    
    if(list.children.length > 20) {
        list.removeChild(list.lastChild);
    }
}

function selectLogEntry(data) {
    selectedLogData = data; // Keep track of currently selected log entry
    updateSelectedVehiclePanel(data);
    updateSelectedPlateVisual(data);
}
