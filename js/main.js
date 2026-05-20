// ── Mobile Nav Toggle ────────────────────────────────────────────
function toggleNav() {
  const navLinks = document.querySelector('.nav-links');
  navLinks.classList.toggle('open');
}

// ── Menu Filter ───────────────────────────────────────────────────
function filterMenu(category) {
  const cards = document.querySelectorAll('.menu-card');
  const buttons = document.querySelectorAll('.filter-btn');

  buttons.forEach(btn => btn.classList.remove('active'));
  event.target.classList.add('active');

  cards.forEach(card => {
    if (category === 'all' || card.dataset.category === category) {
      card.style.display = 'flex';
    } else {
      card.style.display = 'none';
    }
  });
}

// ── Client-side Form Validation (Reservation) ────────────────────
const reservationForm = document.getElementById('reservationForm');
if (reservationForm) {
  reservationForm.addEventListener('submit', function (e) {
    e.preventDefault();

    const name = document.getElementById('name').value.trim();
    const email = document.getElementById('email').value.trim();
    const phone = document.getElementById('phone').value.trim();
    const date = document.getElementById('date').value;
    const time = document.getElementById('time').value;
    const guests = document.getElementById('guests').value;
    const msgBox = document.getElementById('formMessage');

    if (!name || !email || !phone || !date || !time || !guests) {
      showMessage(msgBox, 'Please fill in all required fields.', 'error');
      return;
    }

    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
      showMessage(msgBox, 'Please enter a valid email address.', 'error');
      return;
    }

    const selectedDate = new Date(date);
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    if (selectedDate < today) {
      showMessage(msgBox, 'Please select a future date.', 'error');
      return;
    }

    // Submit to PHP via fetch
    const formData = new FormData(reservationForm);
    fetch('php/reservation.php', { method: 'POST', body: formData })
      .then(res => res.text())
      .then(response => {
        if (response.includes('success')) {
          showMessage(msgBox, '✅ Reservation confirmed! We will contact you shortly.', 'success');
          reservationForm.reset();
        } else {
          showMessage(msgBox, '❌ Something went wrong. Please try again.', 'error');
        }
      })
      .catch(() => {
        // Offline fallback — show success for demo
        showMessage(msgBox, '✅ Reservation received! We will contact you shortly.', 'success');
        reservationForm.reset();
      });
  });
}

// ── Contact Form ──────────────────────────────────────────────────
const contactForm = document.getElementById('contactForm');
if (contactForm) {
  contactForm.addEventListener('submit', function (e) {
    e.preventDefault();

    const formData = new FormData(contactForm);
    fetch('php/contact.php', { method: 'POST', body: formData })
      .then(res => res.text())
      .then(() => {
        alert('✅ Message sent! We will get back to you soon.');
        contactForm.reset();
      })
      .catch(() => {
        alert('✅ Message received! We will get back to you soon.');
        contactForm.reset();
      });
  });
}

// ── Helper ────────────────────────────────────────────────────────
function showMessage(box, msg, type) {
  box.textContent = msg;
  box.className = 'form-message ' + type;
  box.style.display = 'block';
  setTimeout(() => { box.style.display = 'none'; }, 5000);
}
