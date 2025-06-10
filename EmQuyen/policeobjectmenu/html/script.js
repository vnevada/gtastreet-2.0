
let spawnedObjects = []
let cachedObjects = []
let currentPage = 1
let objectsPerPage = 8

window.addEventListener("message", function(event) {
    if (event.data.type === "showMenu") {
        document.body.style.display = "block"
        cachedObjects = event.data.objects
        currentPage = 1
        renderObjectMenu()
    } else if (event.data.type === "objectSpawned") {
        spawnedObjects.push({ model: event.data.model, id: event.data.id })
    }
})

function renderObjectMenu() {
    const container = document.getElementById("object-menu")
    container.innerHTML = ""

    const closeBtn = document.createElement("button")
    closeBtn.textContent = "Đóng Menu"
    closeBtn.className = "close-btn"
    closeBtn.onclick = () => closeMenu()
    container.appendChild(closeBtn)

    const listBtn = document.createElement("button")
    listBtn.textContent = "Object đã đặt"
    listBtn.className = "list-btn"
    listBtn.onclick = () => renderObjectList()
    container.appendChild(listBtn)

    const objectGrid = document.createElement("div")
    objectGrid.className = "grid"

    const start = (currentPage - 1) * objectsPerPage
    const end = start + objectsPerPage
    const pageObjects = cachedObjects.slice(start, end)

    pageObjects.forEach(obj => {
        const div = document.createElement("div")
        div.className = "item"
        div.innerHTML = `<img src="img/${obj.image}" /><span>${obj.label}</span>`
        div.onclick = () => {
            fetch(`https://${GetParentResourceName()}/spawnObject`, {
                method: "POST",
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ model: obj.model })
            }).then(() => {
                closeMenu()
            })
        }
        objectGrid.appendChild(div)
    })

    container.appendChild(objectGrid)
    renderPagination(container, cachedObjects.length)
}

function renderPagination(container, totalItems) {
    const totalPages = Math.ceil(totalItems / objectsPerPage)
    if (totalPages <= 1) return

    const pag = document.createElement("div")
    pag.className = "pagination"

    for (let i = 1; i <= totalPages; i++) {
        const btn = document.createElement("button")
        btn.textContent = i
        if (i === currentPage) btn.classList.add("active")
        btn.onclick = () => {
            currentPage = i
            renderObjectMenu()
        }
        pag.appendChild(btn)
    }

    container.appendChild(pag)
}

function renderObjectList() {
    const container = document.getElementById("object-menu")
    container.innerHTML = ""

    const backBtn = document.createElement("button")
    backBtn.textContent = "←"
    backBtn.className = "close-btn"
    backBtn.onclick = () => renderObjectMenu()
    container.appendChild(backBtn)

    if (spawnedObjects.length === 0) {
        const none = document.createElement("p")
        none.innerHTML = "Không có object nào.<br><small>Hãy chọn và đặt object.</small>"
        none.style.marginTop = "20px"
        container.appendChild(none)
        return
    }

    const list = document.createElement("ul")
    spawnedObjects.forEach((obj, index) => {
        const item = document.createElement("li")
        item.innerHTML = `<b>${obj.model}</b> | ID: ${obj.id}`
        const delBtn = document.createElement("button")
        delBtn.textContent = "❌"
        delBtn.onclick = () => {
            fetch(`https://${GetParentResourceName()}/deleteObject`, {
                method: "POST",
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ id: obj.id })
            }).then(() => {
                spawnedObjects.splice(index, 1)
                renderObjectList()
            })
        }
        item.appendChild(delBtn)
        list.appendChild(item)
    })

    container.appendChild(list)
}

function closeMenu() {
    document.body.style.display = "none"
    fetch(`https://${GetParentResourceName()}/closeMenu`, {
        method: "POST",
        headers: { 'Content-Type': 'application/json' }
    })
}

document.addEventListener("DOMContentLoaded", () => {
    document.body.style.display = "none"
})
