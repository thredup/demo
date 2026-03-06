function formatPrice(cents) {
  return "$" + (cents / 100).toFixed(2);
}

function formatState(state) {
  return state.charAt(0).toUpperCase() + state.slice(1);
}

function renderOrders(orders) {
  const container = document.getElementById("container");

  container.innerHTML = orders.map(order => {
    const products = order.order_products.map(op =>
      `<li>${op.product.name} ${formatPrice(op.price)}</li>`
    ).join("");

    return `
      <b>Order #${order.id} - ${formatState(order.state)}</b>
      <ul>${products}</ul>
    `;
  }).join("");
}

function loadOrders() {
  if (window.location.pathname !== "/orders") return;

  fetch("/api/v1/orders")
    .then(response => response.json())
    .then(data => renderOrders(data.orders));
}

document.addEventListener("turbo:load", loadOrders);
loadOrders();
