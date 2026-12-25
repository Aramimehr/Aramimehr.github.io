
#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$HOME/Projects/developer-portfolio"
cd "$PROJECT_DIR"

if [[ ! -f package.json ]]; then
  echo "Error: Astro project not found."
  exit 1
fi

BACKUP_DIR=".backup/$(date +%Y%m%d-%H%M%S)"

mkdir -p "$BACKUP_DIR" src/components src/layouts src/pages src/styles

# Back up files that will be replaced
for file in \
  src/pages/index.astro \
  src/layouts/Layout.astro \
  src/styles/global.css \
  src/components/Navbar.astro \
  src/components/TerminalConsole.astro
do
  if [[ -f "$file" ]]; then
    mkdir -p "$BACKUP_DIR/$(dirname "$file")"
    cp "$file" "$BACKUP_DIR/$file"
  fi
done

echo "Creating NEXUS portfolio..."

# --------------------------------
# GLOBAL STYLES
# --------------------------------

cat > src/styles/global.css <<'EOF'
@import "tailwindcss";

:root {
  color-scheme: dark;
  --bg: #090e14;
  --surface: #101923;
  --surface-2: #141f2b;
  --border: #233342;
  --text: #e7edf3;
  --muted: #8b9bab;
  --accent: #65d6ce;
  --accent-soft: rgba(101, 214, 206, .10);
}

* {
  box-sizing: border-box;
}

html {
  scroll-behavior: smooth;
  scroll-padding-top: 90px;
}

body {
  margin: 0;
  min-width: 320px;
  background:
    radial-gradient(ellipse at 75% 5%, rgba(35, 91, 112, .12), transparent 35%),
    var(--bg);
  color: var(--text);
  font-family: Inter, ui-sans-serif, system-ui, sans-serif;
  line-height: 1.6;
}

body, button, input {
  font-family: inherit;
}

a {
  color: inherit;
  text-decoration: none;
}

button, a, input {
  -webkit-tap-highlight-color: transparent;
}

button {
  color: inherit;
}

::selection {
  color: var(--bg);
  background: var(--accent);
}

.container {
  width: min(1120px, calc(100% - 48px));
  margin-inline: auto;
}

.mono {
  font-family: "JetBrains Mono", "SFMono-Regular", Consolas, monospace;
}

.eyebrow {
  display: flex;
  align-items: center;
  gap: 10px;
  color: var(--accent);
  font: 500 11px/1.5 "JetBrains Mono", monospace;
  letter-spacing: 1.5px;
  text-transform: uppercase;
}

.eyebrow::before {
  content: "";
  width: 20px;
  height: 1px;
  background: var(--accent);
}

.section {
  padding: 100px 0;
  border-top: 1px solid var(--border);
}

.section-heading {
  margin: 12px 0 12px;
  font-size: clamp(28px, 4vw, 42px);
  letter-spacing: -1.5px;
  line-height: 1.2;
}

.section-description {
  max-width: 570px;
  color: var(--muted);
  font-size: 14px;
}

.panel {
  background: linear-gradient(145deg, rgba(20, 31, 43, .9), rgba(13, 21, 30, .9));
  border: 1px solid var(--border);
  border-radius: 14px;
}

.accent {
  color: var(--accent);
}

.muted {
  color: var(--muted);
}

.grid-bg {
  background-image:
    linear-gradient(rgba(101, 214, 206, .025) 1px, transparent 1px),
    linear-gradient(90deg, rgba(101, 214, 206, .025) 1px, transparent 1px);
  background-size: 42px 42px;
}

@media (max-width: 640px) {
  .container {
    width: min(100% - 32px, 1120px);
  }

  .section {
    padding: 70px 0;
  }
}
EOF

# --------------------------------
# LAYOUT
# --------------------------------

cat > src/layouts/Layout.astro <<'EOF'
---
import "../styles/global.css";
import Navbar from "../components/Navbar.astro";

const {
  title = "Aram | Software Engineer",
  description = "Software Engineer focused on backend engineering and artificial intelligence."
} = Astro.props;
---

