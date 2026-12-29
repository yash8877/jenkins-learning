<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Jenkins Learning Hub</title>
  <style>
    :root {
      --navy: #07182b;
      --navy-soft: #0d2440;
      --blue: #2f86eb;
      --cyan: #66d9ef;
      --gold: #d48b32;
      --cream: #f7f8f5;
      --ink: #1d2a38;
      --muted: #677789;
      --line: #dde5ed;
      --white: #ffffff;
    }

    * { box-sizing: border-box; }

    html { scroll-behavior: smooth; }

    body {
      margin: 0;
      font-family: "Segoe UI", Arial, sans-serif;
      color: var(--ink);
      background: var(--cream);
    }

    .topbar {
      height: 70px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0 6%;
      background: var(--navy);
      color: var(--white);
      border-bottom: 1px solid rgba(255, 255, 255, 0.08);
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 12px;
      font-size: 20px;
      font-weight: 750;
      letter-spacing: -0.3px;
    }

    .brand-mark {
      width: 38px;
      height: 38px;
      display: grid;
      place-items: center;
      border-radius: 10px;
      background: var(--white);
      color: var(--navy);
      font-family: Georgia, serif;
      font-size: 23px;
      font-weight: 800;
    }

    nav { display: flex; gap: 28px; }

    nav a {
      color: #cbd8e6;
      text-decoration: none;
      font-size: 14px;
      font-weight: 650;
    }

    nav a:hover { color: var(--white); }

    .button {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      min-height: 44px;
      padding: 0 18px;
      border-radius: 8px;
      border: 0;
      text-decoration: none;
      font-weight: 750;
      cursor: pointer;
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .button:hover {
      transform: translateY(-2px);
      box-shadow: 0 10px 24px rgba(7, 24, 43, 0.16);
    }

    .button-primary {
      background: var(--blue);
      color: var(--white);
    }

    .button-secondary {
      background: var(--white);
      color: var(--navy);
      border: 1px solid var(--line);
    }

    .hero {
      min-height: 510px;
      display: grid;
      grid-template-columns: 1.08fr 0.92fr;
      align-items: center;
      gap: 60px;
      padding: 64px 6%;
      background:
        radial-gradient(circle at 85% 20%, rgba(102, 217, 239, 0.14), transparent 22rem),
        var(--navy);
      color: var(--white);
      overflow: hidden;
    }

    .eyebrow {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      color: var(--cyan);
      font-size: 13px;
      font-weight: 800;
      letter-spacing: 1.4px;
      text-transform: uppercase;
    }

    .eyebrow::before {
      content: "";
      width: 28px;
      height: 2px;
      background: var(--cyan);
    }

    .hero h1 {
      max-width: 650px;
      margin: 18px 0;
      font-family: Georgia, "Times New Roman", serif;
      font-size: clamp(46px, 5vw, 74px);
      line-height: 0.98;
      letter-spacing: -3px;
    }

    .hero p {
      max-width: 580px;
      margin: 0 0 30px;
      color: #b9c8d7;
      font-size: 17px;
      line-height: 1.75;
    }

    .hero-actions { display: flex; gap: 12px; }

    .pipeline-card {
      position: relative;
      min-height: 330px;
      padding: 28px;
      border: 1px solid rgba(255, 255, 255, 0.12);
      border-radius: 18px;
      background: rgba(13, 36, 64, 0.92);
      box-shadow: 0 30px 80px rgba(0, 0, 0, 0.28);
    }

    .pipeline-card::after {
      content: "";
      position: absolute;
      right: -70px;
      bottom: -80px;
      width: 180px;
      height: 180px;
      border: 1px solid rgba(102, 217, 239, 0.18);
      border-radius: 50%;
    }

    .card-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 24px;
    }

    .card-title { font-weight: 800; }

    .status {
      display: inline-flex;
      align-items: center;
      gap: 7px;
      color: #8fe3b2;
      font-size: 12px;
      font-weight: 800;
    }

    .status::before {
      content: "";
      width: 7px;
      height: 7px;
      border-radius: 50%;
      background: #49cf89;
      box-shadow: 0 0 12px #49cf89;
    }

    .pipeline {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 10px;
    }

    .stage {
      position: relative;
      min-height: 180px;
      padding: 18px 12px;
      border: 1px solid rgba(255, 255, 255, 0.08);
      border-radius: 10px;
      background: rgba(255, 255, 255, 0.035);
      text-align: center;
    }

    .stage-number {
      width: 34px;
      height: 34px;
      display: grid;
      place-items: center;
      margin: 0 auto 28px;
      border: 1px solid rgba(102, 217, 239, 0.35);
      border-radius: 50%;
      color: var(--cyan);
      font-size: 13px;
      font-weight: 800;
    }

    .stage-name { display: block; font-size: 13px; font-weight: 800; }
    .stage-time { display: block; margin-top: 8px; color: #8295a8; font-size: 11px; }

    .progress-track {
      height: 5px;
      margin-top: 22px;
      border-radius: 10px;
      background: rgba(255, 255, 255, 0.08);
      overflow: hidden;
    }

    .progress-track span {
      display: block;
      width: 100%;
      height: 100%;
      border-radius: 10px;
      background: linear-gradient(90deg, var(--blue), var(--cyan));
    }

    .learning {
      max-width: 1180px;
      margin: 0 auto;
      padding: 78px 24px 88px;
    }

    .section-heading {
      display: flex;
      align-items: end;
      justify-content: space-between;
      margin-bottom: 28px;
    }

    .section-heading h2 {
      margin: 7px 0 0;
      font-family: Georgia, "Times New Roman", serif;
      font-size: 38px;
      letter-spacing: -1.5px;
    }

    .module-count { color: var(--muted); font-size: 13px; }

    .module-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 18px;
    }

    .module {
      min-height: 220px;
      padding: 26px;
      border: 1px solid var(--line);
      border-radius: 12px;
      background: var(--white);
      transition: transform 0.2s ease, border-color 0.2s ease;
    }

    .module:hover {
      transform: translateY(-4px);
      border-color: #b8c8d8;
    }

    .module-icon {
      width: 42px;
      height: 42px;
      display: grid;
      place-items: center;
      margin-bottom: 28px;
      border-radius: 8px;
      background: #edf4fb;
      color: var(--blue);
      font-size: 18px;
      font-weight: 900;
    }

    .module h3 { margin: 0 0 9px; font-size: 18px; }
    .module p { margin: 0; color: var(--muted); font-size: 14px; line-height: 1.65; }

    .module-meta {
      display: flex;
      justify-content: space-between;
      margin-top: 20px;
      padding-top: 16px;
      border-top: 1px solid #edf1f5;
      color: #8a98a6;
      font-size: 12px;
      font-weight: 700;
    }

    footer {
      display: flex;
      justify-content: space-between;
      padding: 24px 6%;
      background: var(--white);
      border-top: 1px solid var(--line);
      color: var(--muted);
      font-size: 13px;
    }

    @media (max-width: 900px) {
      nav { display: none; }
      .hero { grid-template-columns: 1fr; gap: 36px; }
      .pipeline-card { max-width: 620px; width: 100%; }
      .module-grid { grid-template-columns: 1fr 1fr; }
    }

    @media (max-width: 600px) {
      .topbar { height: 62px; }
      .hero { min-height: auto; padding-top: 48px; padding-bottom: 48px; }
      .hero h1 { font-size: 44px; letter-spacing: -2px; }
      .hero-actions { flex-direction: column; }
      .pipeline-card { padding: 18px; }
      .pipeline { grid-template-columns: 1fr 1fr; }
      .stage { min-height: 125px; }
      .stage-number { margin-bottom: 14px; }
      .module-grid { grid-template-columns: 1fr; }
      .section-heading { align-items: start; }
      footer { gap: 12px; flex-direction: column; }
    }
  </style>
