document.addEventListener('DOMContentLoaded', function() {
    const hearts = document.querySelectorAll('.heart-icon');

    hearts.forEach(heart => {
        heart.addEventListener('click', async function(e) {
            e.preventDefault();
            const productId = this.getAttribute('data-id');

            try {
               const response = await fetch(`/toggle_favorite/${productId}`, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' }
                });

                if (response.status === 401) {
                    window.location.href = '/account';
                    return;
                }

                const data = await response.json();

                if (data.status === 'added') {
                    this.classList.add('active');
                } else if (data.status === 'removed') {
                    this.classList.remove('active');
                    if (window.location.pathname === '/favorites') {
                        window.location.reload();
                    }
                }
            } catch (error) {
                console.error('Ошибка:', error);
            }
        });
    });
});