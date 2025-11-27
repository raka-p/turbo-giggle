/**
 * 🛒 Shopping Cart Management System
 * Mengelola semua fungsi keranjang belanja
 */

// ============================================
// Get cart from localStorage
// ============================================
function getCart() {
  return JSON.parse(localStorage.getItem('cart') || '[]');
}

// ============================================
// Save cart to localStorage
// ============================================
function saveCart(cart) {
  localStorage.setItem('cart', JSON.stringify(cart));
  updateCount();
}

// ============================================
// Add product to cart
// ============================================
function addToCart(id) {
  let cart = getCart();
  let idx = cart.findIndex(x => x.product_id === id);
  
  if (idx > -1) {
    cart[idx].qty += 1;
  } else {
    cart.push({ product_id: id, qty: 1 });
  }
  
  saveCart(cart);
  
  // Show feedback
  const btn = event.target;
  const originalText = btn.textContent;
  btn.textContent = '✅ Ditambahkan!';
  btn.disabled = true;
  
  setTimeout(() => {
    btn.textContent = originalText;
    btn.disabled = false;
  }, 1500);
}

// ============================================
// Remove product from cart
// ============================================
function removeFromCart(id) {
  let cart = getCart();
  cart = cart.filter(item => item.product_id !== id);
  saveCart(cart);
}

// ============================================
// Update cart count display
// ============================================
function updateCount() {
  const el = document.getElementById('cartCount');
  if (el) {
    const count = getCart().reduce((sum, item) => sum + item.qty, 0);
    el.textContent = count;
    
    // Add animation class
    el.classList.remove('fade-in');
    void el.offsetWidth; // Trigger reflow
    el.classList.add('fade-in');
  }
}

// ============================================
// Calculate total price
// ============================================
function calculateTotal() {
  const cart = getCart();
  return cart.reduce((total, item) => {
    return total + (item.price * item.qty);
  }, 0);
}

// ============================================
// Clear entire cart
// ============================================
function clearCart() {
  if (confirm('Yakin ingin mengosongkan keranjang?')) {
    localStorage.removeItem('cart');
    updateCount();
  }
}

// ============================================
// Get product details
// ============================================
async function getProductDetails(productId) {
  try {
    const products = await fetch('/UTS_Raka_194/backend/products_list.php').then(r => r.json());
    return products.find(p => p.id === productId);
  } catch (error) {
    console.error('Error fetching product details:', error);
    return null;
  }
}

// ============================================
// Initialize on page load
// ============================================
document.addEventListener('DOMContentLoaded', function() {
  updateCount();
});

// Update count when storage changes (from other tabs)
window.addEventListener('storage', function(e) {
  if (e.key === 'cart') {
    updateCount();
  }
});

