/* =====================================================
   VoteSecure — National E-Voting Portal
   Scripts  |  evoting-scripts.js
   ===================================================== */

/* ── COUNTDOWN TIMER ──────────────────────────────── */
function updateCountdown() {
  const targetDate = new Date('2025-04-15T07:00:00+05:30');
  const now  = new Date();
  const diff = targetDate - now;

  if (diff <= 0) return;

  const days    = Math.floor(diff / (1000 * 60 * 60 * 24));
  const hours   = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
  const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
  const seconds = Math.floor((diff % (1000 * 60)) / 1000);

  const pad = n => String(n).padStart(2, '0');

  document.getElementById('d1').textContent = pad(days);
  document.getElementById('h1').textContent = pad(hours);
  document.getElementById('m1').textContent = pad(minutes);
  document.getElementById('s1').textContent = pad(seconds);
}

setInterval(updateCountdown, 1000);
updateCountdown();   // run immediately on load


/* ── FAQ ACCORDION ────────────────────────────────── */
function toggleFaq(el) {
  const item   = el.closest('.faq-item');
  const isOpen = item.classList.contains('open');

  // Close all open items first
  document.querySelectorAll('.faq-item').forEach(i => i.classList.remove('open'));

  // If it wasn't open, open it
  if (!isOpen) item.classList.add('open');
}


/* ── MOBILE HAMBURGER MENU ───────────────────────── */
function toggleMenu() {
  const links = document.querySelector('.nav-links');

  if (links.style.display === 'flex') {
    links.style.display = 'none';
  } else {
    links.style.cssText = [
      'display:flex',
      'flex-direction:column',
      'position:absolute',
      'top:68px',
      'left:0',
      'right:0',
      'background:rgba(10,22,40,0.98)',
      'padding:20px 24px',
      'gap:20px',
      'backdrop-filter:blur(20px)',
      'border-bottom:1px solid rgba(255,255,255,0.07)',
    ].join(';');
  }
}

// Close mobile menu when a nav link is clicked
document.querySelectorAll('.nav-links a').forEach(link => {
  link.addEventListener('click', () => {
    const links = document.querySelector('.nav-links');
    links.style.display = 'none';
  });
});


/* ── SCROLL REVEAL (Intersection Observer) ───────── */
const revealObserverOpts = {
  threshold: 0.1,
  rootMargin: '0px 0px -40px 0px',
};

const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.style.opacity   = '1';
      entry.target.style.transform = 'translateY(0)';
      revealObserver.unobserve(entry.target); // reveal only once
    }
  });
}, revealObserverOpts);

const revealSelectors = [
  '.role-card',
  '.election-card',
  '.security-card',
  '.cand-card',
  '.step-card',
  '.result-card',
  '.qaction-card',
  '.notice-item',
].join(', ');

document.querySelectorAll(revealSelectors).forEach(el => {
  el.style.opacity    = '0';
  el.style.transform  = 'translateY(20px)';
  el.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
  revealObserver.observe(el);
});


/* ── NAVBAR SCROLL OPACITY ───────────────────────── */
window.addEventListener('scroll', () => {
  const nav = document.querySelector('.navbar');
  nav.style.background = window.scrollY > 50
    ? 'rgba(10,22,40,0.99)'
    : 'rgba(10,22,40,0.96)';
});