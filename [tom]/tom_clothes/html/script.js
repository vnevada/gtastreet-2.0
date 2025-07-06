let selectedGender = "male";

const productDisplay = document.querySelector(".product-grid");
const tabs = document.querySelectorAll(".nav-item");
const previewImage = document.getElementById("previewImage");
const previewName = document.getElementById("previewName");
const previewDesc = document.getElementById("previewDesc");
const previewPrice = document.getElementById("previewPrice");

let currentItem = null;
let cartItemsList = [];
let isLuxuryShop = false;

function renderProducts(category = null) {
  productDisplay.innerHTML = "";

  fetch(`https://${GetParentResourceName()}/getClothesFromServer`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      gender: selectedGender,
      isLuxury: isLuxuryShop,
    }),
  })
    .then((res) => res.json())
    .then((response) => {
      const items = response.items || [];
      let filtered = category
        ? items.filter((item) => item.name === category)
        : items;

      if (filtered.length === 0) {
        productDisplay.innerHTML =
          "<p>Không có sản phẩm nào trong danh mục này.</p>";
        return;
      }

      filtered.forEach((product) => {
        product.gender = selectedGender;
        const productItem = document.createElement("div");
        productItem.classList.add("product-item");
        productItem.innerHTML = `
          <img src="${product.image}" alt="${product.label}">
          <p class="price">$${product.price}</p>
          <button class="add-to-cart-btn">Add to Cart</button>
        `;
        productItem.onclick = () => {
          showPreview(product);

          // Gửi về client.lua để mặc thử
          fetch(`https://${GetParentResourceName()}/tryClothesOnPed`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
              slot: product.slot,
              name: product.name,
              metadata: {
                id: product.id,
                drawable: product.drawable,
                texture: product.texture,
                label: product.label,
                gender: product.gender,
              },
            }),
          });
        };

        const addButton = productItem.querySelector(".add-to-cart-btn");
        addButton.addEventListener("click", (e) => {
          e.stopPropagation(); // để không gọi showPreview
          addToCart(product);
        });
        productDisplay.appendChild(productItem);
      });
    });
}

function showPreview(product) {
  currentItem = product;

  // Chỉ hiển thị thông tin preview (nếu có)
  if (previewImage) previewImage.src = product.image;
  if (previewName) previewName.textContent = product.label;
  if (previewDesc)
    previewDesc.textContent = product.description || "Chưa có mô tả";
  if (previewPrice) previewPrice.textContent = `$${product.price}`;
}

function addToCart(product) {
  product.gender = selectedGender; // để mỗi item có gender
  currentItem = product;

  // Hiện Shopping Cart
  const cart = document.querySelector(".shopping-cart-container");
  if (cart) cart.classList.add("active");

  // Thêm sản phẩm vào danh sách giỏ hàng
  cartItemsList.push(product);

  // Hiển thị tất cả sản phẩm đã thêm
  const cartItems = document.querySelector(".shopping-cart-items");
  if (cartItems) {
    cartItems.innerHTML = ""; // Clear trước
    cartItemsList.forEach((item) => {
      const itemDiv = document.createElement("div");
      itemDiv.classList.add("cart-item");
      itemDiv.innerHTML = `
        <div class="cart-image-wrapper">
          <img src="${item.image}" alt="${item.label}">
          <span class="remove-btn" data-id="${item.id}">&times;</span>
        </div>
      `;
      cartItems.appendChild(itemDiv);
      const removeBtn = itemDiv.querySelector(".remove-btn");
      if (removeBtn) {
        removeBtn.addEventListener("click", (e) => {
          e.stopPropagation();
          removeFromCart(item.id);
        });
      }
    });
  }

  // Tính tổng tiền
  const subtotal = document.querySelector(".subtotal");
  if (subtotal) {
    const total = cartItemsList.reduce((sum, item) => sum + item.price, 0);
    subtotal.textContent = `Subtotal: $${total}`;
  }

  // Gửi đến server
  fetch(`https://${GetParentResourceName()}/buyItem`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      id: product.id,
      name: product.name,
      price: product.price,
    }),
  });
}

function removeFromCart(id) {
  // Tìm index đầu tiên của item cần xoá
  const index = cartItemsList.findIndex((item) => item.id === id);
  if (index !== -1) {
    cartItemsList.splice(index, 1); // Chỉ xoá 1 item tại vị trí đó
  }

  // Render lại cart
  const cartItems = document.querySelector(".shopping-cart-items");
  if (cartItems) {
    cartItems.innerHTML = "";
    cartItemsList.forEach((item) => {
      const itemDiv = document.createElement("div");
      itemDiv.classList.add("cart-item");
      itemDiv.innerHTML = `
        <div class="cart-image-wrapper">
          <img src="${item.image}" alt="${item.label}">
          <span class="remove-btn" data-id="${item.id}">&times;</span>
        </div>
      `;
      cartItems.appendChild(itemDiv);

      // Gắn lại sự kiện xoá
      const removeBtn = itemDiv.querySelector(".remove-btn");
      if (removeBtn) {
        removeBtn.addEventListener("click", (e) => {
          e.stopPropagation();
          removeFromCart(item.id);
        });
      }
    });
  }

  // Cập nhật lại subtotal
  const subtotal = document.querySelector(".subtotal");
  if (subtotal) {
    const total = cartItemsList.reduce((sum, item) => sum + item.price, 0);
    subtotal.textContent = `Subtotal: $${total}`;
  }
}

function closeUI() {
  document.body.classList.remove("active");
  document.body.classList.add("hidden");
  fetch(`https://${GetParentResourceName()}/close`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({}),
  });
}

if (tabs) {
  tabs.forEach((tab) => {
    tab.addEventListener("click", function () {
      tabs.forEach((t) => t.classList.remove("active"));
      this.classList.add("active");
      const category = this.dataset.category.toLowerCase();
      renderProducts(category);
    });
  });
}

window.addEventListener("message", function (event) {
  const data = event.data;

  if (data.action === "showItems") {
    selectedGender = data.gender || "male";
    isLuxuryShop = data.isLuxury || false;
    document.body.classList.remove("hidden");
    document.body.classList.add("active");
    renderProducts("jacket");
  }

  if (data.type === "hideUI") {
    closeUI();
  }
});

const checkoutButton = document.getElementById("checkoutBtn");
if (checkoutButton) {
  checkoutButton.addEventListener("click", () => {
    fetch(`https://${GetParentResourceName()}/checkoutCart`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        cart: cartItemsList,
      }),
    });
  });
}

// Đóng UI khi nhấn phím ESC
document.addEventListener("keydown", function (event) {
  if (event.key === "Escape") {
    closeUI();
  }
});

document.addEventListener("DOMContentLoaded", function () {
  const slider = document.getElementById("rotationSlider");
  if (slider) {
    slider.addEventListener("input", function () {
      fetch(`https://${GetParentResourceName()}/updateRotation`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ heading: parseFloat(slider.value) }),
      });
    });
  }
});
