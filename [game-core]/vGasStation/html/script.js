document.addEventListener('DOMContentLoaded', () => {
    // === DOM Elements ===
    const gasStationLink = document.getElementById('gasStationLink');
    const dashboardSection = document.querySelector('.dashboard-section');
    const gasStationDetailView = document.getElementById('gasStationDetailView');
    const addGasStationBtn = document.getElementById('addGasStationBtn');
    const addFuelDispenserBtn = document.getElementById('addFuelDispenserBtn');
    const addFuelDispenserMainBtn = document.getElementById('addFuelDispenserMainBtn');
    const backToStationsBtn = document.getElementById('backToStationsBtn');

    const gasStationModal = document.getElementById('gasStationModal');
    const fuelDispenserModal = document.getElementById('fuelDispenserModal');
    const closeButtons = document.querySelectorAll('.modal .close-button');

    const gasStationForm = document.getElementById('gasStationForm');
    const stationIdInput = document.getElementById('gasStationId');
    const stationNameInput = document.getElementById('stationName');
    const stationAddressInput = document.getElementById('stationAddress');
    const stationStatusInput = document.getElementById('stationStatus');
    const stationManagerInput = document.getElementById('stationManager');
    const gasStationModalTitle = document.getElementById('gasStationModalTitle');

    const fuelDispenserForm = document.getElementById('fuelDispenserForm');
    const dispenserIdInput = document.getElementById('dispenserId');
    const dispenserStationIdSelect = document.getElementById('dispenserStationIdSelect');
    const dispenserNameInput = document.getElementById('dispenserName');
    const fuelTypeInput = document.getElementById('fuelType');
    const dispenserStatusInput = document.getElementById('dispenserStatus');
    const fuelDispenserModalTitle = document.getElementById('fuelDispenserModalTitle');

    const gasStationTableBody = document.querySelector('#gasStationTable tbody');
    const fuelDispenserTableBody = document.querySelector('#fuelDispenserTable tbody');
    const fuelTransactionTableBody = document.getElementById('fuelTransactionTableBody');
    const detailStationName = document.getElementById('detailStationName');
    const detailStationAddress = document.getElementById('detailStationAddress');
    const detailStationStatus = document.getElementById('detailStationStatus');

    const mainSearchInput = document.getElementById('mainSearchInput');

    const customTooltip = document.getElementById('customTooltip');

    const managerListLink = document.getElementById('managerListLink');
    const managerListSection = document.querySelector('.manager-list-section');
    const managerListTableBody = document.getElementById('managerListTableBody');

    // === Data Storage ===
    // Khởi tạo rỗng, sẽ được điền từ NUI hoặc localStorage
    let gasStations = []; 
    let fuelDispensers = []; 
    let fuelTransactions = JSON.parse(localStorage.getItem('fuelTransactions')) || []; 
    let currentStationId = null;

    // --- Utility Functions ---

    // Save data to localStorage
    const saveData = () => {
        localStorage.setItem('gasStations', JSON.stringify(gasStations));
        localStorage.setItem('fuelDispensers', JSON.stringify(fuelDispensers));
        localStorage.setItem('fuelTransactions', JSON.stringify(fuelTransactions));
    };

    // Generate unique ID
    const generateId = () => Date.now().toString(36) + Math.random().toString(36).substring(2);

    // Get status badge HTML
    const getStatusBadge = (status) => {
        let className = '';
        let displayText = status;
        switch (status.toLowerCase()) {
            case 'active':
            case 'operational':
                className = 'active';
                displayText = status === 'Active' ? 'Active' : 'Operational';
                break;
            case 'inactive':
            case 'out of order':
                className = 'inactive';
                displayText = status === 'Inactive' ? 'Inactive' : 'Out of Order';
                break;
            case 'maintenance':
                className = 'maintenance';
                displayText = 'Maintenance';
                break;
            default:
                className = 'inactive';
        }
        return `<span class="status-badge ${className}">${displayText}</span>`;
    };

    // Populate Gas Station dropdown in Fuel Dispenser Modal
    const populateGasStationSelect = (selectedStationId = null) => {
        dispenserStationIdSelect.innerHTML = '';
        if (gasStations.length === 0) {
            const option = document.createElement('option');
            option.value = '';
            option.textContent = 'No Gas Stations available. Create one first.';
            option.disabled = true;
            option.selected = true;
            dispenserStationIdSelect.appendChild(option);
            fuelDispenserForm.querySelector('button[type="submit"]').disabled = true;
        } else {
            const defaultOption = document.createElement('option');
            defaultOption.value = '';
            defaultOption.textContent = '-- Select a Gas Station --';
            defaultOption.disabled = true;
            defaultOption.selected = true;
            dispenserStationIdSelect.appendChild(defaultOption);

            gasStations.forEach(station => {
                const option = document.createElement('option');
                option.value = station.id;
                option.textContent = station.name;
                if (selectedStationId && station.id === selectedStationId) {
                    option.selected = true;
                    defaultOption.selected = false;
                }
                dispenserStationIdSelect.appendChild(option);
            });
            fuelDispenserForm.querySelector('button[type="submit"]').disabled = false;
        }
    };

    // === Hàm để xử lý Tooltip ===
    const showTooltip = (text, targetElement) => {
        customTooltip.textContent = text;
        const rect = targetElement.getBoundingClientRect();
        
        const tooltipLeft = rect.left + window.scrollX + (rect.width / 2) - (customTooltip.offsetWidth / 2);
        const tooltipTop = rect.top + window.scrollY - customTooltip.offsetHeight - 10;
        
        customTooltip.style.left = `${tooltipLeft}px`;
        customTooltip.style.top = `${tooltipTop}px`;
        customTooltip.classList.add('show');
    };

    const hideTooltip = () => {
        customTooltip.classList.remove('show');
        customTooltip.style.left = '';
        customTooltip.style.top = '';
    };

    // Hàm để thêm một giao dịch đổ xăng mới (Gọi từ FiveM hoặc tương tác API)
    const addFuelTransaction = (dispenserId, playerId, fuelAmount, fuelType) => {
        const transaction = {
            id: generateId(),
            dispenserId: dispenserId,
            playerId: playerId,
            fuelAmount: parseFloat(fuelAmount),
            fuelType: fuelType,
            timestamp: new Date().toLocaleString()
        };
        fuelTransactions.push(transaction);
        saveData();
        if (currentStationId) {
            renderFuelTransactions(currentStationId);
        }
    };

    // Hàm để xử lý dữ liệu Gas Stations nhận được từ NUI
    const setGasStationsData = (data) => {
        gasStations = data; 
        saveData(); 
        renderGasStations(); 
        console.log("Gas Station data loaded from NUI:", gasStations);
    };

    // Hàm để xử lý dữ liệu Fuel Dispensers nhận được từ NUI
    const setFuelDispensersData = (data) => {
        fuelDispensers = data; 
        saveData(); 
        console.log("Fuel Dispenser data loaded from NUI:", fuelDispensers);
    };

    // Hàm để cập nhật (thêm/sửa) một Gas Station duy nhất
    const updateSingleGasStation = (stationData) => {
        const index = gasStations.findIndex(s => s.id === stationData.id);
        if (index !== -1) {
            gasStations[index] = stationData; 
            console.log("Updated Gas Station from NUI:", stationData.name);
        } else {
            gasStations.push(stationData); 
            console.log("Added new Gas Station from NUI:", stationData.name);
        }
        saveData();
        renderGasStations();
        if (currentStationId === stationData.id) { 
             detailStationName.textContent = stationData.name;
             detailStationAddress.textContent = stationData.address;
             detailStationStatus.innerHTML = getStatusBadge(stationData.status);
        }
    };

    // Hàm để cập nhật (thêm/sửa) một Fuel Dispenser duy nhất
    const updateSingleFuelDispenser = (dispenserData) => {
        const index = fuelDispensers.findIndex(d => d.id === dispenserData.id);
        if (index !== -1) {
            fuelDispensers[index] = dispenserData; 
            console.log("Updated Fuel Dispenser from NUI:", dispenserData.name);
        } else {
            fuelDispensers.push(dispenserData); 
            console.log("Added new Fuel Dispenser from NUI:", dispenserData.name);
        }
        saveData();
        renderGasStations(); 
        if (currentStationId === dispenserData.stationId) {
            renderFuelDispensers(currentStationId); 
            renderFuelTransactions(currentStationId); 
        }
    };


    // --- Render Functions ---

    // Render Gas Stations Table
    const renderGasStations = (searchQuery = '') => {
        gasStationTableBody.innerHTML = '';
        const filteredStations = gasStations.filter(station =>
            station.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
            station.address.toLowerCase().includes(searchQuery.toLowerCase()) ||
            (station.manager && station.manager.toLowerCase().includes(searchQuery.toLowerCase()))
        );

        if (filteredStations.length === 0) {
            gasStationTableBody.innerHTML = `<tr><td colspan="6" style="text-align: center; color: var(--text-light);">No gas stations found. Click "Create Gas Station" to add one.</td></tr>`;
            addFuelDispenserMainBtn.disabled = true;
        } else {
            addFuelDispenserMainBtn.disabled = false;
        }

        filteredStations.forEach(station => {
            const row = gasStationTableBody.insertRow();
            const dispenserCount = fuelDispensers.filter(d => d.stationId === station.id).length;
            row.dataset.id = station.id;

            row.innerHTML = `
                <td>${station.name}</td>
                <td>${station.address}</td>
                <td>${getStatusBadge(station.status)}</td>
                <td>${dispenserCount}</td>
                <td>${station.manager || 'Chưa có'}</td>
                <td class="actions-cell">
                    <button class="edit-gas-station" data-id="${station.id}"><i class="fas fa-edit"></i></button>
                    <button class="view-gas-station" data-id="${station.id}"><i class="fas fa-eye"></i></button>
                    <button class="delete-gas-station delete-btn" data-id="${station.id}"><i class="fas fa-trash"></i></button>
                </td>
            `;
        });
    };

    // Render Fuel Dispensers Table for a specific station
    const renderFuelDispensers = (stationId, searchQuery = '') => {
        fuelDispenserTableBody.innerHTML = '';
        const filteredDispensers = fuelDispensers.filter(dispenser =>
            dispenser.stationId === stationId &&
            (dispenser.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
             dispenser.fuelType.toLowerCase().includes(searchQuery.toLowerCase()))
        );

        if (filteredDispensers.length === 0) {
            fuelDispenserTableBody.innerHTML = `<tr><td colspan="4" style="text-align: center; color: var(--text-light);">No fuel dispensers for this station.</td></tr>`;
            return;
        }

        filteredDispensers.forEach(dispenser => {
            const row = fuelDispenserTableBody.insertRow();
            row.dataset.id = dispenser.id;
            row.innerHTML = `
                <td>${dispenser.name}</td>
                <td>${dispenser.fuelType}</td>
                <td>${getStatusBadge(dispenser.status)}</td>
                <td class="actions-cell">
                    <button class="edit-fuel-dispenser" data-id="${dispenser.id}"><i class="fas fa-edit"></i></button>
                    <button class="delete-fuel-dispenser delete-btn" data-id="${dispenser.id}"><i class="fas fa-trash"></i></button>
                </td>
            `;
        });
    };

    // Render Fuel Transactions Table for a specific station
    const renderFuelTransactions = (stationId) => {
        fuelTransactionTableBody.innerHTML = '';
        const stationDispensers = fuelDispensers.filter(d => d.stationId === stationId).map(d => d.id);
        
        const filteredTransactions = fuelTransactions.filter(transaction =>
            stationDispensers.includes(transaction.dispenserId)
        ).sort((a, b) => new Date(b.timestamp) - new Date(a.timestamp));

        if (filteredTransactions.length === 0) {
            fuelTransactionTableBody.innerHTML = `<tr><td colspan="5" style="text-align: center; color: var(--text-light);">No fuel transactions recorded for this station.</td></tr>`;
            return;
        }

        filteredTransactions.forEach(transaction => {
            const dispenser = fuelDispensers.find(d => d.id === transaction.dispenserId);
            const dispenserName = dispenser ? dispenser.name : 'Unknown Dispenser';

            const row = fuelTransactionTableBody.insertRow();
            row.innerHTML = `
                <td>${dispenserName}</td>
                <td>${transaction.playerId}</td>
                <td>${transaction.fuelAmount.toFixed(2)}</td>
                <td>${transaction.fuelType}</td>
                <td>${transaction.timestamp}</td>
            `;
        });
    };

    // RENDER DANH SÁCH NGƯỜI QUẢN LÝ
    const renderManagerList = () => {
        managerListTableBody.innerHTML = '';
        const managers = {}; 

        gasStations.forEach(station => {
            if (station.manager && station.manager.trim() !== '') {
                const row = managerListTableBody.insertRow();
                row.innerHTML = `
                    <td>${station.name}</td>
                    <td>${station.manager}</td>
                `;
            }
        });

        if (managerListTableBody.rows.length === 0) {
            managerListTableBody.innerHTML = '<tr><td colspan="2" style="text-align: center; color: var(--text-light);">Không có trạm xăng nào có người quản lý.</td></tr>';
        }
    };

    // === Hàm quản lý trạng thái active của sidebar links ===
    const setActiveSidebarLink = (activeLinkElement) => {
        const allLinks = document.querySelectorAll('.sidebar-link');
        allLinks.forEach(link => {
            link.classList.remove('active');
        });
        if (activeLinkElement) {
            activeLinkElement.classList.add('active');
        }
    };

    // --- Modal Functions ---

    const openModal = (modalElement) => {
        modalElement.style.display = 'flex';
    };

    const closeModal = (modalElement) => {
        modalElement.style.display = 'none';
        gasStationForm.reset();
        fuelDispenserForm.reset();
        stationIdInput.value = '';
        dispenserIdInput.value = '';
        dispenserStationIdSelect.value = '';
        stationManagerInput.value = '';
    };

    // --- Event Listeners ---

    // Show Gas Station Management section
    gasStationLink.addEventListener('click', (e) => {
        e.preventDefault();
        dashboardSection.style.display = 'block';
        gasStationDetailView.style.display = 'none';
        managerListSection.style.display = 'none';
        renderGasStations();
        mainSearchInput.placeholder = 'Search Gas Stations or Fuel Dispensers...';
        currentStationId = null;
        setActiveSidebarLink(gasStationLink);
    });

    // Event listener cho tab Danh Sách Quản Lý
    managerListLink.addEventListener('click', (e) => {
        e.preventDefault();
        dashboardSection.style.display = 'none';
        gasStationDetailView.style.display = 'none';
        managerListSection.style.display = 'block';
        renderManagerList();
        setActiveSidebarLink(managerListLink);
    });

    // Open Create Gas Station Modal
    addGasStationBtn.addEventListener('click', () => {
        gasStationModalTitle.textContent = 'Create Gas Station';
        stationIdInput.value = '';
        gasStationForm.reset();
        stationManagerInput.value = '';
        openModal(gasStationModal);
    });

    // Open Create Fuel Dispenser Modal (from main dashboard)
    addFuelDispenserMainBtn.addEventListener('click', () => {
        if (gasStations.length === 0) {
            alert('Please create a Gas Station first before adding a Fuel Dispenser.');
            return;
        }
        fuelDispenserModalTitle.textContent = 'Create Fuel Dispenser';
        dispenserIdInput.value = '';
        populateGasStationSelect();
        fuelDispenserForm.reset();
        openModal(fuelDispenserModal);
    });

    // Open Create Fuel Dispenser Modal (from detail view)
    addFuelDispenserBtn.addEventListener('click', () => {
        if (!currentStationId) {
            alert('Error: No gas station selected.');
            return;
        }
        fuelDispenserModalTitle.textContent = `Create Fuel Dispenser for ${detailStationName.textContent}`;
        dispenserIdInput.value = '';
        populateGasStationSelect(currentStationId);
        fuelDispenserForm.reset();
        openModal(fuelDispenserModal);
    });

    // Handle Back to Stations button
    backToStationsBtn.addEventListener('click', () => {
        gasStationDetailView.style.display = 'none';
        dashboardSection.style.display = 'block';
        currentStationId = null;
        renderGasStations();
        mainSearchInput.placeholder = 'Search Gas Stations or Fuel Dispensers...';
        setActiveSidebarLink(gasStationLink);
    });

    // Close Modals
    closeButtons.forEach(button => {
        button.addEventListener('click', (e) => {
            closeModal(e.target.closest('.modal'));
        });
    });

    // Close modal if clicked outside content
    window.addEventListener('click', (e) => {
        if (e.target === gasStationModal) {
            closeModal(gasStationModal);
        }
        if (e.target === fuelDispenserModal) {
            closeModal(fuelDispenserModal);
        }
    });

    // --- Form Submissions ---

    // Gas Station Form Submission
    gasStationForm.addEventListener('submit', (e) => {
        e.preventDefault();
        const id = stationIdInput.value;
        const name = stationNameInput.value.trim();
        const address = stationAddressInput.value.trim();
        const status = stationStatusInput.value;
        const manager = stationManagerInput.value.trim();

        if (id) {
            const index = gasStations.findIndex(station => station.id === id);
            if (index !== -1) {
                gasStations[index] = { ...gasStations[index], name, address, status, manager };
            }
        } else {
            const newStation = {
                id: generateId(),
                name,
                address,
                status,
                manager
            };
            gasStations.push(newStation);
        }
        saveData();
        renderGasStations();
        closeModal(gasStationModal);
    });

    // Fuel Dispenser Form Submission
    fuelDispenserForm.addEventListener('submit', (e) => {
        e.preventDefault();
        const id = dispenserIdInput.value;
        const stationId = dispenserStationIdSelect.value;
        const name = dispenserNameInput.value.trim();
        const fuelType = fuelTypeInput.value;
        const status = dispenserStatusInput.value;

        if (!stationId) {
            alert('Please select a Gas Station for this Fuel Dispenser.');
            return;
        }

        if (id) {
            const index = fuelDispensers.findIndex(dispenser => dispenser.id === id);
            if (index !== -1) {
                fuelDispensers[index] = { ...fuelDispensers[index], stationId, name, fuelType, status };
            }
        } else {
            const newDispenser = {
                id: generateId(),
                stationId,
                name,
                fuelType,
                status
            };
            fuelDispensers.push(newDispenser);
        }
        saveData();
        if (currentStationId) {
            renderFuelDispensers(currentStationId);
            renderFuelTransactions(currentStationId);
        }
        renderGasStations();
        closeModal(fuelDispenserModal);
    });

    // --- Table Actions (Delegation) ---

    // Event listener for gasStationTable actions (Edit, View, Delete)
    gasStationTableBody.addEventListener('click', (e) => {
        const target = e.target.closest('button');
        if (!target) return;

        const id = target.dataset.id;

        if (target.classList.contains('edit-gas-station')) {
            const station = gasStations.find(s => s.id === id);
            if (station) {
                gasStationModalTitle.textContent = 'Edit Gas Station';
                stationIdInput.value = station.id;
                stationNameInput.value = station.name;
                stationAddressInput.value = station.address;
                stationStatusInput.value = station.status;
                stationManagerInput.value = station.manager || '';
                openModal(gasStationModal);
            }
        } else if (target.classList.contains('view-gas-station')) {
            const station = gasStations.find(s => s.id === id);
            if (station) {
                currentStationId = station.id;
                detailStationName.textContent = station.name;
                detailStationAddress.textContent = station.address;
                detailStationStatus.innerHTML = getStatusBadge(station.status);
                dashboardSection.style.display = 'none';
                managerListSection.style.display = 'none';
                gasStationDetailView.style.display = 'block';
                renderFuelDispensers(station.id);
                renderFuelTransactions(station.id);
                mainSearchInput.placeholder = `Search Dispensers for ${station.name}...`;
            }
        } else if (target.classList.contains('delete-gas-station')) {
            if (confirm('Are you sure you want to delete this gas station and all its dispensers?')) {
                gasStations = gasStations.filter(s => s.id !== id);
                fuelDispensers = fuelDispensers.filter(d => d.stationId !== id);
                fuelTransactions = fuelTransactions.filter(t => !fuelDispensers.map(d => d.id).includes(t.dispenserId));
                saveData();
                renderGasStations();
            }
        }
    });

    // Event listener for fuelDispenserTable actions (Edit, Delete)
    fuelDispenserTableBody.addEventListener('click', (e) => {
        const target = e.target.closest('button');
        if (!target) return;

        const id = target.dataset.id;

        if (target.classList.contains('edit-fuel-dispenser')) {
            const dispenser = fuelDispensers.find(d => d.id === id);
            if (dispenser) {
                fuelDispenserModalTitle.textContent = 'Edit Fuel Dispenser';
                dispenserIdInput.value = dispenser.id;
                populateGasStationSelect(dispenser.stationId);
                dispenserNameInput.value = dispenser.name;
                fuelTypeInput.value = dispenser.fuelType;
                dispenserStatusInput.value = dispenser.status;
                openModal(fuelDispenserModal);
            }
        } else if (target.classList.contains('delete-fuel-dispenser')) {
            if (confirm('Are you sure you want to delete this fuel dispenser?')) {
                fuelDispensers = fuelDispensers.filter(d => d.id !== id);
                fuelTransactions = fuelTransactions.filter(t => t.dispenserId !== id);
                saveData();
                renderFuelDispensers(currentStationId);
                renderFuelTransactions(currentStationId);
                renderGasStations();
            }
        }
    });

    // --- Search Functionality ---
    mainSearchInput.addEventListener('input', (e) => {
        const query = e.target.value;
        if (gasStationDetailView.style.display === 'block') {
            renderFuelDispensers(currentStationId, query);
        } else if (managerListSection.style.display === 'block') {
            const filteredManagers = gasStations.filter(station =>
                (station.manager && station.manager.toLowerCase().includes(query.toLowerCase())) ||
                station.name.toLowerCase().includes(query.toLowerCase())
            );
            managerListTableBody.innerHTML = '';
            if (filteredManagers.length === 0) {
                managerListTableBody.innerHTML = '<tr><td colspan="2" style="text-align: center; color: var(--text-light);">Không tìm thấy người quản lý hoặc trạm nào.</td></tr>';
            } else {
                filteredManagers.forEach(station => {
                    if (station.manager && station.manager.trim() !== '') {
                        const row = managerListTableBody.insertRow();
                        row.innerHTML = `
                            <td>${station.name}</td>
                            <td>${station.manager}</td>
                        `;
                    }
                });
            }
        } else {
            renderGasStations(query);
        }
    });

    // === Xử lý Tooltip cho các nút hành động trong Gas Station Table ===
    gasStationTableBody.addEventListener('mouseover', (e) => {
        const target = e.target.closest('button');
        if (target) {
            let tooltipText = '';
            if (target.classList.contains('edit-gas-station')) {
                tooltipText = 'Edit';
            } else if (target.classList.contains('view-gas-station')) {
                tooltipText = 'View Details';
            } else if (target.classList.contains('delete-gas-station')) {
                tooltipText = 'Delete';
            }
            if (tooltipText) {
                showTooltip(tooltipText, target);
            }
        }
    });

    gasStationTableBody.addEventListener('mouseout', (e) => {
        const target = e.target.closest('button');
        if (target) {
            hideTooltip();
        }
    });

    gasStationTableBody.addEventListener('mouseleave', () => {
        hideTooltip();
    });

    // === Xử lý Tooltip cho các nút hành động trong Fuel Dispenser Table ===
    fuelDispenserTableBody.addEventListener('mouseover', (e) => {
        const target = e.target.closest('button');
        if (target) {
            let tooltipText = '';
            if (target.classList.contains('edit-fuel-dispenser')) {
                tooltipText = 'Edit';
            } else if (target.classList.contains('delete-fuel-dispenser')) {
                tooltipText = 'Delete';
            }
            if (tooltipText) {
                showTooltip(tooltipText, target);
            }
        }
    });

    fuelDispenserTableBody.addEventListener('mouseout', (e) => {
        const target = e.target.closest('button');
        if (target) {
            hideTooltip();
        }
    });

    fuelDispenserTableBody.addEventListener('mouseleave', () => {
        hideTooltip();
    });

    // Lắng nghe tin nhắn từ FiveM (Client Lua)
    window.addEventListener('message', (event) => {
        const data = event.data;

        switch (data.type) {
            case 'initialData':
                if (data.payload && data.payload.gasStations && data.payload.fuelDispensers) {
                    setGasStationsData(data.payload.gasStations);
                    setFuelDispensersData(data.payload.fuelDispensers);
                }
                break;
            case 'updateGasStation':
                if (data.payload) {
                    updateSingleGasStation(data.payload);
                }
                break;
            case 'updateFuelDispenser':
                if (data.payload) {
                    updateSingleFuelDispenser(data.payload);
                }
                break;
            case 'addFuelTransaction':
                if (data.payload && data.payload.dispenserId && data.payload.playerId && data.payload.fuelAmount && data.payload.fuelType) {
                    addFuelTransaction(data.payload.dispenserId, data.payload.playerId, data.payload.fuelAmount, data.payload.fuelType);
                } else {
                    console.error("Received incomplete 'addFuelTransaction' payload from FiveM:", data.payload);
                }
                break;
        }
    });

    // --- Initial Load ---
    // Khi tải trang, cố gắng tải từ localStorage trước.
    // Nếu không có dữ liệu từ NUI, thì sẽ hiển thị trống hoặc dữ liệu cũ.
    // FiveM script sẽ chịu trách nhiệm gửi initialData khi UI được mở.
    if (gasStations.length === 0 && fuelDispensers.length === 0) {
        console.log("No data in localStorage, awaiting initial data from FiveM.");
    } else {
        renderGasStations();
    }
    setActiveSidebarLink(gasStationLink);
});