
document.addEventListener('DOMContentLoaded', () => {

    const filter = document.getElementById('medicineFilter');
    const table = document.getElementById('medicineTable');

    if (filter && table) {
        filter.addEventListener('input', () => {
            const q = filter.value.toLocaleLowerCase('vi');

            table.querySelectorAll('tbody tr').forEach(r => {
                r.hidden = !r.innerText.toLocaleLowerCase('vi').includes(q);
            });
        });
    }

    const medicine = document.getElementById('posMedicine');
    const qty = document.getElementById('posQty');
    const total = document.getElementById('posTotal');

    function updateTotal() {
        if (!medicine || !qty || !total) return;

		const opt = medicine.options[medicine.selectedIndex];
		const price = Number(opt ? opt.dataset.price : 0);
		const stock = Number(opt ? opt.dataset.stock : 0);

        qty.max = stock;

        const count = Math.max(0, Number(qty.value || 0));

        total.textContent = new Intl.NumberFormat('vi-VN', {
            style: 'currency',
            currency: 'VND',
            maximumFractionDigits: 0
        }).format(price * count);
    }

    if (medicine && qty) {
        medicine.addEventListener('change', updateTotal);
        qty.addEventListener('input', updateTotal);
        updateTotal();
    }

    const global = document.getElementById('globalSearch');

    if (global) {
        global.addEventListener('keydown', e => {
            if (e.key === 'Enter') {
                const q = global.value.trim();

                if (q) {
                    location.href = global.dataset.target ||
                        '../admin/medicines?keyword=' + encodeURIComponent(q);
                }
            }
        });
    }

});
