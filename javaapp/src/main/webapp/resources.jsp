<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Jenkins Resources</title>
  <style>
    :root {
      --navy: #07182b;
      --blue: #2f86eb;
      --cyan: #66d9ef;
      --cream: #f7f8f5;
      --ink: #1d2a38;
      --muted: #677789;
      --line: #dde5ed;
      --white: #ffffff;
    }

    * { box-sizing: border-box; }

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
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 12px;
      color: var(--white);
      text-decoration: none;
      font-size: 20px;
      font-weight: 750;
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

    .back-link {
      color: #cbd8e6;
      text-decoration: none;
      font-size: 14px;
      font-weight: 700;
    }

    .back-link:hover { color: var(--white); }

    .hero {
      padding: 72px 6% 58px;
      background:
        radial-gradient(circle at 82% 20%, rgba(102, 217, 239, 0.13), transparent 22rem),
        var(--navy);
      color: var(--white);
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

    h1 {
      margin: 16px 0 12px;
      max-width: 760px;
      font-family: Georgia, "Times New Roman", serif;
      font-size: clamp(42px, 5vw, 68px);
      line-height: 1;
      letter-spacing: -2px;
    }

    .hero p {
      max-width: 620px;
      margin: 0;
      color: #b9c8d7;
      font-size: 17px;
      line-height: 1.7;
    }

    .resources {
      max-width: 1180px;
      margin: 0 auto;
      padding: 64px 24px 88px;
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

    .resource-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 18px;
    }

    .resource-card {
      display: flex;
      min-height: 220px;
      flex-direction: column;
      padding: 26px;
      border: 1px solid var(--line);
      border-radius: 12px;
      background: var(--white);
      transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
    }

    .resource-card:hover {
      transform: translateY(-4px);
      border-color: #b8c8d8;
      box-shadow: 0 16px 34px rgba(7, 24, 43, 0.08);
    }

    .resource-icon {
      width: 42px;
      height: 42px;
      display: grid;
      place-items: center;
      margin-bottom: 22px;
      border-radius: 8px;
      background: #edf4fb;
      color: var(--blue);
      font-size: 18px;
      font-weight: 900;
    }

    .resource-card h3 {
      margin: 0 0 9px;
      font-size: 18px;
    }

    .resource-card p {
      margin: 0 0 20px;
      color: var(--muted);
      font-size: 14px;
      line-height: 1.65;
    }

    .resource-link {
      margin-top: auto;
      color: var(--blue);
      font-size: 14px;
      font-weight: 800;
      text-decoration: none;
    }

    .resource-link:hover { text-decoration: underline; }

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
      .resource-grid { grid-template-columns: 1fr 1fr; }
    }

    @media (max-width: 600px) {
      .topbar { height: 62px; }
      .brand { font-size: 16px; }
      .hero { padding-top: 48px; padding-bottom: 48px; }
      h1 { font-size: 43px; }
      .resource-grid { grid-template-columns: 1fr; }
      footer { gap: 12px; flex-direction: column; }
    }
  </style>
</head>
<body>
  <header class="topbar">
    <a class="brand" href="index.jsp">
      <span class="brand-mark">J</span>
      <span>Jenkins Academy</span>
    </a>
    <a class="back-link" href="index.jsp">&larr; Back to Learning Hub</a>
  </header>

  <main>
    <section class="hero">
      <span class="eyebrow">Learning Resources</span>
      <h1>Study. Practice. Automate.</h1>
      <p>
        Use official documentation, hands-on tutorials, and community tools
        to build confidence with Jenkins pipelines and continuous delivery.
      </p>
    </section>

    <section class="resources">
      <div class="section-heading">
        <div>
          <span class="eyebrow">Jenkins Toolkit</span>
          <h2>Recommended resources</h2>
        </div>
      </div>

      <div class="resource-grid">
        <article class="resource-card">
          <div class="resource-icon">DOC</div>
          <h3>Official Documentation</h3>
          <p>Explore installation guides, pipeline syntax, plugin use, security, and system administration.</p>
          <a class="resource-link" href="https://www.jenkins.io/doc/" target="_blank" rel="noopener noreferrer">
            Open Jenkins Docs &rarr;
          </a>
        </article>

        <article class="resource-card">
          <div class="resource-icon">PLC</div>
          <h3>Pipeline Tutorials</h3>
          <p>Learn to create declarative and scripted pipelines with practical Jenkins examples.</p>
          <a class="resource-link" href="https://www.jenkins.io/doc/book/pipeline/" target="_blank" rel="noopener noreferrer">
            Learn Pipelines &rarr;
          </a>
        </article>

        <article class="resource-card">
          <div class="resource-icon">PLG</div>
          <h3>Plugin Index</h3>
          <p>Browse plugins for source control, cloud deployment, notifications, testing, and integrations.</p>
          <a class="resource-link" href="https://plugins.jenkins.io/" target="_blank" rel="noopener noreferrer">
            Browse Plugins &rarr;
          </a>
        </article>

        <article class="resource-card">
          <div class="resource-icon">LAB</div>
          <h3>Hands-on Tutorials</h3>
          <p>Follow guided tutorials that show Jenkins workflows from setup to deployment.</p>
          <a class="resource-link" href="https://www.jenkins.io/doc/tutorials/" target="_blank" rel="noopener noreferrer">
            Start a Tutorial &rarr;
          </a>
        </article>

        <article class="resource-card">
          <div class="resource-icon">CMD</div>
          <h3>Pipeline Syntax Reference</h3>
          <p>Use the syntax generator and reference to build reliable Jenkinsfile statements.</p>
          <a class="resource-link" href="https://www.jenkins.io/doc/book/pipeline/syntax/" target="_blank" rel="noopener noreferrer">
            View Syntax &rarr;
          </a>
        </article>

        <article class="resource-card">
          <div class="resource-icon">COM</div>
          <h3>Community</h3>
          <p>Find discussions, mailing lists, events, and ways to contribute to the Jenkins community.</p>
          <a class="resource-link" href="https://www.jenkins.io/community/" target="_blank" rel="noopener noreferrer">
            Join Community &rarr;
          </a>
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