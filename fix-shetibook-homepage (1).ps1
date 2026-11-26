# Run this script from the ShetiBook project folder.
$ErrorActionPreference = 'Stop'

$publicDir = Join-Path (Get-Location) 'public'
New-Item -ItemType Directory -Force -Path $publicDir | Out-Null

$html = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width,initial-scale=1.0">
  <title>ShetiBook - Smart farming in your language</title>
  <meta name="description" content="Diagnose crop diseases, explore government schemes and connect with farmers and vendors, in English, Hindi and Marathi.">
  <link rel="stylesheet" href="/css/styles.css">
  <style>
    /* Homepage-only styles. Uses tokens from styles.css (--forest, --leaf, --sage, --cream, --border ...) */
    [hidden]{display:none!important}
    body.home{padding-bottom:0;background:var(--cream)}
    html{scroll-padding-top:84px}
    .hp-wrap{width:100%;max-width:1200px;margin:0 auto;padding:0 var(--gutter)}

    /* Header */
    .hp-header{position:sticky;top:0;z-index:1000;background:rgba(247,248,242,.96);backdrop-filter:blur(10px);border-bottom:1px solid var(--border)}
    .hp-bar{max-width:1280px;margin:0 auto;height:72px;padding:0 var(--gutter);display:flex;align-items:center;gap:1.25rem}
    .hp-logo{display:flex;align-items:center;gap:10px;font-family:'Outfit',sans-serif;font-weight:700;font-size:1.45rem;color:var(--forest)}
    .hp-logo:hover{color:var(--forest)}
    .hp-nav{display:flex;gap:2px;margin-left:auto}
    .hp-nav a,.hp-panel-links a{padding:9px 13px;border-radius:10px;font-size:.92rem;font-weight:500;color:var(--ink-muted)}
    .hp-nav a:hover,.hp-nav a.active{background:var(--sage);color:var(--forest)}
    .hp-actions{display:flex;align-items:center;gap:.75rem}
    .hp-auth{display:flex;gap:.5rem}
    .hp-auth .btn{min-height:42px;padding:9px 18px;font-size:.92rem}
    .lang-switcher{display:flex;gap:2px;padding:3px;border:1px solid var(--border-strong);border-radius:999px;background:#fff}
    .lang-btn,.hp-lang{border:0;background:transparent;padding:5px 11px;min-height:32px;border-radius:999px;font-size:.82rem;font-weight:600;color:var(--ink-muted);cursor:pointer}
    .lang-btn:hover,.hp-lang:hover{color:var(--forest)}
    .lang-btn.active,.hp-lang.active{background:var(--forest);color:#fff}
    .hp-menu-btn{display:none;width:44px;height:44px;border:1px solid var(--border-strong);background:#fff;border-radius:12px;color:var(--forest);cursor:pointer;align-items:center;justify-content:center}
    .hp-menu-btn .x{display:none}
    .hp-menu-btn[aria-expanded="true"] .x{display:block}
    .hp-menu-btn[aria-expanded="true"] .bars{display:none}
    .hp-panel{position:absolute;top:100%;left:0;right:0;background:#fff;border-bottom:1px solid var(--border);box-shadow:var(--shadow-md);padding:1rem var(--gutter) 1.5rem;max-height:calc(100vh - 72px);overflow:auto}
    .hp-panel .hp-auth{display:grid;grid-template-columns:1fr 1fr;margin-bottom:.75rem}
    .hp-panel .hp-auth .btn{min-height:48px}
    .hp-panel-links{display:flex;flex-direction:column}
    .hp-panel-links a{padding:14px 12px;font-size:1rem;border-bottom:1px solid var(--border);border-radius:0}
    .hp-panel-links a:hover{color:var(--forest)}
    .hp-panel .lang-switcher{margin-top:1rem;width:max-content}
    @media (min-width:1025px){.hp-panel{display:none!important}}
    @media (max-width:1024px){
      .hp-nav,.hp-actions .hp-auth,.hp-actions .lang-switcher{display:none}
      .hp-actions{margin-left:auto}
      .hp-menu-btn{display:inline-flex}
    }

    /* Hero */
    .hp-hero{padding:clamp(2rem,5vw,4.5rem) 0 clamp(3.5rem,7vw,6rem);overflow-x:clip}
    .hp-hero-grid{display:grid;grid-template-columns:1.05fr .95fr;gap:clamp(2rem,5vw,4.5rem);align-items:center}
    .hp-tag{display:inline-block;padding:6px 14px;background:var(--sage);color:var(--forest);border-radius:999px;font-size:.88rem;font-weight:600}
    .hp-hero h1{font-size:clamp(2.2rem,5vw,3.9rem);line-height:1.08;letter-spacing:-.025em;margin:1.1rem 0}
    .hp-hero p.lead{font-size:clamp(1rem,1.6vw,1.15rem);color:var(--ink-muted);max-width:34rem;margin-bottom:1.75rem}
    .hp-btns{display:flex;flex-wrap:wrap;gap:.75rem}
    .hp-btns .btn{min-height:52px;padding:13px 28px}
    .hp-checks{display:flex;flex-wrap:wrap;gap:.5rem 1.5rem;margin-top:1.75rem;color:var(--ink-muted);font-size:.9rem;font-weight:500}
    .hp-checks span{display:flex;align-items:center;gap:8px}
    .hp-checks span::before{content:'';width:8px;height:8px;border-radius:50%;background:var(--gold)}
    .hp-media{position:relative}
    .hp-media::before{content:'';position:absolute;inset:7% -4% -5% 9%;background:var(--sage);border-radius:32px}
    .hp-photo{position:relative;aspect-ratio:4/5;border-radius:28px;overflow:hidden;background:linear-gradient(160deg,#2f6b4a,var(--forest));box-shadow:var(--shadow)}
    .hp-photo img{width:100%;height:100%;object-fit:cover;display:block}
    .hp-note{position:absolute;left:-7%;bottom:9%;z-index:2;display:flex;gap:12px;align-items:center;max-width:270px;padding:14px 16px;background:#fff;border:1px solid var(--border);border-radius:16px;box-shadow:var(--shadow-md)}
    .hp-note .ico{flex:none;margin:0}
    .hp-note strong{display:block;font-size:.92rem;color:var(--forest);line-height:1.3}
    .hp-note small{color:var(--ink-muted);font-size:.8rem;line-height:1.35;display:block;margin-top:2px}

    /* Sections */
    .hp-section{padding:clamp(3.5rem,8vw,6rem) 0}
    .hp-head{max-width:620px;margin-bottom:clamp(2rem,4vw,3rem)}
    .hp-head h2{font-size:clamp(1.7rem,3.6vw,2.6rem);letter-spacing:-.02em;margin-bottom:.75rem}
    .hp-head p{color:var(--ink-muted);font-size:1.05rem}
    .ico{width:48px;height:48px;border-radius:14px;background:var(--sage);color:var(--forest);display:flex;align-items:center;justify-content:center;margin-bottom:1.25rem}
    .ico svg{width:24px;height:24px;fill:none;stroke:currentColor;stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round}

    /* Features */
    .hp-features{display:grid;grid-template-columns:repeat(6,1fr);gap:1.25rem}
    .hp-feature{grid-column:span 2;display:flex;flex-direction:column;padding:clamp(1.5rem,3vw,2rem);background:#fff;border:1px solid var(--border);border-radius:var(--radius-lg);color:var(--ink);transition:border-color .2s,box-shadow .2s}
    .hp-feature:hover{border-color:var(--leaf);box-shadow:var(--shadow-md);color:var(--ink)}
    .hp-feature.wide{grid-column:span 3}
    .hp-feature h3{margin-bottom:.5rem}
    .hp-feature p{color:var(--ink-muted);font-size:.97rem;flex:1}
    .hp-feature .go{margin-top:1.25rem;font-weight:600;color:var(--leaf);font-size:.95rem}
    .hp-feature.dark{background:var(--forest);border-color:var(--forest);color:#fff}
    .hp-feature.dark h3{color:#fff}
    .hp-feature.dark p{color:rgba(255,255,255,.8)}
    .hp-feature.dark .ico{background:rgba(255,255,255,.12);color:#fff}
    .hp-feature.dark .go{color:var(--gold)}
    .hp-feature.dark:hover{color:#fff;border-color:var(--gold)}

    /* How it works */
    .hp-how{background:#fff;border-block:1px solid var(--border)}
    .hp-steps{list-style:none;display:grid;grid-template-columns:repeat(4,1fr);gap:1.5rem;counter-reset:s}
    .hp-steps li{position:relative;padding-top:4rem;counter-increment:s}
    .hp-steps li::before{content:counter(s);position:absolute;top:0;left:0;width:44px;height:44px;border-radius:50%;background:var(--forest);color:#fff;font-family:'Outfit',sans-serif;font-weight:700;display:flex;align-items:center;justify-content:center;z-index:1}
    .hp-steps li::after{content:'';position:absolute;top:21px;left:52px;right:-1.5rem;border-top:2px dashed var(--border-strong)}
    .hp-steps li:last-child::after{display:none}
    .hp-steps h3{margin-bottom:.4rem}
    .hp-steps p{color:var(--ink-muted);font-size:.97rem}

    /* CTA */
    .hp-cta{position:relative;overflow:hidden;border-radius:28px;background:var(--forest);color:#fff;padding:clamp(2.5rem,7vw,5rem) clamp(1.5rem,5vw,4rem)}
    .hp-cta img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;opacity:.32}
    .hp-cta-in{position:relative;max-width:560px}
    .hp-cta h2{color:#fff;font-size:clamp(1.8rem,4vw,2.8rem);letter-spacing:-.02em;margin-bottom:.75rem}
    .hp-cta p{color:rgba(255,255,255,.85);margin-bottom:1.75rem;font-size:1.05rem}
    .hp-cta .btn-accent:hover{color:var(--forest)}
    .hp-cta .btn-ghost{border-color:rgba(255,255,255,.6);color:#fff;background:transparent}
    .hp-cta .btn-ghost:hover{background:rgba(255,255,255,.14);color:#fff}

    /* Footer */
    .hp-footer{background:#0F3123;color:rgba(255,255,255,.78);padding:clamp(3rem,6vw,4.5rem) 0 2rem}
    .hp-foot-grid{display:grid;grid-template-columns:1.6fr 1fr 1fr;gap:2.5rem}
    .hp-footer .hp-logo{color:#fff;margin-bottom:1rem}
    .hp-footer p{max-width:320px;font-size:.95rem}
    .hp-footer h4{color:#fff;font-size:1rem;margin-bottom:.9rem}
    .hp-footer ul{list-style:none;display:grid;gap:.55rem}
    .hp-footer a{color:rgba(255,255,255,.78);font-size:.95rem}
    .hp-footer a:hover{color:#fff;text-decoration:underline}
    .hp-footer .lang-switcher{background:transparent;border-color:rgba(255,255,255,.3);width:max-content;margin-top:1.25rem}
    .hp-footer .hp-lang{color:rgba(255,255,255,.8)}
    .hp-footer .hp-lang.active{background:#fff;color:var(--forest)}
    .hp-copy{margin-top:2.5rem;padding-top:1.5rem;border-top:1px solid rgba(255,255,255,.14);font-size:.85rem}

    /* Tablet */
    @media (max-width:1024px){
      .hp-features{grid-template-columns:repeat(2,1fr)}
      .hp-feature,.hp-feature.wide{grid-column:span 1}
      .hp-feature.dark{grid-column:span 2}
      .hp-steps{grid-template-columns:repeat(2,1fr);gap:2rem 1.5rem}
      .hp-steps li:nth-child(2)::after{display:none}
    }
    /* Mobile: stacked hero, vertical steps, single column */
    @media (max-width:820px){
      .hp-hero-grid{grid-template-columns:1fr}
      .hp-media{order:-1}
      .hp-media::before{inset:5% 0 -3% 5%}
      .hp-photo{aspect-ratio:4/3}
      .hp-note{left:12px;bottom:12px;max-width:240px}
      .hp-foot-grid{grid-template-columns:1fr 1fr}
      .hp-foot-grid>div:first-child{grid-column:1/-1}
    }
    @media (max-width:600px){
      .hp-bar{height:64px}
      .hp-panel{max-height:calc(100vh - 64px)}
      .hp-btns .btn{flex:1 1 100%}
      .hp-features{grid-template-columns:1fr}
      .hp-feature.dark{grid-column:auto}
      .hp-steps{grid-template-columns:1fr;gap:0}
      .hp-steps li{padding:0 0 1.75rem 4rem;min-height:44px}
      .hp-steps li::after{display:block!important;top:46px;bottom:0;left:21px;right:auto;border-top:0;border-left:2px dashed var(--border-strong)}
      .hp-steps li:last-child::after{display:none!important}
      .hp-cta .btn{flex:1 1 100%}
      .hp-footer{padding-bottom:6rem} /* keeps the floating chatbot clear of footer content */
    }
  </style>
</head>
<body class="home">

  <header class="hp-header">
    <div class="hp-bar">
      <a href="/" class="hp-logo" aria-label="ShetiBook home">
        <svg viewBox="0 0 32 32" width="30" height="30" aria-hidden="true"><path d="M16 28V15" stroke="#174C35" stroke-width="2.4" stroke-linecap="round"/><path d="M16 17c0-5 3.5-8 9-8 0 5-3.5 8-9 8z" fill="#278052"/><path d="M16 20c0-4-3-6.5-8-6.5 0 4.5 3 6.5 8 6.5z" fill="#174C35"/></svg>
        <span>ShetiBook</span>
      </a>
      <nav class="hp-nav" aria-label="Main">
        <a href="/" class="active" data-i18n="nav_home">Home</a>
        <a href="/diagnose.html" data-i18n="nav_diagnose">Diagnose</a>
        <a href="/crops.html" data-i18n="nav_crops">Crops</a>
        <a href="/community.html" data-i18n="nav_community">Community</a>
        <a href="/schemes.html" data-i18n="nav_schemes">Schemes</a>
        <a href="/vendors.html" data-i18n="nav_vendors">Vendors</a>
      </nav>
      <div class="hp-actions">
        <div class="hp-auth" data-guest>
          <a href="/login.html" class="btn btn-outline">Login</a>
          <a href="/register.html" class="btn btn-primary">Register</a>
        </div>
        <div class="hp-auth" data-user hidden>
          <a href="/dashboard.html" class="btn btn-outline" data-i18n="nav_dashboard">Dashboard</a>
          <button type="button" class="logout-btn btn" data-i18n="nav_logout">Logout</button>
        </div>
        <div class="lang-switcher">
          <button class="lang-btn" data-lang="en">EN</button>
          <button class="lang-btn" data-lang="hi">हि</button>
          <button class="lang-btn" data-lang="mr">मर</button>
        </div>
        <button type="button" class="hp-menu-btn" id="menu-btn" aria-label="Open menu" aria-expanded="false" aria-controls="menu-panel">
          <svg class="bars" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M4 7h16M4 12h16M4 17h16"/></svg>
          <svg class="x" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M6 6l12 12M18 6L6 18"/></svg>
        </button>
      </div>
    </div>

    <div class="hp-panel" id="menu-panel" hidden>
      <div class="hp-auth" data-guest>
        <a href="/login.html" class="btn btn-outline">Login</a>
        <a href="/register.html" class="btn btn-primary">Register</a>
      </div>
      <div class="hp-auth" data-user hidden>
        <a href="/dashboard.html" class="btn btn-outline" data-i18n="nav_dashboard">Dashboard</a>
        <button type="button" class="btn" id="menu-logout" data-i18n="nav_logout">Logout</button>
      </div>
      <nav class="hp-panel-links" aria-label="Mobile">
        <a href="/" data-i18n="nav_home">Home</a>
        <a href="/diagnose.html" data-i18n="nav_diagnose">Diagnose</a>
        <a href="/crops.html" data-i18n="nav_crops">Crops</a>
        <a href="/community.html" data-i18n="nav_community">Community</a>
        <a href="/schemes.html" data-i18n="nav_schemes">Schemes</a>
        <a href="/vendors.html" data-i18n="nav_vendors">Vendors</a>
      </nav>
      <div class="lang-switcher">
        <button class="hp-lang" data-lang="en">EN</button>
        <button class="hp-lang" data-lang="hi">हि</button>
        <button class="hp-lang" data-lang="mr">मर</button>
      </div>
    </div>
  </header>

  <main>
    <section class="hp-hero">
      <div class="hp-wrap hp-hero-grid">
        <div>
          <span class="hp-tag">Made for farmers across India</span>
          <h1>Grow smarter, harvest better, in your own language.</h1>
          <p class="lead">Photograph a sick crop and get a diagnosis, find the government schemes you can apply for, and talk to fellow farmers and trusted vendors. All in one place.</p>
          <div class="hp-btns">
            <a href="/register.html" class="btn btn-primary" data-cta="start">Get Started</a>
            <a href="#features" class="btn btn-outline">Explore Features</a>
          </div>
          <div class="hp-checks">
            <span>Photo-based diagnosis</span>
            <span>English, हिन्दी, मराठी</span>
            <span>Works on your phone</span>
          </div>
        </div>
        <div class="hp-media">
          <div class="hp-photo">
            <!-- Add your photo at /images/home/hero-farm.jpg -->
            <img src="/images/home/hero-farm.jpg" alt="Farmer inspecting crops in a green field" fetchpriority="high" onerror="this.remove()">
          </div>
          <div class="hp-note">
            <div class="ico"><svg viewBox="0 0 24 24"><path d="M4 8V6a2 2 0 0 1 2-2h2M16 4h2a2 2 0 0 1 2 2v2M20 16v2a2 2 0 0 1-2 2h-2M8 20H6a2 2 0 0 1-2-2v-2"/><path d="M12 16c-3 0-4.500-2-4.500-5 3 0 4.500 1.500 4.500 5zm0 0c0-3 1.500-5 4.500-5 0 3-1.500 5-4.500 5z"/></svg></div>
            <div><strong>Snap a photo of the leaf</strong><small>Get a diagnosis and treatment guidance</small></div>
          </div>
        </div>
      </div>
    </section>

    <section class="hp-section" id="features" style="padding-top:0">
      <div class="hp-wrap">
        <div class="hp-head">
          <h2>Everything a farm needs, in one app</h2>
          <p>From the first sign of disease to the day you sell, ShetiBook puts practical help a tap away.</p>
        </div>
        <div class="hp-features">
          <a class="hp-feature wide dark" href="/diagnose.html">
            <div class="ico"><svg viewBox="0 0 24 24"><path d="M4 8V6a2 2 0 0 1 2-2h2M16 4h2a2 2 0 0 1 2 2v2M20 16v2a2 2 0 0 1-2 2h-2M8 20H6a2 2 0 0 1-2-2v-2"/><path d="M12 16c-3 0-4.500-2-4.500-5 3 0 4.500 1.500 4.500 5zm0 0c0-3 1.500-5 4.500-5 0 3-1.500 5-4.500 5z"/></svg></div>
            <h3>Crop disease diagnosis</h3>
            <p>Upload a photo or describe the problem by voice. Get the likely disease and what to do next.</p>
            <span class="go">Diagnose a crop</span>
          </a>
          <a class="hp-feature wide" href="/crops.html">
            <div class="ico"><svg viewBox="0 0 24 24"><path d="M12 21v-9"/><path d="M12 12c0-4 2.500-6 7-6 0 4-2.500 6-7 6z"/><path d="M12 15c0-3-2-5-6-5 0 3.500 2 5 6 5z"/></svg></div>
            <h3>Crop information</h3>
            <p>Browse growing guides, seasons and common diseases for the crops you plant.</p>
            <span class="go">Browse crops</span>
          </a>
          <a class="hp-feature" href="/schemes.html">
            <div class="ico"><svg viewBox="0 0 24 24"><path d="M3 10l9-6 9 6"/><path d="M5 10v8M9.500 10v8M14.500 10v8M19 10v8M3 20h18"/></svg></div>
            <h3>Government schemes</h3>
            <p>Find subsidies and support programmes and see how to apply.</p>
            <span class="go">View schemes</span>
          </a>
          <a class="hp-feature" href="/community.html">
            <div class="ico"><svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3"/><path d="M3 20c0-3.300 2.700-6 6-6s6 2.700 6 6"/><circle cx="17" cy="9" r="2.500"/><path d="M16.500 14c2.800 0 5 2.200 5 5"/></svg></div>
            <h3>Farming community</h3>
            <p>Ask questions, share what works and learn from farmers near you.</p>
            <span class="go">Join the community</span>
          </a>
          <a class="hp-feature" href="/vendors.html">
            <div class="ico"><svg viewBox="0 0 24 24"><path d="M3 6h11v10H3zM14 9h4l3 3v4h-7"/><circle cx="7" cy="18" r="2"/><circle cx="17" cy="18" r="2"/></svg></div>
            <h3>Vendor discovery</h3>
            <p>Find sellers of seeds, fertiliser, equipment and more.</p>
            <span class="go">Find vendors</span>
          </a>
        </div>
      </div>
    </section>

    <section class="hp-section hp-how" id="how-it-works">
      <div class="hp-wrap">
        <div class="hp-head">
          <h2>How ShetiBook works</h2>
          <p>Four simple steps from sign-up to a healthier harvest.</p>
        </div>
        <ol class="hp-steps">
          <li><h3>Create your account</h3><p>Register and choose English, हिन्दी or मराठी.</p></li>
          <li><h3>Snap or search</h3><p>Upload a photo of the affected crop, or browse crop guides and schemes.</p></li>
          <li><h3>Get clear guidance</h3><p>Receive a diagnosis with practical next steps for your field.</p></li>
          <li><h3>Connect and grow</h3><p>Ask the community, find vendors and track your activity on the dashboard.</p></li>
        </ol>
      </div>
    </section>

    <section class="hp-section">
      <div class="hp-wrap">
        <div class="hp-cta">
          <!-- Optional background photo at /images/home/cta-field.jpg -->
          <img src="/images/home/cta-field.jpg" alt="" aria-hidden="true" loading="lazy" onerror="this.remove()">
          <div class="hp-cta-in">
            <h2>Bring better answers to your farm</h2>
            <p>Create your account and start with a crop diagnosis, a scheme search or a question to the community.</p>
            <div class="hp-btns">
              <a href="/register.html" class="btn btn-accent" data-cta="start">Create account</a>
              <a href="/login.html" class="btn btn-ghost" data-guest>Login</a>
            </div>
          </div>
        </div>
      </div>
    </section>
  </main>

  <footer class="hp-footer">
    <div class="hp-wrap">
      <div class="hp-foot-grid">
        <div>
          <a href="/" class="hp-logo">
            <svg viewBox="0 0 32 32" width="30" height="30" aria-hidden="true"><path d="M16 28V15" stroke="#fff" stroke-width="2.4" stroke-linecap="round"/><path d="M16 17c0-5 3.500-8 9-8 0 5-3.500 8-9 8z" fill="#D9A441"/><path d="M16 20c0-4-3-6.500-8-6.500 0 4.500 3 6.500 8 6.500z" fill="#E5F0E5"/></svg>
            <span>ShetiBook</span>
          </a>
          <p>Crop care, government schemes and a farming community, built for Indian farmers.</p>
          <div class="lang-switcher">
            <button class="hp-lang" data-lang="en">EN</button>
            <button class="hp-lang" data-lang="hi">हि</button>
            <button class="hp-lang" data-lang="mr">मर</button>
          </div>
        </div>
        <div>
          <h4>Explore</h4>
          <ul>
            <li><a href="/diagnose.html" data-i18n="nav_diagnose">Diagnose</a></li>
            <li><a href="/crops.html" data-i18n="nav_crops">Crops</a></li>
            <li><a href="/community.html" data-i18n="nav_community">Community</a></li>
            <li><a href="/schemes.html" data-i18n="nav_schemes">Schemes</a></li>
            <li><a href="/vendors.html" data-i18n="nav_vendors">Vendors</a></li>
          </ul>
        </div>
        <div>
          <h4>Account</h4>
          <ul>
            <li data-guest><a href="/login.html">Login</a></li>
            <li data-guest><a href="/register.html">Register</a></li>
            <li data-user hidden><a href="/dashboard.html" data-i18n="nav_dashboard">Dashboard</a></li>
          </ul>
        </div>
      </div>
      <div class="hp-copy">&copy; <span id="yr">2026</span> ShetiBook. All rights reserved.</div>
    </div>
  </footer>

  <script src="/js/i18n.js"></script><script src="/js/app.js"></script><script src="/js/chatbot.js"></script>
  <script>
    document.addEventListener('DOMContentLoaded', async () => {
      document.getElementById('yr').textContent = new Date().getFullYear();

      /* Mobile menu */
      const btn = document.getElementById('menu-btn'), panel = document.getElementById('menu-panel');
      const setMenu = open => { panel.hidden = !open; btn.setAttribute('aria-expanded', open); btn.setAttribute('aria-label', open ? 'Close menu' : 'Open menu'); };
      btn.addEventListener('click', () => setMenu(panel.hidden));
      panel.addEventListener('click', e => { if (e.target.closest('a')) setMenu(false); });
      document.addEventListener('keydown', e => { if (e.key === 'Escape') setMenu(false); });
      matchMedia('(min-width:1025px)').addEventListener('change', e => { if (e.matches) setMenu(false); });

      /* Language: mobile/footer buttons drive the main switcher so existing i18n logic is reused */
      const main = lang => document.querySelector('.hp-actions .lang-btn[data-lang="' + lang + '"]');
      const sync = () => document.querySelectorAll('.hp-lang').forEach(b => {
        const m = main(b.dataset.lang); b.classList.toggle('active', !!m && m.classList.contains('active'));
      });
      document.querySelectorAll('.hp-lang').forEach(b => b.addEventListener('click', () => { const m = main(b.dataset.lang); if (m) m.click(); setTimeout(sync, 0); }));
      document.querySelectorAll('.hp-actions .lang-btn').forEach(b => new MutationObserver(sync).observe(b, { attributes: true, attributeFilter: ['class'] }));
      sync(); setTimeout(sync, 300);

      /* Auth state: swap Login/Register for Dashboard/Logout when signed in */
      document.getElementById('menu-logout').addEventListener('click', () => document.querySelector('.hp-actions .logout-btn').click());
      try {
        const user = typeof checkAuth === 'function' ? await checkAuth() : null;
        if (user) {
          document.querySelectorAll('[data-guest]').forEach(el => el.hidden = true);
          document.querySelectorAll('[data-user]').forEach(el => el.hidden = false);
          document.querySelectorAll('[data-cta="start"]').forEach(el => { el.href = '/dashboard.html'; });
        }
      } catch (e) { /* stay in guest view */ }
    });
  </script>
</body>
</html>
'@

$indexPath = Join-Path $publicDir 'index.html'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($indexPath, $html, $utf8NoBom)

Write-Host "Homepage saved to: $indexPath" -ForegroundColor Green
