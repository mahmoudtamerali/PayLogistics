import { ensureActiveSession, getSession, signOut, startLogin, startSignup } from "./auth.js";

function formatRoleLabel(role) {
  const r = String(role || "").trim().toLowerCase();
  if (!r || r === "unassigned") return "Member";
  return r.charAt(0).toUpperCase() + r.slice(1);
}

function upsertStatusBadge(parent, session) {
  if (!parent) return;
  let badge = parent.querySelector("[data-auth-status]");
  if (!badge) {
    badge = document.createElement("span");
    badge.dataset.authStatus = "true";
    parent.prepend(badge);
  }
  if (session) {
    const roleLabel = formatRoleLabel(session.role);
    const identity = session.claims?.email || session.claims?.name || "";
    badge.className = "badge badge-success";
    badge.textContent = `Signed in · ${roleLabel}`;
    badge.title = identity ? `Signed in as ${identity}` : "Authenticated session active";
  } else {
    badge.className = "badge badge-neutral";
    badge.textContent = "Not signed in";
    badge.removeAttribute("title");
  }
}

function updateHeroStatus(session) {
  const ctaRow = document.querySelector(".hero-cta-row");
  if (!ctaRow || !ctaRow.parentElement) return;
  let pill = ctaRow.parentElement.querySelector("[data-auth-hero-status]");
  if (!pill) {
    pill = document.createElement("div");
    pill.dataset.authHeroStatus = "true";
    pill.className = "hero-eyebrow";
    ctaRow.parentElement.insertBefore(pill, ctaRow);
  }
  if (session) {
    const identity = session.claims?.name || session.claims?.email || "Authenticated user";
    const roleLabel = formatRoleLabel(session.role);
    pill.textContent = `Signed in as ${identity} (${roleLabel})`;
    pill.style.backgroundColor = "var(--sc-success-bg)";
    pill.style.color = "var(--sc-success-text)";
  } else {
    pill.textContent = "Guest · Not signed in";
    pill.style.backgroundColor = "var(--sc-neutral-bg)";
    pill.style.color = "var(--sc-neutral-text)";
  }
}

function applyAuthStateToPage(session) {
  upsertStatusBadge(document.querySelector(".pub-actions"), session);
  const drawer = document.getElementById("pub-mobile-drawer");
  if (drawer) {
    const drawerRow = drawer.querySelector("[data-auth-action]")?.parentElement;
    upsertStatusBadge(drawerRow, session);
  }
  updateHeroStatus(session);

  const ctaParagraph = document.querySelector(".cta-banner p");
  if (ctaParagraph) {
    if (!ctaParagraph.dataset.defaultText) {
      ctaParagraph.dataset.defaultText = ctaParagraph.textContent;
    }
    ctaParagraph.textContent = session
      ? "Your session is active—continue straight to your workspace or sign out anytime."
      : ctaParagraph.dataset.defaultText;
  }

  document.querySelectorAll('[data-auth-action="login"]').forEach((btn) => {
    if (!btn.dataset.defaultLabel) btn.dataset.defaultLabel = btn.textContent;
    if (session) {
      const inHeroOrBanner = Boolean(btn.closest(".hero-cta-row, .cta-banner"));
      btn.textContent = inHeroOrBanner ? "Open Clinical Portal" : "Open Portal";
    } else {
      btn.textContent = btn.dataset.defaultLabel;
    }
  });

  document.querySelectorAll('[data-auth-action="signup"]').forEach((btn) => {
    if (!btn.dataset.defaultLabel) btn.dataset.defaultLabel = btn.textContent;
    btn.textContent = session ? "Sign Out" : btn.dataset.defaultLabel;
  });
}

async function initPublicSite() {
  // Forward any OAuth callback landing on a public page straight to portal.html before exchange.
  const search = new URLSearchParams(window.location.search);
  if (search.has("code") || search.has("error")) {
    window.location.replace(`/portal.html${window.location.search}`);
    return;
  }

  // Keep the root URL clean in the address bar (e.g. / instead of /index.html).
  if (window.location.pathname === "/index.html") {
    window.history.replaceState({}, document.title, `/${window.location.search}${window.location.hash}`);
  }

  const menuBtn = document.getElementById("pub-menu-toggle");
  const drawer = document.getElementById("pub-mobile-drawer");
  if (menuBtn && drawer) {
    menuBtn.addEventListener("click", () => {
      const open = drawer.classList.toggle("open");
      menuBtn.setAttribute("aria-expanded", String(open));
    });
  }

  let currentSession = getSession();
  applyAuthStateToPage(currentSession);

  async function syncAuthUi() {
    currentSession = await ensureActiveSession();
    applyAuthStateToPage(currentSession);
  }

  document.querySelectorAll('[data-auth-action="login"]').forEach((btn) => {
    btn.addEventListener("click", async (event) => {
      event.preventDefault();
      if (currentSession || getSession()) {
        window.location.assign("/portal.html");
        return;
      }
      btn.setAttribute("disabled", "true");
      try {
        await startLogin();
      } catch (_err) {
        btn.removeAttribute("disabled");
      }
    });
  });

  document.querySelectorAll('[data-auth-action="signup"]').forEach((btn) => {
    btn.addEventListener("click", async (event) => {
      event.preventDefault();
      if (currentSession || getSession()) {
        btn.setAttribute("disabled", "true");
        signOut();
        return;
      }
      btn.setAttribute("disabled", "true");
      try {
        await startSignup();
      } catch (_err) {
        btn.removeAttribute("disabled");
      }
    });
  });

  window.addEventListener("pageshow", () => {
    void syncAuthUi();
  });

  await syncAuthUi();
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initPublicSite);
} else {
  initPublicSite();
}