</head>
<body>
  <header class="topbar">
    <div class="brand">
      <span class="brand-mark">J</span>
      <span>Jenkins Academy</span>
    </div>
    <nav aria-label="Main navigation">
      <a href="#learn">Learning Path</a>
      <a href="#pipeline">Pipeline</a>
      <a href="resources.jsp">Resources</a>
    </nav>
  </header>

  <main>
    <section class="hero">
      <div>
        <span class="eyebrow">CI/CD Learning Path</span>
        <h1>Build. Test. Deploy.</h1>
        <p>
          Learn Jenkins from the ground up. Master automation, pipelines,
          plugins, and continuous delivery through practical, hands-on lessons.
        </p>
        <div class="hero-actions">
          <a class="button button-primary" href="#learn">Start Learning</a>
          <a class="button button-secondary" href="#pipeline">View Pipeline</a>
        </div>
      </div>

      <div class="pipeline-card" id="pipeline">
        <div class="card-header">
          <span class="card-title">Java Application Pipeline</span>
          <span class="status">Build passed</span>
        </div>
        <div class="pipeline" aria-label="Jenkins pipeline stages">
          <div class="stage">
            <span class="stage-number">1</span>
            <span class="stage-name">Build</span>
            <span class="stage-time">42 sec</span>
            <div class="progress-track"><span></span></div>
          </div>
          <div class="stage">
            <span class="stage-number">2</span>
            <span class="stage-name">Test</span>
            <span class="stage-time">1 min</span>
            <div class="progress-track"><span></span></div>
          </div>
          <div class="stage">
            <span class="stage-number">3</span>
            <span class="stage-name">Package</span>
            <span class="stage-time">18 sec</span>
            <div class="progress-track"><span></span></div>
          </div>
          <div class="stage">
            <span class="stage-number">4</span>
            <span class="stage-name">Deploy</span>
            <span class="stage-time">35 sec</span>
            <div class="progress-track"><span></span></div>
          </div>
        </div>
      </div>
    </section>

    <section class="learning" id="learn">
      <div class="section-heading">
        <div>
          <span class="eyebrow">Curriculum</span>
          <h2>Your learning path</h2>
        </div>
        <span class="module-count">6 modules</span>
      </div>

      <div class="module-grid" id="resources">
        <article class="module">
          <div class="module-icon">01</div>
          <h3>Jenkins Fundamentals</h3>
          <p>Understand controllers, agents, jobs, builds, and the Jenkins interface.</p>
          <div class="module-meta"><span>4 lessons</span><span>Beginner</span></div>
        </article>

        <article class="module">
          <div class="module-icon">02</div>
          <h3>Freestyle Projects</h3>
          <p>Create, configure, and automate your first build job step by step.</p>
          <div class="module-meta"><span>5 lessons</span><span>Beginner</span></div>
        </article>

        <article class="module">
          <div class="module-icon">03</div>
          <h3>Source Control</h3>
          <p>Connect Jenkins with Git and trigger builds automatically on changes.</p>
          <div class="module-meta"><span>3 lessons</span><span>Beginner</span></div>
        </article>

        <article class="module">
          <div class="module-icon">04</div>
          <h3>Declarative Pipelines</h3>
          <p>Write Jenkinsfiles using stages, agents, steps, and environment variables.</p>
          <div class="module-meta"><span>6 lessons</span><span>Intermediate</span></div>
        </article>

        <article class="module">
          <div class="module-icon">05</div>
          <h3>Testing &amp; Reporting</h3>
          <p>Run tests, publish reports, and keep pipelines reliable and observable.</p>
          <div class="module-meta"><span>4 lessons</span><span>Intermediate</span></div>
        </article>

        <article class="module">
          <div class="module-icon">06</div>
          <h3>Deployment</h3>
          <p>Package applications and deploy safely across development environments.</p>
          <div class="module-meta"><span>5 lessons</span><span>Advanced</span></div>
        </article>
      </div>
    </section>
  </main>

  <footer>
    <span>Jenkins Learning Hub</span>
    <span>Build with confidence. Ship continuously.</span>
  </footer>
</body>
</html>
