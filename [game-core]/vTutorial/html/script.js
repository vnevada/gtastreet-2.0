document.addEventListener('DOMContentLoaded', () => {

    // 1. Dữ liệu các Task Category và Task Items
    // Chúng ta sẽ đặt dữ liệu ban đầu rỗng hoặc mặc định,
    // và cập nhật nó từ FiveM
    let roadmapData = []; // Khởi tạo rỗng

    const taskCategoriesWrapper = document.getElementById('task-categories-wrapper');
    // Xóa các dòng này
    // const completedTaskTab = document.getElementById('completed-task-tab');
    // const tabTaskTitle = document.getElementById('tab-task-title');
    // const tabTaskDetails = document.getElementById('tab-task-details');
    // const closeTabBtn = document.getElementById('close-tab-btn');

    // Xóa các hàm này
    // function showCompletedTaskTab(taskName) { ... }
    // function hideCompletedTaskTab() { ... }
    // closeTabBtn.addEventListener('click', hideCompletedTaskTab);

    // Hàm render toàn bộ roadmap (giữ nguyên)
    function renderRoadmap() {
        taskCategoriesWrapper.innerHTML = '';

        // Nếu roadmapData rỗng, hiển thị thông báo "No tasks" hoặc tương tự
        if (roadmapData.length === 0) {
            taskCategoriesWrapper.innerHTML = '<p style="color: #9CA3AF; text-align: center; margin-top: 50px;">No roadmap data received yet.</p>';
            return; // Thoát hàm nếu không có dữ liệu
        }

        roadmapData.forEach(categoryData => {
            const taskCategoryDiv = document.createElement('div');
            taskCategoryDiv.classList.add('task-category');

            const categoryHeaderDiv = document.createElement('div');
            categoryHeaderDiv.classList.add('category-header');
            categoryHeaderDiv.dataset.categoryName = categoryData.categoryName; 

            const completedTasksCount = categoryData.tasks.filter(t => t.completed).length;
            const totalTasksCount = categoryData.tasks.length;
            const allTasksCompleted = totalTasksCount > 0 && completedTasksCount === totalTasksCount;

            const completedIconHtml = allTasksCompleted ? '<i class="fas fa-check-circle completed"></i>' : '';
            const chevronIconClass = categoryData.isExpanded ? 'fa-chevron-down' : 'fa-chevron-right';

            categoryHeaderDiv.innerHTML = `
                <h2>${categoryData.categoryName}</h2>
                <div class="task-count">
                    ${completedIconHtml}
                    ${totalTasksCount} Tasks
                    <i class="fas ${chevronIconClass}"></i>
                </div>
            `;
            taskCategoryDiv.appendChild(categoryHeaderDiv);

            if (totalTasksCount > 0) {
                const taskListDiv = document.createElement('div');
                taskListDiv.classList.add('task-list');
                if (!categoryData.isExpanded) {
                    taskListDiv.classList.add('hidden'); 
                }

                categoryData.tasks.forEach(task => {
                    const taskItemDiv = document.createElement('div');
                    taskItemDiv.classList.add('task-item');
                    if (task.completed) {
                        taskItemDiv.classList.add('completed');
                    }

                    let checkboxHtml;
                    if (task.completed) {
                        checkboxHtml = `<i class="fas fa-check-square"></i>`;
                    } else {
                        checkboxHtml = `<input type="checkbox" disabled data-task-id="${task.id}" ${task.completed ? 'checked' : ''}>`;
                    }

                    let statusTagHtml = '';
                    if (task.status) {
                        statusTagHtml = `<span class="status-tag ${task.status.toLowerCase().replace(' ', '-')}">${task.status}</span>`;
                    }

                    taskItemDiv.innerHTML = `
                        ${checkboxHtml}
                        <span>${task.text}</span>
                        ${statusTagHtml}
                    `;
                    taskListDiv.appendChild(taskItemDiv);
                });
                taskCategoryDiv.appendChild(taskListDiv);
            }
            taskCategoriesWrapper.appendChild(taskCategoryDiv);
        });

        attachEventListeners();
    }

    // Hàm gắn các sự kiện (giữ nguyên, nhưng lưu ý handleCheckboxChange sẽ cần chỉnh sửa)
    function attachEventListeners() {
        const categoryHeaders = document.querySelectorAll('.category-header');
        categoryHeaders.forEach(header => {
            header.removeEventListener('click', handleCategoryHeaderClick); 
            header.addEventListener('click', handleCategoryHeaderClick);    
        });

        const checkboxes = document.querySelectorAll('.task-item input[type="checkbox"]');
        checkboxes.forEach(checkbox => {
            checkbox.removeEventListener('change', handleCheckboxChange); 
            checkbox.addEventListener('change', handleCheckboxChange);    
        });
    }

    // Hàm xử lý sự kiện click vào category header (giữ nguyên)
    function handleCategoryHeaderClick(event) {
        const categoryHeaderDiv = event.currentTarget;
        const categoryName = categoryHeaderDiv.dataset.categoryName;
        const categoryData = roadmapData.find(cat => cat.categoryName === categoryName);

        if (categoryData) {
            categoryData.isExpanded = !categoryData.isExpanded; 
            renderRoadmap(); 
        }
    }

    // Hàm xử lý sự kiện thay đổi checkbox
    function handleCheckboxChange(event) {
        const taskId = event.target.dataset.taskId;
        const isCompleted = event.target.checked;
        let taskName = '';

        roadmapData.forEach(category => {
            const task = category.tasks.find(t => t.id === taskId);
            if (task) {
                task.completed = isCompleted;
                taskName = task.text;

                // FiveM NUI: Gửi dữ liệu về Lua script khi task thay đổi trạng thái
                // Điều này quan trọng để đồng bộ hóa dữ liệu giữa UI và game logic
                // Event này sẽ được lắng nghe ở phía Lua
                fetch(`https://${GetParentResourceName()}/taskUpdated`, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json; charset=UTF-8',
                    },
                    body: JSON.stringify({
                        taskId: taskId,
                        completed: isCompleted,
                        taskName: taskName // Gửi tên task để Lua xử lý
                    })
                }).then(resp => resp.json()).then(data => {
                    // console.log("Response from Lua (taskUpdated):", data);
                });

                renderRoadmap(); // Render lại giao diện sau khi cập nhật dữ liệu
                return;
            }
        });
    }

    // --- FiveM NUI Integration ---

    // Lắng nghe sự kiện từ Lua script (khi Lua gửi dữ liệu xuống JS)
    window.addEventListener('message', (event) => {
        const item = event.data;
        // console.log("Message from Lua:", item); // Debugging

        if (item.type === 'setRoadmapData') {
            if (item.data) {
                roadmapData = item.data; // Cập nhật dữ liệu roadmap
                renderRoadmap(); // Render lại giao diện với dữ liệu mới
            }
        } else if (item.type === 'uiVisible') {
            // Hiển thị/ẩn UI
            document.body.style.display = item.visible ? 'flex' : 'none';

            // Gửi tín hiệu đã sẵn sàng cho Lua (tùy chọn)
            if (item.visible) {
                fetch(`https://${GetParentResourceName()}/uiReady`, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json; charset=UTF-8',
                    },
                    body: JSON.stringify({})
                });
            }
        }
    });

    // Ban đầu, ẩn UI cho đến khi Lua script yêu cầu hiển thị
    document.body.style.display = 'none';

    // Hàm để gửi tín hiệu cho Lua rằng UI đã sẵn sàng lắng nghe (khi tài nguyên được khởi động)
    // Điều này có thể không cần thiết nếu Lua chủ động gửi data khi UI visible.
    // Nếu UI tự mở khi khởi động, bạn có thể uncomment dòng này:
    // fetch(`https://${GetParentResourceName()}/uiReady`, {
    //     method: 'POST',
    //     headers: {
    //         'Content-Type': 'application/json; charset=UTF-8',
    //     },
    //     body: JSON.stringify({})
    // });

    // Gọi hàm render ban đầu với dữ liệu rỗng (hoặc mặc định)
    renderRoadmap();
});

// window.addEventListener('keydown', function (event) {
//     if (event.code === 'AltLeft') {
//         // Gửi message về Lua
//         fetch(`https://${GetParentResourceName()}/altPressed`, {
//             method: 'POST',
//             headers: {
//                 'Content-Type': 'application/json'
//             },
//             body: JSON.stringify({})
//         });
//     }
// });