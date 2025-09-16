const apiUrl = "https://YOUR_API_GATEWAY_URL/products";

async function loadProducts() {
  const res = await fetch(apiUrl);
  const products = await res.json();

  let html = "";
  products.forEach(p => {
    html += `
      <div class="product">
        <h2>${p.name}</h2>
        <p>${p.description}</p>
        <p>Price: $${p.price}</p>
        <button onclick="addToCart('${p.id}')">Add to Cart</button>
      </div>
    `;
  });
  document.getElementById("products").innerHTML = html;
}

function addToCart(id) {
  let cart = JSON.parse(localStorage.getItem("cart")) || [];
  cart.push(id);
  localStorage.setItem("cart", JSON.stringify(cart));
  alert("Added to cart!");
}

loadProducts();
