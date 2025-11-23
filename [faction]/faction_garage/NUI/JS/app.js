let currentType = 0;
let currentGarageId = null;

// Function to capitalize the first letter of a string
function firstUpper(string) {
    if (!string) return "";
    return string.charAt(0).toUpperCase() + string.slice(1);
}

// --- MODAL FUNCTIONS ---
function showModal(type, title, text, confirmAction, cancelAction) {
    let icon = '';
    let confirmText = 'Confirm';
    let confirmClass = 'modal-button-confirm';

    switch (type) {
        case 'success':
            icon = '<i class="fas fa-check-circle modal-icon success"></i>';
            confirmText = 'Go Back';
            break;
        case 'error':
            icon = '<i class="fas fa-times-circle modal-icon danger"></i>';
            confirmText = 'Go Back';
            break;
        case 'confirm':
            icon = '<i class="fas fa-question-circle modal-icon warning"></i>';
            break;
    }

    const modalContent = `
        <div class="modal-content">
            ${icon}
            <h2>${title}</h2>
            <p>${text}</p>
            <div class="modal-buttons">
                ${cancelAction ? `<button class="modal-button-cancel" onclick="${cancelAction}">Cancel</button>` : ''}
                <button class="${confirmClass}" onclick="${confirmAction}">${confirmText}</button>
            </div>
        </div>
    `;
    $('.modal-overlay').html(modalContent).fadeIn(200);
}

function hideModal() {
    $('.modal-overlay').fadeOut(200);
}

// --- GARAGE ACTIONS ---
function CloseMenu() {
    $('.garage-container').fadeOut(200);
    $.post('https://faction_garage/CloseMenu');
}

function SelectVehicleMenu(type, garageId) {
    // Prevent reloading if the type is the same
    if (type === currentType) return;
    currentType = type;
    currentGarageId = garageId;
    $.post('https://faction_garage/SelectVehicleMenu', JSON.stringify({ type: type, garageId: garageId }));
}

function handleVehicleClick(garageId, plate, model, status) {
    const actionText = status == 1 ? 'Cất xe' : 'Lấy xe';
    const title = `Confirm Action`;
    const description = `Bạn có muốn ${actionText.toLowerCase()} phương tiện ${model} (${plate})?`;
    
    showModal('confirm', title, description, `confirmVehicleAction('${plate}', '${model}', ${status})`, 'hideModal()');
}

function confirmVehicleAction(plate, model, status) {
    $.post('https://faction_garage/Clicked', JSON.stringify({
        plate: plate,
        model: model,
        status: status,
        type: currentType
    }));
    // Assuming the action will be confirmed by a new message from the client
    hideModal(); // Hide confirmation popup immediately
}


// --- EVENT LISTENER & DOM MANIPULATION ---
window.addEventListener('message', function (event) {
    const data = event.data;

    if (data.display === true) {
        currentGarageId = data.garageId;
        $('.garage-container').fadeIn(200);
    } else if (data.display === false) {
        $('.garage-container').fadeOut(200);
        return;
    }

    // Reset UI on new data
    if (data.reset === true) {
        $('.vehicle-list').empty();
    }

    // Populate tabs
    if (data.type !== undefined) {
        currentType = data.type;
        const menu = {
            despawn: `<a href="#" onclick="SelectVehicleMenu(0, ${data.garageId})">Trong Garage</a>`,
            spawn: `<a href="#" onclick="SelectVehicleMenu(1, ${data.garageId})">Đang sử dụng</a>`
        };
        if (data.type == 0) {
            menu.despawn = `<a href="#" class="active">Trong Garage</a>`;
        } else {
            menu.spawn = `<a href="#" class="active">Đang sử dụng</a>`;
        }
        $(".listmenu").empty().append(`${menu.despawn}${menu.spawn}`);
    }

    // Populate vehicle list
    if (data.results === true) {
        const modelName = firstUpper(data.model);
        const vehicleCard = `
            <div class="item" id='${data.plate}' data-model='${data.model}' onclick="handleVehicleClick(${data.garageId}, '${data.plate}', '${data.model}', ${data.status})">
                <div class="item-details">
                    <div>
                        <p class="item-name">${modelName}</p>
                        <p class="item-status">Last seen: ${data.lastDriver}</p>
                    </div>
                    <div class="item-plate">${data.plate}</div>
                </div>
            </div>
        `;
        $('.vehicle-list').append(vehicleCard);
    }

    // Handle no vehicles message
    if (data.nomore === true) {
        const nomoreText = data.type == 1 ? `đang sử dụng` : `đang trong kho`;
        $('.vehicle-list').html(`<div class="message">Không có phương tiện ${nomoreText}</div>`);
    }

    // Handle notifications (success/error popups)
    if (data.notification) {
        showModal(data.notification.type, data.notification.title, data.notification.text, 'hideModal()');
    }
});

// --- DOCUMENT READY ---
$(document).ready(function () {
    $('.garage-container').hide();

    // Search functionality
    $("#search").on("keyup", function () {
        const searchTerm = $(this).val().toLowerCase();
        $(".item").each(function () {
            const modelName = $(this).data("model").toLowerCase();
            if (modelName.includes(searchTerm)) {
                $(this).show();
            } else {
                $(this).hide();
            }
        });
    });

    // Close with Escape key
    document.addEventListener('keyup', function(e) {
        if (e.key === 'Escape') {
            CloseMenu();
        }
    });

    // Mockup for testing in browser
    // Uncomment to test without game client
    /*
    $('.garage-container').show();
    SelectVehicleMenu(0, 'main_garage');
    for(let i = 0; i < 5; i++) {
        const data = {
            results: true,
            garageId: 'main_garage',
            plate: 'TEST' + i,
            model: 'elegy' + i,
            status: 0,
            lastDriver: 'John Doe'
        };
        const modelName = firstUpper(data.model);
        const vehicleCard = `
            <div class="item" id='${data.plate}' data-model='${data.model}' onclick="handleVehicleClick(${data.garageId}, '${data.plate}', '${data.model}', ${data.status})">
                <div class="item-details">
                    <div>
                        <p class="item-name">${modelName}</p>
                        <p class="item-status">Last seen: ${data.lastDriver}</p>
                    </div>
                    <div class="item-plate">${data.plate}</div>
                </div>
            </div>
        `;
        $('.vehicle-list').append(vehicleCard);
    }
    // showModal('success', 'Payment Success!', 'Your payment of $34,000 has been processed.', 'hideModal()');
    */
});