<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="description" content={description} />
    <meta name="theme-color" content="#090e14" />
    <title>{title}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600&display=swap"
      rel="stylesheet"
    />
  </head>
  <body>
    <Navbar />
    <slot />
    <footer class="footer">
      <div class="container footer-inner">
        <span class="mono">ARAM<span class="accent">.</span></span>
        <span>Designed & built with intention.</span>
        <span class="mono">© {new Date().getFullYear()}</span>
      </div>
    </footer>
  </body>
</html>

<style>
  .footer {
    border-top: 1px solid var(--border);
    padding: 25px 0;
    color: var(--muted);
    font-size: 11px;
  }

  .footer-inner {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 16px;
  }

  @media (max-width: 600px) {
    .footer-inner {
      flex-wrap: wrap;
    }
  }
</style>
EOF

# --------------------------------
# NAVBAR
# --------------------------------

cat > src/components/Navbar.astro <<'EOF'
---
const links = [
  { label: "About", href: "#about" },
  { label: "Expertise", href: "#expertise" },
  { label: "Projects", href: "#projects" },
  { label: "Contact", href: "#contact" }
];
---

<header class="header">
  <div class="container nav">
    <a class="brand mono" href="/" aria-label="Home">
      NEXUS<span>.</span>
    </a>

    <nav aria-label="Main navigation">
      {links.map((link) => (
        <a href={link.href}>{link.label}</a>
      ))}
    </nav>

    <a class="availability mono" href="#contact">
      <span></span>
      LET'S CONNECT
    </a>
  </div>
</header>

<style>
  .header {
    position: sticky;
    top: 0;
    z-index: 20;
    background: rgba(9, 14, 20, .84);
    backdrop-filter: blur(18px);
    border-bottom: 1px solid rgba(35, 51, 66, .8);
  }

  .nav {
    min-height: 76px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 25px;
  }

  .brand {
    font-size: 19px;
    font-weight: 700;
    letter-spacing: 2px;
  }

  .brand span {
    color: var(--accent);
  }

  nav {
    display: flex;
    align-items: center;
    gap: 32px;
  }

  nav a {
    color: var(--muted);
    font-size: 12px;
    transition: color .2s;
  }

  nav a:hover {
    color: var(--accent);
  }

  .availability {
    display: flex;
    align-items: center;
    gap: 9px;
    color: var(--accent);
    font-size: 10px;
    letter-spacing: .5px;
  }

  .availability span {
    width: 7px;
    height: 7px;
    background: var(--accent);
    border-radius: 50%;
    box-shadow: 0 0 12px rgba(101, 214, 206, .5);
  }

  @media (max-width: 680px) {
    nav {
      display: none;
    }

    .nav {
      min-height: 66px;
    }
  }
</style>
EOF

# --------------------------------
# INTERACTIVE CONSOLE
# --------------------------------

cat > src/components/TerminalConsole.astro <<'EOF'
---
const initialLines = [
  { type: "system", text: "NEXUS INTERFACE / SESSION INITIALIZED" },
  { type: "system", text: "Type 'help' to explore available commands." }
];
---

<div class="console panel">
  <div class="console-header">
    <div class="dots">
      <i></i><i></i><i></i>
    </div>
    <span class="mono">interactive.interface</span>
    <span class="mono console-state">READY</span>
  </div>

  <div class="console-body">
    <div class="console-meta mono">
      <span>ENVIRONMENT / PROFILE</span>
      <span>SESSION 001</span>
    </div>

    <div id="console-output" aria-live="polite">
      {initialLines.map((line) => (
        <p class="system-line mono">{line.text}</p>
      ))}
    </div>

    <form id="console-form" class="console-input-row">
      <label class="prompt mono" for="console-input">aram@system:~$</label>
      <input
        id="console-input"
        class="mono"
        type="text"
        autocomplete="off"
        spellcheck="false"
        placeholder="enter a command..."
        aria-label="Enter console command"
      />
    </form>
  </div>
</div>

