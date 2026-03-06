function formatPrice(cents) {
  return "$" + (cents / 100).toFixed(2);
}

function renderReturns(returns) {
  const container = document.getElementById("container");

  container.innerHTML = returns.map(rtrn => {
    const products = rtrn.order_products.map(op =>
      `<li>${op.product.name} ${formatPrice(op.price)}</li>`
    ).join("");

    return `
      <b>Return #${rtrn.id} - Shipping fee: ${formatPrice(rtrn.return_shipping_fee)}</b>
      <ul>${products}</ul>
    `;
  }).join("");
}

function loadReturns() {
  if (window.location.pathname !== "/returns") return;

  fetch("/api/v1/returns")
    .then(response => response.json())
    .then(data => renderReturns(data.returns));
}

document.addEventListener("turbo:load", loadReturns);
loadReturns();
