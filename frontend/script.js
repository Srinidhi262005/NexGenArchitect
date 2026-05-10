const API_URL = 'http://localhost:5000/api';

document.addEventListener('DOMContentLoaded', () => {
    // Initial data fetch
    checkBackendStatus();
    fetchProducts();

    // Form submission
    const productForm = document.getElementById('product-form');
    productForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        
        const submitBtn = document.getElementById('submit-btn');
        const btnText = submitBtn.querySelector('span');
        const loader = submitBtn.querySelector('.loader-small');

        // UI Feedback: Loading state
        submitBtn.disabled = true;
        btnText.style.opacity = '0.5';
        loader.classList.remove('hidden');

        const productData = {
            name: document.getElementById('name').value,
            price: document.getElementById('price').value,
            description: document.getElementById('description').value
        };

        try {
            const response = await fetch(`${API_URL}/products`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(productData)
            });

            const result = await response.json();

            if (response.ok) {
                showToast('Product added successfully!', 'success');
                productForm.reset();
                fetchProducts();
            } else {
                showToast(result.error || 'Failed to add product', 'error');
            }
        } catch (error) {
            console.error('Submission error:', error);
            showToast('Connection error. Is the backend running?', 'error');
        } finally {
            // Restore button state
            submitBtn.disabled = false;
            btnText.style.opacity = '1';
            loader.classList.add('hidden');
        }
    });
});

/**
 * Fetches the list of products from the backend and updates the UI table
 */
async function fetchProducts() {
    const productList = document.getElementById('product-list');
    
    try {
        const response = await fetch(`${API_URL}/products`);
        if (!response.ok) throw new Error('Failed to fetch');
        
        const products = await response.json();
        
        if (products.length === 0) {
            productList.innerHTML = `<tr><td colspan="4" class="empty-state">No products found. Add your first one!</td></tr>`;
            return;
        }

        productList.innerHTML = products.map(product => `
            <tr class="product-row">
                <td style="font-weight: 500;">${product.name}</td>
                <td style="color: #10b981;">$${parseFloat(product.price).toFixed(2)}</td>
                <td style="color: #94a3b8; font-size: 0.85rem;">${product.description || '-'}</td>
                <td style="font-family: monospace; font-size: 0.8rem; opacity: 0.5;">#${product.id}</td>
            </tr>
        `).join('');

    } catch (error) {
        console.error('Fetch error:', error);
        productList.innerHTML = `<tr><td colspan="4" class="empty-state" style="color: #ef4444;">Error loading products.</td></tr>`;
    }
}

/**
 * Checks if the Flask backend is online
 */
async function checkBackendStatus() {
    const badge = document.getElementById('status-badge');
    const statusText = badge.querySelector('.status-text');

    try {
        const response = await fetch(`${API_URL}/health`);
        const data = await response.json();
        
        if (data.status === 'healthy') {
            badge.classList.add('online');
            statusText.textContent = `Online (${data.database})`;
        }
    } catch (err) {
        badge.classList.add('offline');
        statusText.textContent = 'Offline';
        showToast('Backend is currently unreachable', 'error');
    }
}

/**
 * Displays a toast notification
 */
function showToast(message, type = 'success') {
    const container = document.getElementById('toast-container');
    const toast = document.createElement('div');
    toast.className = `toast ${type}`;
    
    const icon = type === 'success' 
        ? '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 6 9 17 4 12"></polyline></svg>'
        : '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>';

    toast.innerHTML = `${icon} <span>${message}</span>`;
    container.appendChild(toast);

    // Auto-remove after 4 seconds
    setTimeout(() => {
        toast.style.opacity = '0';
        toast.style.transform = 'translateX(20px)';
        setTimeout(() => toast.remove(), 300);
    }, 4000);
}
