function loadProducts() {
  const products = [
    { id: "1", name: "Laptop", description: "14 inch Laptop", price: 800 },
    { id: "2", name: "Phone", description: "Smartphone 5G", price: 500 },
    { id: "3", name: "Headphones", description: "Noise Cancelling", price: 200 }
  ];

  let html = "";
  products.forEach(p => {
    html += `
      <div class="product">
        <h2>${p.name}</h2>
        <p>${p.description}</p>
        <p><strong>$${p.price}</strong></p>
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

// Run on page load
loadProducts();