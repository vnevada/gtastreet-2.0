function selectCharacter() {
  fetch("https://vSelectCharacter/selectCharacter", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
  });
}

function nextCharacter() {
  fetch("https://vSelectCharacter/nextCharacter", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
  });
}

function prevCharacter() {
  fetch("https://vSelectCharacter/prevCharacter", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
  });
}

window.addEventListener("message", (event) => {
  const data = event.data;
  console.log("📩 Nhận dữ liệu từ NUI:", JSON.stringify(data, null, 2));

  if (data.action === "openUI") {
    document.getElementById("charUI").style.display = "flex";

    // ✅ Hiện phần UI trên cùng
    document.querySelector(".top-ui").style.display = "flex";
    document.getElementById("char-slot-count").style.display = "block";
  }

  if (data.action === "updateInfo") {
    document.getElementById("char-name").innerText =
      data.name || "Tên không xác định";
    document.getElementById("char-dob").innerText =
      "Ngày sinh: " + (data.dob || "01-01-2000");
    document.getElementById("char-gender").innerText =
      "Giới tính: " + (data.gender || "Nam");

    // Nếu bạn dùng thêm job:
    const jobElement = document.getElementById("char-job");
    if (jobElement) jobElement.innerText = data.job || "";

    // Nếu muốn slot luôn là 1/3
    if ("currentIndex" in data && "total" in data) {
      const slot = document.getElementById("char-slot-count");
      slot.innerText = `${data.currentIndex}/${data.total}`;
    }
  }

  if (data.action === "closeUI") {
    document.getElementById("charUI").style.display = "none";

    // ❌ Ẩn phần top UI khi đóng
    document.querySelector(".top-ui").style.display = "none";
    document.getElementById("char-slot-count").style.display = "none";
  }
});
