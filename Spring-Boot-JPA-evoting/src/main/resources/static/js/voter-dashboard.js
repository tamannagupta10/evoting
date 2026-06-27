/**
 * E-Voting System — Voter Dashboard JS
 * Connects to your Java backend via REST APIs.
 * Replace API_BASE and mock data with real endpoints.
 */

// ═══════════════════════════════════════════════
//  CONFIG — point this to your Spring/servlet URL
// ═══════════════════════════════════════════════
const API_BASE = '/evoting';          // e.g. 'http://localhost:8080/evoting'
const SESSION_KEY = 'loggedVoterId'; // key stored in sessionStorage after login

// ═══════════════════════════════════════════════
//  MOCK DATA  (replace with API calls below)
// ═══════════════════════════════════════════════
const MOCK_USER = {
  voterId:   'VOTE2024001',
  fullName:  'Vikas Kumar',
  email:     'vikas@example.com',
  phone:     '+91 98765 43210',
  state:     'Madhya Pradesh',
  dob:       '01 Jan 1990',
  address:   '123, Main Street, Indore',
  role:      'VOTER',
  isApproved: true,
  hasVoted:   false
};

const MOCK_ELECTIONS = [
  {
    id: 'EL2024001',
    name: 'General Elections 2024',
    description: 'National Parliamentary Election',
    closingDate: 'Dec 15, 2024',
    candidates: 12,
    isActive: true,
    userVoted: false
  }
];

const MOCK_HISTORY = [
  { name: 'State Assembly Elections 2023', date: 'Nov 2023', voted: true },
  { name: 'Municipal Elections 2022',      date: 'Aug 2022', voted: true },
  { name: 'By-Election 2021',              date: 'Mar 2021', voted: false }
];

const MOCK_CANDIDATES = [
  { id: 'C001', name: 'Arjun Sharma',   party: 'Progressive Party',  color: '#EBF4FF', txt: '#1A6EC4' },
  { id: 'C002', name: 'Priya Mehta',    party: 'National Front',     color: '#E6F6EE', txt: '#1A7A48' },
  { id: 'C003', name: 'Ravi Singh',     party: 'Democratic Alliance',color: '#F0EEFF', txt: '#5B3FD9' },
  { id: 'C004', name: 'Sunita Verma',   party: 'People\'s Party',    color: '#FFF7E6', txt: '#B87A00' },
  { id: 'C005', name: 'Mohan Das',      party: 'Reform Coalition',   color: '#FFF0F0', txt: '#C83232' },
  { id: 'C006', name: 'Kavya Nair',     party: 'Federal Union',      color: '#F5EDD3', txt: '#8B6914' }
];

// ═══════════════════════════════════════════════
//  STATE
// ═══════════════════════════════════════════════
let currentUser      = null;
let elections        = [];
let selectedCandidate = null;
let activeElectionId = null;

// ═══════════════════════════════════════════════
//  INIT
// ═══════════════════════════════════════════════
document.addEventListener('DOMContentLoaded', () => {
  init();
});

async function init() {
  try {
    currentUser = await fetchUser();
    elections   = await fetchElections();
    renderAll();
    animateCards();
  } catch (err) {
    console.error('Dashboard init failed:', err);
    showToast('Failed to load dashboard. Please refresh.', 'error');
  }
}

// ═══════════════════════════════════════════════
//  DATA FETCHERS  (swap mock returns with fetch())
// ═══════════════════════════════════════════════

/** Fetch logged-in voter's profile from the backend */
async function fetchUser() {
  // ── REAL API ──
  // const voterId = sessionStorage.getItem(SESSION_KEY);
  // if (!voterId) { window.location.href = 'login.html'; return; }
  // const res = await fetch(`${API_BASE}/voter/profile?voterId=${voterId}`);
  // if (!res.ok) throw new Error('Unauthorized');
  // return res.json();

  return MOCK_USER; // remove when wiring real API
}

/** Fetch all active + upcoming elections */
async function fetchElections() {
  // ── REAL API ──
  // const res = await fetch(`${API_BASE}/elections/active`);
  // if (!res.ok) throw new Error('Elections fetch failed');
  // return res.json();

  return MOCK_ELECTIONS;
}

/** Cast a vote — POST to backend */
async function castVote(electionId, candidateId) {
  // ── REAL API ──
  // const res = await fetch(`${API_BASE}/vote/cast`, {
  //   method: 'POST',
  //   headers: { 'Content-Type': 'application/json' },
  //   body: JSON.stringify({
  //     voterId:     currentUser.voterId,
  //     electionId,
  //     candidateId
  //   })
  // });
  // const data = await res.json();
  // if (!res.ok) throw new Error(data.message || 'Vote failed');
  // return data;

  // Mock: simulate success
  return new Promise(resolve => setTimeout(() => resolve({ success: true }), 800));
}

// ═══════════════════════════════════════════════
//  RENDER
// ═══════════════════════════════════════════════

function renderAll() {
  renderTopbar();
  renderHero();
  renderStatusCards();
  renderProfile();
  renderElections();
  renderHistory();
  bindEvents();
}

