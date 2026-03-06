function formatPrice(cents) {
  return "$" + (cents / 100).toFixed(2);
}

function getSelectedIds() {
  return Array.from(
    document.querySelectorAll("input[data-order-product-id]:checked")
  ).map(el => parseInt(el.dataset.orderProductId));
}

let selectedOrderProductIds = [];

function renderReturnableProducts(products) {
  const container = document.getElementById("container");

  container.innerHTML = products.map(op => `
    <li>
      <label>
        <input type="checkbox" data-order-product-id="${op.id}" />
        ${op.product.name} ${formatPrice(op.price)}
      </label>
    </li>
  `).join("");

  container.addEventListener("change", () => {
    document.getElementById("next-btn").disabled = getSelectedIds().length === 0;
  });
}

function renderCalculation(data) {
  document.getElementById("title").textContent = "Confirm your return";

  const container = document.getElementById("container");
  const products = data.order_products.map(op =>
    `<li>${op.product.name} ${formatPrice(op.price)}</li>`
  ).join("");

  container.innerHTML = `
    ${products}
    <li>Return shipping fee -${formatPrice(data.return_shipping_fee)}</li>
    <li><b>Total ${formatPrice(data.total_refund)}</b></li>
  `;

  const btn = document.getElementById("next-btn");
  btn.textContent = "Confirm";
  btn.disabled = false;
  btn.onclick = () => submitReturn();
}

function submitReturn() {
  fetch("/api/v1/returns", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ order_product_ids: selectedOrderProductIds })
  })
    .then(response => response.json())
    .then(() => window.location.href = "/returns");
}

function setupNextButton() {
  document.getElementById("next-btn").onclick = () => {
    selectedOrderProductIds = getSelectedIds();

    fetch("/api/v1/returns/calculate", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ order_product_ids: selectedOrderProductIds })
    })
      .then(response => response.json())
      .then(data => renderCalculation(data));
  };
}

function loadReturnableProducts() {
  if (window.location.pathname !== "/returns/new") return;

  fetch("/api/v1/returns/returnable_order_products")
    .then(response => response.json())
    .then(data => renderReturnableProducts(data.returnable_order_products));

  setupNextButton();
}

document.addEventListener("turbo:load", loadReturnableProducts);
loadReturnableProducts();
