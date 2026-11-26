// Global App Logic
let currentUser = null;

async function checkAuth() {
  try {
    const res = await fetch('/api/auth/me');
    if (res.ok) { const data = await res.json(); currentUser = data.user; }
    else currentUser = null;
  } catch { currentUser = null; }
  updateNavAuth();
  return currentUser;
}

function updateNavAuth() {
  document.querySelectorAll('.auth-only').forEach(el => el.style.display = currentUser ? '' : 'none');
  document.querySelectorAll('.guest-only').forEach(el => el.style.display = currentUser ? 'none' : '');
  const nameEl = document.getElementById('user-name');
  if (nameEl && currentUser) nameEl.textContent = currentUser.name;
  document.documentElement.classList.add('auth-ready');
}

async function logout() {
  await fetch('/api/auth/logout', { method: 'POST' });
  currentUser = null;
  window.location.href = '/';
}

function showToast(msg, type = 'success') {
  let container = document.querySelector('.toast-container');
  if (!container) { container = document.createElement('div'); container.className = 'toast-container'; document.body.appendChild(container); }
  const toast = document.createElement('div');
  toast.className = 'toast';
  toast.style.borderLeft = `4px solid var(--${type === 'error' ? 'danger' : type === 'warning' ? 'warning' : 'success'})`;
  toast.textContent = msg;
  container.appendChild(toast);
  setTimeout(() => { toast.style.opacity = '0'; setTimeout(() => toast.remove(), 300); }, 3000);
}

function requireLogin() {
  if (!currentUser) { window.location.href = '/login.html'; return false; }
  return true;
}

// Voice Recognition
let recognition = null;
let isRecording = false;

function initVoice(targetInput) {
  const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;
  if (!SpeechRecognition) { showToast(t('voice_not_supported'), 'warning'); return null; }
  recognition = new SpeechRecognition();
  recognition.continuous = false;
  recognition.interimResults = true;
  const langMap = { en: 'en-IN', hi: 'hi-IN', mr: 'mr-IN' };
  recognition.lang = langMap[getLang()] || 'en-IN';
  recognition.onresult = (e) => {
    let transcript = '';
    for (let i = e.resultIndex; i < e.results.length; i++) transcript += e.results[i][0].transcript;
    if (targetInput) targetInput.value = transcript;
  };
  recognition.onend = () => { isRecording = false; updateVoiceBtn(); };
  recognition.onerror = () => { isRecording = false; updateVoiceBtn(); };
  return recognition;
}

function toggleVoice(targetInput) {
  if (isRecording) { recognition && recognition.stop(); isRecording = false; }
  else {
    initVoice(targetInput);
    if (recognition) { recognition.start(); isRecording = true; showToast(t('voice_listening'), 'success'); }
  }
  updateVoiceBtn();
}

function updateVoiceBtn() {
  document.querySelectorAll('.voice-btn').forEach(btn => btn.classList.toggle('recording', isRecording));
}

// ---- Navbar: hamburger menu, active tab, page transitions ----
function setMobileNav(open) {
  const nav = document.querySelector('.nav-links');
  const toggle = document.querySelector('.mobile-toggle');
  if (!nav) return;
  nav.classList.toggle('show', open);
  document.body.classList.toggle('nav-open', open);
  if (toggle) {
    toggle.setAttribute('aria-expanded', String(open));
    toggle.setAttribute('aria-label', open ? 'Close menu' : 'Open menu');
  }
}

function toggleMobileNav() {
  const nav = document.querySelector('.nav-links');
  setMobileNav(!(nav && nav.classList.contains('show')));
}

// Highlights the nav link that matches the current page (crop-detail counts as Crops)
function markActiveNav() {
  const clean = p => p.replace(/index\.html$/, '').replace(/\/+$/, '') || '/';
  let path = clean(location.pathname);
  if (path === '/crop-detail.html') path = '/crops.html';
  document.querySelectorAll('.nav-links a:not(.btn)').forEach(a => {
    const on = clean(new URL(a.getAttribute('href'), location.origin).pathname) === path;
    a.classList.toggle('active', on);
    if (on) a.setAttribute('aria-current', 'page'); else a.removeAttribute('aria-current');
  });
}

function initNavbar() {
  markActiveNav();
  const toggle = document.querySelector('.mobile-toggle');
  if (toggle) toggle.addEventListener('click', toggleMobileNav);
  const nav = document.querySelector('.nav-links');
  if (nav) nav.addEventListener('click', e => { if (e.target.closest('a, .logout-btn')) setMobileNav(false); });
  const backdrop = document.querySelector('.nav-backdrop');
  if (backdrop) backdrop.addEventListener('click', () => setMobileNav(false));
  document.addEventListener('keydown', e => { if (e.key === 'Escape') setMobileNav(false); });
  window.matchMedia('(min-width: 1101px)').addEventListener('change', e => { if (e.matches) setMobileNav(false); });
}

// Fade + slight upward movement when leaving a page (entry animation is pure CSS)
function initPageTransitions() {
  const reduce = window.matchMedia('(prefers-reduced-motion: reduce)');
  window.addEventListener('pageshow', e => { if (e.persisted) document.body.classList.remove('page-leaving'); });
  document.addEventListener('click', e => {
    if (e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
    const a = e.target.closest('a[href]');
    if (!a || a.target || a.hasAttribute('download') || reduce.matches) return;
    const url = new URL(a.href, location.href);
    if (!/^https?:$/.test(url.protocol) || url.origin !== location.origin) return;
    if (url.pathname === location.pathname && url.search === location.search) return; // same page or #anchor
    e.preventDefault();
    document.body.classList.add('page-leaving');
    setTimeout(() => { window.location.href = url.href; }, 220);
  });
}

// Crop emoji map
const cropEmojis = { 
  Wheat: '🌾', Rice: '🍚', Cotton: '☁️', Tomato: '🍅', 
  Sugarcane: '🎋', Soybean: '🫘', Onion: '🧅', Potato: '🥔',
  Maize: '🌽', Corn: '🌽', Mustard: '🟡', Gram: '🫘',
  Chilli: '🌶️', Garlic: '🧄', Ginger: '🫚'
};
function getCropEmoji(name) { return cropEmojis[name] || '🌱'; }

// Time ago
function timeAgo(dateStr) {
  const diff = Date.now() - new Date(dateStr).getTime();
  const mins = Math.floor(diff / 60000);
  if (mins < 1) return 'just now';
  if (mins < 60) return mins + 'm ago';
  const hrs = Math.floor(mins / 60);
  if (hrs < 24) return hrs + 'h ago';
  return Math.floor(hrs / 24) + 'd ago';
}

// Init on page load
document.addEventListener('DOMContentLoaded', () => {
  checkAuth();
  setLanguage(getLang());
  // Language button listeners
  document.querySelectorAll('.lang-btn').forEach(btn => {
    btn.addEventListener('click', () => setLanguage(btn.dataset.lang));
  });
  // Navbar (hamburger, active tab) and page transitions
  initNavbar();
  initPageTransitions();
  // Logout buttons
  document.querySelectorAll('.logout-btn').forEach(btn => btn.addEventListener('click', logout));
});