function renderTopbar() {
  const initials = getInitials(currentUser.fullName);
  document.getElementById('avatarInitials').textContent = initials;
}

function renderHero() {
  const active = elections.find(e => e.isActive && !e.userVoted);
  if (!active) {
    document.getElementById('heroBanner').style.display = 'none';
    return;
  }
  document.getElementById('heroTitle').textContent = active.name;
  document.getElementById('heroSub').textContent   =
    `Your vote shapes the nation. Cast it with confidence.`;
  document.getElementById('heroMeta').innerHTML = `
    <span class="meta-pill">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/>
      </svg>
      Closes: <strong>${active.closingDate}</strong>
    </span>
    <span class="meta-pill">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/>
        <circle cx="9" cy="7" r="4"/>
        <path d="M23 21v-2a4 4 0 00-3-3.87M16 3.13a4 4 0 010 7.75"/>
      </svg>
      ${active.candidates} Candidates
    </span>`;

  if (currentUser.hasVoted || !currentUser.isApproved) {
    const btn = document.getElementById('castVoteBtn');
    btn.disabled = true;
    btn.textContent = currentUser.hasVoted ? 'Already Voted' : 'Pending Approval';
  }
}

function renderStatusCards() {
  document.getElementById('displayVoterId').textContent = currentUser.voterId;
  document.getElementById('electionsCount').textContent = MOCK_HISTORY.filter(h => h.voted).length;

  const statusBadge = document.getElementById('statusBadge');
  const votedBadge  = document.getElementById('votedBadge');

  if (currentUser.isApproved) {
    statusBadge.textContent = 'Active';
    statusBadge.className   = 'stat-card__badge badge badge--green';
  } else {
    statusBadge.textContent = 'Pending';
    statusBadge.className   = 'stat-card__badge badge badge--amber';
    document.getElementById('voterStatus').textContent = 'Pending Approval';
  }

  if (currentUser.hasVoted) {
    votedBadge.textContent = 'Voted';
    votedBadge.className   = 'stat-card__badge badge badge--green';
    document.getElementById('currentElection').textContent = 'Vote Cast';
  }
}

function renderProfile() {
  const initials = getInitials(currentUser.fullName);
  document.getElementById('profileAvatar').textContent  = initials;
  document.getElementById('profileName').textContent    = currentUser.fullName;
  document.getElementById('profileEmail').textContent   = currentUser.email;
  document.getElementById('profilePhone').textContent   = currentUser.phone    || '—';
  document.getElementById('profileState').textContent   = currentUser.state    || '—';
  document.getElementById('profileDob').textContent     = currentUser.dob      || '—';
  document.getElementById('profileAddress').textContent = currentUser.address  || '—';

  const av = document.getElementById('avatarInitials');
  if (av) av.textContent = initials;
}

function renderElections() {
  const list = document.getElementById('electionsList');
  document.getElementById('activeCount').textContent =
    elections.filter(e => e.isActive).length + ' Active';

  if (!elections.length) {
    list.innerHTML = '<p style="font-size:13px;color:var(--text-3);text-align:center;padding:1.5rem 0;">No active elections at this time.</p>';
    return;
  }

  list.innerHTML = elections.map(el => `
    <div class="election-item" data-id="${el.id}">
      <div class="election-icon">
        <svg width="20" height="20" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
          <path d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/>
        </svg>
      </div>
      <div class="election-body">
        <p class="election-name">${el.name}</p>
        <p class="election-meta">${el.description} &middot; Closes ${el.closingDate}</p>
      </div>
      ${el.userVoted || currentUser.hasVoted
        ? `<button class="election-action voted" disabled>Voted</button>`
        : `<button class="election-action" onclick="openVoteModal('${el.id}','${escHtml(el.name)}')">Vote Now</button>`
      }
    </div>
  `).join('');
}

function renderHistory() {
  const list = document.getElementById('historyList');
  if (!MOCK_HISTORY.length) {
    list.innerHTML = '<p style="font-size:13px;color:var(--text-3);padding:.5rem 0;">No voting history found.</p>';
    return;
  }
  list.innerHTML = MOCK_HISTORY.map(h => `
    <div class="history-item">
      <div class="history-dot history-dot--${h.voted ? 'green' : 'gray'}"></div>
      <div class="history-body">
        <p class="history-name">${h.name}</p>
        <p class="history-date">${h.date}</p>
      </div>
      <span class="history-status history-status--${h.voted ? 'voted' : 'skipped'}">
        ${h.voted ? '✓ Voted' : '— Skipped'}
      </span>
    </div>
  `).join('');
}

function renderCandidates() {
  const grid = document.getElementById('candidatesGrid');
  grid.innerHTML = MOCK_CANDIDATES.map(c => `
    <div class="candidate-card" data-cid="${c.id}" onclick="selectCandidate('${c.id}')">
      <div class="candidate-avatar" style="background:${c.color};color:${c.txt}">
        ${getInitials(c.name)}
      </div>
      <p class="candidate-name">${c.name}</p>
      <p class="candidate-party">${c.party}</p>
    </div>
  `).join('');
}