<style>
  .console {
    overflow: hidden;
    box-shadow: 0 25px 80px rgba(0, 0, 0, .22);
  }

  .console-header {
    height: 45px;
    padding: 0 16px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    background: rgba(255, 255, 255, .018);
    border-bottom: 1px solid var(--border);
  }

  .dots {
    display: flex;
    gap: 6px;
  }

  .dots i {
    width: 7px;
    height: 7px;
    border-radius: 50%;
    background: #425260;
  }

  .dots i:first-child { background: #d78c81; }
  .dots i:nth-child(2) { background: #d8b979; }
  .dots i:nth-child(3) { background: #75bba4; }

  .console-header > span {
    color: var(--muted);
    font-size: 10px;
  }

  .console-header .console-state {
    color: var(--accent);
  }

  .console-body {
    min-height: 210px;
    padding: 20px;
  }

  .console-meta {
    display: flex;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 20px;
    color: #647789;
    font-size: 9px;
    letter-spacing: .7px;
  }

  .system-line, .output-line {
    font-size: 11px;
    line-height: 1.9;
    overflow-wrap: anywhere;
  }

  .system-line {
    color: var(--accent);
  }

  .output-line {
    color: #b6c4d1;
  }

  .command-line {
    color: var(--accent);
  }

  .console-input-row {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-top: 15px;
  }

  .prompt {
    color: var(--accent);
    font-size: 10px;
    white-space: nowrap;
  }

  input {
    width: 100%;
    min-width: 0;
    padding: 7px 0;
    border: 0;
    outline: 0;
    background: transparent;
    color: var(--text);
    font-size: 11px;
  }

  input::placeholder {
    color: #526170;
  }
</style>

<script>
  const form = document.querySelector("#console-form");
  const input = document.querySelector("#console-input");
  const output = document.querySelector("#console-output");

  const commands = {
    help: [
      "Available commands:",
      "about     - Learn more about me",
      "skills    - Explore technical expertise",
      "projects  - View engineering projects",
      "research  - Explore AI research",
      "contact   - Find contact information",
      "clear     - Clear console"
    ],
    about: [
      "Software Engineer focused on backend engineering,",
      "scalable systems and artificial intelligence."
    ],
    skills: [
      "BACKEND: Python, Django, REST APIs",
      "DATABASE: PostgreSQL, Redis",
      "INFRA: Linux, Networking",
      "AI: LLMs, Machine Learning"
    ],
    projects: [
      "Project directory:",
      "01 / Backend platforms",
      "02 / AI engineering",
      "03 / Automation tools",
      "Visit the Projects section for details."
    ],
    research: [
      "Research interests:",
      "Large Language Models",
      "AI systems and intelligent applications"
    ],
    contact: [
      "Navigate to the Contact section below."
    ]
  };

  if (form && input && output) {
    form.addEventListener("submit", (event) => {
      event.preventDefault();

      const command = input.value.trim().toLowerCase();
      if (!command) return;

      const addLine = (text, className) => {
        const line = document.createElement("p");
        line.className = `${className} mono`;
        line.textContent = text;
        output.appendChild(line);
      };

      addLine(`aram@system:~$ ${command}`, "command-line");

      if (command === "clear") {
        output.innerHTML = "";
      } else if (commands[command]) {
        commands[command].forEach((line) => addLine(line, "output-line"));

        if (command === "contact") {
          document.querySelector("#contact")?.scrollIntoView({
            behavior: "smooth"
          });
        }
        if (command === "projects") {
          document.querySelector("#projects")?.scrollIntoView({
            behavior: "smooth"
          });
        }
      } else {
        addLine(`Command not found: ${command}. Try 'help'.`, "output-line");
      }

      input.value = "";
      output.scrollTop = output.scrollHeight;
    });
  }
</script>
EOF

# --------------------------------
# HOME PAGE
# --------------------------------

cat > src/pages/index.astro <<'EOF'
---
import Layout from "../layouts/Layout.astro";
import TerminalConsole from "../components/TerminalConsole.astro";

const expertise = [
  {
    number: "01",
    title: "Backend Engineering",
    description: "Designing reliable APIs, backend architectures and scalable application systems.",
    technologies: ["Python", "Django", "REST APIs"]
  },
  {
    number: "02",
    title: "Artificial Intelligence",
    description: "Exploring intelligent applications, language models and practical AI systems.",
    technologies: ["LLMs", "Machine Learning", "AI Research"]
  },
  {
    number: "03",
    title: "Infrastructure",
    description: "Working with Linux environments, networking and production-oriented systems.",
    technologies: ["Linux", "Networking", "Automation"]
  },
  {
    number: "04",
    title: "Data Systems",
    description: "Building data-driven applications with reliable storage and caching layers.",
    technologies: ["PostgreSQL", "Redis", "Data Modeling"]
  }
];

const projects = [
  {
    number: "PROJECT_001",
    title: "Backend Applications",
    category: "SOFTWARE ENGINEERING",
    description: "Backend platforms and web applications built with Python and Django.",
    stack: "Python / Django / PostgreSQL",
    status: "IN DEVELOPMENT"
  },
  {
    number: "PROJECT_002",
    title: "AI Engineering",
    category: "ARTIFICIAL INTELLIGENCE",
    description: "Research and engineering projects focused on intelligent systems and LLMs.",
    stack: "Python / LLM / Machine Learning",
    status: "RESEARCH"
  },
  {
    number: "PROJECT_003",
    title: "Infrastructure & Automation",
    category: "SYSTEM ENGINEERING",
    description: "Linux-based tools, automation workflows and network-oriented systems.",
    stack: "Linux / Python / Networking",
    status: "ENGINEERING"
  }
];
---

<Layout
  title="Aram | Software Engineer & AI Developer"
  description="Portfolio of Aram — Software Engineer focused on backend engineering, AI and scalable systems."
>
  <main>
    <!-- HERO -->
    <section class="hero grid-bg">
      <div class="container hero-grid">
        <div class="hero-content">
          <div class="eyebrow">SOFTWARE ENGINEERING / AI</div>

          <p class="intro mono">Hello, I'm</p>

          <h1>Aram<span>.</span></h1>

          <h2>Building intelligent systems<br />with <span>purpose.</span></h2>

          <p class="hero-description">
            Software Engineer focused on backend development,
            scalable systems and artificial intelligence.
            I turn complex ideas into practical software solutions.
          </p>

          <div class="hero-actions">
            <a href="#projects" class="primary-button">Explore projects <span>↗</span></a>
            <a href="#contact" class="secondary-button">Get in touch</a>
          </div>

          <div class="hero-meta mono">
            <span><i></i> OPEN TO OPPORTUNITIES</span>
            <span>BASED IN / REMOTE</span>
          </div>
        </div>

        <div class="hero-console">
          <div class="console-label mono">
            <span>INTERACTIVE ENVIRONMENT</span>
            <span>SYS.01</span>
          </div>
          <TerminalConsole />
          <div class="console-caption mono">
            <span>AI / ENGINEERING / SYSTEMS</span>
            <span class="accent">● OPERATIONAL</span>
          </div>
        </div>
      </div>

      <div class="container hero-bottom mono">
        <span>01 — INTRODUCTION</span>
        <span>SCROLL TO EXPLORE ↓</span>
      </div>
    </section>

    <!-- ABOUT -->
    <section id="about" class="section">
      <div class="container about-grid">
        <div>
          <div class="eyebrow">01 / ABOUT</div>
          <h2 class="section-heading">Engineering through<br />curiosity.</h2>
        </div>

        <div class="about-copy">
          <p>
            I'm a software engineer interested in building systems
            that are reliable, maintainable and designed to evolve.
          </p>
          <p>
            My work combines backend engineering, infrastructure
            and artificial intelligence. I enjoy understanding
            how systems work beneath the surface and turning
            that knowledge into practical solutions.
          </p>
          <div class="about-note mono">
            <span class="accent">FOCUS //</span>
            Backend Architecture · AI Engineering · System Design
          </div>
        </div>
      </div>
    </section>

    <!-- EXPERTISE -->
    <section id="expertise" class="section">
      <div class="container">
        <div class="eyebrow">02 / TECHNICAL EXPERTISE</div>
        <h2 class="section-heading">Areas of engineering.</h2>
        <p class="section-description">
          Technologies and disciplines I use to design and build software.
        </p>

        <div class="expertise-grid">
          {expertise.map((item) => (
            <article class="expertise-card panel">
              <span class="card-number mono">{item.number}</span>
              <h3>{item.title}</h3>
              <p>{item.description}</p>
              <div class="tags">
                {item.technologies.map((tech) => (
                  <span>{tech}</span>
                ))}
              </div>
            </article>
          ))}
        </div>
      </div>
    </section>

    <!-- PROJECTS -->
    <section id="projects" class="section">
      <div class="container">
        <div class="eyebrow">03 / SELECTED WORK</div>
        <h2 class="section-heading">Projects & experiments.</h2>
        <p class="section-description">
          A selection of engineering work, technical experiments and research.
          Detailed case studies will be added as projects are finalized.
        </p>

        <div class="projects-list">
          {projects.map((project) => (
            <article class="project panel">
              <div class="project-top mono">
                <span>{project.number}</span>
                <span class="project-status">{project.status}</span>
              </div>
              <div class="project-main">
                <div>
                  <span class="project-category mono">{project.category}</span>
                  <h3>{project.title}</h3>
                  <p>{project.description}</p>
                </div>
                <span class="project-arrow">↗</span>
              </div>
              <div class="project-bottom mono">
                <span>{project.stack}</span>
                <span>CASE STUDY / COMING SOON</span>
              </div>
            </article>
          ))}
        </div>
      </div>
    </section>

    <!-- CONTACT -->
    <section id="contact" class="section">
      <div class="container contact-panel panel">
        <div>
          <div class="eyebrow">04 / CONTACT</div>
          <h2 class="section-heading">Let's build something<br />meaningful.</h2>
          <p class="section-description">
            Interested in engineering, collaboration or a challenging project?
            I'd be glad to connect.
          </p>
        </div>

        <div class="contact-links">
          <a href="mailto:YOUR_EMAIL@example.com">
            <span>Email</span><span>↗</span>
          </a>
          <a href="https://github.com/YOUR_USERNAME" target="_blank" rel="noreferrer">
            <span>GitHub</span><span>↗</span>
          </a>
          <a href="https://www.linkedin.com/in/YOUR_USERNAME/" target="_blank" rel="noreferrer">
            <span>LinkedIn</span><span>↗</span>
          </a>
        </div>
      </div>
    </section>
  </main>
</Layout>

<style>
  .hero {
    position: relative;
    min-height: 680px;
    padding: 105px 0 30px;
    overflow: hidden;
  }

  .hero-grid {
    display: grid;
    grid-template-columns: 1.05fr .95fr;
    align-items: center;
    gap: 65px;
  }

  .intro {
    margin: 35px 0 0;
    color: var(--muted);
    font-size: 13px;
  }

  .hero h1 {
    margin: 0;
    font-size: clamp(64px, 9vw, 104px);
    letter-spacing: -7px;
    line-height: 1.1;
    font-weight: 800;
  }

  .hero h1 span,
  .hero h2 span {
    color: var(--accent);
  }

  .hero h2 {
    margin: 8px 0 22px;
    font-size: clamp(25px, 3.2vw, 39px);
    line-height: 1.3;
    letter-spacing: -1.5px;
  }

  .hero-description {
    max-width: 470px;
    color: var(--muted);
    font-size: 14px;
    line-height: 1.9;
  }

  .hero-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    margin-top: 30px;
  }

  .primary-button, .secondary-button {
    padding: 12px 17px;
    border-radius: 7px;
    font-size: 12px;
    transition: .2s ease;
  }

  .primary-button {
    color: #071312;
    background: var(--accent);
    font-weight: 700;
  }

  .primary-button:hover {
    box-shadow: 0 0 25px rgba(101, 214, 206, .2);
    transform: translateY(-2px);
  }

  .primary-button span {
    margin-left: 12px;
  }

  .secondary-button {
    border: 1px solid var(--border);
    color: var(--text);
  }

  .secondary-button:hover {
    border-color: var(--accent);
  }

  .hero-meta {
    display: flex;
    flex-wrap: wrap;
    gap: 25px;
    margin-top: 48px;
    color: #778897;
    font-size: 9px;
    letter-spacing: .5px;
  }

  .hero-meta span:first-child {
    color: var(--accent);
  }

  .hero-meta i {
    display: inline-block;
    width: 6px;
    height: 6px;
    margin-right: 7px;
    border-radius: 50%;
    background: var(--accent);
  }

  .console-label, .console-caption {
    display: flex;
    justify-content: space-between;
    gap: 10px;
    color: var(--muted);
    font-size: 9px;
    letter-spacing: .7px;
  }

  .console-label {
    margin-bottom: 12px;
  }

  .console-caption {
    margin-top: 12px;
    font-size: 8px;
  }

  .hero-bottom {
    display: flex;
    justify-content: space-between;
    margin-top: 75px;
    padding-top: 18px;
    border-top: 1px solid var(--border);
    color: #657789;
    font-size: 9px;
  }

  .about-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 80px;
  }

  .about-copy {
    color: #b3c0cc;
    font-size: 14px;
    line-height: 2;
  }

  .about-note {
    margin-top: 28px;
    padding: 15px;
    border-left: 2px solid var(--accent);
    background: var(--accent-soft);
    color: var(--muted);
    font-size: 10px;
  }

  .expertise-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
    margin-top: 38px;
  }

  .expertise-card {
    padding: 25px;
    transition: border-color .2s, transform .2s;
  }

  .expertise-card:hover {
    border-color: rgba(101, 214, 206, .55);
    transform: translateY(-3px);
  }

  .card-number {
    color: var(--accent);
    font-size: 11px;
  }

  .expertise-card h3 {
    margin: 20px 0 8px;
    font-size: 18px;
  }

  .expertise-card p, .project p {
    color: var(--muted);
    font-size: 12px;
    line-height: 1.9;
  }

  .tags {
    display: flex;
    flex-wrap: wrap;
    gap: 7px;
    margin-top: 22px;
  }

  .tags span {
    padding: 5px 9px;
    border: 1px solid var(--border);
    border-radius: 4px;
    color: #9eb0bd;
    font: 10px "JetBrains Mono", monospace;
  }

  .projects-list {
    display: grid;
    gap: 14px;
    margin-top: 38px;
  }

  .project {
    padding: 24px;
    transition: border-color .2s;
  }

  .project:hover {
    border-color: rgba(101, 214, 206, .5);
  }

  .project-top, .project-bottom {
    display: flex;
    justify-content: space-between;
    gap: 12px;
    color: #75899a;
    font-size: 9px;
  }

  .project-status, .project-category {
    color: var(--accent);
  }

  .project-main {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    padding: 25px 0;
  }

  .project h3 {
    margin: 8px 0;
    font-size: 22px;
  }

  .project p {
    max-width: 620px;
    margin: 0;
  }

  .project-arrow {
    color: var(--accent);
    font-size: 28px;
  }

  .project-bottom {
    padding-top: 16px;
    border-top: 1px solid var(--border);
    font-size: 8px;
  }

  .contact-panel {
    display: grid;
    grid-template-columns: 1.2fr .8fr;
    gap: 50px;
    padding: clamp(25px, 5vw, 55px);
  }

  .contact-links {
    align-self: center;
  }

  .contact-links a {
    display: flex;
    justify-content: space-between;
    padding: 16px 0;
    border-bottom: 1px solid var(--border);
    color: #b5c3cf;
    font-size: 13px;
    transition: color .2s;
  }

  .contact-links a:hover {
    color: var(--accent);
  }

  @media (max-width: 850px) {
    .hero-grid {
      grid-template-columns: 1fr;
      gap: 45px;
    }

    .hero {
      padding-top: 75px;
    }

    .hero-console {
      max-width: 650px;
    }

    .about-grid {
      gap: 35px;
    }
  }

  @media (max-width: 600px) {
    .hero {
      min-height: auto;
      padding-top: 65px;
    }

    .hero h1 {
      letter-spacing: -4px;
    }

    .about-grid, .contact-panel {
      grid-template-columns: 1fr;
    }

    .expertise-grid {
      grid-template-columns: 1fr;
    }

    .hero-bottom {
      margin-top: 45px;
    }

    .project {
      padding: 18px;
    }

    .project-bottom {
      flex-wrap: wrap;
    }
  }
</style>
EOF

echo
echo "NEXUS portfolio files created."
echo "Backup location: $BACKUP_DIR"
echo
echo "Running production build..."

npm run build

echo
echo "=================================="
echo " NEXUS PORTFOLIO READY"
echo "=================================="
echo "Start with: npm run dev -- --host 0.0.0.0"