// ═══════════════════════════════════════════════
//  VOTE MODAL
// ═══════════════════════════════════════════════

function openVoteModal(electionId, electionName) {
  if (!currentUser.isApproved) {
    showToast('Your account is pending admin approval.', 'warn');
    return;
  }
  if (currentUser.hasVoted) {
    showToast('You have already cast your vote.', 'warn');
    return;
  }
  activeElectionId = electionId;
  selectedCandidate = null;
  document.getElementById('modalElectionName').textContent = electionName;
  document.getElementById('confirmVoteBtn').disabled = true;
  renderCandidates();
  document.getElementById('voteModal').classList.add('open');
  document.body.style.overflow = 'hidden';
}

function closeVoteModal() {
  document.getElementById('voteModal').classList.remove('open');
  document.body.style.overflow = '';
  selectedCandidate = null;
  activeElectionId  = null;
}

function selectCandidate(candidateId) {
  selectedCandidate = candidateId;
  document.querySelectorAll('.candidate-card').forEach(card => {
    card.classList.toggle('selected', card.dataset.cid === candidateId);
  });
  document.getElementById('confirmVoteBtn').disabled = false;
}

async function handleConfirmVote() {
  if (!selectedCandidate || !activeElectionId) return;

  const btn = document.getElementById('confirmVoteBtn');
  btn.disabled   = true;
  btn.textContent = 'Submitting…';

  try {
    await castVote(activeElectionId, selectedCandidate);

    // Update local state
    currentUser.hasVoted = true;
    const el = elections.find(e => e.id === activeElectionId);
    if (el) el.userVoted = true;

    closeVoteModal();
    showToast('✓ Your vote has been cast successfully!');
    renderElections();
    renderStatusCards();
    renderHero();

  } catch (err) {
    showToast(err.message || 'Vote submission failed. Try again.', 'error');
  } finally {
    btn.disabled    = false;
    btn.textContent = 'Confirm Vote';
  }
}

// ═══════════════════════════════════════════════
//  EVENTS
// ═══════════════════════════════════════════════

function bindEvents() {
  // Hero vote button
  document.getElementById('castVoteBtn').addEventListener('click', () => {
    const active = elections.find(e => e.isActive && !e.userVoted);
    if (active) openVoteModal(active.id, active.name);
  });

  // Modal close
  document.getElementById('modalClose').addEventListener('click', closeVoteModal);
  document.getElementById('modalCancelBtn').addEventListener('click', closeVoteModal);
  document.getElementById('voteModal').addEventListener('click', e => {
    if (e.target === document.getElementById('voteModal')) closeVoteModal();
  });

  // Confirm vote
  document.getElementById('confirmVoteBtn').addEventListener('click', handleConfirmVote);

  // Edit profile
  document.getElementById('editProfileBtn').addEventListener('click', () => {
    showToast('Profile editing coming soon.');
    // window.location.href = 'edit-profile.html';
  });

  // Logout
  document.getElementById('logoutBtn').addEventListener('click', () => {
    sessionStorage.removeItem(SESSION_KEY);
    showToast('Logged out. Redirecting…');
    setTimeout(() => {
      // window.location.href = 'login.html';
      showToast('Redirect to login.html here.');
    }, 1200);
  });

  // Notifications button
  document.getElementById('notifBtn').addEventListener('click', () => {
    showToast('No new notifications.');
    document.getElementById('notifDot').style.display = 'none';
  });

  // Keyboard: close modal on Escape
  document.addEventListener('keydown', e => {
    if (e.key === 'Escape') closeVoteModal();
  });
}

// ═══════════════════════════════════════════════
//  UTILITIES
// ═══════════════════════════════════════════════

/** Animate stat cards on scroll using IntersectionObserver */
function animateCards() {
  const cards = document.querySelectorAll('.stat-card');
  const observer = new IntersectionObserver(entries => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        const delay = parseInt(entry.target.dataset.delay || 0);
        setTimeout(() => entry.target.classList.add('visible'), delay);
        observer.unobserve(entry.target);
      }
    });
  }, { threshold: 0.1 });
  cards.forEach(card => observer.observe(card));
}

/** Show a toast notification */
let toastTimer;
function showToast(msg, type = 'success') {
  const toast = document.getElementById('toast');
  toast.textContent = msg;
  toast.style.borderLeftColor =
    type === 'error' ? '#E24B4A' :
    type === 'warn'  ? '#EF9F27' : 'var(--gold)';
  toast.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toast.classList.remove('show'), 3200);
}

/** Extract initials from a full name */
function getInitials(name) {
  if (!name) return '?';
  return name.trim().split(/\s+/).slice(0, 2).map(w => w[0].toUpperCase()).join('');
}

/** Escape HTML for safe injection */
function escHtml(str) {
  return str.replace(/[&<>"']/g, c => ({ '&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;' }[c]));
}

// Expose for inline onclick handlers
window.openVoteModal   = openVoteModal;
window.selectCandidate = selectCandidate;
