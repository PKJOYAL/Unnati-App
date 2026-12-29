const h = React.createElement;

const ICON_SHAPES = {
  eye: [["path", { d: "M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12Z" }], ["circle", { cx: 12, cy: 12, r: 3 }]],
  "eye-off": [["path", { d: "M3 3l18 18M10.6 10.6a2 2 0 0 0 2.8 2.8" }], ["path", { d: "M9.9 5.2A10.8 10.8 0 0 1 12 5c6.5 0 10 7 10 7a16 16 0 0 1-3.1 3.8M6.2 6.2C3.5 8 2 12 2 12s3.5 7 10 7c1.1 0 2.1-.2 3-.5" }]],
  "chevron-down": [["path", { d: "m7 10 5 5 5-5" }]],
  "chevron-right": [["path", { d: "m9 18 6-6-6-6" }]],
  bell: [["path", { d: "M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9" }], ["path", { d: "M10 21h4" }]],
  settings: [["path", { d: "M12 8.5a3.5 3.5 0 1 0 0 7 3.5 3.5 0 0 0 0-7Z" }], ["path", { d: "m19.4 15 .1.1 1.4 1.1-1.4 2.4-1.7-.6a8 8 0 0 1-1.4.8l-.3 1.8h-2.8l-.3-1.8a8 8 0 0 1-1.5-.8l-1.6.6-1.4-2.4L8 15a8 8 0 0 1 0-1.8l-1.4-1.1L8 9.7l1.7.6a8 8 0 0 1 1.4-.8l.3-1.8h2.8l.3 1.8a8 8 0 0 1 1.5.8l1.6-.6L19 12l-1.1 1.2a8 8 0 0 1 1.5 1.8Z", transform: "translate(-1 -1)" }]],
  calendar: [["rect", { x: 3, y: 5, width: 18, height: 16, rx: 2 }], ["path", { d: "M16 3v4M8 3v4M3 10h18M8 14h.01M12 14h.01M16 14h.01M8 17h.01M12 17h.01" }]],
  clipboard: [["rect", { x: 5, y: 4, width: 14, height: 17, rx: 2 }], ["path", { d: "M9 4.5V3h6v1.5M9 10h6M9 14h6M9 18h3" }]],
  invoice: [["path", { d: "M6 3h9l4 4v14H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2Z" }], ["path", { d: "M14 3v5h5M8 12h7M8 16h7" }]],
  quotation: [["path", { d: "M5 3h10l4 4v8M15 3v5h4M8 12h6M8 16h4" }], ["path", { d: "m14 19 5-5 2 2-5 5-3 1 1-3Z" }]],
  bill: [["path", { d: "M6 3h12v18l-3-2-3 2-3-2-3 2V3Z" }], ["path", { d: "M9 8h6M9 12h6M9 16h4" }]],
  home: [["path", { d: "m3 10 9-7 9 7v10a1 1 0 0 1-1 1h-5v-7H9v7H4a1 1 0 0 1-1-1V10Z" }]],
  transactions: [["path", { d: "M6 3h12v18l-3-2-3 2-3-2-3 2V3Z" }], ["path", { d: "M9 8h6M9 12h6M9 16h4" }]],
  masters: [["ellipse", { cx: 12, cy: 5, rx: 8, ry: 3 }], ["path", { d: "M4 5v7c0 1.7 3.6 3 8 3s8-1.3 8-3V5M4 12v7c0 1.7 3.6 3 8 3s8-1.3 8-3v-7" }]],
  branch: [["path", { d: "M4 21V6l8-3 8 3v15M2 21h20M9 21v-5h6v5" }], ["path", { d: "M8 9h.01M12 9h.01M16 9h.01M8 12h.01M12 12h.01M16 12h.01" }]],
  check: [["path", { d: "m5 12 4 4L19 6" }]],
  reports: [["path", { d: "M12 3v9h9A9 9 0 1 1 12 3Z" }], ["path", { d: "M15 3.5A8.5 8.5 0 0 1 20.5 9H15V3.5Z" }]],
  share: [["circle", { cx: 18, cy: 5, r: 3 }], ["circle", { cx: 6, cy: 12, r: 3 }], ["circle", { cx: 18, cy: 19, r: 3 }], ["path", { d: "m8.7 10.6 6.6-4.2M8.7 13.4l6.6 4.2" }]],
  sparkle: [["path", { d: "m12 3 1.8 5.2L19 10l-5.2 1.8L12 17l-1.8-5.2L5 10l5.2-1.8L12 3Z" }], ["path", { d: "m19 15 .8 2.2L22 18l-2.2.8L19 21l-.8-2.2L16 18l2.2-.8L19 15ZM5 2l.6 1.4L7 4l-1.4.6L5 6l-.6-1.4L3 4l1.4-.6L5 2Z" }]],
  filter: [["path", { d: "M4 6h16M7 12h10M10 18h4" }], ["circle", { cx: 5, cy: 6, r: 1 }], ["circle", { cx: 17, cy: 12, r: 1 }], ["circle", { cx: 11, cy: 18, r: 1 }]],
  search: [["circle", { cx: 11, cy: 11, r: 7 }], ["path", { d: "m16 16 5 5" }]],
  plus: [["path", { d: "M12 5v14M5 12h14" }]],
  more: [["circle", { cx: 12, cy: 5, r: 1, fill: "currentColor" }], ["circle", { cx: 12, cy: 12, r: 1, fill: "currentColor" }], ["circle", { cx: 12, cy: 19, r: 1, fill: "currentColor" }]],
  clock: [["circle", { cx: 12, cy: 12, r: 9 }], ["path", { d: "M12 7v5l3 2" }]],
  lock: [["rect", { x: 4, y: 10, width: 16, height: 11, rx: 2 }], ["path", { d: "M8 10V7a4 4 0 1 1 8 0v3M12 14v3" }]],
  "empty-doc": [["path", { d: "M6 3h9l4 4v12a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2Z" }], ["path", { d: "M14 3v5h5M8 12h7M8 16h5" }], ["circle", { cx: 18, cy: 18, r: 4, fill: "white" }], ["path", { d: "m21 21 2 2" }]],
  users: [["circle", { cx: 9, cy: 8, r: 3 }], ["circle", { cx: 17, cy: 9, r: 2.5 }], ["path", { d: "M3.5 20v-1.5A5.5 5.5 0 0 1 9 13h1a5 5 0 0 1 5 5v2M16 14h1a4 4 0 0 1 4 4v2" }]],
  bank: [["path", { d: "m3 9 9-6 9 6M4 10h16M5 10v9M9 10v9M15 10v9M19 10v9M3 21h18M3 19h18" }]],
  chart: [["rect", { x: 9, y: 3, width: 6, height: 5, rx: 1 }], ["rect", { x: 2, y: 16, width: 6, height: 5, rx: 1 }], ["rect", { x: 16, y: 16, width: 6, height: 5, rx: 1 }], ["path", { d: "M12 8v4M5 16v-4h14v4" }]],
  truck: [["path", { d: "M3 6h11v12H3zM14 10h4l3 3v5h-7z" }], ["circle", { cx: 7, cy: 19, r: 2 }], ["circle", { cx: 18, cy: 19, r: 2 }]],
  box: [["path", { d: "m12 3 9 5v8l-9 5-9-5V8l9-5Z" }], ["path", { d: "m3 8 9 5 9-5M12 13v8M8 5l9 5" }]],
  category: [["path", { d: "M4 5h7v6H4zM13 5h7v6h-7zM4 13h7v6H4zM13 13h7v6h-7z" }]],
  ruler: [["path", { d: "M4 3h16v18H4zM8 7h4M8 11h3M8 15h4M8 19h3" }]],
  ledger: [["rect", { x: 3, y: 3, width: 18, height: 18, rx: 2 }], ["path", { d: "M8 8h8M8 12h8M8 16h5" }], ["path", { d: "M6 7h.01M6 11h.01M6 15h.01" }]],
  "arrow-down": [["path", { d: "M12 3v17M5 13l7 7 7-7" }]],
  "arrow-up": [["path", { d: "M12 21V4M5 11l7-7 7 7" }]],
  scales: [["path", { d: "M12 4v16M5 7h14M7 7l-4 8h8L7 7ZM17 7l-4 8h8l-4-8ZM8 20h8" }]],
  trend: [["path", { d: "M3 20V4M3 20h18M6 15l5-5 4 3 6-7M16 6h5v5" }]],
  cart: [["path", { d: "M3 4h2l2.2 11h10.9l2.1-8H6" }], ["circle", { cx: 9, cy: 19, r: 1.5 }], ["circle", { cx: 18, cy: 19, r: 1.5 }]],
  profit: [["path", { d: "M4 20V5M4 20h17M7 16l4-4 3 2 5-7M16 7h3v3" }], ["path", { d: "M7 8h2M7 11h1" }]],
  "box-check": [["path", { d: "m12 3 9 5v8l-9 5-9-5V8l9-5Z" }], ["path", { d: "m3 8 9 5 9-5M12 13v8m-4-9 2 2 5-5" }]],
  gauge: [["path", { d: "M4.5 18a9 9 0 1 1 15 0M7 16a6 6 0 1 1 10 0M12 13l4-4M6 20h12" }], ["circle", { cx: 12, cy: 13, r: 1 }]],
  gst: [["path", { d: "M6 3h9l4 4v14H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2Z" }], ["path", { d: "M14 3v5h5M8 12h7M8 16h4" }], ["circle", { cx: 17, cy: 17, r: 3 }], ["path", { d: "m15.8 17 1 1 1.6-2" }]],
};

function Icon({ name, size = 24, strokeWidth = 1.8, className = "" }) {
  const shapes = ICON_SHAPES[name] || [];
  return h("svg", {
    className,
    width: size,
    height: size,
    viewBox: "0 0 24 24",
    fill: "none",
    stroke: "currentColor",
    strokeWidth,
    strokeLinecap: "round",
    strokeLinejoin: "round",
    "aria-hidden": "true",
    focusable: "false",
  }, ...shapes.map(([tag, props], index) => h(tag, { key: `${name}-${index}`, ...props })));
}

function PoweredByFooter() {
  return h("footer", { className: "powered-footer" },
    h("img", {
      className: "powered-logo",
      src: "joyal-services.png",
      alt: "JOYAL Services logo",
      width: 50,
      height: 50,
    }),
    h("span", { className: "powered-copy" },
      h("span", null, "Powered by"),
      h("strong", null, "JOYAL Services"),
    ),
  );
}

function AppScreen({ className = "", children }) {
  return h("main", { className: `app-screen ${className}` }, children, h(PoweredByFooter));
}

function AuthLayout({ children }) {
  return h(AppScreen, { className: "auth-centered" },
    h("section", { className: "auth-card" }, children),
    h("nav", { className: "auth-legal-links", "aria-label": "Privacy and account" },
      h("button", { type: "button", onClick: () => window.AppAuth?.openPrivacyPolicy?.() }, "Privacy policy"),
      h("button", { type: "button", onClick: () => window.AppAuth?.openAccountDeletion?.() }, "Delete account"),
    ),
  );
}

function RoleChooser({ user, onChoose, onStaff, preferredRole }) {
  const account = user.email || user.name || "your account";
  return h("div", { className: "role-backdrop" },
    h("section", {
      className: "role-dialog",
      role: "dialog",
      "aria-modal": "true",
      "aria-labelledby": "role-dialog-title",
    },
      h("h2", { className: "role-dialog-title", id: "role-dialog-title" }, "Choose your role"),
      h("p", { className: "role-dialog-copy" }, preferredRole
        ? `You're logged in as ${account}. Continue as ${preferredRole}. Staff access links to the shared business first.`
        : `You're logged in as ${account}. Choose how to continue. Staff access links to the shared business first.`),
      h("div", { className: "role-options" },
        h("button", {
          type: "button",
          className: "role-option role-admin",
          onClick: () => onChoose("admin"),
        }, preferredRole === "admin" ? "Continue as Admin" : preferredRole ? "Switch to Admin" : "Admin Log in"),
        h("button", {
          type: "button",
          className: "role-option role-staff",
          onClick: onStaff,
        }, preferredRole === "staff" ? "Continue as Staff" : preferredRole ? "Switch to Staff" : "Staff Log in"),
      ),
    ),
  );
}

function RoleStartPage({ onChoose }) {
  return h(AuthLayout, null,
    h("section", { className: "top-content role-start-content" },
      h("h1", { className: "title role-start-title" }, "Welcome to Unnati Marble"),
      h("p", { className: "role-start-copy" }, "Choose how you want to continue."),
      h("div", { className: "role-options role-start-options" },
        h("button", { type: "button", className: "role-option role-admin", onClick: () => onChoose("admin") }, "Admin"),
        h("button", { type: "button", className: "role-option role-staff", onClick: () => onChoose("staff") }, "Staff"),
      ),
    ),
  );
}

function WorkspaceJoinDialog({ user, onClose, onJoined }) {
  const userId = String(user?.id || "");
  const [code, setCode] = React.useState("");
  const [busy, setBusy] = React.useState(false);
  const [message, setMessage] = React.useState("");
  const [workspace, setWorkspace] = React.useState(null);
  const [loading, setLoading] = React.useState(true);

  React.useEffect(() => {
    window.onWorkspaceResult = (callbackUserId, operation, payloadJson, resultMessage) => {
      if (callbackUserId !== userId) return;
      if (operation === "load") {
        setLoading(false);
        if (resultMessage) {
          setMessage(resultMessage);
          return;
        }
        try {
          const current = JSON.parse(payloadJson || "{}");
          setWorkspace(current);
          if (current.role === "member") setMessage("This account is already linked to the shared business.");
        } catch (_) {
          setMessage("Couldn't read the shared business details. You can still enter a join code.");
        }
        return;
      }
      if (operation !== "join") return;
      setBusy(false);
      if (resultMessage) {
        setMessage(resultMessage);
        return;
      }
      setMessage("This account is now linked. Continue to staff sign in.");
      onJoined?.();
    };
    if (window.AppAuth?.loadWorkspace) window.AppAuth.loadWorkspace(userId);
    else {
      setLoading(false);
      setMessage("Shared business linking is available in the Android app.");
    }
    return () => { delete window.onWorkspaceResult; };
  }, [userId]);

  const join = () => {
    const compactCode = code.replace(/[\s-]/g, "");
    if (!/^[A-F0-9]{20}$/i.test(compactCode)) {
      setMessage("Enter the full 20-character join code from the main phone.");
      return;
    }
    if (!window.AppAuth?.loadBranchCloudData || !window.AppAuth?.joinWorkspace) {
      setMessage("Workspace linking is available in the Android app.");
      return;
    }
    setBusy(true);
    setMessage("Joining the shared business…");
    for (const branch of BRANCHES) {
      window.AppAuth.loadBranchCloudData(userId, branch.id, JSON.stringify(readBranchCloudSnapshot(branch.id)));
    }
    window.AppAuth.joinWorkspace(userId, compactCode);
  };

  const linked = workspace?.role === "member";

  return h("div", { className: "role-backdrop", onClick: (event) => { if (event.target === event.currentTarget && !busy) onClose(); } },
    h("section", { className: "role-dialog workspace-join-dialog", role: "dialog", "aria-modal": "true", "aria-labelledby": "workspace-join-title" },
      h("h2", { className: "role-dialog-title", id: "workspace-join-title" }, linked ? "Shared business linked" : "Link this phone"),
      linked
        ? h("p", { className: "role-dialog-copy" }, `This account is linked to ${workspace?.owner_name || "the shared business"}. Continue to staff sign in.`)
        : h("p", { className: "role-dialog-copy" }, "Enter the join code created on the main phone. This account will keep its own mobile number and password."),
      loading ? h("p", { className: "workspace-status", role: "status" }, "Checking shared business link…") : null,
      !linked ? h("label", { className: "workspace-code-field" },
        h("span", null, "20-character join code"),
        h("input", { type: "text", value: code, maxLength: 23, autoCapitalize: "characters", autoCorrect: "off", spellCheck: false, placeholder: "AB12 CD34 …", onChange: (event) => setCode(event.target.value.toUpperCase()) }),
      ) : null,
      message ? h("p", { className: "workspace-status", role: "status" }, message) : null,
      h("div", { className: "workspace-join-actions" },
        linked
          ? h("button", { type: "button", className: "role-option role-admin", onClick: onJoined }, "Continue as Staff")
          : h("button", { type: "button", className: "role-option role-admin", disabled: busy || loading, onClick: join }, busy ? "Please wait…" : "Join business"),
        h("button", { type: "button", className: "text-link modal-skip", disabled: busy, onClick: onClose }, "Back to role selection"),
      ),
    ),
  );
}

const BRANCHES = [
  { id: "chhatarpur", name: "Chhatarpur Branch" },
  { id: "hariarganj", name: "Hariarganj Branch" },
  { id: "japla", name: "Japla Branch" },
];

function BranchChooser({ currentBranchId, onChoose, staffView = false }) {
  return h("div", { className: "role-backdrop branch-backdrop" },
    h("section", {
      className: "role-dialog branch-dialog",
      role: "dialog",
      "aria-modal": "true",
      "aria-labelledby": "branch-dialog-title",
    },
      h("h2", { className: "role-dialog-title", id: "branch-dialog-title" }, "Choose a branch"),
      h("p", { className: "role-dialog-copy" }, staffView ? "Select a branch to view its stock summary. Staff access is read-only." : "Open the dashboard for one branch. Its inventory stays separate."),
      h("div", { className: "branch-options" }, BRANCHES.map((branch) => h("button", {
        type: "button",
        key: branch.id,
        className: currentBranchId === branch.id ? "branch-option selected" : "branch-option",
        onClick: () => onChoose(branch.id),
      },
        h(Icon, { name: "branch", size: 23 }),
        h("span", null, branch.name),
        currentBranchId === branch.id ? h(Icon, { name: "check", size: 21 }) : null,
      ))),
    ),
  );
}

function AdminCodeDialog({ notice, onSubmit, onCancel }) {
  const [code, setCode] = React.useState("");
  return h("div", { className: "role-backdrop" },
    h("section", {
      className: "role-dialog",
      role: "dialog",
      "aria-modal": "true",
      "aria-labelledby": "admin-code-title",
    },
      h("h2", { className: "role-dialog-title", id: "admin-code-title" }, "Admin access code"),
      h("p", { className: "role-dialog-copy" }, "Enter the six-digit code to continue as Admin."),
      h("div", { className: "code-fields" },
        h(CodeField, { label: "Admin code", value: code, onChange: setCode, autoComplete: "off" }),
      ),
      notice ? h("p", { className: "notice validation", role: "alert" }, notice) : null,
      h("div", { className: "role-options modal-actions" },
        h("button", {
          type: "button",
          className: "role-option role-admin",
          disabled: code.length !== 6,
          onClick: () => { onSubmit(code); setCode(""); },
        }, "Continue as Admin"),
        h("button", { type: "button", className: "text-link modal-skip", onClick: onCancel }, "Back"),
      ),
    ),
  );
}

function SignedInPage({ user, role, quickMethod, onChangeRole, onSetQuickLogin, onLogOut }) {
  const methodLabel = quickMethod === "passcode"
    ? "6-digit passcode"
    : quickMethod === "fingerprint" ? (role === "admin" ? "Account password" : "Fingerprint") : "Not set up";
  return h(AuthLayout, null,
    h("section", { className: "top-content" },
      h("h1", { className: "title" }, "You're logged in"),
      h("p", { className: "signed-in-account" }, user.email || user.name || "Your account"),
      h("p", { className: "signed-in-role" }, role === "admin" ? "Admin" : "Staff"),
      h("p", { className: "quick-login-state" }, `Quick login: ${methodLabel}`),
    ),
    h("section", { className: "bottom-actions" },
      h("button", { type: "button", className: "continue-button", onClick: onSetQuickLogin }, role === "admin" ? "Set up 6-digit passcode" : "Set up passcode or fingerprint"),
      h("button", { type: "button", className: "secondary-button", onClick: onChangeRole }, "Change role"),
      h("button", { type: "button", className: "text-link return-login", onClick: onLogOut }, "Log out"),
    ),
  );
}

function DashboardDialog({ title, children, onClose, className = "" }) {
  return h("div", {
    className: `dashboard-dialog-backdrop${className ? ` ${className}-backdrop` : ""}`,
    role: "presentation",
    onClick: (event) => { if (event.target === event.currentTarget) onClose(); },
  },
    h("section", {
      className: `dashboard-dialog${className ? ` ${className}` : ""}`,
      role: "dialog",
      "aria-modal": "true",
      "aria-label": title,
    },
      h("div", { className: "dashboard-dialog-head" },
        h("h2", null, title),
        h("button", { type: "button", className: "icon-button dialog-close", "aria-label": "Close", onClick: onClose }, h("span", { className: "close-mark" }, "×")),
      ),
      h("div", { className: "dashboard-dialog-content" }, children),
    ),
  );
}

function ConfirmActionDialog({ title, message, confirmLabel = "Delete", busy = false, error = "", onCancel, onConfirm }) {
  return h("div", { className: "delete-confirm-backdrop" },
    h("section", { className: "delete-confirm-dialog", role: "alertdialog", "aria-modal": "true", "aria-label": title },
      h("h2", null, title),
      h("p", null, message),
      error ? h("p", { className: "delete-confirm-error", role: "alert" }, error) : null,
      h("div", { className: "delete-confirm-actions" },
        h("button", { type: "button", disabled: busy, onClick: onCancel }, "Cancel"),
        h("button", { type: "button", className: "delete-confirm-primary", disabled: busy, onClick: onConfirm }, busy ? "Deleting…" : confirmLabel),
      ),
    ),
  );
}

const BILL_TEMPLATES = [
  { id: "classic_blue", name: "Classic Blue", description: "Clean, centred business header", accent: "#2162dc", soft: "#eef4ff" },
  { id: "marble_gold", name: "Marble Gold", description: "Gold details with a dark title", accent: "#b78124", soft: "#fbf4e6" },
  { id: "teal_ledger", name: "Teal Ledger", description: "Compact ledger-style table", accent: "#00838a", soft: "#e9f7f6" },
  { id: "emerald", name: "Emerald", description: "Fresh green heading and rows", accent: "#2f7d4a", soft: "#edf7f0" },
  { id: "burgundy", name: "Burgundy", description: "Formal red and cream layout", accent: "#8b2f4a", soft: "#faeff2" },
  { id: "slate", name: "Slate Minimal", description: "Quiet grey lines and open space", accent: "#59636e", soft: "#f1f3f5" },
  { id: "indigo", name: "Indigo", description: "Deep indigo title panel", accent: "#5144a0", soft: "#f2f0ff" },
  { id: "terracotta", name: "Terracotta", description: "Warm clay accents", accent: "#b95838", soft: "#fcf0ea" },
  { id: "forest", name: "Forest", description: "Dark green with soft panels", accent: "#386c55", soft: "#edf5ef" },
  { id: "monochrome", name: "Monochrome", description: "Black-and-white print friendly", accent: "#30343a", soft: "#f3f4f5" },
];

function billTemplateName(templateId) {
  return BILL_TEMPLATES.find((template) => template.id === templateId)?.name || BILL_TEMPLATES[1].name;
}

function savedDocumentTemplate() {
  try {
    const saved = window.localStorage.getItem("unnati.billTemplate");
    return BILL_TEMPLATES.some((template) => template.id === saved) ? saved : "marble_gold";
  } catch (_) {
    return "marble_gold";
  }
}

function BillTemplatePicker({ selected, onSelect }) {
  return h("div", { className: "bill-template-picker" },
    h("p", { className: "dialog-copy" }, "This default is used for bills, invoices, stock summaries and other PDF, print and image exports."),
    h("div", { className: "bill-template-grid" }, BILL_TEMPLATES.map((template) => h("button", {
      type: "button",
      key: template.id,
      className: selected === template.id ? "bill-template-option selected" : "bill-template-option",
      style: { "--template-accent": template.accent, "--template-soft": template.soft },
      "aria-pressed": selected === template.id,
      onClick: () => onSelect(template.id),
    },
      h("span", { className: "bill-template-preview", "data-template": template.id },
        h("span", { className: "bill-preview-mark" }),
        h("span", { className: "bill-preview-title" }, "UNNATI MARBLE"),
        h("span", { className: "bill-preview-subtitle" }, "INVOICE · 01-Apr-26"),
        h("span", { className: "bill-preview-table" },
          h("i", null), h("i", null), h("i", null),
        ),
        h("span", { className: "bill-preview-total" }),
      ),
      h("strong", null, template.name),
      h("span", { className: "bill-template-description" }, template.description),
      selected === template.id ? h("span", { className: "bill-template-selected" }, "Selected") : null,
    ))),
  );
}

const QUICK_ACTIONS = [
  { id: "sales-order", label: "Sales Order", icon: "clipboard" },
  { id: "invoice", label: "Invoice", icon: "invoice" },
  { id: "quotation", label: "Quotation", icon: "quotation" },
  { id: "bill", label: "Bill", icon: "bill" },
];

const DASHBOARD_TABS = [
  { id: "home", label: "Home", icon: "home" },
  { id: "transactions", label: "Transactions", icon: "transactions" },
  { id: "masters", label: "Masters", icon: "masters" },
  { id: "reports", label: "Reports", icon: "reports" },
];

function formatPeriod(offset = 0) {
  const today = new Date();
  const first = new Date(today.getFullYear(), today.getMonth() + offset, 1);
  const last = new Date(first.getFullYear(), first.getMonth() + 1, 0);
  const format = (date) => `${String(date.getDate()).padStart(2, "0")}-${date.toLocaleString("en-IN", { month: "short" })}-${String(date.getFullYear()).slice(-2)}`;
  return `${format(first)} - ${format(last)}`;
}

function SalesAnalysisPage({ branch, initialPeriodOffset, cloudDataVersion, onBack, onOpenDocument }) {
  const [periodOffset, setPeriodOffset] = React.useState(initialPeriodOffset || 0);
  const [filters, setFilters] = React.useState({ type: "Invoice", account: "All Accounts", item: "All Items" });
  const [filterDialog, setFilterDialog] = React.useState(null);
  const branchId = branch?.id || "no-branch";
  const [orders, setOrders] = React.useState(() => readLocalList(`unnati.salesOrders.${branchId}`));
  const [invoices, setInvoices] = React.useState(() => readLocalList(`unnati.invoices.${branchId}`));
  const [quotations, setQuotations] = React.useState(() => readLocalList(`unnati.quotations.${branchId}`));
  const [bills, setBills] = React.useState(() => readLocalList(`unnati.bills.${branchId}`));

  React.useEffect(() => {
    setOrders(readLocalList(`unnati.salesOrders.${branchId}`));
    setInvoices(readLocalList(`unnati.invoices.${branchId}`));
    setQuotations(readLocalList(`unnati.quotations.${branchId}`));
    setBills(readLocalList(`unnati.bills.${branchId}`));
  }, [branchId, cloudDataVersion]);

  React.useEffect(() => {
    window.handleSalesAnalysisBack = () => {
      if (!filterDialog) return false;
      setFilterDialog(null);
      return true;
    };
    return () => { delete window.handleSalesAnalysisBack; };
  }, [filterDialog]);

  const openFilter = (key, title, options) => setFilterDialog({ key, title, options });
  const chooseFilter = (value) => {
    if (filterDialog?.key === "period") setPeriodOffset(value === "This month" ? 0 : -1);
    else if (filterDialog) setFilters((current) => ({ ...current, [filterDialog.key]: value }));
    setFilterDialog(null);
  };
  const filterItems = [
    { key: "type", label: filters.type, title: "Entry type", options: ["Invoice", "Sales Order", "Quotation", "Bill"] },
    { key: "account", label: filters.account, title: "Account", options: ["All Accounts"] },
    { key: "item", label: filters.item, title: "Item", options: ["All Items"] },
  ];
  const selectedMonth = new Date(new Date().getFullYear(), new Date().getMonth() + periodOffset, 1);
  const sourceEntries = filters.type === "Sales Order" ? orders : filters.type === "Invoice" ? invoices : filters.type === "Quotation" ? quotations : filters.type === "Bill" ? bills : [];
  const saleEntries = sourceEntries
    .filter((order) => {
      const date = new Date(`${order.date}T00:00:00`);
      return !Number.isNaN(date.getTime()) && date.getFullYear() === selectedMonth.getFullYear() && date.getMonth() === selectedMonth.getMonth();
    }).map((order) => ({
      id: order.id,
      type: filters.type,
      record: order,
      number: order.number,
      date: orderDateLabel(order.date),
      account: order.customer?.name || order.account?.name || "Customer",
      amount: Number(order.total || 0),
      quantity: Number(order.quantity || 0),
      tax: 0,
    }));
  const totalSales = saleEntries.reduce((sum, sale) => sum + sale.amount, 0);
  const exportSales = () => openDocumentExport(
    "Sales Analysis",
    `${branch?.name || "Branch"} · ${formatPeriod(periodOffset)}`,
    ["Type", "Number", "Date", "Account", "Quantity", "Amount", "Tax"],
    saleEntries.map((sale) => [sale.type, sale.number, sale.date, sale.account, sale.quantity, `₹${sale.amount.toFixed(2)}`, `₹${sale.tax.toFixed(2)}`]),
  );

  return h("main", { className: "sales-analysis-page" },
    h("header", { className: "sales-analysis-header" },
      h("div", { className: "sales-analysis-topline" },
        h("button", { type: "button", className: "sales-back-button", "aria-label": "Back to dashboard", onClick: onBack }, h(Icon, { name: "chevron-right", size: 22, className: "sales-back-icon" })),
        h("h1", null, "Sales Analysis"),
        h("button", { type: "button", className: "sales-back-button sales-export-button", "aria-label": "Save, share or print report", onClick: exportSales }, h(Icon, { name: "share", size: 21 })),
      ),
      h("p", { className: "sales-branch-label" }, branch?.name || "Choose branch"),
      h("button", { type: "button", className: "sales-date-range", onClick: () => openFilter("period", "Date range", ["This month", "Previous month"]) },
        h(Icon, { name: "calendar", size: 18 }), formatPeriod(periodOffset), h(Icon, { name: "chevron-down", size: 16 }),
      ),
      h("div", { className: "sales-filter-row" }, filterItems.map((filter, index) => h("button", {
        type: "button",
        key: filter.key,
        className: index === 0 ? "sales-filter invoice-filter" : "sales-filter",
        onClick: () => openFilter(filter.key, filter.title, filter.options),
      }, filter.label, h(Icon, { name: "chevron-down", size: 16 })))),
    ),
    h("section", { className: "sales-analysis-list", "aria-label": "Sales entries" },
      saleEntries.length
        ? saleEntries.map((sale) => h("button", { type: "button", className: `sale-entry-card${filters.type === "Invoice" ? (sale.record.paymentStatus === "paid" ? " invoice-paid" : " invoice-unpaid") : ""}`, key: sale.id, onClick: () => onOpenDocument?.(filters.type === "Sales Order" ? "sales-order" : filters.type.toLowerCase(), sale.record), "aria-label": `Open ${filters.type} ${sale.number}` },
            h("div", { className: "sale-entry-top" },
              h("div", null,
                h("span", null, `${sale.number} | ${sale.date}`),
                filters.type === "Invoice" ? h("span", { className: `invoice-payment-chip ${sale.record.paymentStatus === "paid" ? "is-paid" : "is-unpaid"}` }, sale.record.paymentStatus === "paid" ? "Paid" : "Unpaid") : null,
                h("strong", null, sale.account),
                sale.record.convertedToInvoiceNumber ? h("span", { className: "sale-entry-converted" }, `Converted to Invoice ${sale.record.convertedToInvoiceNumber}`) : null,
              ),
              h("strong", { className: "sale-entry-amount" }, `₹${sale.amount.toFixed(2)}`),
            ),
            h("div", { className: "sale-entry-details" },
              h("span", null, "Total Quantity"), h("strong", null, sale.quantity.toFixed(2)),
              h("span", null, "Sales Amount"), h("strong", null, `₹${sale.amount.toFixed(2)}`),
              h("span", null, "Tax Amount"), h("strong", null, `₹${sale.tax.toFixed(2)}`),
            ),
          ))
        : h("div", { className: "sales-empty-state" },
            h(Icon, { name: "empty-doc", size: 62, strokeWidth: 1.3 }),
            h("strong", null, filters.type === "Sales Order" ? "No sales orders yet" : filters.type === "Invoice" ? "No invoices yet" : filters.type === "Quotation" ? "No quotations yet" : filters.type === "Bill" ? "No bills yet" : "No sale entries yet"),
            h("p", null, `Saved ${filters.type.toLowerCase()} records for this branch and month will appear here.`),
          ),
    ),
    h("footer", { className: "sales-total-bar" },
      h("div", null, h("strong", null, filters.type === "Bill" ? "Total Bills" : "Total Sales"), h("span", null, `${filters.type} · ${branch?.name || "No branch"}`)),
      h("strong", { className: "sales-total-value" }, `₹${totalSales.toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`),
    ),
    filterDialog ? h(DashboardDialog, { title: filterDialog.title, onClose: () => setFilterDialog(null) },
      h("div", { className: "period-options" }, filterDialog.options.map((option) => h("button", {
        type: "button",
        key: option,
        className: (filterDialog.key === "period" ? option === (periodOffset === 0 ? "This month" : "Previous month") : option === filters[filterDialog.key]) ? "period-option selected" : "period-option",
        onClick: () => chooseFilter(option),
      }, option))),
    ) : null,
  );
}

function TodaySalesPage({ branch, cloudDataVersion, onBack, onOpenDocument }) {
  const branchId = branch?.id || "no-branch";
  const [invoices, setInvoices] = React.useState(() => readLocalList(`unnati.invoices.${branchId}`));
  const today = localDateValue();

  React.useEffect(() => {
    setInvoices(readLocalList(`unnati.invoices.${branchId}`));
  }, [branchId, cloudDataVersion]);

  const todayInvoices = invoices.filter((invoice) => invoiceDateValue(invoice) === today);
  const total = todayInvoices.reduce((sum, invoice) => sum + Number(invoice.total || 0), 0);

  return h("main", { className: "sales-analysis-page" },
    h("header", { className: "sales-analysis-header" },
      h("div", { className: "sales-analysis-topline" },
        h("button", { type: "button", className: "sales-back-button", "aria-label": "Back to dashboard", onClick: onBack }, h(Icon, { name: "chevron-right", size: 22, className: "sales-back-icon" })),
        h("h1", null, "Today’s Sales"),
        h("span", { className: "sales-header-spacer" }),
      ),
      h("p", { className: "sales-branch-label" }, `${branch?.name || "Choose branch"} · ${orderDateLabel(today)}`),
    ),
    h("section", { className: "sales-analysis-list", "aria-label": "Today's invoices" },
      todayInvoices.length
        ? todayInvoices.map((invoice) => h("button", {
            type: "button",
            className: `sale-entry-card${invoice.paymentStatus === "paid" ? " invoice-paid" : " invoice-unpaid"}`,
            key: invoice.id,
            onClick: () => onOpenDocument?.("invoice", invoice),
            "aria-label": `Open invoice ${invoice.number || ""}`,
          },
            h("div", { className: "sale-entry-top" },
              h("div", null,
                h("span", null, `${invoice.number || "Invoice"} | ${orderDateLabel(invoiceDateValue(invoice))}`),
                h("span", { className: `invoice-payment-chip ${invoice.paymentStatus === "paid" ? "is-paid" : "is-unpaid"}` }, invoice.paymentStatus === "paid" ? "Paid" : "Unpaid"),
                h("strong", null, invoice.customer?.name || invoice.account?.name || "Customer"),
              ),
              h("strong", { className: "sale-entry-amount" }, `₹${Number(invoice.total || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`),
            ),
            h("div", { className: "sale-entry-details" },
              h("span", null, "Total Quantity"), h("strong", null, Number(invoice.quantity || 0).toFixed(2)),
              h("span", null, "Sales Amount"), h("strong", null, `₹${Number(invoice.total || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`),
            ),
          ))
        : h("div", { className: "sales-empty-state" },
            h(Icon, { name: "empty-doc", size: 62, strokeWidth: 1.3 }),
            h("strong", null, "No sales today"),
            h("p", null, "Invoices dated today will appear here."),
          ),
    ),
    h("footer", { className: "sales-total-bar" },
      h("div", null, h("strong", null, "Today’s Total"), h("span", null, `${todayInvoices.length} ${todayInvoices.length === 1 ? "invoice" : "invoices"} · ${branch?.name || "No branch"}`)),
      h("strong", { className: "sales-total-value" }, `₹${total.toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`),
    ),
  );
}

function BankCashPage({ branch, initialFilter = "all", initialType = "bank", cloudDataVersion, onBack }) {
  const storageKey = `unnati.bankCash.${branch?.id || "no-branch"}`;
  const [accounts, setAccounts] = React.useState([]);
  const [activeFilter, setActiveFilter] = React.useState(initialFilter);
  const [sortOrder, setSortOrder] = React.useState("recent");
  const [searchOpen, setSearchOpen] = React.useState(false);
  const [query, setQuery] = React.useState("");
  const [dialog, setDialog] = React.useState(null);
  const [accountName, setAccountName] = React.useState("");
  const [accountType, setAccountType] = React.useState("bank");
  const [location, setLocation] = React.useState("");
  const [openingBalance, setOpeningBalance] = React.useState("");
  const [formError, setFormError] = React.useState("");
  const [bannerVisible, setBannerVisible] = React.useState(true);

  React.useEffect(() => {
    try {
      const saved = JSON.parse(window.localStorage.getItem(storageKey) || "[]");
      setAccounts(Array.isArray(saved) ? saved : []);
    } catch (_) {
      setAccounts([]);
    }
  }, [storageKey, cloudDataVersion]);

  React.useEffect(() => {
    window.handleBankCashBack = () => {
      if (!dialog) return false;
      setDialog(null);
      return true;
    };
    return () => { delete window.handleBankCashBack; };
  }, [dialog]);

  const formatAmount = (value) => Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
  const saveAccounts = (nextAccounts) => {
    try {
      saveLocalData(storageKey, JSON.stringify(nextAccounts));
      setAccounts(nextAccounts);
      return true;
    } catch (_) {
      setFormError("Couldn't save this account on the phone. Check available storage and try again.");
      return false;
    }
  };
  const openCreate = () => {
    setAccountName("");
    setAccountType(initialType);
    setLocation("");
    setOpeningBalance("");
    setFormError("");
    setDialog({ kind: "create" });
  };
  const createAccount = () => {
    const name = accountName.trim();
    const amount = Number(openingBalance || 0);
    if (!name) return setFormError("Enter an account name.");
    if (!Number.isFinite(amount) || amount < 0) return setFormError("Enter a valid opening balance.");
    const next = [{
      id: `${Date.now()}-${Math.random().toString(36).slice(2, 7)}`,
      name,
      type: accountType,
      location: location.trim(),
      balance: amount,
      createdAt: new Date().toISOString(),
    }, ...accounts];
    if (!saveAccounts(next)) return;
    setActiveFilter("all");
    setQuery("");
    setSearchOpen(false);
    setDialog(null);
  };
  const deleteAccount = (id) => {
    if (saveAccounts(accounts.filter((account) => account.id !== id))) setDialog(null);
  };

  const bankTotal = accounts.filter((account) => account.type === "bank").reduce((sum, account) => sum + Number(account.balance || 0), 0);
  const cashTotal = accounts.filter((account) => account.type === "cash").reduce((sum, account) => sum + Number(account.balance || 0), 0);
  const shownAccounts = accounts
    .filter((account) => activeFilter === "all" || account.type === activeFilter)
    .filter((account) => `${account.name} ${account.location || ""}`.toLowerCase().includes(query.trim().toLowerCase()))
    .sort((left, right) => sortOrder === "name"
      ? left.name.localeCompare(right.name)
      : sortOrder === "balance"
        ? Number(right.balance || 0) - Number(left.balance || 0)
        : String(right.createdAt || "").localeCompare(String(left.createdAt || "")));

  const formContent = h("div", { className: "account-form" },
    h("label", { className: "account-form-field" }, h("span", null, "Account name"), h("input", {
      type: "text", value: accountName, maxLength: 80, placeholder: "For example, Cash in hand", onChange: (event) => setAccountName(event.target.value),
    })),
    h("div", { className: "account-form-field" },
      h("span", null, "Account type"),
      h("div", { className: "account-type-options" },
        h("button", { type: "button", className: accountType === "bank" ? "account-type-option selected" : "account-type-option", onClick: () => setAccountType("bank") }, "Bank"),
        h("button", { type: "button", className: accountType === "cash" ? "account-type-option selected" : "account-type-option", onClick: () => setAccountType("cash") }, "Cash"),
      ),
    ),
    h("label", { className: "account-form-field" }, h("span", null, "Location (optional)"), h("input", {
      type: "text", value: location, maxLength: 80, placeholder: "City or branch location", onChange: (event) => setLocation(event.target.value),
    })),
    h("label", { className: "account-form-field" }, h("span", null, "Opening balance (₹)"), h("input", {
      type: "number", inputMode: "decimal", min: "0", step: "0.01", value: openingBalance, placeholder: "0.00", onChange: (event) => setOpeningBalance(event.target.value),
    })),
    h("p", { className: "account-storage-note" }, `Saved for this account · ${branch?.name || "this branch"}.`),
    formError ? h("p", { className: "notice validation", role: "alert" }, formError) : null,
    h("div", { className: "account-form-actions" },
      h("button", { type: "button", className: "secondary-button account-cancel", onClick: () => setDialog(null) }, "Cancel"),
      h("button", { type: "button", className: "continue-button account-save", onClick: createAccount }, "Save account"),
    ),
  );

  return h("main", { className: "bank-cash-page" },
    h("header", { className: "bank-cash-header" },
      h("div", { className: "bank-cash-topline" },
        h("button", { type: "button", className: "sales-back-button", "aria-label": "Back to dashboard", onClick: onBack }, h(Icon, { name: "chevron-right", size: 22, className: "sales-back-icon" })),
        h("div", { className: "bank-cash-title-wrap" }, h("h1", null, "Bank/Cash"), h("span", null, branch?.name || "Choose branch")),
        h("button", { type: "button", className: "bank-cash-filter-button", "aria-label": "Sort accounts", onClick: () => setDialog({ kind: "sort" }) }, h(Icon, { name: "filter", size: 21 })),
      ),
      h("div", { className: "bank-cash-tabs", role: "tablist", "aria-label": "Account type" },
        h("button", { type: "button", role: "tab", "aria-selected": activeFilter === "all", className: activeFilter === "all" ? "bank-cash-tab selected all-tab" : "bank-cash-tab all-tab", onClick: () => setActiveFilter("all") }, "All", h("span", null, accounts.length)),
        h("button", { type: "button", role: "tab", "aria-selected": activeFilter === "bank", className: activeFilter === "bank" ? "bank-cash-tab selected" : "bank-cash-tab", onClick: () => setActiveFilter("bank") }, "Bank"),
        h("button", { type: "button", role: "tab", "aria-selected": activeFilter === "cash", className: activeFilter === "cash" ? "bank-cash-tab selected" : "bank-cash-tab", onClick: () => setActiveFilter("cash") }, "Cash"),
      ),
      bannerVisible ? h("div", { className: "bank-cash-info-banner" },
        h("div", null, h("strong", null, "Branch balances"), h("span", null, "Add cash or bank accounts to track this branch.")),
        h("button", { type: "button", className: "bank-banner-action", onClick: openCreate }, "Add account"),
        h("button", { type: "button", className: "bank-banner-close", "aria-label": "Dismiss", onClick: () => setBannerVisible(false) }, "×"),
      ) : null,
    ),
    h("section", { className: "bank-balance-summary" },
      h("div", null, h("span", null, "Amount in Bank"), h("strong", null, `₹${formatAmount(bankTotal)} ${bankTotal < 0 ? "Cr." : "Dr."}`)),
      h("div", null, h("span", null, "Cash in Hand"), h("strong", null, `₹${formatAmount(cashTotal)} ${cashTotal < 0 ? "Cr." : "Dr."}`)),
      h("button", { type: "button", className: "bank-search-button", "aria-label": searchOpen ? "Close search" : "Search accounts", onClick: () => { setSearchOpen((open) => !open); setQuery(""); } }, searchOpen ? h("span", { className: "close-mark" }, "×") : h(Icon, { name: "search", size: 22 })),
    ),
    searchOpen ? h("div", { className: "bank-search-row" }, h(Icon, { name: "search", size: 19 }), h("input", { type: "search", autoFocus: true, placeholder: "Search bank or cash accounts", value: query, onChange: (event) => setQuery(event.target.value) })) : null,
    h("section", { className: "bank-account-list", "aria-label": "Bank and cash accounts" },
      shownAccounts.length
        ? shownAccounts.map((account) => h("article", { className: "bank-account-card", key: account.id },
            h("div", { className: "bank-account-info" },
              h("strong", null, account.name),
              account.location ? h("span", { className: "bank-account-location" }, account.location) : null,
              h("span", null, account.type === "cash" ? "Cash in hand" : "Bank account"),
              h("span", null, `Opening balance · ${new Date(account.createdAt).toLocaleDateString("en-IN")}`),
            ),
            h("div", { className: "bank-account-value" },
              h("strong", null, `₹${formatAmount(account.balance)}`),
              h("span", null, Number(account.balance) < 0 ? "Cr." : "Dr."),
            ),
            h("button", { type: "button", className: "bank-account-more", "aria-label": `Delete ${account.name}`, onClick: () => { setFormError(""); setDialog({ kind: "delete", account }); } }, h(Icon, { name: "more", size: 21 })),
          ))
        : h("div", { className: "bank-account-empty" },
            h("div", { className: "bank-empty-symbol" }, h(Icon, { name: "masters", size: 38, strokeWidth: 1.5 })),
            h("strong", null, query ? "No matching accounts" : activeFilter === "bank" ? "No bank accounts yet" : activeFilter === "cash" ? "No cash accounts yet" : "No bank or cash accounts yet"),
            h("p", null, query ? "Try another account name or location." : "Add an account to see its balance here."),
          ),
      h(PoweredByFooter),
    ),
    h("button", { type: "button", className: "bank-create-button", onClick: openCreate }, h("span", { className: "bank-create-plus" }, h(Icon, { name: "plus", size: 19, strokeWidth: 2.6 })), "Create New"),
    dialog?.kind === "create" ? h(DashboardDialog, { title: "Add account", onClose: () => setDialog(null) }, formContent) : null,
    dialog?.kind === "sort" ? h(DashboardDialog, { title: "Sort accounts", onClose: () => setDialog(null) },
      h("div", { className: "period-options" }, [
        ["recent", "Recently added"], ["name", "Name: A to Z"], ["balance", "Highest balance"],
      ].map(([value, label]) => h("button", { type: "button", key: value, className: sortOrder === value ? "period-option selected" : "period-option", onClick: () => { setSortOrder(value); setDialog(null); } }, label))),
    ) : null,
    dialog?.kind === "delete" ? h(DashboardDialog, { title: "Delete account?", onClose: () => setDialog(null) },
      h("p", { className: "dialog-copy" }, `Remove ${dialog.account.name} from ${branch?.name || "this branch"}?`),
      formError ? h("p", { className: "notice validation", role: "alert" }, formError) : null,
      h("div", { className: "account-form-actions" },
        h("button", { type: "button", className: "secondary-button account-cancel", onClick: () => setDialog(null) }, "Cancel"),
        h("button", { type: "button", className: "continue-button account-delete", onClick: () => deleteAccount(dialog.account.id) }, "Delete account"),
      ),
    ) : null,
  );
}

function readLocalList(key) {
  try {
    const saved = JSON.parse(window.localStorage.getItem(key) || "[]");
    return Array.isArray(saved) ? saved : [];
  } catch (_) {
    return [];
  }
}

function branchProductCacheKey(userId, branchId) {
  return `unnati.branchProducts.cache.${String(userId || "guest")}.${String(branchId || "no-branch")}`;
}

function readBranchProductCache(userId, branchId) {
  return readLocalList(branchProductCacheKey(userId, branchId));
}

function saveBranchProductCache(userId, branchId, products) {
  try {
    window.localStorage.setItem(branchProductCacheKey(userId, branchId), JSON.stringify(products));
  } catch (_) {}
}

const CLOUD_DATA_OWNER_KEY = "unnati.cloudData.owner";
const LEGACY_GITHUB_OWNER_KEY = "unnati.githubSync.owner";
const CLOUD_DATA_NAMES = [
  "salesOrders", "invoices", "quotations", "bills", "customers", "vendors", "chartOfAccounts",
  "accountGroups", "transporters", "bankCash", "receivables", "payables", "customItemUnits", "itemCategories", "ledgerEntries",
];
const CLOUD_BRANCH_IDS = ["chhatarpur", "hariarganj", "japla"];
const CLOUD_DATA_KEY_PATTERN = /^unnati\.(salesOrders|invoices|quotations|bills|customers|vendors|chartOfAccounts|accountGroups|transporters|bankCash|receivables|payables|customItemUnits|itemCategories|ledgerEntries)\.(chhatarpur|hariarganj|japla)$/;

function cloudCacheKey(userId, storageKey) {
  return `unnati.cloudData.cache.${userId}.${storageKey}`;
}

function pendingCloudKey(userId, branchId, dataKey) {
  return `unnati.cloudData.pending.${userId}.${branchId}.${dataKey}`;
}

function sendPendingCloudData(ownerId, branchId, dataKey, pending) {
  if (!pending?.token || typeof pending.value !== "string" || !window.AppAuth?.saveCloudData) return false;
  const requestKey = `${ownerId}:${branchId}:${dataKey}`;
  const inFlight = window.cloudSaveInFlight || (window.cloudSaveInFlight = {});
  if (inFlight[requestKey] === pending.token) return false;
  inFlight[requestKey] = pending.token;
  try {
    window.AppAuth.saveCloudData(ownerId, branchId, dataKey, pending.value, pending.token);
    return true;
  } catch (_) {
    if (inFlight[requestKey] === pending.token) delete inFlight[requestKey];
    return false;
  }
}

function retryPendingCloudData(ownerId) {
  if (!ownerId || !window.AppAuth?.saveCloudData) return;
  for (const branchId of CLOUD_BRANCH_IDS) {
    for (const dataKey of CLOUD_DATA_NAMES) {
      let pending = null;
      try {
        pending = JSON.parse(window.localStorage.getItem(pendingCloudKey(ownerId, branchId, dataKey)) || "null");
      } catch (_) {}
      if (pending) sendPendingCloudData(ownerId, branchId, dataKey, pending);
    }
  }
}

function claimCloudDataOwner(userId) {
  const id = String(userId || "").trim();
  if (!id) return false;
  try {
    const currentOwner = window.localStorage.getItem(CLOUD_DATA_OWNER_KEY) || window.localStorage.getItem(LEGACY_GITHUB_OWNER_KEY) || "";
    if (currentOwner && currentOwner !== id) {
      const localKeys = Array.from({ length: window.localStorage.length }, (_, index) => window.localStorage.key(index))
        .filter((key) => key && CLOUD_DATA_KEY_PATTERN.test(key));
      localKeys.forEach((key) => {
        const value = window.localStorage.getItem(key);
        if (value != null) window.localStorage.setItem(cloudCacheKey(currentOwner, key), value);
        window.localStorage.removeItem(key);
      });
    }
    for (const branchId of CLOUD_BRANCH_IDS) {
      for (const dataKey of CLOUD_DATA_NAMES) {
        const storageKey = `unnati.${dataKey}.${branchId}`;
        const cached = window.localStorage.getItem(cloudCacheKey(id, storageKey));
        if (cached != null && (currentOwner !== id || window.localStorage.getItem(storageKey) == null)) {
          window.localStorage.setItem(storageKey, cached);
        }
      }
    }
    window.localStorage.setItem(CLOUD_DATA_OWNER_KEY, id);
    window.localStorage.removeItem(LEGACY_GITHUB_OWNER_KEY);
    return true;
  } catch (_) {
    return false;
  }
}

function syncLocalDataKey(key, value) {
  const ownerId = String(window.currentCloudDataOwner || "");
  if (!ownerId || !window.AppAuth?.saveCloudData) return;
  const match = String(key).match(CLOUD_DATA_KEY_PATTERN);
  if (!match) return;
  const token = `${Date.now()}-${Math.random().toString(36).slice(2, 10)}`;
  try {
    window.localStorage.setItem(pendingCloudKey(ownerId, match[2], match[1]), JSON.stringify({ token, value }));
    sendPendingCloudData(ownerId, match[2], match[1], { token, value });
  } catch (_) {
    // The local copy remains available if the cloud request cannot be queued.
  }
}

function saveLocalData(key, value) {
  window.localStorage.setItem(key, value);
  syncLocalDataKey(key, value);
  try {
    window.dispatchEvent(new CustomEvent("unnati:branch-data-changed", { detail: { key: String(key) } }));
  } catch (_) {}
}

function notifySalesOrderApprovalResult(orderId, branchId, success, message) {
  try {
    window.AppAuth?.salesOrderApprovalResult?.(String(orderId), String(branchId), Boolean(success), String(message || ""));
  } catch (_) {}
}

window.approveSalesOrderFromNotification = function (orderId, branchId, markPaid = false) {
  const id = String(orderId || "");
  const branch = String(branchId || "");
  const report = (success, message) => notifySalesOrderApprovalResult(id, branch, success, message);
  try {
    if (!CLOUD_BRANCH_IDS.includes(branch) || !id) {
      report(false, "This sales order is no longer available.");
      return;
    }
    const ordersKey = `unnati.salesOrders.${branch}`;
    const invoicesKey = `unnati.invoices.${branch}`;
    const orders = readLocalList(ordersKey);
    const order = orders.find((entry) => String(entry.id) === id);
    if (!order) {
      report(false, "Sales order not found on this phone. Sync the account and try again.");
      return;
    }
    const invoices = readLocalList(invoicesKey);
    const existingInvoice = invoices.find((entry) => String(entry.sourceSalesOrderId || "") === id);
    if (existingInvoice) {
      const repairedOrders = orders.map((entry) => String(entry.id) === id ? {
        ...entry,
        convertedToInvoiceId: existingInvoice.id,
        convertedToInvoiceNumber: existingInvoice.number || "",
        convertedAt: entry.convertedAt || existingInvoice.convertedAt || new Date().toISOString(),
      } : entry);
      saveLocalData(ordersKey, JSON.stringify(repairedOrders));
      report(true, `Invoice ${existingInvoice.number || ""} already exists. Current stock is updated.`.trim());
      return;
    }
    if (!order.account?.name || !Array.isArray(order.items) || !order.items.length) {
      report(false, "This order needs a customer and at least one item before it can become an invoice.");
      return;
    }
    const orderForInvoice = markPaid ? { ...order, paymentStatus: "paid" } : order;
    const lines = orderForInvoice.items.map((item) => ({ ...item }));
    if (lines.some((item) => {
      const quantity = Number(item.quantity);
      const rate = Number(item.rate);
      return !Number.isFinite(quantity) || quantity <= 0 || !Number.isFinite(rate) || rate < 0;
    })) {
      report(false, "Check the item quantities and rates in this order, then approve it again.");
      return;
    }
    let sequence = invoices.length + 1;
    const year = new Date().getFullYear();
    const prefix = `${String(year).slice(-2)}-${String(year + 1).slice(-2)}`;
    let invoiceNumber = `${sequence}/${prefix}`;
    while (invoices.some((entry) => String(entry.number || "") === invoiceNumber)) {
      sequence += 1;
      invoiceNumber = `${sequence}/${prefix}`;
    }
    const bankCashAccounts = readLocalList(`unnati.bankCash.${branch}`);
    const paymentAccount = bankCashAccounts.find((entry) => entry.type === "cash") || bankCashAccounts[0] || null;
    const now = new Date().toISOString();
    const invoiceId = `invoice-${id}-${Date.now()}`;
    const quantity = lines.reduce((sum, item) => sum + Number(item.quantity), 0);
    const subtotal = Number(orderForInvoice.subtotal ?? lines.reduce((sum, item) => sum + Number(item.quantity) * Number(item.rate), 0));
    const sundries = Array.isArray(orderForInvoice.sundries) ? orderForInvoice.sundries.map((item) => ({ ...item })) : [];
    const calculatedTotal = Math.max(0, subtotal + sundries.reduce((sum, item) => sum + (item.kind === "discount" ? -1 : 1) * Number(item.amount || 0), 0));
    const invoice = {
      ...orderForInvoice,
      id: invoiceId,
      branchId: branch,
      documentType: "invoice",
      number: invoiceNumber,
      date: order.date || localDateValue(),
      account: paymentAccount,
      customer: { ...order.account },
      items: lines,
      sundries,
      quantity,
      subtotal,
      total: Number(order.total ?? calculatedTotal),
      paymentStatus: orderForInvoice.paymentStatus === "paid" ? "paid" : "unpaid",
      sourceSalesOrderId: id,
      sourceSalesOrderNumber: order.number || "",
      convertedAt: now,
      createdAt: now,
      updatedAt: now,
    };
    const nextInvoices = [invoice, ...invoices];
    const nextOrders = orders.map((entry) => String(entry.id) === id ? {
      ...entry,
      ...(markPaid ? { paymentStatus: "paid" } : {}),
      convertedToInvoiceId: invoice.id,
      convertedToInvoiceNumber: invoice.number,
      convertedAt: now,
      updatedAt: now,
    } : entry);
    let invoiceWasSaved = false;
    try {
      saveLocalData(invoicesKey, JSON.stringify(nextInvoices));
      invoiceWasSaved = readLocalList(invoicesKey).some((entry) => String(entry.sourceSalesOrderId || "") === id);
      saveLocalData(ordersKey, JSON.stringify(nextOrders));
    } catch (_) {
      invoiceWasSaved = invoiceWasSaved || readLocalList(invoicesKey).some((entry) => String(entry.sourceSalesOrderId || "") === id);
      if (!invoiceWasSaved) throw _;
    }
    report(true, `Invoice ${invoice.number} created. Current stock is updated.`);
  } catch (_) {
    report(false, "Couldn't create the invoice on this phone. Open the app and try again.");
  }
};

function readBranchCloudSnapshot(branchId) {
  const snapshot = {};
  for (const dataKey of CLOUD_DATA_NAMES) {
    const value = window.localStorage.getItem(`unnati.${dataKey}.${branchId}`);
    if (value == null) continue;
    try {
      const parsed = JSON.parse(value);
      if (Array.isArray(parsed)) snapshot[dataKey] = parsed;
    } catch (_) {
      // Leave malformed local data untouched; it can be fixed on this phone.
    }
  }
  return snapshot;
}

function stableJson(value) {
  if (Array.isArray(value)) return `[${value.map(stableJson).join(",")}]`;
  if (value && typeof value === "object") {
    return `{${Object.keys(value).sort().map((key) => `${JSON.stringify(key)}:${stableJson(value[key])}`).join(",")}}`;
  }
  return JSON.stringify(value);
}

function openDocumentExport(title, subtitle, columns, rows, bill = null) {
  if (!window.AppAuth?.openExportMenu) return false;
  const payload = {
    title,
    subtitle: subtitle || "",
    templateId: bill?.templateId || savedDocumentTemplate(),
    columns: Array.isArray(columns) ? columns.map((value) => String(value ?? "")) : [],
    rows: Array.isArray(rows) ? rows.map((row) => Array.isArray(row) ? row.map((value) => String(value ?? "")) : [String(row ?? "")]) : [],
  };
  if (bill) payload.bill = bill;
  window.AppAuth.openExportMenu(JSON.stringify(payload));
  return true;
}

function billExportData(documentType, branch, order, templateId) {
  const items = Array.isArray(order?.items) ? order.items : [];
  const subtotal = Number(order?.subtotal ?? items.reduce((sum, item) => sum + Number(item.quantity || 0) * Number(item.rate || 0), 0));
  const sundries = (Array.isArray(order?.sundries) ? order.sundries : []).map((item) => ({
    name: item.name || "Adjustment",
    amount: Number(item.amount || 0),
    discount: item.kind === "discount",
  }));
  const calculatedTotal = Math.max(0, subtotal + sundries.reduce((sum, item) => sum + (item.discount ? -item.amount : item.amount), 0));
  return {
    templateId,
    documentType: documentType === "bill" ? "Purchase Bill" : "Invoice",
    number: order?.number || "",
    date: order?.date ? orderDateLabel(order.date) : "",
    sellerName: "UNNATI MARBLE & TILES",
    sellerAddress: [
      "KHATA NO-132, PLOT NO-229, KARMKALA, DALTONGANJ, PALAMU",
      `${branch?.name || "Chhatarpur"}, Palamu`,
      "Palamu, Jharkhand, India, 822113",
    ],
    sellerPhone: "+91 7569005335",
    sellerEmail: "prashantkumarjoyal@gmail.com",
    sellerGstin: "20MGCPS0013D2Z1",
    accountName: order?.customer?.name || order?.account?.name || order?.accountName || "Account",
    accountPhone: order?.customer?.phone || order?.account?.phone || "",
    accountAddress: order?.customer?.location || order?.account?.location || "",
    items: items.map((item) => ({
      name: item.name || "Item",
      quantity: Number(item.quantity || 0),
      unit: item.unit || "Nos.",
      rate: Number(item.rate || 0),
      amount: Number(item.quantity || 0) * Number(item.rate || 0),
    })),
    subtotal,
    total: Number(order?.total ?? calculatedTotal),
    sundries,
    notes: order?.notes || "",
    transporter: order?.transporter || "",
    ewayBill: order?.ewayBill || "",
  };
}

function documentExportRows(documentLabel, branch, order) {
  const rows = [
    ["Document", documentLabel],
    ["Number", order.number || ""],
    ["Date", order.date || ""],
    ["Account", order.customer?.name || order.account?.name || order.accountName || ""],
    ["Branch", branch?.name || ""],
    ["" , ""],
    ["Items", ""],
  ];
  (order.items || []).forEach((item) => rows.push([
    item.name || "Item",
    `${Number(item.quantity || 0)} ${item.unit || ""} × ₹${Number(item.rate || 0).toFixed(2)} = ₹${(Number(item.quantity || 0) * Number(item.rate || 0)).toFixed(2)}`,
  ]));
  (order.sundries || []).forEach((entry) => rows.push([entry.name || "Sundry", `${entry.kind === "discount" ? "−" : "+"} ₹${Number(entry.amount || 0).toFixed(2)}`]));
  rows.push(["Subtotal", `₹${Number(order.subtotal || 0).toFixed(2)}`], ["Total", `₹${Number(order.total || 0).toFixed(2)}`]);
  if (order.transporter) rows.push(["Transporter", order.transporter]);
  if (order.ewayBill) rows.push(["E-Way Bill", order.ewayBill]);
  if (order.notes) rows.push(["Notes", order.notes]);
  return rows;
}

function readBranchMasterList(listName, branchId = "no-branch") {
  const branchKey = `${listName}.${branchId || "no-branch"}`;
  const scopedRecords = readLocalList(branchKey);
  const migrationKey = `unnati.branchMasterMigration.${listName}`;
  try {
    if (branchId && branchId !== "no-branch" && !window.localStorage.getItem(migrationKey)) {
      const legacyRecords = readLocalList(listName);
      if (legacyRecords.length && !scopedRecords.length) {
        saveLocalData(branchKey, JSON.stringify(legacyRecords));
      }
      window.localStorage.setItem(migrationKey, "done");
      return legacyRecords.length && !scopedRecords.length ? legacyRecords : scopedRecords;
    }
  } catch (_) {
    return scopedRecords;
  }
  return scopedRecords;
}

function itemCategoryName(entry) {
  return typeof entry === "string" ? entry : String(entry?.name || entry?.label || "").trim();
}

function localDateValue(date = new Date()) {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

function invoiceDateValue(invoice) {
  const value = String(invoice?.date || invoice?.createdAt || "").trim();
  const dateOnly = value.match(/^(\d{4}-\d{2}-\d{2})/);
  if (dateOnly) return dateOnly[1];
  const parsed = new Date(value);
  return Number.isNaN(parsed.getTime()) ? "" : localDateValue(parsed);
}

function stockMovementPeriod(value) {
  const date = String(value || "").trim().match(/^(\d{4}-\d{2}-\d{2})/)?.[1];
  if (!date) return "prior";
  const month = localDateValue().slice(0, 7);
  return date.slice(0, 7) < month ? "prior" : date.slice(0, 7) === month ? "current" : "future";
}

function orderDateLabel(value) {
  const date = new Date(`${value}T00:00:00`);
  if (Number.isNaN(date.getTime())) return value;
  const day = String(date.getDate()).padStart(2, "0");
  const month = date.toLocaleString("en-IN", { month: "short" });
  return `${day}-${month}-${String(date.getFullYear()).slice(-2)}`;
}

const ITEM_UNITS = [
  { label: "Bags", code: "BAG" },
  { label: "Box", code: "BOX" },
  { label: "Crtn.", code: "CTN" },
  { label: "Dozen", code: "DOZ" },
  { label: "Gms.", code: "GMS" },
  { label: "Kgs.", code: "KGS" },
  { label: "Ltr.", code: "LTR" },
  { label: "Metre", code: "MTR" },
  { label: "N.A.", code: "OTH" },
  { label: "Nos.", code: "NOS" },
  { label: "Packs", code: "PAC" },
];

function itemNameKey(value) {
  return String(value || "").normalize("NFKC").trim().replace(/\s+/g, " ").toLowerCase();
}

function isLowBoxBagStock(product) {
  if (!product || product.item_type === "Service" || Number(product.stock_enabled) === 0) return false;
  const unit = String(product.unit || "").trim().toLowerCase();
  return /^(box|boxes|bag|bags)$/.test(unit) && Number(product.stock_qty || 0) < 5;
}

function SelectItemSheet({ products, loading, error, onBack, onCreateNew, onAddItems, getMaxQuantity }) {
  const [query, setQuery] = React.useState("");
  const [searchOpen, setSearchOpen] = React.useState(false);
  const [selected, setSelected] = React.useState({});
  const visibleProducts = products.filter((product) => product.name.toLowerCase().includes(query.trim().toLowerCase()));
  const selectedItems = products
    .filter((product) => Number(selected[String(product.id)] || 0) > 0 && Number(selected[String(product.id)]) <= getMaxQuantity(product))
    .map((product) => ({ ...product, selectedQuantity: Number(selected[String(product.id)]) }));
  const toggleProduct = (product) => setSelected((current) => {
    const next = { ...current };
    const key = String(product.id);
    if (next[key]) delete next[key];
    else {
      const max = getMaxQuantity(product);
      if (max <= 0) return current;
      next[key] = Number.isFinite(max) ? Math.min(1, max) : 1;
    }
    return next;
  });
  const changeQuantity = (product, delta) => setSelected((current) => {
    const key = String(product.id);
    const nextQuantity = Math.min(getMaxQuantity(product), Math.max(0, Number(current[key] || 0) + delta));
    const next = { ...current };
    if (nextQuantity === 0) delete next[key];
    else next[key] = nextQuantity;
    return next;
  });

  React.useEffect(() => {
    window.handleItemSheetBack = () => false;
    return () => { delete window.handleItemSheetBack; };
  }, []);

  return h("div", { className: "item-select-backdrop" },
    h("section", { className: "item-select-sheet", role: "dialog", "aria-modal": "true", "aria-label": "Select item" },
      h("div", { className: "item-sheet-handle" }, h("span")),
      h("header", { className: "item-sheet-header" },
        h("button", { type: "button", className: "sales-order-back item-sheet-back", "aria-label": "Back to sales entry", onClick: onBack }, h(Icon, { name: "chevron-right", size: 21, className: "sales-back-icon" })),
        h("h2", null, "Select Item"),
        h("button", { type: "button", className: "item-create-new", onClick: onCreateNew }, "Create New"),
      ),
      searchOpen ? h("label", { className: "item-search-field" }, h(Icon, { name: "search", size: 19 }), h("input", { type: "search", placeholder: "Search items", value: query, onChange: (event) => setQuery(event.target.value), autoFocus: true })) : null,
      h("div", { className: "item-select-list" },
        visibleProducts.length ? visibleProducts.map((product) => h("article", { className: `item-select-card${isLowBoxBagStock(product) ? " item-select-card-low-stock" : ""}`, key: product.id },
          h("strong", { className: "item-select-name" }, product.name),
          product.size ? h("p", { className: "item-select-prices" }, `Size · ${product.size}`) : null,
          h("p", { className: "item-select-prices" }, `MRP - ₹${Number(product.mrp || 0).toFixed(2)} | Sale Price - ₹${Number(product.sale_price || 0).toFixed(2)}`),
          Object.prototype.hasOwnProperty.call(selected, String(product.id))
            ? h("div", { className: "item-select-quantity", "aria-label": `Quantity for ${product.name}` },
                h("button", { type: "button", "aria-label": `Decrease ${product.name} quantity`, onClick: () => changeQuantity(product, -1) }, "−"),
                h("input", {
                  type: "number",
                  min: "0.01",
                  max: Number.isFinite(getMaxQuantity(product)) ? String(getMaxQuantity(product)) : undefined,
                  step: "0.01",
                  inputMode: "decimal",
                  value: String(selected[String(product.id)]),
                  onChange: (event) => setSelected((current) => {
                    const raw = event.target.value;
                    const value = raw === "" ? "" : Math.min(getMaxQuantity(product), Math.max(0, Number(raw) || 0));
                    return { ...current, [String(product.id)]: value };
                  }),
                  "aria-label": `Quantity for ${product.name}`,
                }),
                h("button", { type: "button", "aria-label": `Increase ${product.name} quantity`, disabled: Number(selected[String(product.id)] || 0) >= getMaxQuantity(product), onClick: () => changeQuantity(product, 1) }, "+"),
              )
            : h("button", { type: "button", className: "item-select-add", disabled: getMaxQuantity(product) <= 0, onClick: () => toggleProduct(product) }, getMaxQuantity(product) <= 0 ? "Out of stock" : "Add"),
          h("div", { className: `item-select-stock${isLowBoxBagStock(product) || getMaxQuantity(product) <= 0 ? " low-stock-text" : ""}` }, getMaxQuantity(product) <= 0 ? "Out of stock" : isLowBoxBagStock(product) ? `Low stock · ${Number(product.stock_qty || 0).toFixed(2)} ${product.unit || ""}`.trim() : `${Number(product.stock_qty || 0).toFixed(2)} ${product.unit || "Nos."}`),
        )) : h("div", { className: "item-select-empty" },
          h("strong", null, loading ? "Loading branch items…" : error || (query ? "No matching items" : "No items in this branch yet")),
          h("span", null, query ? "Try a different item name." : "Create a new item to add it here."),
        ),
      ),
      h("footer", { className: "item-select-footer" },
        h("button", { type: "button", className: "item-search-button", "aria-label": searchOpen ? "Close search" : "Search items", onClick: () => { setSearchOpen((value) => !value); setQuery(""); } }, searchOpen ? h("span", { className: "close-mark" }, "×") : h(Icon, { name: "search", size: 22 })),
        h("button", { type: "button", className: "item-select-done", disabled: selectedItems.length === 0, onClick: () => onAddItems(selectedItems) }, selectedItems.length ? `Add Item (${selectedItems.length})` : "Add Item"),
      ),
    ),
  );
}

function ItemCategoryCreateSheet({ branchId = "no-branch", existingCategories = [], manageFormMode = true, onBack, onSave }) {
  const [name, setName] = React.useState("");
  const [code, setCode] = React.useState("");
  const [parentCategory, setParentCategory] = React.useState("");
  const [primaryCategory, setPrimaryCategory] = React.useState(existingCategories.length === 0);
  const [hsnSac, setHsnSac] = React.useState("");
  const [taxRate, setTaxRate] = React.useState("0");
  const [error, setError] = React.useState("");
  const hsnInput = React.useRef(null);
  React.useEffect(() => {
    if (!manageFormMode) return undefined;
    window.AppAuth?.setProductFormMode?.(true);
    return () => window.AppAuth?.setProductFormMode?.(false);
  }, [manageFormMode]);
  const save = () => {
    const cleanName = name.trim();
    const cleanCode = code.trim().toUpperCase() || cleanName.replace(/[^a-z0-9]/gi, "").slice(0, 8).toUpperCase();
    if (!cleanName) return setError("Enter a category name.");
    if (cleanName.length > 100 || cleanCode.length > 24 || hsnSac.trim().length > 24) return setError("Check the category details and try again.");
    if (existingCategories.some((entry) => itemCategoryName(entry).toLowerCase() === cleanName.toLowerCase())) return setError("That category already exists.");
    if (!primaryCategory && existingCategories.length && !parentCategory) return setError("Choose a parent category or mark this as a primary category.");
    if (!primaryCategory && parentCategory && !existingCategories.some((entry) => itemCategoryName(entry) === parentCategory)) return setError("Choose a valid parent category.");
    setError("");
    const saveError = onSave({
      id: `${Date.now()}-${Math.random().toString(36).slice(2, 7)}`,
      name: cleanName,
      code: cleanCode,
      parent_category: primaryCategory ? "" : parentCategory,
      is_primary: primaryCategory,
      hsn_sac: hsnSac.trim(),
      tax_rate: Number(taxRate),
    });
    if (typeof saveError === "string" && saveError) setError(saveError);
  };

  return h("div", { className: "category-create-backdrop" },
    h("section", { className: "category-create-sheet", role: "dialog", "aria-modal": "true", "aria-label": "Create item category" },
      h("header", { className: "category-create-header" },
        h("button", { type: "button", className: "item-option-back", "aria-label": "Back", onClick: onBack }, h(Icon, { name: "chevron-right", size: 20, className: "sales-back-icon" })),
        h("h2", null, "Create Item Category"),
        h("span", { className: "category-create-header-spacer" }),
      ),
      h("div", { className: "category-create-scroll" },
        h("section", { className: "item-create-card category-create-card" },
          h("h3", null, "Basic Details"),
          h("label", { className: "item-create-field-row" }, h("span", null, h(React.Fragment, null, "Name", h("em", null, "*"))), h("input", { type: "text", maxLength: 100, autoFocus: true, value: name, onChange: (event) => setName(event.target.value) })),
          h("label", { className: "item-create-field-row" }, h("span", null, "Code"), h("input", { type: "text", maxLength: 24, autoCapitalize: "characters", value: code, onChange: (event) => setCode(event.target.value) })),
          h("label", { className: "item-create-field-row" }, h("span", null, h(React.Fragment, null, "Primary/Parent Category", existingCategories.length ? h("em", null, "*") : null)), h("select", {
            value: primaryCategory ? "" : parentCategory,
            disabled: primaryCategory || existingCategories.length === 0,
            onChange: (event) => { setParentCategory(event.target.value); if (event.target.value) setPrimaryCategory(false); },
          }, h("option", { value: "" }, existingCategories.length ? "Choose parent category" : "No parent category yet"), existingCategories.map((entry) => {
            const label = itemCategoryName(entry);
            return label ? h("option", { value: label, key: label }, label) : null;
          }))),
          h("label", { className: "category-primary-row" }, h("span", null, "Primary Category"), h("input", { type: "checkbox", checked: primaryCategory, onChange: (event) => { const checked = event.target.checked; setPrimaryCategory(checked); if (checked) setParentCategory(""); } }), h("i")),
          h("label", { className: "item-create-field-row" }, h("span", null, "HSN / SAC"), h("input", { ref: hsnInput, type: "text", maxLength: 24, value: hsnSac, onChange: (event) => setHsnSac(event.target.value) })),
          h("div", { className: "category-hsn-action" }, h("span"), h("button", { type: "button", onClick: () => hsnInput.current?.focus() }, "Find HSN/SAC")),
          h("label", { className: "item-create-field-row" }, h("span", null, "Tax Rate (%)"), h("select", { value: taxRate, onChange: (event) => setTaxRate(event.target.value) }, ["0", "5", "12", "18", "28"].map((rate) => h("option", { value: rate, key: rate }, rate)))),
        ),
      ),
      h("footer", { className: "item-create-footer category-create-footer" },
        error ? h("p", { className: "item-create-error", role: "alert" }, error) : null,
        h("button", { type: "button", onClick: save }, "Save"),
      ),
    ),
  );
}

function CreateItemSheet({ branchId = "no-branch", cloudDataVersion, initialItem = null, existingProducts = [], existingProductsLoading = false, onBack, onSave, onDelete, deleting = false, saving, error }) {
  const [type, setType] = React.useState(initialItem?.item_type === "Service" ? "Service" : "Product");
  const [name, setName] = React.useState(initialItem?.name || "");
  const [printName, setPrintName] = React.useState(initialItem?.print_name || initialItem?.name || "");
  const [printNameEdited, setPrintNameEdited] = React.useState(Boolean(initialItem?.print_name && initialItem.print_name !== initialItem.name));
  const [code, setCode] = React.useState(initialItem?.code || "");
  const [size, setSize] = React.useState(initialItem?.size || "");
  const [group, setGroup] = React.useState(initialItem?.item_group || initialItem?.group || "");
  const [category, setCategory] = React.useState(initialItem?.category || "");
  const [unit, setUnit] = React.useState(initialItem?.unit || "");
  const [description, setDescription] = React.useState(initialItem?.description || "");
  const [photos, setPhotos] = React.useState([]);
  const [photosLoaded, setPhotosLoaded] = React.useState(!initialItem || Number(initialItem.photo_count || 0) === 0);
  const [photosLoading, setPhotosLoading] = React.useState(Boolean(initialItem?.photo_count));
  const [photosError, setPhotosError] = React.useState("");
  const [salePrice, setSalePrice] = React.useState(String(initialItem?.sale_price ?? ""));
  const [purchasePrice, setPurchasePrice] = React.useState(String(initialItem?.purchase_price ?? ""));
  const [priceMode, setPriceMode] = React.useState(initialItem?.price_mode || "with_tax");
  const [purchasePriceMode, setPurchasePriceMode] = React.useState(initialItem?.purchase_price_mode || "with_tax");
  const [hsnCode, setHsnCode] = React.useState(initialItem?.hsn_code || "");
  const [taxRate, setTaxRate] = React.useState(String(initialItem?.tax_rate ?? 0));
  const [taxExemptionType, setTaxExemptionType] = React.useState(initialItem?.tax_exemption_type || "Exempt");
  const [skipGst, setSkipGst] = React.useState(Number(initialItem?.skip_gst_reports || 0) === 1);
  const [pricingOpen, setPricingOpen] = React.useState(true);
  const [discountsOpen, setDiscountsOpen] = React.useState(false);
  const [mrp, setMrp] = React.useState(String(initialItem?.mrp ?? ""));
  const [minSalePrice, setMinSalePrice] = React.useState(String(initialItem?.min_sale_price ?? ""));
  const [maxSalePrice, setMaxSalePrice] = React.useState(String(initialItem?.max_sale_price ?? ""));
  const [stockEnabled, setStockEnabled] = React.useState(initialItem?.stock_enabled == null ? true : Number(initialItem.stock_enabled) === 1);
  const [minimumStockQty, setMinimumStockQty] = React.useState(String(initialItem?.minimum_stock_qty ?? 0));
  const [minimumStockRestriction, setMinimumStockRestriction] = React.useState(initialItem?.minimum_stock_restriction || "warn_allow");
  const [stockTracking, setStockTracking] = React.useState(initialItem?.stock_tracking || "general");
  const [openingStockQty, setOpeningStockQty] = React.useState(String(initialItem?.opening_stock_qty ?? initialItem?.stock_qty ?? 0));
  const [selector, setSelector] = React.useState("");
  const [creatingUnit, setCreatingUnit] = React.useState(false);
  const [creatingCategory, setCreatingCategory] = React.useState(false);
  const [unitName, setUnitName] = React.useState("");
  const [unitCode, setUnitCode] = React.useState("");
  const hsnInput = React.useRef(null);
  const unitsKey = `unnati.customItemUnits.${branchId}`;
  const [customUnits, setCustomUnits] = React.useState(() => readBranchMasterList("unnati.customItemUnits", branchId));
  const [validation, setValidation] = React.useState("");
  const [confirmDelete, setConfirmDelete] = React.useState(false);
  const categoryRecords = readBranchMasterList("unnati.itemCategories", branchId);
  const categories = [...new Set(["Marble", "Tiles", "Granite", "Stone", "Other", ...categoryRecords.map(itemCategoryName).filter(Boolean)])];
  const duplicateProduct = name.trim()
    ? existingProducts.find((product) => String(product.id) !== String(initialItem?.id || "") && itemNameKey(product.name) === itemNameKey(name)) || null
    : null;

  React.useEffect(() => {
    setCustomUnits(readBranchMasterList("unnati.customItemUnits", branchId));
  }, [branchId, cloudDataVersion]);

  React.useEffect(() => {
    window.AppAuth?.setProductFormMode?.(true);
    return () => window.AppAuth?.setProductFormMode?.(false);
  }, []);

  React.useEffect(() => {
    window.onItemPhotosPicked = (photosJson, message) => {
      if (message) {
        setValidation(message);
        return;
      }
      try {
        const picked = JSON.parse(photosJson || "[]");
        if (!Array.isArray(picked)) throw new Error("Invalid photo list");
        setPhotos((current) => [...current, ...picked.filter((photo) => photo?.data && photo?.name)].slice(0, 3));
        setValidation("");
      } catch (_) {
        setValidation("Couldn't read those photos. Choose them again.");
      }
    };
    return () => { delete window.onItemPhotosPicked; };
  }, []);

  React.useEffect(() => {
    const productId = initialItem?.id;
    window.onBranchProductPhotosResult = (resultBranchId, resultProductId, photosJson, message) => {
      if (resultBranchId !== branchId || String(resultProductId) !== String(productId)) return;
      setPhotosLoading(false);
      if (message) {
        setPhotosError(message);
        return;
      }
      try {
        const savedPhotos = JSON.parse(photosJson || "[]");
        if (!Array.isArray(savedPhotos)) throw new Error("Invalid photo list");
        setPhotos(savedPhotos.filter((photo) => photo?.data && photo?.name).slice(0, 3));
        setPhotosLoaded(true);
        setPhotosError("");
      } catch (_) {
        setPhotosError("Couldn't load saved item photos. Try again.");
      }
    };
    if (productId && Number(initialItem?.photo_count || 0) > 0) {
      if (window.AppAuth?.loadBranchProductPhotos) {
        window.AppAuth.loadBranchProductPhotos(branchId, Number(productId));
      } else {
        setPhotosLoading(false);
        setPhotosError("Saved photos aren't available right now.");
      }
    } else {
      setPhotosLoaded(true);
      setPhotosLoading(false);
    }
    return () => { delete window.onBranchProductPhotosResult; };
  }, [branchId, initialItem?.id, initialItem?.photo_count]);

  React.useEffect(() => {
    window.handleItemSheetBack = () => {
      if (creatingUnit) {
        setCreatingUnit(false);
        return true;
      }
      if (creatingCategory) {
        setCreatingCategory(false);
        setSelector("");
        return true;
      }
      if (!selector) return false;
      setSelector("");
      return true;
    };
    return () => { delete window.handleItemSheetBack; };
  }, [selector, creatingUnit, creatingCategory]);

  if (creatingCategory) {
    return h(ItemCategoryCreateSheet, {
      branchId,
      existingCategories: categories,
      manageFormMode: false,
      onBack: () => { setCreatingCategory(false); setSelector(""); },
      onSave: (categoryRecord) => {
        try {
          const current = readBranchMasterList("unnati.itemCategories", branchId);
          saveLocalData(`unnati.itemCategories.${branchId}`, JSON.stringify([categoryRecord, ...current]));
          setCategory(categoryRecord.name);
          setCreatingCategory(false);
          setSelector("");
          setValidation("");
        } catch (_) {
          return "Couldn't save this category on the phone.";
        }
      },
    });
  }

  const submit = () => {
    const trimmedName = name.trim();
    const sale = Number(salePrice || 0);
    const purchase = Number(purchasePrice || 0);
    const openingQty = Number(openingStockQty || 0);
    const minimumQty = Number(minimumStockQty || 0);
    const currentStockEnabled = type === "Product" && stockEnabled;
    if (!photosLoaded) return setValidation(photosError || "Wait for saved photos to load before saving this item.");
    if (!trimmedName) return setValidation("Enter an item name.");
    if (existingProductsLoading) return setValidation("Wait while existing item names are checked.");
    if (duplicateProduct) return setValidation(`“${duplicateProduct.name}” is already added. Choose the existing item instead.`);
    if (!category) return setValidation("Choose a category.");
    if (!unit) return setValidation("Choose a unit.");
    if (!Number.isFinite(sale) || sale < 0) return setValidation("Enter a valid sale price.");
    if (!Number.isFinite(purchase) || purchase < 0) return setValidation("Enter a valid purchase price.");
    if (!Number.isFinite(openingQty) || openingQty < 0) return setValidation("Enter a valid opening stock quantity.");
    if (!Number.isFinite(minimumQty) || minimumQty < 0) return setValidation("Enter a valid minimum stock quantity.");
    setValidation("");
    onSave({
      type,
      name: trimmedName,
      printName: printName.trim() || trimmedName,
      group,
      code: code.trim(),
      category,
      size: size.trim(),
      unit,
      description: description.trim(),
      photos,
      salePrice: sale,
      purchasePrice: purchase,
      priceMode,
      purchasePriceMode,
      hsnCode: hsnCode.trim(),
      taxRate: Number(taxRate || 0),
      taxExemptionType,
      skipGst,
      mrp: Number(mrp || 0),
      minSalePrice: Number(minSalePrice || 0),
      maxSalePrice: Number(maxSalePrice || 0),
      stockEnabled: currentStockEnabled,
      minimumStockQty: currentStockEnabled ? minimumQty : 0,
      minimumStockRestriction,
      stockTracking,
      openingStockQty: currentStockEnabled ? openingQty : 0,
      currentStockQty: initialItem?.stock_qty,
      currentOpeningStockQty: initialItem?.opening_stock_qty ?? initialItem?.stock_qty,
    });
  };

  const retryPhotoLoad = () => {
    if (!initialItem?.id || !window.AppAuth?.loadBranchProductPhotos) return;
    setPhotosLoading(true);
    setPhotosError("");
    window.AppAuth.loadBranchProductPhotos(branchId, Number(initialItem.id));
  };

  const pickPhotos = () => {
    const remaining = 3 - photos.length;
    if (remaining <= 0) return setValidation("You can add up to 3 item photos.");
    if (window.AppAuth?.pickItemPhotos) window.AppAuth.pickItemPhotos(remaining);
    else setValidation("Photo upload is available in the Android app.");
  };

  const priceModeButton = (value, setValue) => h("button", {
    type: "button",
    className: "item-price-mode",
    onClick: () => setValue((mode) => mode === "with_tax" ? "without_tax" : "with_tax"),
  }, value === "with_tax" ? "with tax" : "without tax", h(Icon, { name: "chevron-down", size: 16 }));

  const numericInput = (label, value, onChange, step = "0.01", props = {}) => h("label", { className: "item-create-field-row" },
    h("span", null, label),
    h("input", { type: "number", min: "0", step, inputMode: "decimal", value, onChange: (event) => onChange(event.target.value), ...props }),
  );

  if (selector) {
    const isUnit = selector === "unit";
    const isGroup = selector === "group";
    const options = isUnit
      ? [...ITEM_UNITS, ...customUnits]
      : isGroup
        ? ["Building Materials", "Adhesives & Chemicals", "Tools & Accessories", "Other"].map((label) => ({ label, code: label }))
        : categories.map((label) => ({ label, code: label }));
    const saveUnit = () => {
      const label = unitName.trim();
      const code = unitCode.trim().toUpperCase() || label.replace(/[^a-z0-9]/gi, "").slice(0, 3).toUpperCase();
      if (!label) return setValidation("Enter a unit name.");
      if (label.length > 24 || code.length > 24) return setValidation("Unit name and code must be 24 characters or fewer.");
      const next = [...customUnits, { label, code }];
      try {
        saveLocalData(unitsKey, JSON.stringify(next));
      } catch (_) {
        return setValidation("Couldn't save this unit on the phone.");
      }
      setCustomUnits(next);
      setUnit(label);
      setCreatingUnit(false);
      setSelector("");
      setValidation("");
    };
    return h("div", { className: "item-create-backdrop" },
      h("section", { className: "item-option-sheet", role: "dialog", "aria-modal": "true", "aria-label": creatingUnit ? "Create unit" : isUnit ? "Unit" : isGroup ? "Group" : "Category" },
        h("div", { className: "item-sheet-handle" }, h("span")),
        h("header", { className: "item-option-header" },
          h("button", { type: "button", className: "item-option-back", "aria-label": "Back", onClick: () => { if (creatingUnit) setCreatingUnit(false); else setSelector(""); setValidation(""); } }, h(Icon, { name: "chevron-right", size: 20, className: "sales-back-icon" })),
          h("h2", null, creatingUnit ? "Create Unit" : isUnit ? "Unit" : isGroup ? "Item Group" : "Category"),
          !creatingUnit ? h("button", { type: "button", className: "item-create-link", onClick: () => {
            setValidation("");
            if (isUnit) { setUnitName(""); setUnitCode(""); setCreatingUnit(true); }
            else { setCreatingCategory(true); }
          } }, "Create New") : h("span", { className: "item-option-spacer" }),
        ),
        creatingUnit ? h("div", { className: "item-unit-create-fields" },
          h("label", null, "Unit name", h("input", { type: "text", maxLength: 24, value: unitName, onChange: (event) => setUnitName(event.target.value) })),
          h("label", null, "Unit code (optional)", h("input", { type: "text", maxLength: 24, value: unitCode, onChange: (event) => setUnitCode(event.target.value) })),
          validation ? h("p", { className: "item-create-error", role: "alert" }, validation) : null,
          h("button", { type: "button", className: "item-unit-save", onClick: saveUnit }, "Save Unit"),
        ) : h("div", { className: "item-option-list" }, options.map((option) => h("button", {
            type: "button",
            className: "item-option-row",
            key: `${option.code}-${option.label}`,
            onClick: () => { if (isUnit) setUnit(option.label); else if (isGroup) setGroup(option.label); else setCategory(option.label); setSelector(""); },
          }, h("span", null, option.label), h("span", null, option.code)))),
      ),
    );
  }

  return h("div", { className: "item-create-backdrop" },
    h("section", { className: "item-create-sheet", role: "dialog", "aria-modal": "true", "aria-label": "Create item" },
      h("header", { className: "item-create-header" },
        h("button", { type: "button", className: "item-option-back", "aria-label": "Back to item list", onClick: onBack }, h(Icon, { name: "chevron-right", size: 20, className: "sales-back-icon" })),
          h("h2", null, name.trim() || (initialItem ? "Edit Item" : "Create Item")),
        h("span", { className: "item-create-header-spacer" }),
      ),
      h("div", { className: "item-create-scroll" },
        h("section", { className: "item-create-card" },
          h("h3", null, "Basic Details"),
          h("div", { className: "item-create-field-row item-type-row" },
            h("span", null, "Type"),
            h("div", { className: "item-type-switch" }, ["Product", "Service"].map((option) => h("button", {
              type: "button", key: option, className: type === option ? "selected" : "",
              onClick: () => { setType(option); if (option === "Service") setStockEnabled(false); else setStockEnabled(true); },
            }, option))),
          ),
          h("label", { className: "item-create-field-row" }, h("span", null, h(React.Fragment, null, "Name", h("em", null, "*"))), h("input", { type: "text", maxLength: 160, value: name, onChange: (event) => { const value = event.target.value; setName(value); setValidation(""); if (!printNameEdited) setPrintName(value); } })),
          name.trim() ? h("div", { className: duplicateProduct ? "item-name-check item-name-check-duplicate" : "item-name-check", role: duplicateProduct ? "alert" : "status", "aria-live": "polite" },
            duplicateProduct
              ? h(React.Fragment, null, h("strong", null, `${duplicateProduct.name} is already added`), h("span", null, [duplicateProduct.category, duplicateProduct.unit].filter(Boolean).join(" · ")))
              : existingProductsLoading ? "Checking existing item names…" : "No existing item with this name.",
          ) : null,
          h("label", { className: "item-create-field-row" }, h("span", null, h(React.Fragment, null, "Print Name", h("em", null, "*"))), h("input", { type: "text", maxLength: 160, value: printName, onChange: (event) => { setPrintNameEdited(true); setPrintName(event.target.value); } })),
          h("label", { className: "item-create-field-row" }, h("span", null, "Code"), h("input", { type: "text", maxLength: 80, value: code, onChange: (event) => setCode(event.target.value) })),
          h("label", { className: "item-create-field-row" }, h("span", null, "Size"), h("input", { type: "text", maxLength: 80, value: size, onChange: (event) => setSize(event.target.value) })),
          h("div", { className: "item-create-field-row" }, h("span", null, "Group"), h("button", { type: "button", className: group ? "item-dropdown has-value" : "item-dropdown", onClick: () => setSelector("group") }, group || "Choose group", h(Icon, { name: "chevron-down", size: 18 }))),
          h("div", { className: "item-create-field-row" }, h("span", null, h(React.Fragment, null, "Category", h("em", null, "*"))), h("button", { type: "button", className: category ? "item-dropdown has-value" : "item-dropdown", onClick: () => setSelector("category") }, category || "Choose category", h(Icon, { name: "chevron-down", size: 18 }))),
          h("div", { className: "item-create-field-row" }, h("span", null, h(React.Fragment, null, "Unit", h("em", null, "*"))), h("button", { type: "button", className: unit ? "item-dropdown has-value" : "item-dropdown", onClick: () => setSelector("unit") }, unit || "Choose unit", h(Icon, { name: "chevron-down", size: 18 }))),
          h("label", { className: "item-description-field" }, h("span", null, "Item Description"), h("textarea", { maxLength: 1000, value: description, onChange: (event) => setDescription(event.target.value) })),
        ),
        h("section", { className: "item-create-card item-photo-card" },
          h("h3", null, "Item Photo ", h("span", null, "(Max 3 photos)")),
          photosLoading ? h("p", { className: "item-photo-status", role: "status" }, "Loading saved photos…") : null,
          photosError ? h("p", { className: "item-photo-status item-photo-status-error", role: "alert" }, photosError, h("button", { type: "button", onClick: retryPhotoLoad }, "Retry")) : null,
          photos.length ? h("div", { className: "item-photo-grid" }, photos.map((photo, index) => h("figure", { className: "item-photo-thumb", key: `${photo.name}-${index}` },
            h("img", { src: `data:image/jpeg;base64,${photo.data}`, alt: photo.name }),
            h("button", { type: "button", "aria-label": `Remove ${photo.name}`, onClick: () => setPhotos((current) => current.filter((_, photoIndex) => photoIndex !== index)) }, "×"),
          ))) : null,
          photos.length < 3 ? h("button", { type: "button", className: "item-photo-upload", disabled: photosLoading || !photosLoaded, onClick: pickPhotos },
            h(Icon, { name: "plus", size: 25 }),
            h("strong", null, photos.length ? "Add more item photos" : "Upload item photos"),
            h("span", null, "PNG or JPG, up to 2 MB each"),
          ) : null,
        ),
        h("section", { className: "item-create-card item-pricing-card" },
          h("button", { type: "button", className: "item-pricing-heading", onClick: () => setPricingOpen((open) => !open) }, h("span", null, "Tax & Pricing"), h(Icon, { name: "chevron-down", size: 20, className: pricingOpen ? "expanded" : "" })),
          pricingOpen ? h(React.Fragment, null,
            h("div", { className: "item-create-field-row" }, h("span", null, "HSN Code"), h("input", { ref: hsnInput, type: "text", maxLength: 24, value: hsnCode, onChange: (event) => setHsnCode(event.target.value) })),
            h("div", { className: "item-hsn-action" }, h("span"), h("button", { type: "button", onClick: () => hsnInput.current?.focus() }, "Find HSN/SAC")),
            h("div", { className: "item-create-field-row" }, h("span", null, "Tax Rate (%)"), h("select", { value: taxRate, onChange: (event) => setTaxRate(event.target.value) }, ["0", "5", "12", "18", "28"].map((rate) => h("option", { value: rate, key: rate }, rate)))),
            h("div", { className: "item-create-field-row" }, h("span", null, h(React.Fragment, null, "Tax Exemption Type", h("em", null, "*"))), h("select", { value: taxExemptionType, onChange: (event) => setTaxExemptionType(event.target.value) }, ["Exempt", "Nil rated", "Non-GST", "Taxable"].map((value) => h("option", { value, key: value }, value)))),
            h("div", { className: "item-create-field-row item-price-row" }, h("span", null, "Sale Price"), h("input", { type: "number", min: "0", step: "0.01", inputMode: "decimal", value: salePrice, onChange: (event) => setSalePrice(event.target.value) }), priceModeButton(priceMode, setPriceMode)),
            h("div", { className: "item-create-field-row item-price-row" }, h("span", null, "Purchase Price"), h("input", { type: "number", min: "0", step: "0.01", inputMode: "decimal", value: purchasePrice, onChange: (event) => setPurchasePrice(event.target.value) }), priceModeButton(purchasePriceMode, setPurchasePriceMode)),
            h("label", { className: "item-gst-row" }, h("span", null, "Skip in GST Reports"), h("input", { type: "checkbox", checked: skipGst, onChange: (event) => setSkipGst(event.target.checked) })),
          ) : null,
        ),
        h("section", { className: "item-create-card item-discounts-card" },
          h("button", { type: "button", className: "item-pricing-heading", onClick: () => setDiscountsOpen((open) => !open) }, h("span", null, "Discounts, MRP & price limits"), h(Icon, { name: "chevron-right", size: 19, className: discountsOpen ? "expanded" : "" })),
          discountsOpen ? h(React.Fragment, null,
            numericInput("MRP", mrp, setMrp),
            numericInput("Minimum Sale Price", minSalePrice, setMinSalePrice),
            numericInput("Maximum Sale Price", maxSalePrice, setMaxSalePrice),
          ) : null,
        ),
        h("section", { className: "item-create-card item-stock-card" },
          h("div", { className: "item-stock-heading" },
            h("div", null, h("h3", null, "Stock & Inventory"), h("p", null, "Maintain stock for this item")),
            h("label", { className: "item-stock-switch", "aria-label": "Maintain stock for this item" }, h("input", { type: "checkbox", checked: type === "Product" && stockEnabled, disabled: type === "Service", onChange: (event) => setStockEnabled(event.target.checked) }), h("span")),
          ),
          type === "Service" || !stockEnabled
            ? h("p", { className: "item-stock-disabled" }, "Stock tracking is off for this item.")
            : h(React.Fragment, null,
                numericInput("Minimum Stock Qty.", minimumStockQty, setMinimumStockQty),
                h("div", { className: "item-create-field-row" }, h("span", null, "Min. Stock Restriction"), h("select", { value: minimumStockRestriction, onChange: (event) => setMinimumStockRestriction(event.target.value) },
                  h("option", { value: "warn_allow" }, "Warn & Allow"), h("option", { value: "warn_block" }, "Warn & Block"))),
                h("div", { className: "item-stock-modes", role: "group", "aria-label": "Stock tracking method" }, [
                  ["general", "General"], ["batch", "Batch Wise"], ["serial", "Serial Wise"],
                ].map(([value, label]) => h("button", { type: "button", key: value, className: stockTracking === value ? "selected" : "", onClick: () => setStockTracking(value), "aria-pressed": stockTracking === value }, label))),
                h("div", { className: "item-stock-locked-note" }, h("span", { className: "item-stock-info", "aria-hidden": "true" }, "i"), " General & stock settings lock after a transaction is recorded."),
                numericInput("Opening Stock", openingStockQty, setOpeningStockQty),
                h("div", { className: "item-create-field-row" }, h("span", null, "Stock Value"), h("div", { className: "item-stock-value" },
                  h("span", null, (Number(purchasePrice || 0)).toFixed(2)), h("span", null, `per ${unit || "unit"}`))),
              ),
        ),
      ),
      h("footer", { className: "item-create-footer" },
        validation || error ? h("p", { className: "item-create-error", role: "alert" }, validation || error) : null,
        initialItem && onDelete ? h("button", { type: "button", className: "item-delete-button", disabled: saving || deleting, onClick: () => setConfirmDelete(true) }, "Delete item") : null,
        h("button", { type: "button", disabled: saving || deleting || existingProductsLoading || Boolean(duplicateProduct), onClick: submit }, saving ? "Saving…" : "Save Changes"),
      ),
    ),
    confirmDelete ? h(ConfirmActionDialog, {
      title: "Delete this item?",
      message: "This removes the item from this branch's inventory. Saved bill lines keep their existing details.",
      busy: deleting,
      error: error || "",
      onCancel: () => setConfirmDelete(false),
      onConfirm: onDelete,
    }) : null,
  );
}

function productPayloadFromForm(item) {
  const openingStockQty = item.stockEnabled ? item.openingStockQty : 0;
  const currentStockQty = Number(item.currentStockQty);
  const currentOpeningStockQty = Number(item.currentOpeningStockQty ?? item.currentStockQty ?? openingStockQty);
  return {
    name: item.name,
    print_name: item.printName,
    code: item.code,
    item_group: item.group || "",
    category: item.category,
    size: item.size || "",
    unit: item.unit,
    description: item.description,
    item_type: item.type,
    hsn_code: item.hsnCode,
    tax_rate: item.taxRate,
    tax_exemption_type: item.taxExemptionType,
    price_mode: item.priceMode,
    purchase_price_mode: item.purchasePriceMode,
    purchase_price: item.purchasePrice,
    sale_price: item.salePrice,
    mrp: item.mrp,
    min_sale_price: item.minSalePrice,
    max_sale_price: item.maxSalePrice,
    skip_gst_reports: item.skipGst,
    stock_enabled: item.stockEnabled,
    minimum_stock_qty: item.stockEnabled ? item.minimumStockQty : 0,
    minimum_stock_restriction: item.minimumStockRestriction,
    stock_tracking: item.stockTracking,
    opening_stock_qty: openingStockQty,
    stock_qty: item.stockEnabled
      ? (Number.isFinite(currentStockQty)
        ? currentStockQty + openingStockQty - currentOpeningStockQty
        : openingStockQty)
      : 0,
    photos: item.photos,
  };
}

function withLocalBranchStock(products, branchId) {
  const rows = Array.isArray(products) ? products : [];
  const byId = new Map(rows.map((product) => [String(product.id), product]));
  const byName = new Map();
  rows.forEach((product) => {
    const name = String(product.name || "").trim().toLowerCase();
    if (name) byName.set(name, byName.has(name) ? null : product);
  });
  const totals = new Map();
  const addDocuments = (dataKey, direction) => {
    readLocalList(`unnati.${dataKey}.${branchId || "no-branch"}`).forEach((document) => {
      const period = stockMovementPeriod(document?.date || document?.createdAt);
      if (period === "future") return;
      (Array.isArray(document?.items) ? document.items : []).forEach((line) => {
        const productId = line?.productId ?? line?.product_id ?? line?.itemId;
        const product = productId == null
          ? byName.get(String(line?.name || "").trim().toLowerCase())
          : byId.get(String(productId));
        if (!product || Number(product.stock_enabled) === 0) return;
        const quantity = Number(line?.quantity ?? 0);
        if (!Number.isFinite(quantity) || quantity === 0) return;
        const key = String(product.id);
        const movement = totals.get(key) || { prior_in: 0, prior_out: 0, stock_in: 0, stock_out: 0 };
        movement[period === "prior" ? `prior_${direction}` : direction === "in" ? "stock_in" : "stock_out"] += quantity;
        totals.set(key, movement);
      });
    });
  };
  addDocuments("bills", "in");
  addDocuments("invoices", "out");
  return rows.map((product) => {
    const movement = totals.get(String(product.id)) || { prior_in: 0, prior_out: 0, stock_in: 0, stock_out: 0 };
    const opening = Number(product.opening_stock_qty ?? product.stock_qty ?? 0) + movement.prior_in - movement.prior_out;
    const tracked = Number(product.stock_enabled) !== 0;
    return {
      ...product,
      // Legacy items can have only stock_qty saved. Preserve that first
      // quantity as opening stock before stock_qty is recalculated below.
      opening_stock_qty: tracked ? opening : 0,
      stock_in: tracked ? movement.stock_in : 0,
      stock_out: tracked ? movement.stock_out : 0,
      stock_qty: tracked ? opening + movement.stock_in - movement.stock_out : 0,
    };
  });
}

function MasterItemCreator({ branch, cloudDataVersion, product = null, existingProducts = [], existingProductsLoading = false, onBack, onSaved, onDeleted }) {
  const [saving, setSaving] = React.useState(false);
  const [deleting, setDeleting] = React.useState(false);
  const [error, setError] = React.useState("");
  React.useEffect(() => {
    const handleResult = (jsonText, message) => {
      setSaving(false);
      if (message) {
        setError(message);
        return;
      }
      try {
        onSaved(JSON.parse(jsonText));
      } catch (_) {
        setError("Couldn't read the saved item. Try again.");
      }
    };
    window.onMasterProductCreateResult = handleResult;
    window.onMasterProductUpdateResult = handleResult;
    window.onMasterProductDeleteResult = (branchId, productId, message) => {
      if (branchId !== branch?.id || String(productId) !== String(product?.id)) return;
      setDeleting(false);
      if (message) {
        setError(message);
        return;
      }
      window.AppAuth?.loadBranchProducts?.(branchId);
      onDeleted?.(productId);
    };
    return () => {
      delete window.onMasterProductCreateResult;
      delete window.onMasterProductUpdateResult;
      delete window.onMasterProductDeleteResult;
    };
  }, [branch?.id, product?.id, onSaved, onDeleted]);

  const save = (item) => {
    const saveMethod = product ? window.AppAuth?.updateBranchProduct : window.AppAuth?.createBranchProduct;
    if (!branch?.id || !saveMethod) {
      setError("Item saving is available in the Android app after the server is connected.");
      return;
    }
    setSaving(true);
    setError("");
    const payload = JSON.stringify(productPayloadFromForm(item));
    if (product) window.AppAuth.updateBranchProduct(branch.id, Number(product.id), payload);
    else window.AppAuth.createBranchProduct(branch.id, payload);
  };

  const deleteProduct = () => {
    if (!product?.id || !branch?.id || !window.AppAuth?.deleteBranchProduct) {
      setError("Item deletion is available in the Android app after the server is connected.");
      return;
    }
    setDeleting(true);
    setError("");
    window.AppAuth.deleteBranchProduct(branch.id, Number(product.id));
  };

  return h(CreateItemSheet, {
    key: product?.id || "new-item",
    branchId: branch?.id || "no-branch",
    cloudDataVersion,
    initialItem: product,
    existingProducts,
    existingProductsLoading,
    onBack,
    onSave: save,
    onDelete: deleteProduct,
    deleting,
    saving,
    error,
  });
}

function SalesOrderPage({ branch, products, productsLoading, productsError, documentType = "sales-order", initialOrder = null, cloudDataVersion, billTemplate = "marble_gold", onBack, onSaved, onManageBankCash }) {
  const isInvoice = documentType === "invoice";
  const isQuotation = documentType === "quotation";
  const isBill = documentType === "bill";
  const hasCompliance = isInvoice || isBill;
  const hasPaymentStatus = hasCompliance || documentType === "sales-order";
  const documentLabel = isInvoice ? "Invoice" : isQuotation ? "Quotation" : isBill ? "Bill" : "Sales Order";
  const documentKey = isInvoice ? "invoices" : isQuotation ? "quotations" : isBill ? "bills" : "salesOrders";
  const branchId = branch?.id || "no-branch";
  const ordersKey = `unnati.${documentKey}.${branchId}`;
  const customersKey = `unnati.customers.${branchId}`;
  const bankCashKey = `unnati.bankCash.${branchId}`;
  const [orderNumber, setOrderNumber] = React.useState(() => {
    if (initialOrder?.number) return String(initialOrder.number);
    const sequence = readLocalList(ordersKey).length + 1;
    const year = new Date().getFullYear();
    return `${sequence}/${String(year).slice(-2)}-${String(year + 1).slice(-2)}`;
  });
  const [orderDate, setOrderDate] = React.useState(() => initialOrder?.date || localDateValue());
  const [customers, setCustomers] = React.useState(() => readLocalList(customersKey));
  const [bankCashAccounts, setBankCashAccounts] = React.useState(() => readLocalList(bankCashKey));
  const [account, setAccount] = React.useState(() => initialOrder?.account || (isInvoice
    ? readLocalList(bankCashKey).find((entry) => entry.type === "cash") || readLocalList(bankCashKey)[0] || null
    : null));
  const [customer, setCustomer] = React.useState(() => initialOrder?.customer || null);
  const [items, setItems] = React.useState(() => (initialOrder?.items || []).map((item) => ({ ...item })));
  const [sundries, setSundries] = React.useState(() => (initialOrder?.sundries || []).map((item) => ({ ...item })));
  const [notes, setNotes] = React.useState(() => initialOrder?.notes || "");
  const [attachments, setAttachments] = React.useState(() => (initialOrder?.attachments || []).map((item) => ({ ...item })));
  const [dialog, setDialog] = React.useState(null);
  const [itemCatalog, setItemCatalog] = React.useState(products);
  const [itemSaving, setItemSaving] = React.useState(false);
  const [itemSaveError, setItemSaveError] = React.useState("");
  const [customerForm, setCustomerForm] = React.useState({ name: "", phone: "", location: "" });
  const [sundryForm, setSundryForm] = React.useState({ name: "", amount: "", kind: "charge" });
  const [detailsForm, setDetailsForm] = React.useState({ number: orderNumber, date: orderDate });
  const [noteForm, setNoteForm] = React.useState("");
  const [ewayEnabled, setEwayEnabled] = React.useState(() => Boolean(initialOrder?.ewayBill));
  const [ewayBillNumber, setEwayBillNumber] = React.useState(() => initialOrder?.ewayBill || "");
  const [paymentStatus, setPaymentStatus] = React.useState(() => initialOrder?.paymentStatus === "paid" ? "paid" : "unpaid");
  const [transporter, setTransporter] = React.useState(() => initialOrder?.transporter || "");
  const [transporterForm, setTransporterForm] = React.useState("");
  const [notice, setNotice] = React.useState("");
  const [formError, setFormError] = React.useState("");
  const attachmentsRef = React.useRef(attachments);
  const keepAttachmentsRef = React.useRef(Boolean(initialOrder?.attachments?.length));
  attachmentsRef.current = attachments;

  React.useEffect(() => {
    const nextCustomers = readLocalList(customersKey);
    const nextAccounts = readLocalList(bankCashKey);
    setCustomers(nextCustomers);
    setBankCashAccounts(nextAccounts);
    if (isInvoice) {
      setCustomer((current) => current
        ? nextCustomers.find((entry) => String(entry.id) === String(current.id)) || current
        : null);
      setAccount((current) => current
        ? nextAccounts.find((entry) => String(entry.id) === String(current.id)) || null
        : nextAccounts.find((entry) => entry.type === "cash") || nextAccounts[0] || null);
    }
  }, [branchId, cloudDataVersion]);

  React.useEffect(() => {
    window.handleSalesOrderBack = () => {
      if (typeof window.handleItemSheetBack === "function" && window.handleItemSheetBack()) return true;
      if (dialog?.kind === "create-item") {
        setItemSaveError("");
        setDialog({ kind: "items" });
        return true;
      }
      if (!dialog) return false;
      setDialog(null);
      return true;
    };
    return () => { delete window.handleSalesOrderBack; };
  }, [dialog]);

  React.useEffect(() => {
    setItemCatalog(products);
  }, [products]);

  React.useEffect(() => {
    window.onSalesOrderProductCreateResult = (jsonText, message) => {
      setItemSaving(false);
      if (message) {
        setItemSaveError(message);
        return;
      }
      try {
        const product = JSON.parse(jsonText);
        setItemCatalog((current) => [product, ...current.filter((entry) => String(entry.id) !== String(product.id))]);
        setItemSaveError("");
        setDialog({ kind: "items" });
      } catch (_) {
        setItemSaveError("Couldn't read the saved item. Try again.");
      }
    };
    return () => { delete window.onSalesOrderProductCreateResult; };
  }, []);

  React.useEffect(() => {
    window.onSalesOrderAttachmentResult = (jsonText, message) => {
      if (message) {
        setNotice(message);
        return;
      }
      try {
        const attachment = JSON.parse(jsonText);
        if (!attachment.id) return;
        setAttachments((current) => {
          if (current.length >= 2) {
            window.AppAuth?.deleteSalesOrderAttachment?.(attachment.id);
            setNotice("You can attach up to 2 files.");
            return current;
          }
          setNotice("");
          return [...current, attachment];
        });
      } catch (_) {
        setNotice("Couldn't add that file. Try another one.");
      }
    };
    return () => {
      delete window.onSalesOrderAttachmentResult;
      if (!keepAttachmentsRef.current) {
        attachmentsRef.current.forEach((attachment) => window.AppAuth?.deleteSalesOrderAttachment?.(attachment.id));
      }
    };
  }, []);

  const money = (value) => Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
  const subtotal = items.reduce((sum, item) => sum + Number(item.quantity || 0) * Number(item.rate || 0), 0);
  const sundryTotal = sundries.reduce((sum, item) => sum + (item.kind === "discount" ? -1 : 1) * Number(item.amount || 0), 0);
  const total = Math.max(0, subtotal + sundryTotal);
  const totalQuantity = items.reduce((sum, item) => sum + Number(item.quantity || 0), 0);
  const stockLimited = isInvoice || documentType === "sales-order";
  const stockCapacity = (product) => {
    if (!stockLimited || !product || product.item_type === "Service" || Number(product.stock_enabled) === 0) return Infinity;
    const previouslySavedQuantity = (initialOrder?.items || []).reduce((sum, line) =>
      String(line.productId) === String(product.id) ? sum + Number(line.quantity || 0) : sum, 0);
    return Math.max(0, Number(product.stock_qty || 0) + previouslySavedQuantity);
  };
  const remainingStockFor = (product, exceptItemId = null) => {
    const capacity = stockCapacity(product);
    if (!Number.isFinite(capacity)) return Infinity;
    const alreadyInOrder = items.reduce((sum, line) =>
      String(line.productId) === String(product.id) && String(line.id) !== String(exceptItemId) ? sum + Number(line.quantity || 0) : sum, 0);
    return Math.max(0, capacity - alreadyInOrder);
  };

  const saveCustomer = () => {
    const name = customerForm.name.trim();
    if (!name) return setFormError("Enter the account name.");
    const nextCustomer = { id: `${Date.now()}-${Math.random().toString(36).slice(2, 7)}`, ...customerForm, name };
    const nextCustomers = [nextCustomer, ...customers];
    try {
      saveLocalData(customersKey, JSON.stringify(nextCustomers));
    } catch (_) {
      return setFormError("Couldn't save this account on the phone.");
    }
    setCustomers(nextCustomers);
    if (isInvoice) setCustomer(nextCustomer);
    else setAccount(nextCustomer);
    setDialog(null);
    setFormError("");
  };

  const addSelectedProducts = (selectedProducts) => {
    const unavailable = selectedProducts.find((product) => Number(product.selectedQuantity || 0) > remainingStockFor(product));
    if (unavailable) return setNotice(`Only ${remainingStockFor(unavailable).toLocaleString("en-IN", { maximumFractionDigits: 2 })} ${unavailable.unit || "units"} of ${unavailable.name} are available.`);
    setItems((current) => [...current, ...selectedProducts.map((product) => ({
      id: `${Date.now()}-${Math.random().toString(36).slice(2, 7)}`,
      productId: product.id,
      name: product.name,
      unit: product.unit || "Nos.",
      quantity: Number(product.selectedQuantity || 1),
      rate: Number((isBill ? product.purchase_price : product.sale_price) || 0),
    }))]);
    setDialog(null);
    setNotice("");
  };

  const saveCatalogItem = (item) => {
    if (!branch?.id || !window.AppAuth?.createBranchProduct) {
      setItemSaveError("Item saving is available in the Android app after the server is connected.");
      return;
    }
    setItemSaving(true);
    setItemSaveError("");
    window.AppAuth.createBranchProduct(branch.id, JSON.stringify(productPayloadFromForm(item)));
  };

  const addSundry = () => {
    const name = sundryForm.name.trim();
    const amount = Number(sundryForm.amount);
    if (!name) return setFormError("Enter a bill sundry name.");
    if (!Number.isFinite(amount) || amount < 0) return setFormError("Enter a valid amount.");
    setSundries((current) => [...current, { id: `${Date.now()}`, ...sundryForm, name, amount }]);
    setDialog(null);
    setFormError("");
  };

  const pickAttachment = () => {
    setNotice("");
    if (attachments.length >= 2) return setNotice("You can attach up to 2 files.");
    if (window.AppAuth?.pickSalesOrderAttachment) window.AppAuth.pickSalesOrderAttachment();
    else setNotice("File attachments are available in the Android app.");
  };

  const removeAttachment = (id) => {
    window.AppAuth?.deleteSalesOrderAttachment?.(id);
    setAttachments((current) => current.filter((attachment) => attachment.id !== id));
  };

  const saveOrder = () => {
    if (!account) return setNotice(isInvoice ? "Choose a bank or cash account before saving this invoice." : "Add an account before saving this sales order.");
    if (!items.length) return setNotice(`Add at least one item before saving this ${documentLabel.toLowerCase()}.`);
    const order = {
      ...(initialOrder || {}),
      id: initialOrder?.id || `${Date.now()}`,
      branchId,
      documentType,
      number: orderNumber.trim(),
      date: orderDate,
      account,
      items,
      sundries,
      notes: notes.trim(),
      attachments,
      customer: isInvoice ? customer : undefined,
      subtotal,
      total,
      quantity: totalQuantity,
      ewayBill: hasCompliance && ewayEnabled ? ewayBillNumber.trim() : "",
      paymentStatus: hasPaymentStatus ? paymentStatus : undefined,
      transporter: hasCompliance ? transporter.trim() : "",
      createdAt: initialOrder?.createdAt || new Date().toISOString(),
      updatedAt: new Date().toISOString(),
    };
    try {
      const savedOrders = readLocalList(ordersKey);
      const existingIndex = savedOrders.findIndex((entry) => String(entry.id) === String(order.id));
      const nextOrders = existingIndex < 0
        ? [order, ...savedOrders]
        : savedOrders.map((entry, index) => index === existingIndex ? order : entry);
      saveLocalData(ordersKey, JSON.stringify(nextOrders));
      keepAttachmentsRef.current = true;
      setNotice("");
      if (onSaved) onSaved(order);
      else setDialog({ kind: "saved", order });
    } catch (_) {
      setNotice(`Couldn't save this ${documentLabel.toLowerCase()} on the phone. Try again.`);
    }
  };

  const updateItem = (id, key, value) => setItems((current) => current.map((item) => {
    if (item.id !== id) return item;
    if (key === "quantity" && stockLimited) {
      const product = itemCatalog.find((entry) => String(entry.id) === String(item.productId));
      const available = remainingStockFor(product, item.id);
      return { ...item, quantity: Math.min(available, Math.max(0.01, Number(value) || 0.01)) };
    }
    return { ...item, [key]: key === "name" || key === "unit" ? value : Number(value) };
  }));

  const orderDetailsDialog = () => {
    setDetailsForm({ number: orderNumber, date: orderDate });
    setFormError("");
    setDialog({ kind: "details" });
  };

  const renderDialog = () => {
    if (!dialog) return null;
    if (dialog.kind === "customer-list") return h(DashboardDialog, { title: "Choose customer", onClose: () => setDialog(null) },
      customers.length ? h("div", { className: "order-choice-list" }, customers.map((entry) => h("button", { type: "button", className: "order-choice", key: entry.id, onClick: () => { setCustomer(entry); setDialog(null); } },
        h("strong", null, entry.name), h("span", null, [entry.phone, entry.location].filter(Boolean).join(" · ") || "Customer account"),
      ))) : h("p", { className: "dialog-copy" }, "No saved customers yet."),
      h("button", { type: "button", className: "order-add-choice", onClick: () => { setCustomerForm({ name: "", phone: "", location: "" }); setFormError(""); setDialog({ kind: "new-account" }); } }, h(Icon, { name: "plus", size: 18 }), "Add customer"),
    );
    if (dialog.kind === "account-list") return h(DashboardDialog, { title: isInvoice ? "Choose Bank/Cash account" : "Account details", onClose: () => setDialog(null) },
      isInvoice
        ? bankCashAccounts.length ? h("div", { className: "order-choice-list" }, bankCashAccounts.map((entry) => h("button", { type: "button", className: "order-choice", key: entry.id, onClick: () => { setAccount(entry); setDialog(null); } },
            h("strong", null, entry.name), h("span", null, `${entry.type === "cash" ? "Cash in hand" : "Bank account"} · ₹${money(entry.balance)} ${Number(entry.balance) < 0 ? "Cr." : "Dr."}`),
          ))) : h("p", { className: "dialog-copy" }, "Add a bank or cash account from Balance Today first.")
        : customers.length ? h("div", { className: "order-choice-list" }, customers.map((customer) => h("button", { type: "button", className: "order-choice", key: customer.id, onClick: () => { setAccount(customer); setDialog(null); } },
            h("strong", null, customer.name), h("span", null, [customer.phone, customer.location].filter(Boolean).join(" · ") || "Customer account"),
          ))) : h("p", { className: "dialog-copy" }, "No saved accounts yet."),
      isInvoice
        ? onManageBankCash ? h("button", { type: "button", className: "order-add-choice", onClick: () => { setDialog(null); onManageBankCash(); } }, h(Icon, { name: "branch", size: 18 }), "Open Bank/Cash") : null
        : h("button", { type: "button", className: "order-add-choice", onClick: () => { setCustomerForm({ name: "", phone: "", location: "" }); setFormError(""); setDialog({ kind: "new-account" }); } }, h(Icon, { name: "plus", size: 18 }), "Add account"),
    );
    if (dialog.kind === "account-view") return h(DashboardDialog, { title: "Account details", onClose: () => setDialog(null) },
      h("div", { className: "invoice-account-detail" },
        h("strong", null, account?.name || "Account"),
        h("span", null, account?.type === "cash" ? "Cash in hand" : "Bank account"),
        account?.location ? h("span", null, account.location) : null,
        h("b", null, `₹${money(account?.balance)} ${Number(account?.balance || 0) < 0 ? "Cr." : "Dr."}`),
      ),
    );
    if (dialog.kind === "new-account") return h(DashboardDialog, { title: "Add account", onClose: () => setDialog(null) },
      h("div", { className: "order-form-fields" },
        h("label", null, "Account name", h("input", { type: "text", maxLength: 100, value: customerForm.name, onChange: (event) => setCustomerForm((value) => ({ ...value, name: event.target.value })) })),
        h("label", null, "Mobile number (optional)", h("input", { type: "tel", maxLength: 16, value: customerForm.phone, onChange: (event) => setCustomerForm((value) => ({ ...value, phone: event.target.value })) })),
        h("label", null, "City / address (optional)", h("input", { type: "text", maxLength: 120, value: customerForm.location, onChange: (event) => setCustomerForm((value) => ({ ...value, location: event.target.value })) })),
        formError ? h("p", { className: "notice validation", role: "alert" }, formError) : null,
        h("button", { type: "button", className: "continue-button order-modal-primary", onClick: saveCustomer }, "Save account"),
      ),
    );
    if (dialog.kind === "items") return h(SelectItemSheet, {
      products: itemCatalog,
      loading: productsLoading,
      error: productsError,
      getMaxQuantity: (product) => remainingStockFor(product),
      onBack: () => setDialog(null),
      onCreateNew: () => { setItemSaveError(""); setDialog({ kind: "create-item" }); },
      onAddItems: addSelectedProducts,
    });
    if (dialog.kind === "create-item") return h(CreateItemSheet, {
      branchId,
      existingProducts: itemCatalog,
      existingProductsLoading: productsLoading,
      saving: itemSaving,
      error: itemSaveError,
      onBack: () => { setItemSaveError(""); setDialog({ kind: "items" }); },
      onSave: saveCatalogItem,
    });
    if (dialog.kind === "sundry") return h(DashboardDialog, { title: "Add bill sundry", onClose: () => setDialog(null) },
      h("div", { className: "order-form-fields" },
        h("label", null, "Name", h("input", { type: "text", maxLength: 80, value: sundryForm.name, onChange: (event) => setSundryForm((value) => ({ ...value, name: event.target.value })) })),
        h("div", { className: "order-sundry-types" },
          h("button", { type: "button", className: sundryForm.kind === "charge" ? "selected" : "", onClick: () => setSundryForm((value) => ({ ...value, kind: "charge" })) }, "Add charge"),
          h("button", { type: "button", className: sundryForm.kind === "discount" ? "selected" : "", onClick: () => setSundryForm((value) => ({ ...value, kind: "discount" })) }, "Discount"),
        ),
        h("label", null, "Amount (₹)", h("input", { type: "number", min: "0", step: "0.01", value: sundryForm.amount, onChange: (event) => setSundryForm((value) => ({ ...value, amount: event.target.value })) })),
        formError ? h("p", { className: "notice validation", role: "alert" }, formError) : null,
        h("button", { type: "button", className: "continue-button order-modal-primary", onClick: addSundry }, "Add bill sundry"),
      ),
    );
    if (dialog.kind === "details") return h(DashboardDialog, { title: `${documentLabel} details`, onClose: () => setDialog(null) },
      h("div", { className: "order-form-fields" },
        h("label", null, "Order number", h("input", { type: "text", maxLength: 40, value: detailsForm.number, onChange: (event) => setDetailsForm((value) => ({ ...value, number: event.target.value })) })),
        h("label", null, "Order date", h("input", { type: "date", value: detailsForm.date, onChange: (event) => setDetailsForm((value) => ({ ...value, date: event.target.value })) })),
        h("button", { type: "button", className: "continue-button order-modal-primary", onClick: () => { setOrderNumber(detailsForm.number.trim() || orderNumber); setOrderDate(detailsForm.date || orderDate); setDialog(null); } }, "Done"),
      ),
    );
    if (dialog.kind === "notes") return h(DashboardDialog, { title: "Order notes", onClose: () => setDialog(null) },
      h("div", { className: "order-form-fields" },
        h("textarea", { className: "order-notes-input", maxLength: 2000, value: noteForm, placeholder: "Add a note for this order", onChange: (event) => setNoteForm(event.target.value) }),
        h("button", { type: "button", className: "continue-button order-modal-primary", onClick: () => { setNotes(noteForm); setDialog(null); } }, "Save notes"),
      ),
    );
    if (dialog.kind === "summary") return h(DashboardDialog, { title: `${documentLabel} summary`, onClose: () => setDialog(null) },
      h("div", { className: "order-summary-lines" },
        h("div", null, h("span", null, "Items subtotal"), h("strong", null, `₹${money(subtotal)}`)),
        sundries.map((entry) => h("div", { key: entry.id }, h("span", null, entry.name), h("strong", null, `${entry.kind === "discount" ? "−" : "+"} ₹${money(entry.amount)}`))),
        h("div", { className: "order-summary-total" }, h("strong", null, "Total"), h("strong", null, `₹${money(total)}`)),
      ),
    );
    if (dialog.kind === "transporter") return h(DashboardDialog, { title: "Transporter details", onClose: () => setDialog(null) },
      h("div", { className: "order-form-fields" },
        h("label", null, "Transporter name", h("input", { type: "text", maxLength: 100, value: transporterForm, onChange: (event) => setTransporterForm(event.target.value) })),
        h("button", { type: "button", className: "continue-button order-modal-primary", onClick: () => { setTransporter(transporterForm.trim()); setDialog(null); } }, "Save transporter"),
      ),
    );
    if (dialog.kind === "saved") return h(DashboardDialog, { title: `${documentLabel} saved`, onClose: onBack },
      h("p", { className: "dialog-copy" }, `${documentLabel} ${orderNumber} was saved for your account in ${branch?.name || "this branch"}. It syncs with Cloudflare when you're online.`),
      h("button", { type: "button", className: "continue-button order-modal-primary", onClick: () => {
        const order = dialog.order || { number: orderNumber, date: orderDate, account, items, sundries, subtotal, total, notes, transporter, ewayBill: ewayBillNumber };
        const bill = hasCompliance ? billExportData(documentType, branch, order, billTemplate) : null;
        if (!openDocumentExport(`${documentLabel} ${order.number || orderNumber}`, branch?.name || "", ["Details", "Value"], documentExportRows(documentLabel, branch, order), bill)) setNotice("Export is available in the Android app.");
      } }, "Share, save or print"),
      h("button", { type: "button", className: "continue-button order-modal-primary", onClick: onBack }, "Done"),
    );
    return null;
  };

  return h("main", { className: "sales-order-page" },
    h("header", { className: "sales-order-header" },
      h("button", { type: "button", className: "sales-order-back", "aria-label": "Back to dashboard", onClick: onBack }, h(Icon, { name: "chevron-right", size: 22, className: "sales-back-icon" })),
      h("h1", null, `Create ${documentLabel}`),
      h("button", { type: "button", className: "sales-order-settings", "aria-label": "Order settings", onClick: orderDetailsDialog }, h(Icon, { name: "settings", size: 22 })),
    ),
    h("div", { className: "sales-order-scroll" },
      h("p", { className: "sales-order-branch" }, branch?.name || "Choose branch"),
      h("section", { className: "sales-order-section" },
        h("h2", null, `${documentLabel} Details`),
        h("div", { className: "sales-order-card order-details-card" },
          h("div", null, h("strong", null, orderNumber), h("span", null, orderDateLabel(orderDate))),
          h("button", { type: "button", className: "order-edit-button", onClick: orderDetailsDialog }, "Edit"),
        ),
      ),
      isInvoice ? h("section", { className: "sales-order-section" },
        h("h2", null, "Customer Details"),
        customer
          ? h("div", { className: "sales-order-card order-account-card" },
              h("div", null, h("strong", null, customer.name), h("span", null, [customer.phone, customer.location].filter(Boolean).join(" · ") || "Customer account")),
              h("button", { type: "button", className: "order-edit-button", onClick: () => setDialog({ kind: "customer-list" }) }, "Change"),
            )
          : h("button", { type: "button", className: "sales-order-card order-add-row", onClick: () => setDialog({ kind: "customer-list" }) }, h(Icon, { name: "plus", size: 18 }), "Add Customer"),
      ) : null,
      h("section", { className: "sales-order-section" },
        h("h2", null, isInvoice ? "Payment Account" : "Account Details"),
        isInvoice
          ? account
            ? h("div", { className: "sales-order-card invoice-account-card" },
                h("div", { className: "invoice-account-main" }, h("strong", null, account.name), h("span", null, `₹ ${money(account.balance)} ${Number(account.balance || 0) < 0 ? "Cr." : "Dr."}`)),
                h("button", { type: "button", className: "order-edit-button invoice-account-view", onClick: () => setDialog({ kind: "account-view" }) }, "View"),
                h("button", { type: "button", className: "invoice-account-change", onClick: () => setDialog({ kind: "account-list" }) }, h(Icon, { name: "masters", size: 17 }), "Change"),
              )
            : h("button", { type: "button", className: "sales-order-card order-add-row", onClick: () => { setFormError(""); setDialog({ kind: "account-list" }); } }, h(Icon, { name: "plus", size: 18 }), "Add Account")
          : account
          ? h("div", { className: "sales-order-card order-account-card" },
              h("div", null, h("strong", null, account.name), h("span", null, [account.phone, account.location].filter(Boolean).join(" · ") || "Customer account")),
              h("button", { type: "button", className: "order-edit-button", onClick: () => setDialog({ kind: "account-list" }) }, "Change"),
            )
          : h("button", { type: "button", className: "sales-order-card order-add-row", onClick: () => { setFormError(""); setDialog({ kind: "account-list" }); } }, h(Icon, { name: "plus", size: 18 }), "Add Account"),
      ),
      h("section", { className: "sales-order-section" },
        h("h2", null, "Items"),
        items.length ? h("div", { className: "order-item-list" }, items.map((item) => h("article", { className: "sales-order-card order-item-card", key: item.id },
          h("div", { className: "order-item-heading" }, h("strong", null, item.name), h("button", { type: "button", className: "order-remove-button", "aria-label": `Remove ${item.name}`, onClick: () => setItems((current) => current.filter((line) => line.id !== item.id)) }, "×")),
          h("div", { className: "order-item-inputs" },
            h("label", null, "Qty", h("input", { type: "number", min: "0.01", max: stockLimited ? String(remainingStockFor(itemCatalog.find((product) => String(product.id) === String(item.productId)), item.id)) : undefined, step: "0.01", value: item.quantity, onChange: (event) => updateItem(item.id, "quantity", event.target.value) })),
            h("label", null, "Rate (₹)", h("input", { type: "number", min: "0", step: "0.01", value: item.rate, onChange: (event) => updateItem(item.id, "rate", event.target.value) })),
            h("strong", { className: "order-item-total" }, `₹${money(Number(item.quantity || 0) * Number(item.rate || 0))}`),
          ),
        ))) : null,
        h("button", { type: "button", className: "sales-order-card order-add-row", onClick: () => { setFormError(""); setDialog({ kind: "items" }); } }, h(Icon, { name: "plus", size: 18 }), "Add Item"),
      ),
      h("section", { className: "sales-order-section" },
        h("h2", null, "Bill Sundry"),
        sundries.length ? h("div", { className: "order-sundry-list" }, sundries.map((entry) => h("div", { className: "sales-order-card order-sundry-row", key: entry.id },
          h("span", null, entry.name, h("small", null, entry.kind === "discount" ? "Discount" : "Charge")),
          h("strong", null, `${entry.kind === "discount" ? "−" : "+"} ₹${money(entry.amount)}`),
          h("button", { type: "button", className: "order-remove-button", "aria-label": `Remove ${entry.name}`, onClick: () => setSundries((current) => current.filter((line) => line.id !== entry.id)) }, "×"),
        ))) : null,
        h("button", { type: "button", className: "sales-order-card order-add-row", onClick: () => { setSundryForm({ name: "", amount: "", kind: "charge" }); setFormError(""); setDialog({ kind: "sundry" }); } }, h(Icon, { name: "plus", size: 18 }), "Add Bill Sundry"),
      ),
      hasPaymentStatus ? h("section", { className: "sales-order-section" },
        h("h2", null, "Payment Status"),
        h("div", { className: "sales-order-card payment-status-card", role: "group", "aria-label": "Payment status" },
          [["paid", "Paid"], ["unpaid", "Unpaid"]].map(([value, label]) => h("button", {
            type: "button",
            key: value,
            className: paymentStatus === value ? "payment-status-option selected" : "payment-status-option",
            "aria-pressed": paymentStatus === value,
            onClick: () => setPaymentStatus(value),
          }, label)),
        ),
      ) : null,
      hasCompliance ? h("section", { className: "sales-order-section" },
        h("h2", null, "Compliance"),
        h("div", { className: "sales-order-card invoice-compliance-card" },
          h("label", { className: "eway-toggle-row" }, h("span", null, "E-Way Bill"), h("input", { type: "checkbox", checked: ewayEnabled, onChange: (event) => setEwayEnabled(event.target.checked) })),
          ewayEnabled ? h("input", { className: "eway-number-input", type: "text", maxLength: 30, placeholder: "E-Way Bill number", value: ewayBillNumber, onChange: (event) => setEwayBillNumber(event.target.value) }) : null,
        ),
      ) : null,
      h("section", { className: "sales-order-section" },
        h("h2", null, "Miscellaneous"),
        h("div", { className: "sales-order-card order-misc-card" },
          hasCompliance ? h("button", { type: "button", className: "order-misc-row", onClick: () => { setTransporterForm(transporter); setDialog({ kind: "transporter" }); } }, h("span", null, "Transporter"), h("span", null, transporter || "Add", h(Icon, { name: "chevron-down", size: 16 }))) : null,
          h("button", { type: "button", className: "order-misc-row", onClick: pickAttachment }, h("span", null, "Attach Files (Max 2)"), h("span", null, attachments.length ? `${attachments.length} attached` : "Add", h(Icon, { name: "chevron-down", size: 16 }))),
          attachments.length ? h("div", { className: "order-attachments" }, attachments.map((attachment) => h("div", { className: "order-attachment", key: attachment.id },
            h("span", null, attachment.name), h("button", { type: "button", "aria-label": `Remove ${attachment.name}`, onClick: () => removeAttachment(attachment.id) }, "×"),
          ))) : null,
          h("button", { type: "button", className: "order-misc-row", onClick: () => { setNoteForm(notes); setDialog({ kind: "notes" }); } }, h("span", null, notes ? "Notes added" : "Notes"), h("span", null, notes ? "Edit" : "Add", h(Icon, { name: "chevron-down", size: 16 }))),
        ),
      ),
      notice ? h("p", { className: "sales-order-notice", role: "status" }, notice) : null,
      h("p", { className: "sales-order-storage-note" }, `Saved for this account · ${branch?.name || "This branch"}`),
      h(PoweredByFooter),
    ),
    h("footer", { className: "sales-order-total-bar" },
      h("div", null, h("span", null, "Total"), h("strong", null, `₹ ${money(total)}`), h("button", { type: "button", className: "order-summary-link", onClick: () => setDialog({ kind: "summary" }) }, "View Summary  ⓘ")),
      h("button", { type: "button", className: "sales-order-save", onClick: saveOrder }, "Save"),
    ),
    renderDialog(),
  );
}

const TRANSACTION_GROUPS = [
  {
    id: "sales",
    label: "Sales",
    entries: [
      { id: "invoice", label: "Invoice", icon: "invoice", action: "invoice" },
      { id: "quotation", label: "Quotation", icon: "quotation", action: "quotation" },
      { id: "sales-order", label: "Sales Order", icon: "clipboard", action: "sales-order" },
      { id: "pro-forma", label: "Pro Forma Invoice", icon: "invoice" },
      { id: "delivery-challan", label: "Delivery Challan", icon: "branch" },
      { id: "receipts", label: "Receipts", icon: "transactions" },
      { id: "credit-note", label: "Credit Note", icon: "invoice" },
    ],
  },
  {
    id: "purchase",
    label: "Purchase",
    entries: [
      { id: "purchase-order", label: "Purchase Order", icon: "clipboard" },
      { id: "purchase-bill", label: "Purchase Bill", icon: "bill", action: "bill" },
      { id: "expense", label: "Expense", icon: "invoice" },
      { id: "payments", label: "Payments", icon: "transactions" },
      { id: "debit-note", label: "Debit Note", icon: "quotation" },
    ],
  },
  {
    id: "accounting",
    label: "Accounting & Stocks",
    entries: [
      { id: "bank-cash", label: "Bank/Cash", icon: "masters", action: "bank-cash" },
      { id: "stock-adjustment", label: "Stock Adjustment", icon: "branch" },
      { id: "journal-entry", label: "Journal Entry", icon: "transactions" },
    ],
  },
];

function TransactionsPage({ onCreate, onMessage }) {
  const [openGroups, setOpenGroups] = React.useState({ sales: true, purchase: true, accounting: false });
  const [searchOpen, setSearchOpen] = React.useState(false);
  const [query, setQuery] = React.useState("");
  const normalizedQuery = query.trim().toLowerCase();
  const groups = TRANSACTION_GROUPS.map((group) => ({
    ...group,
    entries: group.entries.filter((entry) => !normalizedQuery || entry.label.toLowerCase().includes(normalizedQuery)),
  })).filter((group) => group.entries.length > 0 || (!normalizedQuery && group.id === "accounting"));

  const chooseEntry = (entry) => {
    if (entry.action) onCreate(entry.action);
    else onMessage(entry.label, `${entry.label} creation will be available here.`);
  };

  return h("section", { className: "transactions-page", "aria-label": "Transactions" },
    h("div", { className: "transactions-topbar" },
      h("div", { className: "transactions-title-row" },
        h("h1", null, "Transactions"),
        h("button", { type: "button", className: "transactions-search-toggle", "aria-label": searchOpen ? "Close search" : "Search transactions", onClick: () => { setSearchOpen((open) => !open); setQuery(""); } }, searchOpen ? h("span", { className: "close-mark" }, "×") : h(Icon, { name: "search", size: 24, strokeWidth: 1.7 })),
      ),
      searchOpen ? h("label", { className: "transactions-search-field" }, h(Icon, { name: "search", size: 19 }), h("input", { type: "search", autoFocus: true, value: query, placeholder: "Search transactions", onChange: (event) => setQuery(event.target.value) })) : null,
    ),
    h("div", { className: "transactions-list" }, groups.length ? groups.map((group) => h("section", { className: "transaction-group", key: group.id },
      h("button", { type: "button", className: "transaction-group-heading", "aria-expanded": normalizedQuery ? true : Boolean(openGroups[group.id]), onClick: () => setOpenGroups((current) => ({ ...current, [group.id]: !current[group.id] })) },
        h("span", null, group.label), h(Icon, { name: "chevron-down", size: 21, className: normalizedQuery || openGroups[group.id] ? "transaction-group-chevron expanded" : "transaction-group-chevron" }),
      ),
      normalizedQuery || openGroups[group.id] ? h("div", { className: "transaction-group-list" }, group.entries.map((entry) => h("div", { className: "transaction-row", key: entry.id },
        h("button", { type: "button", className: "transaction-row-main", onClick: () => chooseEntry(entry), "aria-label": `Open ${entry.label}` },
          h("span", { className: "transaction-row-icon" }, h(Icon, { name: entry.icon, size: 24, strokeWidth: 1.8 })),
          h("span", { className: "transaction-row-label" }, entry.label),
          h(Icon, { name: "chevron-right", size: 19, className: "transaction-row-chevron" }),
        ),
        h("span", { className: "transaction-row-divider" }),
        h("button", { type: "button", className: "transaction-row-add", "aria-label": `Create ${entry.label}`, onClick: () => chooseEntry(entry) }, h(Icon, { name: "plus", size: 23, strokeWidth: 2 })),
      ))) : null,
    )) : h("div", { className: "transactions-no-results" }, "No transaction types match your search.")),
  );
}

const MASTER_ENTRIES = {
  customer: { label: "Customer", storageKey: (branchId) => `unnati.customers.${branchId}`, fields: ["phone", "location"] },
  vendor: { label: "Vendor", storageKey: (branchId) => `unnati.vendors.${branchId}`, fields: ["phone", "location"] },
  chart: { label: "Chart of Accounts", storageKey: (branchId) => `unnati.chartOfAccounts.${branchId}`, fields: ["accountType"] },
  accountGroup: { label: "Account Groups", storageKey: (branchId) => `unnati.accountGroups.${branchId}`, fields: [] },
  transporter: { label: "Transporters", storageKey: (branchId) => `unnati.transporters.${branchId}`, fields: ["phone"] },
  category: { label: "Categories", storageKey: (branchId) => `unnati.itemCategories.${branchId}`, fields: [] },
  unit: { label: "Units", storageKey: (branchId) => `unnati.customItemUnits.${branchId}`, fields: ["code"] },
};

function MastersPage({ branch, onMessage, onOpenInventory, onOpenBankCash, onCreateItem }) {
  const branchId = branch?.id || "no-branch";
  const [expanded, setExpanded] = React.useState({ account: true, customerVendor: true, bankCash: true, items: true });
  const [dialog, setDialog] = React.useState(null);
  const [recordName, setRecordName] = React.useState("");
  const [recordExtra, setRecordExtra] = React.useState("");
  const [recordPhone, setRecordPhone] = React.useState("");
  const [recordLocation, setRecordLocation] = React.useState("");
  const [recordError, setRecordError] = React.useState("");
  const activeTarget = dialog?.target ? MASTER_ENTRIES[dialog.target] : null;
  const singularLabel = dialog?.target === "accountGroup" ? "Account Group"
    : dialog?.target === "category" ? "Category"
      : dialog?.target === "unit" ? "Unit"
        : dialog?.target === "transporter" ? "Transporter"
          : dialog?.target === "chart" ? "Chart of Accounts"
            : activeTarget?.label || "Record";
  const recordKey = activeTarget?.storageKey(branchId);
  const records = activeTarget
    ? dialog?.target === "category"
      ? readBranchMasterList("unnati.itemCategories", branchId)
      : dialog?.target === "unit"
        ? readBranchMasterList("unnati.customItemUnits", branchId)
        : readLocalList(recordKey)
    : [];

  React.useEffect(() => {
    window.handleMastersBack = () => {
      if (!dialog) return false;
      if (dialog.target === "category" && dialog.create) {
        setDialog({ target: "category", create: false });
        return true;
      }
      if (dialog.target === "category" && dialog.editRecord) {
        setDialog({ target: "category", create: false });
        return true;
      }
      setDialog(null);
      return true;
    };
    return () => { delete window.handleMastersBack; };
  }, [dialog]);

  const manage = (target, create = false) => {
    setRecordName("");
    setRecordExtra("");
    setRecordPhone("");
    setRecordLocation("");
    setRecordError("");
    setDialog({ target, create });
  };

  const saveRecord = () => {
    const name = recordName.trim();
    if (!name) return setRecordError(`Enter a ${singularLabel.toLowerCase()} name.`);
    let record;
    if (dialog.target === "category") record = name;
    else if (dialog.target === "unit") {
      const code = recordExtra.trim().toUpperCase() || name.replace(/[^a-z0-9]/gi, "").slice(0, 3).toUpperCase();
      record = { label: name, code };
    } else {
      record = { id: `${Date.now()}-${Math.random().toString(36).slice(2, 7)}`, name };
      if (activeTarget.fields.includes("phone")) record.phone = recordPhone.trim();
      if (activeTarget.fields.includes("location")) record.location = recordLocation.trim();
      if (activeTarget.fields.includes("accountType")) record.accountType = recordExtra.trim();
    }
    const duplicate = records.some((entry) => itemCategoryName(entry).toLowerCase() === name.toLowerCase());
    if (duplicate) return setRecordError("That name is already in this list.");
    try {
      saveLocalData(recordKey, JSON.stringify([record, ...records]));
      setRecordName("");
      setRecordExtra("");
      setRecordError("");
      setDialog({ target: dialog.target, create: false });
    } catch (_) {
      setRecordError("Couldn't save this record on the phone.");
    }
  };

  const masterRow = ({ label, icon, onOpen, onAdd, nested = false, expandKey }) => h("div", { className: nested ? "master-row nested" : expandKey ? "master-row expandable" : "master-row", key: label },
    h("button", { type: "button", className: "master-row-main", onClick: onOpen },
      icon ? h("span", { className: "master-row-icon" }, h(Icon, { name: icon, size: 24 })) : null,
      h("span", { className: "master-row-label" }, label),
      h(Icon, { name: "chevron-right", size: 19, className: "master-row-next" }),
    ),
    onAdd ? h("span", { className: "master-row-divider" }) : null,
    onAdd ? h("button", { type: "button", className: "master-row-add", "aria-label": `Add ${label}`, onClick: onAdd }, h(Icon, { name: "plus", size: 23, strokeWidth: 2 })) : null,
    expandKey ? h("button", { type: "button", className: "master-row-expand", "aria-label": `${expanded[expandKey] ? "Collapse" : "Expand"} ${label}`, "aria-expanded": Boolean(expanded[expandKey]), onClick: () => setExpanded((current) => ({ ...current, [expandKey]: !current[expandKey] })) }, h(Icon, { name: "chevron-down", size: 21, className: expanded[expandKey] ? "master-expand-icon expanded" : "master-expand-icon" })) : null,
  );

  const recordDialog = () => {
    if (!dialog || !activeTarget) return null;
    if (dialog.target === "category" && dialog.create) {
      return h(ItemCategoryCreateSheet, {
        branchId,
        existingCategories: records,
        onBack: () => setDialog({ target: "category", create: false }),
        onSave: (categoryRecord) => {
          if (records.some((entry) => itemCategoryName(entry).toLowerCase() === categoryRecord.name.toLowerCase())) return "That category already exists.";
          try {
            saveLocalData(recordKey, JSON.stringify([categoryRecord, ...records]));
            setRecordError("");
            setDialog({ target: "category", create: false });
          } catch (_) {
            return "Couldn't save this category on the phone.";
          }
        },
      });
    }
    if (dialog.target === "category" && dialog.editRecord) {
      const originalName = itemCategoryName(dialog.editRecord);
      const saveCategoryEdit = () => {
        const name = recordName.trim();
        if (!name) return setRecordError("Enter a category name.");
        const index = records.findIndex((entry) => itemCategoryName(entry) === originalName);
        if (index < 0) return setRecordError("This category is no longer in the list. Go back and reopen it.");
        if (records.some((entry, entryIndex) => entryIndex !== index && itemCategoryName(entry).toLowerCase() === name.toLowerCase())) return setRecordError("That category already exists.");
        const next = [...records];
        next[index] = typeof next[index] === "string" ? name : { ...next[index], name };
        try {
          saveLocalData(recordKey, JSON.stringify(next));
          setRecordError("");
          setDialog({ target: "category", create: false });
        } catch (_) {
          setRecordError("Couldn't save this category on the phone.");
        }
      };
      return h(DashboardDialog, { title: "Edit Category", className: "dashboard-dialog-categories", onClose: () => setDialog({ target: "category", create: false }) },
        h("div", { className: "master-form" },
          h("label", null, "Category name", h("input", { type: "text", maxLength: 100, autoFocus: true, value: recordName, onChange: (event) => { setRecordName(event.target.value); setRecordError(""); } })),
          recordError ? h("p", { className: "notice validation", role: "alert" }, recordError) : null,
          h("button", { type: "button", className: "continue-button order-modal-primary", onClick: saveCategoryEdit }, "Save changes"),
          h("button", { type: "button", className: "text-link", onClick: () => { setRecordError(""); setDialog({ target: "category", create: false }); } }, "Back to categories"),
        ),
      );
    }
    const title = dialog.create ? `Add ${singularLabel}` : `Manage ${activeTarget.label}`;
    return h(DashboardDialog, { title, className: dialog.target === "category" ? "dashboard-dialog-categories" : "", onClose: () => setDialog(null) },
      dialog.create
        ? h("div", { className: "master-form" },
            h("label", null, `${singularLabel} name`, h("input", { type: "text", maxLength: 100, value: recordName, onChange: (event) => setRecordName(event.target.value) })),
            activeTarget.fields.includes("phone") ? h("label", null, "Phone (optional)", h("input", { type: "tel", maxLength: 16, value: recordPhone, onChange: (event) => setRecordPhone(event.target.value) })) : null,
            activeTarget.fields.includes("location") ? h("label", null, "Address / city (optional)", h("input", { type: "text", maxLength: 120, value: recordLocation, onChange: (event) => setRecordLocation(event.target.value) })) : null,
            activeTarget.fields.includes("code") ? h("label", null, "Unit code (optional)", h("input", { type: "text", maxLength: 24, value: recordExtra, onChange: (event) => setRecordExtra(event.target.value) })) : null,
            activeTarget.fields.includes("accountType") ? h("label", null, "Account type (optional)", h("input", { type: "text", maxLength: 60, value: recordExtra, onChange: (event) => setRecordExtra(event.target.value) })) : null,
            recordError ? h("p", { className: "notice validation", role: "alert" }, recordError) : null,
            h("button", { type: "button", className: "continue-button order-modal-primary", onClick: saveRecord }, "Save"),
          )
        : h(React.Fragment, null,
            records.length ? h("div", { className: "master-record-list" }, records.map((record, index) => h(dialog.target === "category" ? "button" : "div", {
              className: dialog.target === "category" ? "master-record master-record-button" : "master-record",
              key: record.id || record.name || record.label || record || index,
              type: dialog.target === "category" ? "button" : undefined,
              onClick: dialog.target === "category" ? () => { setRecordName(itemCategoryName(record)); setRecordError(""); setDialog({ target: "category", create: false, editRecord: record }); } : undefined,
            },
              h("strong", null, itemCategoryName(record)),
              typeof record === "object" && (record.phone || record.location || record.code || record.parent_category || record.hsn_sac || record.tax_rate != null || record.is_primary)
                ? h("span", null, [record.code, record.is_primary ? "Primary" : record.parent_category, record.hsn_sac ? `HSN/SAC ${record.hsn_sac}` : "", record.tax_rate != null ? `${record.tax_rate}% tax` : "", record.phone, record.location].filter(Boolean).join(" · "))
                : null,
              dialog.target === "category" ? h(Icon, { name: "chevron-right", size: 18, className: "master-record-edit-icon" }) : null,
            ))) : h("p", { className: "dialog-copy" }, `No ${activeTarget.label.toLowerCase()} added yet.`),
            h("button", { type: "button", className: "order-add-choice", onClick: () => { setRecordName(""); setRecordExtra(""); setRecordPhone(""); setRecordLocation(""); setRecordError(""); setDialog({ target: dialog.target, create: true }); } }, h(Icon, { name: "plus", size: 18 }), `Add ${singularLabel}`),
          ),
    );
  };

  return h("section", { className: "masters-page", "aria-label": "Masters" },
    h("div", { className: "masters-topbar" }, h("div", { className: "masters-title-row" }, h("h1", null, "Masters"))),
    h("div", { className: "masters-list" },
    h("section", { className: "master-category" },
      h("button", { type: "button", className: "master-category-heading", "aria-expanded": expanded.account, onClick: () => setExpanded((current) => ({ ...current, account: !current.account })) }, h("span", null, "Account"), h(Icon, { name: "chevron-down", size: 21, className: expanded.account ? "master-expand-icon expanded" : "master-expand-icon" })),
      expanded.account ? h("div", { className: "master-category-list" },
        masterRow({ label: "Customer & Vendor", icon: "users", expandKey: "customerVendor", onOpen: () => setExpanded((current) => ({ ...current, customerVendor: !current.customerVendor })) }),
        expanded.customerVendor ? h(React.Fragment, null,
          masterRow({ label: "Customer", nested: true, onOpen: () => manage("customer"), onAdd: () => manage("customer", true) }),
          masterRow({ label: "Vendor", nested: true, onOpen: () => manage("vendor"), onAdd: () => manage("vendor", true) }),
        ) : null,
        masterRow({ label: "Bank & Cash", icon: "bank", expandKey: "bankCash", onOpen: () => setExpanded((current) => ({ ...current, bankCash: !current.bankCash })) }),
        expanded.bankCash ? h(React.Fragment, null,
          masterRow({ label: "Bank", nested: true, onOpen: () => onOpenBankCash("bank"), onAdd: () => onOpenBankCash("bank") }),
          masterRow({ label: "Cash", nested: true, onOpen: () => onOpenBankCash("cash"), onAdd: () => onOpenBankCash("cash") }),
        ) : null,
        masterRow({ label: "Chart of Accounts", icon: "chart", onOpen: () => manage("chart"), onAdd: () => manage("chart", true) }),
        masterRow({ label: "Account Groups", icon: "transactions", onOpen: () => manage("accountGroup"), onAdd: () => manage("accountGroup", true) }),
        masterRow({ label: "Transporters", icon: "truck", onOpen: () => manage("transporter"), onAdd: () => manage("transporter", true) }),
      ) : null,
    ),
    h("section", { className: "master-category items-category" },
      h("button", { type: "button", className: "master-category-heading", "aria-expanded": expanded.items, onClick: () => setExpanded((current) => ({ ...current, items: !current.items })) }, h("span", null, "Items"), h(Icon, { name: "chevron-down", size: 21, className: expanded.items ? "master-expand-icon expanded" : "master-expand-icon" })),
      expanded.items ? h("div", { className: "master-category-list" },
        masterRow({ label: "Items", icon: "box", onOpen: onOpenInventory, onAdd: onCreateItem }),
        masterRow({ label: "Categories", icon: "category", onOpen: () => manage("category"), onAdd: () => manage("category", true) }),
        masterRow({ label: "Units", icon: "ruler", onOpen: () => manage("unit"), onAdd: () => manage("unit", true) }),
      ) : null,
    ),
    ),
    recordDialog(),
  );
}

const REPORT_GROUPS = [
  {
    id: "financial",
    label: "Financial Reports",
    entries: [
      { id: "accountLedger", label: "Account Ledger", icon: "ledger" },
      { id: "accountsReceivable", label: "Accounts Receivable", icon: "arrow-down" },
      { id: "accountsPayable", label: "Accounts Payable", icon: "arrow-up" },
      { id: "trialBalance", label: "Trial Balance", icon: "scales" },
    ],
  },
  {
    id: "performance",
    label: "Business Performance",
    entries: [
      { id: "salesAnalysis", label: "Sales Analysis", icon: "trend" },
      { id: "purchaseAnalysis", label: "Purchase Analysis", icon: "cart" },
      { id: "profitLoss", label: "Profit & Loss", icon: "profit" },
    ],
  },
  {
    id: "inventory",
    label: "Inventory Reports",
    entries: [
      { id: "inventoryLedger", label: "Inventory Ledger", icon: "clipboard" },
      { id: "stockSummary", label: "Stock Summary", icon: "box-check" },
      { id: "stockValuation", label: "Stock Valuation", icon: "gauge" },
    ],
  },
  {
    id: "gst",
    label: "GST Reports",
    entries: [
      { id: "gstSales", label: "GST Sales Report", icon: "gst" },
      { id: "gstPurchase", label: "GST Purchase Report", icon: "gst" },
      { id: "gstSummary", label: "GST Summary", icon: "gst" },
    ],
  },
];

function ReportsPage({ onOpenReport }) {
  const [expanded, setExpanded] = React.useState({ financial: true, performance: true, inventory: true, gst: true });
  return h("section", { className: "reports-page", "aria-label": "Reports" },
    h("div", { className: "reports-topbar" }, h("div", { className: "reports-title-row" }, h("h1", null, "Reports"))),
    h("div", { className: "reports-list" }, REPORT_GROUPS.map((group) => h("section", { className: "report-category", key: group.id },
      h("button", {
        type: "button",
        className: "report-category-heading",
        "aria-expanded": Boolean(expanded[group.id]),
        onClick: () => setExpanded((current) => ({ ...current, [group.id]: !current[group.id] })),
      }, h("span", null, group.label), h(Icon, { name: "chevron-down", size: 21, className: expanded[group.id] ? "master-expand-icon expanded" : "master-expand-icon" })),
      expanded[group.id] ? h("div", { className: "report-category-list" }, group.entries.map((entry) => h("button", {
        type: "button",
        className: "report-row",
        key: entry.id,
        onClick: () => onOpenReport(entry),
      },
        h("span", { className: "report-row-icon" }, h(Icon, { name: entry.icon, size: 24, strokeWidth: 1.8 })),
        h("span", { className: "report-row-label" }, entry.label),
        h(Icon, { name: "chevron-right", size: 20, className: "report-row-next" }),
      ))) : null,
    ))),
  );
}

const STANDARD_LEDGER_ACCOUNTS = [
  ["Additional Cess Input", "Duties & Taxes"],
  ["Additional Cess Output", "Duties & Taxes"],
  ["Advertisement / Marketing", "Expenses (Indirect/Adm.)"],
  ["Bank Charges", "Expenses (Indirect/Adm.)"],
  ["Cash", "Cash in hand"],
  ["Cess Input", "Duties & Taxes"],
  ["Cess Output", "Duties & Taxes"],
  ["CGST Input", "Duties & Taxes"],
  ["CGST Output", "Duties & Taxes"],
  ["Commission Sales", "Expenses (Indirect/Adm.)"],
  ["Computers", "Fixed Assets"],
  ["Depreciation", "Expenses (Indirect/Adm.)"],
  ["Electricity Expense", "Expenses (Indirect/Adm.)"],
  ["Freight Inward", "Expenses (Direct/Mfg.)"],
  ["Freight Outward", "Expenses (Indirect/Adm.)"],
  ["Furniture & Fixture", "Fixed Assets"],
  ["IGST Input", "Duties & Taxes"],
  ["IGST Output", "Duties & Taxes"],
  ["Input VAT", "Duties & Taxes"],
  ["Insurance Charges", "Expenses (Indirect/Adm.)"],
  ["Legal & Audit Exp.", "Expenses (Indirect/Adm.)"],
  ["Misc Expense", "Expenses (Indirect/Adm.)"],
  ["Office Equipments", "Fixed Assets"],
  ["Output VAT", "Duties & Taxes"],
  ["Plant & Machinery", "Fixed Assets"],
  ["Printing & Stationery", "Expenses (Indirect/Adm.)"],
  ["Professional Fees", "Expenses (Indirect/Adm.)"],
  ["Profit & Loss", "Profit & Loss"],
  ["Purchase", "Purchase"],
  ["Purchase Cash", "Sundry Creditors"],
  ["Raw Materials & Consumables", "Expenses (Indirect/Adm.)"],
  ["Rebate & Discount", "Expenses (Indirect/Adm.)"],
  ["Rent", "Expenses (Indirect/Adm.)"],
  ["Repairs & Maintenance", "Expenses (Indirect/Adm.)"],
  ["Round off", "Expenses (Indirect/Adm.)"],
  ["Salary Expense", "Expenses (Indirect/Adm.)"],
];

function AccountLedgerReport({ branch, onBack }) {
  const branchId = branch?.id || "no-branch";
  const [selected, setSelected] = React.useState(null);
  const [pickerOpen, setPickerOpen] = React.useState(false);
  const [entryOpen, setEntryOpen] = React.useState(false);
  const [entryForm, setEntryForm] = React.useState({ date: localDateValue(), direction: "debit", amount: "", description: "" });
  const [entryError, setEntryError] = React.useState("");
  const [query, setQuery] = React.useState("");
  const bankCash = readLocalList(`unnati.bankCash.${branchId}`);
  const invoices = readLocalList(`unnati.invoices.${branchId}`);
  const bills = readLocalList(`unnati.bills.${branchId}`);
  const savedLedgerEntries = readLocalList(`unnati.ledgerEntries.${branchId}`);
  const cashBalance = bankCash.filter((account) => account.type === "cash").reduce((sum, account) => sum + Number(account.balance || 0), 0)
    + invoices.filter((invoice) => String(invoice.account?.name || "").toLowerCase() === "cash").reduce((sum, invoice) => sum + Number(invoice.total || 0), 0);
  const purchaseBalance = bills.reduce((sum, bill) => sum + Number(bill.total || 0), 0);
  const accounts = [
    ...STANDARD_LEDGER_ACCOUNTS.map(([name, group]) => ({
      id: `standard-${name}`,
      name,
      group,
      balance: name === "Cash" ? cashBalance : name === "Purchase" ? purchaseBalance : 0,
    })),
    ...readLocalList(`unnati.chartOfAccounts.${branchId}`).map((record) => ({
      id: record.id || `custom-${record.name}`,
      name: record.name || record.label || "Account",
      group: record.accountType || "Other Accounts",
      balance: Number(record.openingBalance || 0),
    })),
    ...bankCash.filter((account) => account.type === "bank" || (account.type === "cash" && String(account.name || "").toLowerCase() !== "cash")).map((account) => ({
      id: `bank-cash-${account.id}`,
      name: account.name,
      group: account.type === "cash" ? "Cash in hand" : "Bank Accounts",
      balance: Number(account.balance || 0),
    })),
  ].reduce((list, account) => {
    const match = list.find((entry) => entry.name.toLowerCase() === account.name.toLowerCase());
    if (!match) list.push(account);
    else if (account.id.startsWith("bank-cash-") || account.id.startsWith("custom-")) match.balance = account.balance;
    return list;
  }, []).map((account) => ({
    ...account,
    balance: Number(account.balance || 0) + savedLedgerEntries
      .filter((entry) => String(entry.accountId) === String(account.id))
      .reduce((sum, entry) => sum + (entry.direction === "debit" ? 1 : -1) * Number(entry.amount || 0), 0),
  })).sort((left, right) => left.name.localeCompare(right.name));
  const selectedAccount = selected ? accounts.find((account) => account.id === selected.id) || selected : null;
  const visibleAccounts = accounts.filter((account) => `${account.name} ${account.group}`.toLowerCase().includes(query.trim().toLowerCase()));
  const money = (value) => `₹${Math.abs(Number(value || 0)).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`;
  const documentLedgerEntries = selected?.name === "Purchase"
    ? bills.map((entry) => ({ id: `bill-${entry.id}`, label: entry.customer?.name || entry.vendor?.name || entry.account?.name || entry.accountName || "Purchase party", account: entry.account?.name || "Purchase", date: entry.date, amount: Number(entry.total || 0), record: entry, documentType: "bill" }))
    : selected
      ? invoices.filter((entry) => entry.account?.name?.toLowerCase() === selected.name.toLowerCase()).map((entry) => ({ id: `invoice-${entry.id}`, label: entry.customer?.name || entry.party?.name || entry.accountName || "Customer", account: entry.account?.name || "Account", date: entry.date, amount: Number(entry.total || 0), record: entry, documentType: "invoice" }))
      : [];
  const ledgerEntries = [
    ...documentLedgerEntries,
    ...savedLedgerEntries.filter((entry) => selected && String(entry.accountId) === String(selected.id)).map((entry) => ({
      id: entry.id,
      label: entry.description || "Manual entry",
      account: entry.accountName || selected.name,
      date: entry.date,
      amount: Number(entry.amount || 0),
      direction: entry.direction,
      manual: true,
    })),
  ].sort((left, right) => String(right.date || "").localeCompare(String(left.date || "")));

  React.useEffect(() => {
    window.handleLedgerAccountBack = () => {
      if (entryOpen) {
        setEntryOpen(false);
        return true;
      }
      if (!pickerOpen) return false;
      setPickerOpen(false);
      return true;
    };
    return () => { delete window.handleLedgerAccountBack; };
  }, [entryOpen, pickerOpen]);

  const accountBalance = Number(selectedAccount?.balance || 0);
  const openLedgerDocument = (entry) => {
    if (!entry.record || !["invoice", "bill"].includes(entry.documentType)) return;
    const partyName = entry.record.customer?.name || entry.record.vendor?.name || entry.record.party?.name || entry.record.accountName || entry.record.account?.name || "Party";
    const bill = billExportData(entry.documentType, branch, entry.record, savedDocumentTemplate());
    openDocumentExport(
      `${partyName} · ${entry.documentType === "bill" ? "Bill" : "Invoice"}`,
      `${branch?.name || "Branch"} · ${entry.date || ""}`,
      ["Details", "Value"],
      documentExportRows(entry.documentType === "bill" ? "Purchase Bill" : "Invoice", branch, entry.record),
      bill,
    );
  };
  const saveLedgerEntry = () => {
    const amount = Number(entryForm.amount);
    if (!selectedAccount) return setEntryError("Select an account first.");
    if (!entryForm.date || Number.isNaN(new Date(`${entryForm.date}T00:00:00`).getTime())) return setEntryError("Choose a valid date.");
    if (!Number.isFinite(amount) || amount <= 0) return setEntryError("Enter an amount greater than zero.");
    const newEntry = {
      id: `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`,
      accountId: String(selectedAccount.id),
      accountName: selectedAccount.name,
      date: entryForm.date,
      direction: entryForm.direction,
      amount,
      description: entryForm.description.trim(),
    };
    try {
      saveLocalData(`unnati.ledgerEntries.${branchId}`, JSON.stringify([newEntry, ...savedLedgerEntries]));
      setEntryOpen(false);
      setEntryError("");
      setEntryForm({ date: localDateValue(), direction: "debit", amount: "", description: "" });
    } catch (_) {
      setEntryError("Couldn't save this entry on the phone.");
    }
  };
  return h("section", { className: "account-ledger-page account-ledger-fixed", "aria-label": "Account Ledger" },
    h("div", { className: "ledger-topbar" },
      h("header", { className: "report-detail-heading" },
        h("button", { type: "button", className: "report-detail-back", "aria-label": "Back to reports", onClick: onBack }, h(Icon, { name: "chevron-right", size: 21, className: "sales-back-icon" })),
        h("h1", null, "Account Ledger"),
        selected ? h("button", { type: "button", className: "report-detail-export", "aria-label": "Save, share or print ledger", onClick: () => openDocumentExport(
          `Account Ledger - ${selected.name}`,
          `${branch?.name || "Branch"} · ${selectedAccount.group} · Balance ${money(accountBalance)}`,
          ["Entry", "Date", "Account", "Amount"],
          ledgerEntries.map((entry) => [entry.label, entry.date || "", entry.account, `${money(entry.amount)}${entry.manual ? ` ${entry.direction === "debit" ? "Dr." : "Cr."}` : ""}`]),
        ) }, h(Icon, { name: "share", size: 21 })) : h("span", { className: "report-detail-spacer" }),
      ),
      h("p", { className: "report-detail-branch" }, branch?.name || "Choose branch"),
    ),
    h("button", { type: "button", className: "ledger-account-select", onClick: () => { setQuery(""); setPickerOpen(true); } },
      h("span", null, selected?.name || "Select Account"),
      h(Icon, { name: "chevron-down", size: 20 }),
    ),
    selected ? h(React.Fragment, null,
      h("section", { className: "ledger-selected-account" },
        h("div", null, h("strong", null, selected.name), h("span", null, selected.group)),
        h("strong", { className: accountBalance < 0 ? "ledger-account-balance credit" : "ledger-account-balance" }, `${money(accountBalance)} ${accountBalance < 0 ? "Cr." : "Dr."}`),
      ),
      h("button", { type: "button", className: "ledger-add-entry", onClick: () => { setEntryForm({ date: localDateValue(), direction: "debit", amount: "", description: "" }); setEntryError(""); setEntryOpen(true); } }, h(Icon, { name: "plus", size: 18 }), "Add entry"),
      h("section", { className: "report-detail-list", "aria-label": `${selected.name} transactions` },
        ledgerEntries.length ? ledgerEntries.map((entry) => h("article", {
          className: `report-detail-row${entry.record ? " ledger-document-row" : ""}`,
          key: entry.id,
          ...(entry.record ? { role: "button", tabIndex: 0, "aria-label": `Open ${entry.documentType} PDF for ${entry.label}`, onClick: () => openLedgerDocument(entry), onKeyDown: (event) => { if (event.key === "Enter" || event.key === " ") { event.preventDefault(); openLedgerDocument(entry); } } } : {}),
        },
          h("div", { className: "report-detail-row-copy" }, h("strong", null, entry.label), h("span", null, `${entry.account} · ${entry.date ? orderDateLabel(entry.date) : "Date not set"}`)),
          entry.manual
            ? h("div", { className: "report-detail-row-values" },
                h("span", { className: `ledger-entry-kind ${entry.direction}` }, entry.direction === "debit" ? "Debit" : "Credit"),
                h("strong", { className: "report-detail-row-value" }, money(entry.amount)),
              )
            : h("strong", { className: "report-detail-row-value" }, money(entry.amount)),
        )) : h("div", { className: "report-detail-empty" },
          h(Icon, { name: "empty-doc", size: 54, strokeWidth: 1.4 }),
          h("strong", null, "No entries for this account yet"),
          h("p", null, "Saved matching invoices or bills will appear here."),
        ),
      ),
    ) : h("div", { className: "report-detail-empty ledger-empty" },
      h(Icon, { name: "ledger", size: 54, strokeWidth: 1.4 }),
      h("strong", null, "Choose an account"),
      h("p", null, "Select an account to view its balance and saved entries."),
    ),
    pickerOpen ? h("div", { className: "ledger-select-backdrop" },
      h("section", { className: "ledger-select-sheet", role: "dialog", "aria-modal": "true", "aria-label": "Select Account" },
        h("div", { className: "ledger-select-top" },
          h("span", { className: "ledger-select-handle" }),
          h("header", { className: "ledger-select-heading" },
            h("button", { type: "button", className: "report-detail-back", "aria-label": "Close account list", onClick: () => setPickerOpen(false) }, h(Icon, { name: "chevron-right", size: 21, className: "sales-back-icon" })),
            h("h2", null, "Select Account"),
            h("span", { className: "report-detail-spacer" }),
          ),
        ),
        h("div", { className: "ledger-select-list" }, visibleAccounts.length ? visibleAccounts.map((account) => h("button", {
          type: "button",
          className: selected?.id === account.id ? "ledger-account-option selected" : "ledger-account-option",
          key: account.id,
          onClick: () => { setSelected(account); setPickerOpen(false); setQuery(""); },
        },
          h("span", { className: "ledger-option-copy" }, h("strong", null, account.name), h("span", { className: "ledger-account-group" }, account.group)),
          h("span", { className: account.balance < 0 ? "ledger-option-balance credit" : "ledger-option-balance" }, money(account.balance), h("em", null, account.balance < 0 ? "Cr." : "Dr.")),
        )) : h("p", { className: "ledger-account-no-results" }, "No accounts match your search.")),
        h("footer", { className: "ledger-select-search" },
          h(Icon, { name: "search", size: 20 }),
          h("input", { type: "search", value: query, placeholder: "Search", onChange: (event) => setQuery(event.target.value) }),
        ),
      ),
    ) : null,
    entryOpen ? h(DashboardDialog, { title: "Add ledger entry", onClose: () => setEntryOpen(false) },
      h("div", { className: "ledger-entry-form" },
        h("p", { className: "ledger-entry-account" }, selectedAccount?.name || "Select an account"),
        h("label", null, "Date", h("input", { type: "date", value: entryForm.date, onChange: (event) => setEntryForm((current) => ({ ...current, date: event.target.value })) })),
        h("span", { className: "ledger-entry-label" }, "Entry type"),
        h("div", { className: "ledger-entry-directions" },
          [["debit", "Debit"], ["credit", "Credit"]].map(([value, label]) => h("button", { type: "button", key: value, className: entryForm.direction === value ? "selected" : "", onClick: () => setEntryForm((current) => ({ ...current, direction: value })) }, label)),
        ),
        h("label", null, "Amount (₹)", h("input", { type: "number", min: "0.01", step: "0.01", inputMode: "decimal", value: entryForm.amount, onChange: (event) => setEntryForm((current) => ({ ...current, amount: event.target.value })) })),
        h("label", null, "Description", h("input", { type: "text", maxLength: 160, value: entryForm.description, placeholder: "What is this entry for?", onChange: (event) => setEntryForm((current) => ({ ...current, description: event.target.value })) })),
        entryError ? h("p", { className: "notice validation", role: "alert" }, entryError) : null,
        h("button", { type: "button", className: "continue-button order-modal-primary", onClick: saveLedgerEntry }, "Save entry"),
      ),
    ) : null,
  );
}

function formatFinancialYear(offset = 0) {
  const today = new Date();
  const year = today.getFullYear() - (today.getMonth() < 3 ? 1 : 0) + offset;
  const format = (date) => `${String(date.getDate()).padStart(2, "0")}-${date.toLocaleString("en-IN", { month: "short" })}-${String(date.getFullYear()).slice(-2)}`;
  return `${format(new Date(year, 3, 1))} To ${format(new Date(year + 1, 2, 31))}`;
}

function ReceivableEmptyArtwork() {
  return h("svg", { className: "receivable-empty-art", viewBox: "0 0 300 190", role: "img", "aria-label": "Empty folder illustration" },
    h("path", { d: "m28 67 58-29 36 42 22-48 72 38-26 30-92 12-45 16z", fill: "#f5f3fa" }),
    h("path", { d: "m113 86 39-43 46 23-13 66-44 5z", fill: "#f9f8fc" }),
    h("path", { d: "m125 65 43 23m-38-14 31 17m-35-8 26 14", stroke: "#e9e5f0", strokeWidth: "2", strokeLinecap: "round" }),
    h("path", { d: "M164 83h48a9 9 0 0 1 9 9v58a12 12 0 0 1-12 12h-42l-19-68z", fill: "#817b94" }),
    h("path", { d: "M52 91h75l16-20h41a10 10 0 0 1 10 10l12 71a11 11 0 0 1-11 13H57a11 11 0 0 1-11-10V102a11 11 0 0 1 6-11Z", fill: "#d8c2f5" }),
    h("path", { d: "m83 113 27 27m0-27-27 27", stroke: "#fff", strokeWidth: "6", strokeLinecap: "round" }),
    h("path", { d: "M233 42c-8 0-13 6-13 14 0 6 3 11 7 13l-3 11h18l-3-11c5-3 7-7 7-13 0-8-5-14-13-14Z", fill: "#433d49" }),
    h("path", { d: "M224 66c-5 3-9 7-10 14l-5 26 11 3 5-17 3 22 24-1 1-28c0-9-5-16-13-19l-5 7-7-7z", fill: "#b48bd0" }),
    h("path", { d: "m227 109-2 39 10 1 7-38m-14-1 4 41 10-1 2-40", fill: "#38434a" }),
    h("path", { d: "m226 148-4 25h10l4-24m6-1 4 25h10l-8-27", fill: "#b7816d" }),
    h("path", { d: "M203 173h17m34 0h13", stroke: "#55505f", strokeWidth: "3", strokeLinecap: "round" }),
    h("path", { d: "M28 171c-2-10-6-14-11-17m12 16c4-8 9-11 15-12m-14 13c-1-12 1-18 5-23", stroke: "#bda3de", strokeWidth: "2", strokeLinecap: "round" }),
    h("path", { d: "M9 174h264", stroke: "#dedbe6", strokeWidth: "2", strokeLinecap: "round" }),
  );
}

function AccountsReceivablePage({ branch, onBack }) {
  const branchId = branch?.id || "no-branch";
  const [fiscalYearOffset, setFiscalYearOffset] = React.useState(0);
  const [viewMode, setViewMode] = React.useState("Account Wise");
  const [accountFilter, setAccountFilter] = React.useState("All Accounts");
  const [dialog, setDialog] = React.useState(null);
  const customers = readLocalList(`unnati.customers.${branchId}`);
  const accounts = [...new Set(customers.map((entry) => entry.name).filter(Boolean))].sort((left, right) => left.localeCompare(right));
  const receivables = readLocalList(`unnati.receivables.${branchId}`);
  const year = new Date().getFullYear() - (new Date().getMonth() < 3 ? 1 : 0) + fiscalYearOffset;
  const periodStart = new Date(year, 3, 1);
  const periodEnd = new Date(year + 1, 2, 31, 23, 59, 59, 999);
  const entries = receivables.filter((entry) => {
    const name = entry.account?.name || entry.accountName || "";
    const date = new Date(`${entry.date || ""}T00:00:00`);
    return (accountFilter === "All Accounts" || name === accountFilter)
      && !Number.isNaN(date.getTime()) && date >= periodStart && date <= periodEnd
      && Number(entry.balanceDue ?? entry.dueAmount ?? entry.amount ?? 0) > 0;
  }).sort((left, right) => viewMode === "Date Wise"
    ? new Date(`${right.date}T00:00:00`).getTime() - new Date(`${left.date}T00:00:00`).getTime()
    : String(left.account?.name || left.accountName || "").localeCompare(String(right.account?.name || right.accountName || "")));
  const totalDue = entries.reduce((sum, entry) => sum + Number(entry.balanceDue ?? entry.dueAmount ?? entry.amount ?? 0), 0);

  React.useEffect(() => {
    window.handleReceivableBack = () => {
      if (!dialog) return false;
      setDialog(null);
      return true;
    };
    return () => { delete window.handleReceivableBack; };
  }, [dialog]);

  const shareReport = () => {
    if (!openDocumentExport("Accounts Receivable", `${branch?.name || "Branch"} · ${formatFinancialYear(fiscalYearOffset)}`, ["Account", "Document", "Date", "Due Amount"], [
      ...entries.map((entry) => [entry.account?.name || entry.accountName || "Customer", entry.number || "Invoice", entry.date || "", `₹${Number(entry.balanceDue ?? entry.dueAmount ?? entry.amount ?? 0).toFixed(2)}`]),
      ["Total Receivable", `₹${totalDue.toFixed(2)}`],
    ])) setDialog({ kind: "share-unavailable" });
  };

  return h("section", { className: "receivables-page", "aria-label": "Accounts Receivable" },
    h("header", { className: "receivable-header" },
      h("div", { className: "receivable-topline" },
        h("button", { type: "button", className: "receivable-icon-button", "aria-label": "Back to reports", onClick: onBack }, h(Icon, { name: "chevron-right", size: 21, className: "sales-back-icon" })),
        h("h1", null, "Accounts Receivable"),
        h("div", { className: "receivable-header-actions" },
          h("button", { type: "button", className: "receivable-icon-button", "aria-label": "Report settings", onClick: () => setDialog({ kind: "settings" }) }, h(Icon, { name: "settings", size: 22 })),
          h("button", { type: "button", className: "receivable-icon-button", "aria-label": "Share report", onClick: shareReport }, h(Icon, { name: "share", size: 21 })),
        ),
      ),
      h("button", { type: "button", className: "receivable-date-range", onClick: () => setDialog({ kind: "period" }) }, h(Icon, { name: "calendar", size: 18 }), formatFinancialYear(fiscalYearOffset)),
      h("div", { className: "receivable-filter-row" },
        h("button", { type: "button", className: "receivable-filter mode-filter", onClick: () => setDialog({ kind: "view" }) }, viewMode, h(Icon, { name: "chevron-down", size: 16 })),
        h("button", { type: "button", className: "receivable-filter", onClick: () => setDialog({ kind: "account" }) }, accountFilter, h(Icon, { name: "chevron-down", size: 16 })),
      ),
    ),
    h("div", { className: "receivable-report-content" },
      entries.length ? h("div", { className: "receivable-entry-list" }, entries.map((entry) => h("article", { className: "receivable-entry", key: entry.id || `${entry.number}-${entry.date}` },
        h("div", null, h("strong", null, entry.account?.name || entry.accountName || "Customer"), h("span", null, `${entry.number || "Invoice"} · ${entry.date || "Date not set"}`)),
        h("strong", null, `₹${Number(entry.balanceDue ?? entry.dueAmount ?? entry.amount ?? 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`),
      ))) : h("div", { className: "receivable-empty-state" },
        h(ReceivableEmptyArtwork),
        h("strong", null, "No record found !"),
      ),
    ),
    h(PoweredByFooter),
    dialog?.kind ? h(DashboardDialog, {
      title: dialog.kind === "period" ? "Financial year" : dialog.kind === "view" ? "View by" : dialog.kind === "account" ? "Select account" : dialog.kind === "settings" ? "Report settings" : "Share report",
      onClose: () => setDialog(null),
    },
      dialog.kind === "period" ? h("div", { className: "period-options" }, [0, -1, -2].map((offset) => h("button", { type: "button", key: offset, className: fiscalYearOffset === offset ? "period-option selected" : "period-option", onClick: () => { setFiscalYearOffset(offset); setDialog(null); } }, offset === 0 ? `Current year · ${formatFinancialYear(offset)}` : `${Math.abs(offset)} year${offset < -1 ? "s" : ""} ago · ${formatFinancialYear(offset)}`)))
        : dialog.kind === "view" ? h("div", { className: "period-options" }, ["Account Wise", "Date Wise"].map((mode) => h("button", { type: "button", key: mode, className: viewMode === mode ? "period-option selected" : "period-option", onClick: () => { setViewMode(mode); setDialog(null); } }, mode)))
          : dialog.kind === "account" ? h("div", { className: "period-options" }, ["All Accounts", ...accounts].map((account) => h("button", { type: "button", key: account, className: accountFilter === account ? "period-option selected" : "period-option", onClick: () => { setAccountFilter(account); setDialog(null); } }, account)))
            : dialog.kind === "settings" ? h("div", { className: "period-options" }, h("button", { type: "button", className: "period-option", onClick: () => setDialog({ kind: "view" }) }, `Grouping · ${viewMode}`), h("button", { type: "button", className: "period-option", onClick: () => setDialog({ kind: "period" }) }, `Period · ${formatFinancialYear(fiscalYearOffset)}`))
              : h("p", { className: "dialog-copy" }, "Sharing is available in the Android app."),
    ) : null,
  );
}

function AccountsPayablePage({ branch, onBack }) {
  const branchId = branch?.id || "no-branch";
  const [fiscalYearOffset, setFiscalYearOffset] = React.useState(0);
  const [accountFilter, setAccountFilter] = React.useState("All Accounts");
  const [dialog, setDialog] = React.useState(null);
  const bills = readLocalList(`unnati.bills.${branchId}`);
  const vendors = readLocalList(`unnati.vendors.${branchId}`);
  const payables = [
    ...bills.map((bill) => ({
      id: `bill-${bill.id}`,
      number: bill.number,
      date: bill.date,
      accountName: bill.account?.name || bill.accountName || "Vendor",
      dueAmount: Number(bill.balanceDue ?? bill.dueAmount ?? bill.total ?? 0),
    })),
    ...readLocalList(`unnati.payables.${branchId}`),
  ];
  const accounts = [...new Set([
    ...vendors.map((entry) => entry.name),
    ...payables.map((entry) => entry.vendor?.name || entry.account?.name || entry.accountName),
  ].filter(Boolean))].sort((left, right) => left.localeCompare(right));
  const year = new Date().getFullYear() - (new Date().getMonth() < 3 ? 1 : 0) + fiscalYearOffset;
  const periodStart = new Date(year, 3, 1);
  const periodEnd = new Date(year + 1, 2, 31, 23, 59, 59, 999);
  const entries = payables.filter((entry) => {
    const name = entry.vendor?.name || entry.account?.name || entry.accountName || "";
    const date = new Date(`${entry.date || ""}T00:00:00`);
    return (accountFilter === "All Accounts" || name === accountFilter)
      && !Number.isNaN(date.getTime()) && date >= periodStart && date <= periodEnd
      && Number(entry.balanceDue ?? entry.dueAmount ?? entry.amount ?? 0) > 0;
  });
  const totalPayable = entries.reduce((sum, entry) => sum + Number(entry.balanceDue ?? entry.dueAmount ?? entry.amount ?? 0), 0);
  const shareReport = () => {
    if (!openDocumentExport("Accounts Payable", `${branch?.name || "Branch"} · ${formatFinancialYear(fiscalYearOffset)}`, ["Account", "Bill", "Date", "Due Amount"], [
      ...entries.map((entry) => [entry.vendor?.name || entry.account?.name || entry.accountName || "Vendor", entry.number || "Bill", entry.date || "", `₹${Number(entry.balanceDue ?? entry.dueAmount ?? entry.amount ?? 0).toFixed(2)}`]),
      ["Total Payable", `₹${totalPayable.toFixed(2)}`],
    ])) setDialog({ kind: "share-unavailable" });
  };

  React.useEffect(() => {
    window.handlePayableBack = () => {
      if (!dialog) return false;
      setDialog(null);
      return true;
    };
    return () => { delete window.handlePayableBack; };
  }, [dialog]);

  return h("section", { className: "receivables-page payables-page", "aria-label": "Accounts Payables" },
    h("header", { className: "receivable-header payable-header" },
      h("div", { className: "receivable-topline" },
        h("button", { type: "button", className: "receivable-icon-button", "aria-label": "Back to reports", onClick: onBack }, h(Icon, { name: "chevron-right", size: 21, className: "sales-back-icon" })),
        h("h1", null, "Accounts Payables"),
        h("div", { className: "receivable-header-actions" },
          h("button", { type: "button", className: "receivable-icon-button", "aria-label": "Report settings", onClick: () => setDialog({ kind: "settings" }) }, h(Icon, { name: "settings", size: 22 })),
          h("button", { type: "button", className: "receivable-icon-button", "aria-label": "Save, share or print report", onClick: shareReport }, h(Icon, { name: "share", size: 21 })),
        ),
      ),
      h("button", { type: "button", className: "receivable-date-range", onClick: () => setDialog({ kind: "period" }) }, h(Icon, { name: "calendar", size: 18 }), formatFinancialYear(fiscalYearOffset)),
      h("div", { className: "payable-filter-row" },
        h("button", { type: "button", className: "receivable-filter", onClick: () => setDialog({ kind: "account" }) }, accountFilter, h(Icon, { name: "chevron-down", size: 16 })),
      ),
    ),
    h("div", { className: "receivable-report-content payable-report-content" },
      entries.length ? h("div", { className: "receivable-entry-list" }, entries.map((entry) => h("article", { className: "receivable-entry", key: entry.id || `${entry.number}-${entry.date}` },
        h("div", null, h("strong", null, entry.vendor?.name || entry.account?.name || entry.accountName || "Vendor"), h("span", null, `${entry.number || "Bill"} · ${entry.date || "Date not set"}`)),
        h("strong", null, `₹${Number(entry.balanceDue ?? entry.dueAmount ?? entry.amount ?? 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`),
      ))) : h("div", { className: "receivable-empty-state" },
        h(ReceivableEmptyArtwork),
        h("strong", null, "No record found !"),
      ),
    ),
    h("footer", { className: "payable-total-bar" },
      h("strong", null, "Total Payable Amount"),
      h("strong", null, `₹${totalPayable.toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`),
    ),
    h(PoweredByFooter),
    dialog?.kind ? h(DashboardDialog, {
      title: dialog.kind === "period" ? "Financial year" : dialog.kind === "account" ? "Select account" : "Report settings",
      onClose: () => setDialog(null),
    },
      dialog.kind === "period" ? h("div", { className: "period-options" }, [0, -1, -2].map((offset) => h("button", { type: "button", key: offset, className: fiscalYearOffset === offset ? "period-option selected" : "period-option", onClick: () => { setFiscalYearOffset(offset); setDialog(null); } }, offset === 0 ? `Current year · ${formatFinancialYear(offset)}` : `${Math.abs(offset)} year${offset < -1 ? "s" : ""} ago · ${formatFinancialYear(offset)}`)))
        : dialog.kind === "account" ? h("div", { className: "period-options" }, ["All Accounts", ...accounts].map((account) => h("button", { type: "button", key: account, className: accountFilter === account ? "period-option selected" : "period-option", onClick: () => { setAccountFilter(account); setDialog(null); } }, account)))
          : h("div", { className: "period-options" }, h("button", { type: "button", className: "period-option", onClick: () => setDialog({ kind: "period" }) }, `Period · ${formatFinancialYear(fiscalYearOffset)}`), h("button", { type: "button", className: "period-option", onClick: () => setDialog({ kind: "account" }) }, `Account · ${accountFilter}`)),
    ) : null,
  );
}

function analysisPeriodBounds(offset) {
  const today = new Date();
  const startYear = today.getFullYear() - (today.getMonth() < 3 ? 1 : 0) + offset;
  return { start: new Date(startYear, 3, 1), end: new Date(startYear + 1, 2, 31, 23, 59, 59, 999) };
}

function reportRecordInPeriod(record, period) {
  const date = new Date(`${record.date || ""}T00:00:00`);
  return !Number.isNaN(date.getTime()) && date >= period.start && date <= period.end;
}

function ReportActionHeader({ title, periodOffset, onDate, onSettings, onShare, filters, action }) {
  return h("header", { className: "analysis-report-header" },
    h("div", { className: "analysis-report-topline" },
      h("button", { type: "button", className: "analysis-back-button", "aria-label": "Back to reports", onClick: action.onBack }, h(Icon, { name: "chevron-right", size: 22, className: "sales-back-icon" })),
      h("h1", null, title),
      h("div", { className: "analysis-report-actions" },
        h("button", { type: "button", className: "analysis-header-icon", "aria-label": "Report settings", onClick: onSettings }, h(Icon, { name: "settings", size: 22 })),
        h("button", { type: "button", className: "analysis-header-icon", "aria-label": "Share report", onClick: onShare }, h(Icon, { name: "share", size: 21 })),
      ),
    ),
    h("button", { type: "button", className: "analysis-date-range", onClick: onDate }, h(Icon, { name: "calendar", size: 18 }), formatFinancialYear(periodOffset)),
    filters ? h("div", { className: "analysis-filter-row" }, filters) : null,
  );
}

function DocumentPreviewPage({ branch, documentType, record, billTemplate = "marble_gold", onBack, onEdit, onCreateNew, onDelete }) {
  const [confirmDelete, setConfirmDelete] = React.useState(false);
  const [deleteError, setDeleteError] = React.useState("");
  const label = documentType === "bill" ? "Bill"
    : documentType === "invoice" ? "Invoice"
      : documentType === "quotation" ? "Quotation" : "Sales Order";
  const money = (value) => `₹${Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`;
  const lines = record?.items || [];
  const total = Number(record?.total ?? lines.reduce((sum, item) => sum + Number(item.quantity || 0) * Number(item.rate || 0), 0));
  const quantitiesByUnit = new Map();
  lines.forEach((item) => {
    const unit = String(item.unit || "Items").trim() || "Items";
    const key = unit.toLocaleLowerCase();
    const existing = quantitiesByUnit.get(key);
    quantitiesByUnit.set(key, { unit: existing?.unit || unit, quantity: (existing?.quantity || 0) + Number(item.quantity || 0) });
  });
  const storageKey = `unnati.${documentType === "invoice" ? "invoices" : documentType === "quotation" ? "quotations" : documentType === "bill" ? "bills" : "salesOrders"}.${branch?.id || "no-branch"}`;
  const removeRecord = () => {
    if (record?.id == null) return setDeleteError("This saved record has no ID, so it can't be deleted here.");
    try {
      const current = readLocalList(storageKey);
      const next = current.filter((entry) => String(entry.id) !== String(record.id));
      if (next.length === current.length) return setDeleteError("This record isn't in the saved list. Go back and refresh the report.");
      saveLocalData(storageKey, JSON.stringify(next));
      (record.attachments || []).forEach((attachment) => window.AppAuth?.deleteSalesOrderAttachment?.(attachment.id));
      onDelete?.();
    } catch (_) {
      setDeleteError("Couldn't delete this record on the phone. Try again.");
    }
  };
  const share = () => {
    const bill = documentType === "invoice" || documentType === "bill" ? billExportData(documentType, branch, record || {}, billTemplate) : null;
    if (!openDocumentExport(`${label} ${record?.number || ""}`.trim(), `${branch?.name || "Branch"} · ${record?.date || ""}`, ["Details", "Value"], documentExportRows(label, branch, record || {}), bill)) {
      window.AppAuth?.shareText?.(`${label} ${record?.number || ""} · ${money(total)}`);
    }
  };
  return h("main", { className: "document-preview-page" },
    h("header", { className: "document-preview-header" },
      h("button", { type: "button", className: "sales-order-back", "aria-label": "Back to analysis", onClick: onBack }, h(Icon, { name: "chevron-right", size: 22, className: "sales-back-icon" })),
      h("h1", null, record?.number || label),
      h("button", { type: "button", className: "sales-order-settings", "aria-label": "Save or share bill", onClick: share }, h(Icon, { name: "share", size: 21 })),
    ),
    h("div", { className: "document-preview-scroll" },
      h("section", { className: "document-preview-summary" },
        h("span", null, `${record?.number || label}  |  ${record?.date ? orderDateLabel(record.date) : "Date not set"}`),
        h("strong", null, money(total)),
        h("span", { className: "document-preview-kind" }, label),
        record?.paymentStatus ? h("span", { className: `document-preview-kind payment-status-badge ${record.paymentStatus === "paid" ? "is-paid" : "is-unpaid"}` }, record.paymentStatus === "paid" ? "Paid" : "Unpaid") : null,
        h("button", { type: "button", className: "document-preview-share", onClick: share }, h(Icon, { name: "share", size: 18 }), "Save / Share"),
      ),
      h("div", { className: "document-preview-divider" }),
      h("section", { className: "document-preview-section" },
        h("div", { className: "document-preview-section-title" }, h("strong", null, "Billing & Shipping Details"), h("span", null, "Bill To:")),
        h("strong", { className: "document-preview-account" }, record?.customer?.name || record?.account?.name || record?.accountName || "Account not set"),
        branch?.name ? h("span", { className: "document-preview-branch" }, branch.name) : null,
      ),
      h("section", { className: "document-preview-section document-preview-items" },
        h("div", { className: "document-preview-section-title" }, h("strong", null, "Item Details"), h("span", null, `${lines.length} item${lines.length === 1 ? "" : "s"}`)),
        lines.length ? lines.map((item, index) => h("article", { className: "document-preview-item", key: item.id || `${item.name}-${index}` },
          h("div", { className: "document-preview-item-heading" }, h("strong", null, item.name || "Item"), h("b", null, money(Number(item.quantity || 0) * Number(item.rate || 0)))),
          h("span", null, `${Number(item.quantity || 0).toFixed(2)} ${item.unit || "Items"}  |  ${money(item.rate)} per ${item.unit || "unit"}`),
        )) : h("p", { className: "document-preview-empty" }, "No item details were saved with this record."),
        h("div", { className: "document-preview-total-card" },
          [...quantitiesByUnit.values()].map(({ unit, quantity: unitQuantity }) => h(React.Fragment, { key: unit.toLocaleLowerCase() },
            h("span", null, unit), h("strong", null, unitQuantity.toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })),
          )),
          h("span", null, "Total Amount"), h("strong", null, money(total)),
        ),
      ),
      (record?.sundries || []).length ? h("section", { className: "document-preview-section document-preview-sundries" },
        h("div", { className: "document-preview-section-title" }, h("strong", null, "Charges & Discounts")),
        record.sundries.map((item, index) => h("div", { className: "document-preview-sundry", key: item.id || `${item.name}-${index}` }, h("span", null, item.name), h("strong", null, `${item.kind === "discount" ? "−" : "+"} ${money(item.amount)}`))),
      ) : null,
      record?.notes ? h("section", { className: "document-preview-section document-preview-notes" }, h("strong", null, "Notes"), h("p", null, record.notes)) : null,
      record?.ewayBill ? h("section", { className: "document-preview-section document-preview-extra" }, h("span", null, "E-Way Bill"), h("strong", null, record.ewayBill)) : null,
      record?.transporter ? h("section", { className: "document-preview-section document-preview-extra" }, h("span", null, "Transporter"), h("strong", null, record.transporter)) : null,
    ),
    h("footer", { className: "document-preview-actions" },
      h("button", { type: "button", className: "document-preview-edit", onClick: onEdit }, `Edit ${label}`),
      h("button", { type: "button", className: "document-preview-new", onClick: onCreateNew }, `Create New ${label}`),
      record?.id != null ? h("button", { type: "button", className: "document-preview-delete", onClick: () => { setDeleteError(""); setConfirmDelete(true); } }, `Delete ${label}`) : null,
    ),
    confirmDelete ? h(ConfirmActionDialog, {
      title: `Delete this ${label.toLowerCase()}?`,
      message: `This permanently removes ${label.toLowerCase()} ${record?.number || ""} from the saved records for this branch.`.trim(),
      confirmLabel: `Delete ${label}`,
      error: deleteError,
      onCancel: () => setConfirmDelete(false),
      onConfirm: removeRecord,
    }) : null,
  );
}

function PurchaseAnalysisPage({ branch, onBack, onChangeBranch, onOpenDocument }) {
  const branchId = branch?.id || "no-branch";
  const [periodOffset, setPeriodOffset] = React.useState(0);
  const [viewMode, setViewMode] = React.useState("Bill wise");
  const [accountFilter, setAccountFilter] = React.useState("All Accounts");
  const [itemFilter, setItemFilter] = React.useState("All Items");
  const [dialog, setDialog] = React.useState(null);
  const period = analysisPeriodBounds(periodOffset);
  const allBills = readLocalList(`unnati.bills.${branchId}`);
  const bills = allBills.filter((bill) => reportRecordInPeriod(bill, period));
  const accounts = [...new Set(bills.map((bill) => bill.account?.name || bill.accountName).filter(Boolean))].sort((a, b) => a.localeCompare(b));
  const items = [...new Set(bills.flatMap((bill) => (bill.items || []).map((item) => item.name)).filter(Boolean))].sort((a, b) => a.localeCompare(b));
  const chosenBills = bills.filter((bill) => (accountFilter === "All Accounts" || (bill.account?.name || bill.accountName) === accountFilter)
    && (itemFilter === "All Items" || (bill.items || []).some((item) => item.name === itemFilter)));
  let rows = chosenBills.map((bill) => {
    const selectedLines = itemFilter === "All Items" ? bill.items || [] : (bill.items || []).filter((item) => item.name === itemFilter);
    const amount = itemFilter === "All Items" ? Number(bill.total || 0) : selectedLines.reduce((sum, line) => sum + Number(line.quantity || 0) * Number(line.rate || 0), 0);
    const quantity = itemFilter === "All Items" ? Number(bill.quantity || selectedLines.reduce((sum, line) => sum + Number(line.quantity || 0), 0)) : selectedLines.reduce((sum, line) => sum + Number(line.quantity || 0), 0);
    return {
      id: bill.id,
      number: bill.number || "Bill",
      date: bill.date,
      account: bill.account?.name || bill.accountName || "Account",
      amount,
      quantity,
      tax: Number(bill.taxAmount || bill.tax_amount || 0),
      items: selectedLines,
      records: [bill],
    };
  });
  if (viewMode === "Account wise") {
    const grouped = new Map();
    rows.forEach((row) => {
      const current = grouped.get(row.account) || { ...row, id: `account-${row.account}`, number: row.account, amount: 0, quantity: 0, tax: 0, records: [] };
      current.amount += row.amount;
      current.quantity += row.quantity;
      current.tax += row.tax;
      current.records.push(...row.records);
      grouped.set(row.account, current);
    });
    rows = [...grouped.values()];
  } else if (viewMode === "Item wise") {
    const grouped = new Map();
    rows.flatMap((row) => row.items.map((line) => ({ ...line, date: row.date, account: row.account, record: row.records[0] }))).forEach((line) => {
      const name = line.name || "Item";
      const current = grouped.get(name) || { id: `item-${name}`, number: name, date: "", account: "All Accounts", amount: 0, quantity: 0, tax: 0, items: [] };
      current.amount += Number(line.quantity || 0) * Number(line.rate || 0);
      current.quantity += Number(line.quantity || 0);
      current.records = current.records || [];
      if (line.record && !current.records.some((bill) => String(bill.id) === String(line.record.id))) current.records.push(line.record);
      grouped.set(name, current);
    });
    rows = [...grouped.values()];
  }
  const total = rows.reduce((sum, row) => sum + row.amount, 0);
  const totalQuantity = rows.reduce((sum, row) => sum + row.quantity, 0);
  const totalTax = rows.reduce((sum, row) => sum + row.tax, 0);
  const money = (value) => `₹${Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`;
  const openRowDocument = (row) => {
    const matchingBills = row.records || [];
    if (matchingBills.length === 1) onOpenDocument?.("bill", matchingBills[0]);
    else if (matchingBills.length > 1) setDialog({ kind: "bill-choose", bills: matchingBills });
  };

  React.useEffect(() => {
    window.handleAdvancedReportBack = () => {
      if (!dialog) return false;
      setDialog(null);
      return true;
    };
    return () => { delete window.handleAdvancedReportBack; };
  }, [dialog]);

  const share = () => openDocumentExport(
    "Purchase Analysis",
    `${branch?.name || "Branch"} · ${formatFinancialYear(periodOffset)} · Total ${money(total)}`,
    ["Bill", "Date", "Account", "Quantity", "Amount", "Tax"],
    rows.map((row) => [row.number, row.date, row.account, row.quantity, money(row.amount), money(row.tax)]),
  );
  const filters = h(React.Fragment, null,
    h("button", { type: "button", className: "analysis-filter selected", onClick: () => setDialog({ kind: "view" }) }, viewMode, h(Icon, { name: "chevron-down", size: 16 })),
    h("button", { type: "button", className: "analysis-filter", onClick: () => setDialog({ kind: "account" }) }, accountFilter, h(Icon, { name: "chevron-down", size: 16 })),
    h("button", { type: "button", className: "analysis-filter", onClick: () => setDialog({ kind: "item" }) }, itemFilter, h(Icon, { name: "chevron-down", size: 16 })),
  );
  return h("main", { className: "analysis-report-screen" },
    h(ReportActionHeader, {
      title: "Purchase Analysis", periodOffset, filters, onBack, action: { onBack }, onSettings: () => setDialog({ kind: "settings" }), onShare: share, onDate: () => setDialog({ kind: "period" }),
    }),
    h("section", { className: "analysis-report-body", "aria-label": "Purchase entries" },
      rows.length ? rows.map((row) => h("button", { type: "button", className: "analysis-document-card", key: row.id, onClick: () => openRowDocument(row), "aria-label": `Open bill details for ${row.number}` },
        h("div", { className: "analysis-document-top" },
          h("div", null, h("span", null, `${row.number} | ${row.date ? orderDateLabel(row.date) : ""}`), h("strong", null, row.account)),
          h("strong", { className: "analysis-document-amount" }, money(row.amount), h(Icon, { name: "chevron-right", size: 18 })),
        ),
        h("div", { className: "analysis-document-divider" }),
        h("div", { className: "analysis-document-details" }, h("span", null, "Total Quantity"), h("strong", null, Number(row.quantity || 0).toFixed(2)), h("span", null, "Purchase Amount"), h("strong", null, money(row.amount)), h("span", null, "Tax Amount"), h("strong", null, money(row.tax))),
      )) : h("div", { className: "analysis-report-empty" }, h(Icon, { name: "empty-doc", size: 62, strokeWidth: 1.3 }), h("strong", null, "No purchase records yet"), h("p", null, "Saved bills for this branch and financial year will appear here.")),
    ),
    h("footer", { className: "analysis-report-total" },
      h("div", null, h("strong", null, "Total Purchases"), h("button", { type: "button", onClick: () => setDialog({ kind: "summary" }) }, "View Summary  ⓘ")),
      h("strong", { className: "analysis-report-total-value" }, money(total)),
    ),
    h(PoweredByFooter),
    dialog?.kind ? h(DashboardDialog, { title: dialog.kind === "bill-choose" ? "Choose a bill" : dialog.kind === "bill-detail" ? "Bill details" : dialog.kind === "summary" ? "Purchase summary" : dialog.kind === "period" ? "Financial year" : dialog.kind === "view" ? "Purchase view" : dialog.kind === "account" ? "Select account" : dialog.kind === "item" ? "Select item" : "Report settings", onClose: () => setDialog(null) },
      dialog.kind === "period" ? h("div", { className: "period-options" }, [0, -1, -2].map((offset) => h("button", { type: "button", key: offset, className: periodOffset === offset ? "period-option selected" : "period-option", onClick: () => { setPeriodOffset(offset); setDialog(null); } }, `${offset === 0 ? "Current year" : `${Math.abs(offset)} year${offset < -1 ? "s" : ""} ago`} · ${formatFinancialYear(offset)}`)))
        : dialog.kind === "view" ? h("div", { className: "period-options" }, ["Bill wise", "Account wise", "Item wise"].map((mode) => h("button", { type: "button", key: mode, className: viewMode === mode ? "period-option selected" : "period-option", onClick: () => { setViewMode(mode); setDialog(null); } }, mode)))
          : dialog.kind === "account" ? h("div", { className: "period-options" }, ["All Accounts", ...accounts].map((account) => h("button", { type: "button", key: account, className: accountFilter === account ? "period-option selected" : "period-option", onClick: () => { setAccountFilter(account); setDialog(null); } }, account)))
            : dialog.kind === "item" ? h("div", { className: "period-options" }, ["All Items", ...items].map((item) => h("button", { type: "button", key: item, className: itemFilter === item ? "period-option selected" : "period-option", onClick: () => { setItemFilter(item); setDialog(null); } }, item)))
              : dialog.kind === "summary" ? h("div", { className: "report-detail-list" }, h("div", { className: "report-detail-row" }, h("span", null, "Total Quantity"), h("strong", null, totalQuantity.toFixed(2))), h("div", { className: "report-detail-row" }, h("span", null, "Purchase Amount"), h("strong", null, money(total))), h("div", { className: "report-detail-row" }, h("span", null, "Tax Amount"), h("strong", null, money(totalTax))))
                : dialog.kind === "bill-choose" ? h("div", { className: "period-options" }, dialog.bills.map((bill) => h("button", { type: "button", key: bill.id, className: "period-option document-choice", onClick: () => { setDialog(null); onOpenDocument?.("bill", bill); } },
                    h("strong", null, `${bill.number || "Bill"} · ${bill.date ? orderDateLabel(bill.date) : "Date not set"}`),
                    h("span", null, bill.account?.name || bill.accountName || "Account"),
                    h("b", null, money(bill.total)),
                  )))
                : dialog.kind === "bill-detail" ? h(React.Fragment, null,
                    h("div", { className: "report-detail-list" },
                      h("div", { className: "report-detail-row" }, h("span", null, "Account"), h("strong", null, dialog.row.account)),
                      h("div", { className: "report-detail-row" }, h("span", null, "Purchase amount"), h("strong", null, money(dialog.row.amount))),
                      h("div", { className: "report-detail-row" }, h("span", null, "Quantity"), h("strong", null, Number(dialog.row.quantity || 0).toFixed(2))),
                      h("div", { className: "report-detail-row" }, h("span", null, "Tax amount"), h("strong", null, money(dialog.row.tax))),
                    ),
                    h("button", { type: "button", className: "continue-button order-modal-primary", onClick: () => openDocumentExport(
                      `Bill ${dialog.row.number}`,
                      `${branch?.name || "Branch"} · ${dialog.row.date || ""}`,
                      ["Bill", "Date", "Account", "Quantity", "Amount", "Tax"],
                      [[dialog.row.number, dialog.row.date || "", dialog.row.account, dialog.row.quantity, money(dialog.row.amount), money(dialog.row.tax)]],
                    ) }, "Save, share or print this bill"),
                  )
                  : h("div", { className: "period-options" }, h("button", { type: "button", className: "period-option", onClick: () => setDialog({ kind: "view" }) }, `View · ${viewMode}`), h("button", { type: "button", className: "period-option", onClick: () => setDialog({ kind: "period" }) }, `Period · ${formatFinancialYear(periodOffset)}`)),
    ) : null,
  );
}

function ProfitLossPage({ branch, products, onBack }) {
  const branchId = branch?.id || "no-branch";
  const [periodOffset, setPeriodOffset] = React.useState(0);
  const [dialog, setDialog] = React.useState(null);
  const period = analysisPeriodBounds(periodOffset);
  const invoices = readLocalList(`unnati.invoices.${branchId}`).filter((entry) => reportRecordInPeriod(entry, period));
  const bills = readLocalList(`unnati.bills.${branchId}`).filter((entry) => reportRecordInPeriod(entry, period));
  const sales = invoices.reduce((sum, entry) => sum + Number(entry.total || 0), 0);
  const purchases = bills.reduce((sum, entry) => sum + Number(entry.total || 0), 0);
  const openingStock = products.reduce((sum, product) => sum + Number(product.opening_stock_qty || 0) * Number(product.purchase_price || 0), 0);
  const closingStock = products.reduce((sum, product) => sum + Number(product.stock_qty || 0) * Number(product.purchase_price || 0), 0);
  const directExpenses = bills.reduce((sum, bill) => sum + Number(bill.directExpenses || bill.direct_expenses || 0), 0);
  const netSales = sales;
  const revenue = netSales;
  const netPurchase = purchases;
  const directCost = openingStock + netPurchase + directExpenses - closingStock;
  const grossProfit = revenue - directCost;
  const netProfit = grossProfit;
  const money = (value) => `₹${Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`;

  React.useEffect(() => {
    window.handleAdvancedReportBack = () => {
      if (!dialog) return false;
      setDialog(null);
      return true;
    };
    return () => { delete window.handleAdvancedReportBack; };
  }, [dialog]);

  const share = () => openDocumentExport(
    "Profit & Loss",
    `${branch?.name || "Branch"} · ${formatFinancialYear(periodOffset)} · Net profit ${money(netProfit)}`,
    ["Particular", "Amount"],
    [
      ["Sales", money(sales)], ["Less: sales return", money(0)], ["Net sales", money(netSales)],
      ["Add: direct income", money(0)], ["Revenue", money(revenue)], ["Opening stock value", money(openingStock)],
      ["Purchases", money(purchases)], ["Net purchase", money(netPurchase)], ["Direct expenses", money(directExpenses)],
      ["Closing stock value", money(-closingStock)], ["Direct cost", money(directCost)],
      ["Gross profit", money(grossProfit)], ["Net profit", money(netProfit)],
    ],
  );
  const section = (rows) => h("section", { className: "profit-loss-section" }, rows.map((row, index) => h("div", { className: `profit-loss-row${row.total ? " total" : ""}${row.muted ? " muted" : ""}`, key: `${row.label}-${index}` },
    h("span", null, row.label), h("strong", { className: row.color || "" }, money(row.value)),
  )));

  return h("main", { className: "analysis-report-screen" },
    h(ReportActionHeader, {
      title: "Profit & Loss", periodOffset,
      filters: h("button", { type: "button", className: "analysis-filter selected analysis-business-filter", onClick: () => setDialog({ kind: "business" }) }, `My Business · ${branch?.name || "UNNATI MARBLE"}`, h(Icon, { name: "chevron-down", size: 16 })),
      onBack, action: { onBack }, onSettings: () => setDialog({ kind: "settings" }), onShare: share, onDate: () => setDialog({ kind: "period" }),
    }),
    h("section", { className: "analysis-report-body profit-loss-body", "aria-label": "Profit and loss statement" },
      section([
        { label: "Sales", value: sales },
        { label: "Less: sales return", value: 0, muted: true },
        { label: "Net sales", value: netSales, total: true },
        { label: "Add: direct income", value: 0, muted: true },
        { label: "REVENUE", value: revenue, total: true, color: "blue" },
      ]),
      section([
        { label: "Opening stock value", value: openingStock },
        { label: "Add: purchases", value: purchases, muted: true },
        { label: "Less: purchase return", value: 0, muted: true },
        { label: "Net purchase", value: netPurchase, total: true },
        { label: "Add: direct expenses", value: directExpenses, muted: true },
        { label: "Less: closing stock value", value: -closingStock, muted: true },
        { label: "DIRECT COST", value: directCost, total: true, color: "blue" },
      ]),
      section([
        { label: "Add: indirect income", value: 0, muted: true },
        { label: "Less: indirect expenses", value: 0, muted: true },
        { label: "GROSS PROFIT", value: grossProfit, total: true, color: "green" },
      ]),
      h("p", { className: "analysis-report-note" }, "Calculated from saved invoices, bills and current stock. Returns, expenses and dated opening stock are not recorded in this branch yet."),
    ),
    h("footer", { className: "analysis-report-total" },
      h("div", null, h("strong", null, "Net Profit"), h("button", { type: "button", onClick: () => setDialog({ kind: "summary" }) }, "View Summary  ⓘ")),
      h("strong", { className: `analysis-report-total-value ${netProfit >= 0 ? "green" : "negative"}` }, money(netProfit)),
    ),
    h(PoweredByFooter),
    dialog?.kind ? h(DashboardDialog, { title: dialog.kind === "period" ? "Financial year" : dialog.kind === "business" ? "Business" : dialog.kind === "summary" ? "Profit & Loss summary" : "Report settings", onClose: () => setDialog(null) },
      dialog.kind === "period" ? h("div", { className: "period-options" }, [0, -1, -2].map((offset) => h("button", { type: "button", key: offset, className: periodOffset === offset ? "period-option selected" : "period-option", onClick: () => { setPeriodOffset(offset); setDialog(null); } }, `${offset === 0 ? "Current year" : `${Math.abs(offset)} year${offset < -1 ? "s" : ""} ago`} · ${formatFinancialYear(offset)}`)))
        : dialog.kind === "summary" ? h("div", { className: "report-detail-list" }, h("div", { className: "report-detail-row" }, h("span", null, "Revenue"), h("strong", null, money(revenue))), h("div", { className: "report-detail-row" }, h("span", null, "Direct cost"), h("strong", null, money(directCost))), h("div", { className: "report-detail-row" }, h("span", null, "Net profit"), h("strong", null, money(netProfit))))
          : h("div", { className: "period-options" }, h("button", { type: "button", className: "period-option selected", onClick: () => setDialog(null) }, branch?.name || "UNNATI MARBLE")),
    ) : null,
  );
}

function ledgerLineMatchesProduct(line, product) {
  if (!line || !product) return false;
  const lineProductId = line.productId ?? line.product_id ?? line.itemId;
  if (lineProductId != null && product.id != null) return String(lineProductId) === String(product.id);
  return String(line.name || "").trim().toLowerCase() === String(product.name || "").trim().toLowerCase();
}

function InventoryLedgerPage({ branch, products = [], initialProduct = null, onBack }) {
  const [periodOffset, setPeriodOffset] = React.useState(0);
  const [voucherFilter, setVoucherFilter] = React.useState("All Vouchers");
  const [selectedProductId, setSelectedProductId] = React.useState(initialProduct?.id == null ? "All Items" : String(initialProduct.id));
  const [searchOpen, setSearchOpen] = React.useState(false);
  const [query, setQuery] = React.useState("");
  const [dialog, setDialog] = React.useState(null);
  const branchId = branch?.id || "no-branch";
  const selectedProduct = selectedProductId === "All Items" ? null
    : products.find((entry) => String(entry.id) === selectedProductId)
      || (String(initialProduct?.id) === selectedProductId ? initialProduct : null);
  const period = analysisPeriodBounds(periodOffset);
  const formatQuantity = (value) => Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
  const money = (value) => `₹${Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`;
  const productNameForLine = (line) => products.find((entry) => ledgerLineMatchesProduct(line, entry))?.name || line.name || "Inventory item";
  const sourceDocuments = [
    ...readLocalList(`unnati.invoices.${branchId}`).map((document) => ({ ...document, voucher: "Invoice", direction: "out" })),
    ...readLocalList(`unnati.bills.${branchId}`).map((document) => ({ ...document, voucher: "Purchase Bill", direction: "in" })),
  ];
  const periodMovements = sourceDocuments.flatMap((document) => {
    if (!reportRecordInPeriod(document, period)) return [];
    if (voucherFilter !== "All Vouchers" && document.voucher !== voucherFilter) return [];
    return (document.items || []).flatMap((line, lineIndex) => {
      if (selectedProduct && !ledgerLineMatchesProduct(line, selectedProduct)) return [];
      const product = selectedProduct || products.find((entry) => ledgerLineMatchesProduct(line, entry)) || null;
      const quantity = Number(line.quantity || 0);
      return [{
        id: `${document.voucher}-${document.id || document.number}-${line.id || lineIndex}`,
        voucher: document.voucher,
        direction: document.direction,
        number: document.number || document.voucher,
        date: document.date || "",
        account: document.voucher === "Invoice"
          ? document.customer?.name || document.party?.name || document.account?.partyName || document.account?.name || "Customer"
          : document.vendor?.name || document.party?.name || document.account?.name || document.accountName || "Supplier",
        productName: product?.name || line.name || "Inventory item",
        unit: line.unit || product?.unit || "Unit not set",
        currentStock: product?.stock_qty,
        quantity,
        amount: quantity * Number(line.rate || 0),
      }];
    });
  }).sort((a, b) => new Date(`${b.date}T00:00:00`).getTime() - new Date(`${a.date}T00:00:00`).getTime());
  const normalizedQuery = query.trim().toLowerCase();
  const movements = periodMovements.filter((entry) => !normalizedQuery || `${entry.number} ${entry.account} ${entry.productName} ${entry.voucher}`.toLowerCase().includes(normalizedQuery));
  const stockProducts = selectedProduct ? [selectedProduct] : products;
  const stockTotals = (field) => {
    const totals = new Map();
    stockProducts.forEach((product) => {
      const value = product[field];
      if (value == null) return;
      const unit = product.unit || "Unit not set";
      totals.set(unit, (totals.get(unit) || 0) + Number(value || 0));
    });
    return [...totals.entries()];
  };
  const stockText = (entries) => entries.map(([unit, quantity]) => `${Number(quantity).toLocaleString("en-IN", { maximumFractionDigits: 2 })} ${unit}`).join(" · ") || "Not tracked";
  const closingSummary = stockText(stockTotals("stock_qty"));
  const openingSummary = stockText(stockTotals("opening_stock_qty"));
  const movementQuantitySummary = (direction) => {
    const totals = new Map();
    periodMovements.filter((entry) => entry.direction === direction).forEach((entry) => {
      totals.set(entry.unit, (totals.get(entry.unit) || 0) + entry.quantity);
    });
    const values = [...totals.entries()];
    return values.length ? stockText(values) : selectedProduct ? `0.00 ${selectedProduct.unit || ""}`.trim() : "0.00";
  };
  const stockInSummary = movementQuantitySummary("in");
  const stockOutSummary = movementQuantitySummary("out");
  const itemOptions = ["All Items", ...products.map((product) => String(product.id))];
  const itemLabel = selectedProduct ? selectedProduct.code || selectedProduct.name : "All Items";

  React.useEffect(() => {
    window.handleInventoryLedgerBack = () => {
      if (dialog) { setDialog(null); return true; }
      if (searchOpen) { setSearchOpen(false); setQuery(""); return true; }
      return false;
    };
    return () => { delete window.handleInventoryLedgerBack; };
  }, [dialog, searchOpen]);

  const share = () => openDocumentExport(
    "Inventory Ledger",
    `${branch?.name || "Branch"} · ${selectedProduct?.name || "All Items"} · ${formatFinancialYear(periodOffset)}`,
    ["Date", "Voucher", "Number", "Item", "Party", "Stock In", "Stock Out", "Amount"],
    [
      ...periodMovements.map((entry) => [entry.date, entry.voucher, entry.number, entry.productName, entry.account, entry.direction === "in" ? `${formatQuantity(entry.quantity)} ${entry.unit}` : "", entry.direction === "out" ? `${formatQuantity(entry.quantity)} ${entry.unit}` : "", money(entry.amount)]),
      ["", "", "", "", "Totals", stockInSummary, stockOutSummary, ""],
    ],
  );
  const filters = h(React.Fragment, null,
    h("button", { type: "button", className: "analysis-filter selected inventory-ledger-filter", onClick: () => setDialog({ kind: "item" }) }, itemLabel, h(Icon, { name: "chevron-down", size: 16 })),
    h("button", { type: "button", className: "analysis-filter inventory-ledger-filter", onClick: () => setDialog({ kind: "voucher" }) }, voucherFilter, h(Icon, { name: "chevron-down", size: 16 })),
    h("button", { type: "button", className: "analysis-search-button", "aria-label": searchOpen ? "Close search" : "Search ledger", onClick: () => { setSearchOpen((open) => !open); setQuery(""); } }, searchOpen ? h("span", { className: "close-mark" }, "×") : h(Icon, { name: "search", size: 21 })),
  );
  return h("main", { className: "analysis-report-screen inventory-ledger-screen" },
    h(ReportActionHeader, {
      title: "Inventory Ledger", periodOffset, filters,
      onBack, action: { onBack }, onSettings: () => setDialog({ kind: "summary" }), onShare: share, onDate: () => setDialog({ kind: "period" }),
    }),
    searchOpen ? h("div", { className: "analysis-search-field" }, h(Icon, { name: "search", size: 19 }), h("input", { type: "search", value: query, placeholder: "Search party, voucher or item", autoFocus: true, onChange: (event) => setQuery(event.target.value) })) : null,
    h("section", { className: "analysis-report-body inventory-ledger-body", "aria-label": "Inventory movements" },
      h("p", { className: "analysis-report-note stock-summary-note" }, "Saved invoices show stock out; saved purchase bills show stock in."),
      movements.length ? movements.map((entry) => h("article", { className: "inventory-movement-card", key: entry.id },
        h("div", { className: "inventory-movement-top" },
          h("div", null, h("span", null, `${entry.number} | ${entry.date ? orderDateLabel(entry.date) : "Date not set"}`), h("strong", null, entry.account)),
          h("span", { className: `inventory-movement-current${selectedProduct && isLowBoxBagStock(selectedProduct) ? " low-stock-text" : ""}` }, `Stock Qty: ${entry.currentStock == null ? "Not tracked" : `${formatQuantity(entry.currentStock)} ${entry.unit}`}`),
        ),
        h("div", { className: "inventory-movement-voucher" }, `${entry.voucher}${selectedProduct ? "" : ` · ${entry.productName}`}`),
        h("div", { className: "inventory-movement-divider" }),
        h("div", { className: "inventory-movement-details" },
          h("span", null, entry.direction === "in" ? "Stock In" : "Stock Out"), h("strong", null, `${formatQuantity(entry.quantity)} ${entry.unit}`),
          h("span", null, entry.direction === "in" ? "Amount In" : "Amount Out"), h("strong", null, money(entry.amount)),
        ),
      )) : h("div", { className: "analysis-report-empty" }, h(Icon, { name: "empty-doc", size: 58, strokeWidth: 1.4 }), h("strong", null, normalizedQuery ? "No matching movements" : "No stock movements yet"), h("p", null, normalizedQuery ? "Try a different party, voucher or item." : "Saved invoices and purchase bills for this item and financial year will appear here.")),
    ),
    h("footer", { className: "analysis-report-total" },
      h("div", null, h("strong", null, "Closing Qty"), h("button", { type: "button", onClick: () => setDialog({ kind: "summary" }) }, "View Summary  ⓘ")),
      h("strong", { className: `analysis-report-total-value${selectedProduct && isLowBoxBagStock(selectedProduct) ? " low-stock-text" : ""}` }, closingSummary),
    ),
    dialog?.kind ? h(DashboardDialog, { title: dialog.kind === "period" ? "Financial year" : dialog.kind === "item" ? "Select item" : dialog.kind === "voucher" ? "Select voucher" : "Inventory summary", onClose: () => setDialog(null) },
      dialog.kind === "period" ? h("div", { className: "period-options" }, [0, -1, -2].map((offset) => h("button", { type: "button", key: offset, className: periodOffset === offset ? "period-option selected" : "period-option", onClick: () => { setPeriodOffset(offset); setDialog(null); } }, `${offset === 0 ? "Current year" : `${Math.abs(offset)} year${offset < -1 ? "s" : ""} ago`} · ${formatFinancialYear(offset)}`)))
        : dialog.kind === "item" ? h("div", { className: "period-options" }, itemOptions.map((id) => {
          const product = products.find((entry) => String(entry.id) === id);
          const label = id === "All Items" ? id : product?.code || product?.name || "Inventory item";
          return h("button", { type: "button", key: id, className: selectedProductId === id ? "period-option selected" : "period-option", onClick: () => { setSelectedProductId(id); setDialog(null); } }, label);
        }))
          : dialog.kind === "voucher" ? h("div", { className: "period-options" }, ["All Vouchers", "Invoice", "Purchase Bill"].map((voucher) => h("button", { type: "button", key: voucher, className: voucherFilter === voucher ? "period-option selected" : "period-option", onClick: () => { setVoucherFilter(voucher); setDialog(null); } }, voucher)))
            : h("div", { className: "report-detail-list inventory-summary-list" },
                h("div", { className: "report-detail-row" }, h("span", null, "Opening Qty"), h("strong", null, openingSummary)),
                h("div", { className: "report-detail-row" }, h("span", null, "Stock In this period"), h("strong", null, stockInSummary)),
                h("div", { className: "report-detail-row" }, h("span", null, "Stock Out this period"), h("strong", null, stockOutSummary)),
                h("div", { className: "report-detail-row" }, h("span", null, "Closing Qty"), h("strong", null, closingSummary)),
              ),
    ) : null,
  );
}

function StockSummaryPage({ branch, products = [], productsLoading, productsError, onBack }) {
  const [periodOffset, setPeriodOffset] = React.useState(0);
  const [viewMode, setViewMode] = React.useState("Item");
  const [itemFilter, setItemFilter] = React.useState("All Items");
  const [searchOpen, setSearchOpen] = React.useState(false);
  const [query, setQuery] = React.useState("");
  const [dialog, setDialog] = React.useState(null);
  const [selectedProduct, setSelectedProduct] = React.useState(null);
  const categories = [...new Set(products.map((product) => product.category || "Uncategorised"))].sort((a, b) => a.localeCompare(b));
  const filteredProducts = products.filter((product) => (itemFilter === "All Items" || (viewMode === "Item" ? product.name : product.category || "Uncategorised") === itemFilter)
    && (!query.trim() || `${product.name} ${product.category || ""}`.toLowerCase().includes(query.trim().toLowerCase())));
  const totalsByUnit = new Map();
  const openingTotalsByUnit = new Map();
  filteredProducts.forEach((product) => {
    const unit = product.unit || "Unit not set";
    totalsByUnit.set(unit, (totalsByUnit.get(unit) || 0) + Number(product.stock_qty || 0));
    if (product.opening_stock_qty != null) {
      openingTotalsByUnit.set(unit, (openingTotalsByUnit.get(unit) || 0) + Number(product.opening_stock_qty || 0));
    }
  });
  const closingSummary = [...totalsByUnit.entries()].map(([unit, quantity]) => `${quantity.toLocaleString("en-IN", { maximumFractionDigits: 2 })} ${unit}`).join(" · ") || "0";
  const formatQuantity = (value) => Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
  const summarizeStockField = (field) => {
    const known = filteredProducts.filter((product) => product[field] != null);
    if (!known.length) return "Not tracked";
    const grouped = new Map();
    known.forEach((product) => {
      const unit = product.unit || "Unit not set";
      grouped.set(unit, (grouped.get(unit) || 0) + Number(product[field] || 0));
    });
    return [...grouped.entries()].map(([unit, quantity]) => `${formatQuantity(quantity)} ${unit}`).join(" · ");
  };

  React.useEffect(() => {
    window.handleAdvancedReportBack = () => {
      if (typeof window.handleInventoryLedgerBack === "function" && window.handleInventoryLedgerBack()) return true;
      if (selectedProduct) { setSelectedProduct(null); return true; }
      if (dialog) { setDialog(null); return true; }
      if (searchOpen) { setSearchOpen(false); setQuery(""); return true; }
      return false;
    };
    return () => { delete window.handleAdvancedReportBack; };
  }, [dialog, searchOpen, selectedProduct]);

  const share = () => openDocumentExport(
    "Stock Summary",
    `${formatFinancialYear(periodOffset)} · ${branch?.name || "Branch"} · Opening ${summarizeStockField("opening_stock_qty")} · In ${summarizeStockField("stock_in")} · Out ${summarizeStockField("stock_out")} · Closing ${closingSummary}`,
    ["Item Name", "Unit", "Opening Stock Qty", "Stock In", "Stock Out", "Current Stock Qty"],
    filteredProducts.map((product) => [product.name, product.unit || "", product.opening_stock_qty == null ? "Not tracked" : formatQuantity(product.opening_stock_qty), product.stock_in == null ? "Not tracked" : formatQuantity(product.stock_in), product.stock_out == null ? "Not tracked" : formatQuantity(product.stock_out), formatQuantity(product.stock_qty)]),
  );
  const itemOptions = viewMode === "Item" ? [...new Set(products.map((product) => product.name).filter(Boolean))] : categories;
  const filters = h(React.Fragment, null,
    h("button", { type: "button", className: "analysis-filter selected", onClick: () => setDialog({ kind: "view" }) }, viewMode, h(Icon, { name: "chevron-down", size: 16 })),
    h("button", { type: "button", className: "analysis-filter", onClick: () => setDialog({ kind: "item" }) }, itemFilter, h(Icon, { name: "chevron-down", size: 16 })),
    h("button", { type: "button", className: "analysis-search-button", "aria-label": searchOpen ? "Close search" : "Search items", onClick: () => { setSearchOpen((open) => !open); setQuery(""); } }, searchOpen ? h("span", { className: "close-mark" }, "×") : h(Icon, { name: "search", size: 21 })),
  );
  if (selectedProduct) return h(InventoryLedgerPage, { branch, products, initialProduct: selectedProduct, onBack: () => setSelectedProduct(null) });
  return h("main", { className: "analysis-report-screen" },
    h(ReportActionHeader, {
      title: "Stock Summary", periodOffset, filters,
      onBack, action: { onBack }, onSettings: () => setDialog({ kind: "settings" }), onShare: share, onDate: () => setDialog({ kind: "period" }),
    }),
    searchOpen ? h("div", { className: "analysis-search-field" }, h(Icon, { name: "search", size: 19 }), h("input", { type: "search", value: query, placeholder: "Search items", autoFocus: true, onChange: (event) => setQuery(event.target.value) })) : null,
    h("section", { className: "analysis-report-body stock-summary-body", "aria-label": "Stock by item" },
      h("p", { className: "analysis-report-note stock-summary-note" }, "Tap an item to see the parties, invoices and purchase bills behind its stock movement."),
      productsLoading && !products.length
        ? h("div", { className: "analysis-report-empty" }, h("p", null, "Loading this branch's inventory…"))
        : null,
      productsError && !products.length
        ? h("div", { className: "analysis-report-empty" }, h("strong", null, "Inventory could not load"), h("p", null, productsError))
        : null,
      productsError && products.length
        ? h("p", { className: "analysis-report-note", role: "status" }, productsError)
        : null,
      filteredProducts.length ? filteredProducts.map((product) => h("button", { type: "button", className: `analysis-stock-card stock-summary-item${isLowBoxBagStock(product) ? " analysis-stock-low-stock" : ""}`, key: product.id, onClick: () => setSelectedProduct(product), "aria-label": `Open inventory ledger for ${product.name}${isLowBoxBagStock(product) ? ", low stock" : ""}` },
            h("div", { className: "analysis-stock-top" }, h("div", null, h("strong", null, product.name), h("span", null, product.unit || "Unit not set"), isLowBoxBagStock(product) ? h("span", { className: "low-stock-tag" }, "Low stock") : null), h("strong", { className: `analysis-stock-quantity${isLowBoxBagStock(product) ? " low-stock-text" : ""}` }, `${formatQuantity(product.stock_qty)} ${product.unit || ""}`.trim(), h(Icon, { name: "chevron-right", size: 17 }))),
            h("div", { className: "analysis-stock-details" },
              h("span", null, "Opening Stock Qty"), h("strong", null, product.opening_stock_qty == null ? "Not tracked" : formatQuantity(product.opening_stock_qty)),
              h("span", null, "Stock In"), h("strong", null, product.stock_in == null ? "Not tracked" : formatQuantity(product.stock_in)),
              h("span", null, "Stock Out"), h("strong", null, product.stock_out == null ? "Not tracked" : formatQuantity(product.stock_out)),
            ),
          ))
        : !productsLoading && !productsError
          ? h("div", { className: "analysis-report-empty" }, h(Icon, { name: "box", size: 58, strokeWidth: 1.4 }), h("strong", null, query ? "No matching items" : "No items in this branch"), h("p", null, query ? "Try a different item name." : "Saved branch inventory will appear here."))
          : null,
    ),
    h("footer", { className: "analysis-report-total" },
      h("div", null, h("strong", null, "Closing Stock Qty"), h("button", { type: "button", onClick: () => setDialog({ kind: "summary" }) }, "View Summary  ⓘ")),
      h("strong", { className: "analysis-report-total-value" }, closingSummary),
    ),
    h(PoweredByFooter),
    dialog?.kind ? h(DashboardDialog, { title: dialog.kind === "period" ? "Financial year" : dialog.kind === "view" ? "Group stock by" : dialog.kind === "item" ? (viewMode === "Item" ? "Select item" : "Select category") : dialog.kind === "summary" ? "Closing stock summary" : "Report settings", onClose: () => setDialog(null) },
      dialog.kind === "period" ? h("div", { className: "period-options" }, [0, -1, -2].map((offset) => h("button", { type: "button", key: offset, className: periodOffset === offset ? "period-option selected" : "period-option", onClick: () => { setPeriodOffset(offset); setDialog(null); } }, `${offset === 0 ? "Current year" : `${Math.abs(offset)} year${offset < -1 ? "s" : ""} ago`} · ${formatFinancialYear(offset)}`)))
        : dialog.kind === "view" ? h("div", { className: "period-options" }, ["Item", "Category"].map((mode) => h("button", { type: "button", key: mode, className: viewMode === mode ? "period-option selected" : "period-option", onClick: () => { setViewMode(mode); setItemFilter("All Items"); setDialog(null); } }, mode)))
          : dialog.kind === "item" ? h("div", { className: "period-options" }, ["All Items", ...itemOptions].map((name) => h("button", { type: "button", key: name, className: itemFilter === name ? "period-option selected" : "period-option", onClick: () => { setItemFilter(name); setDialog(null); } }, name)))
            : dialog.kind === "summary" ? h("div", { className: "report-detail-list stock-summary-detail-list" },
                h("div", { className: "report-detail-row stock-summary-detail-heading", key: "heading" }, h("span", null, "Unit"), h("strong", null, "Opening"), h("strong", null, "Closing")),
                [...new Set([...openingTotalsByUnit.keys(), ...totalsByUnit.keys()])].map((unit) => h("div", { className: "report-detail-row stock-summary-detail-row", key: unit }, h("span", null, unit), h("strong", null, openingTotalsByUnit.has(unit) ? formatQuantity(openingTotalsByUnit.get(unit)) : "—"), h("strong", null, formatQuantity(totalsByUnit.get(unit) || 0)))))
              : h("div", { className: "period-options" }, h("button", { type: "button", className: "period-option", onClick: () => setDialog({ kind: "period" }) }, `Period · ${formatFinancialYear(periodOffset)}`), h("button", { type: "button", className: "period-option", onClick: () => setDialog({ kind: "view" }) }, `Group · ${viewMode}`)),
    ) : null,
  );
}

function withStaffBranchStock(products, branchData) {
  const rows = Array.isArray(products) ? products : [];
  const byId = new Map(rows.map((product) => [String(product.id), product]));
  const byName = new Map();
  rows.forEach((product) => {
    const name = String(product.name || "").trim().toLowerCase();
    if (name) byName.set(name, byName.has(name) ? null : product);
  });
  const totals = new Map();
  for (const [dataKey, direction] of [["bills", "in"], ["invoices", "out"]]) {
    for (const document of Array.isArray(branchData?.[dataKey]) ? branchData[dataKey] : []) {
      for (const line of Array.isArray(document?.items) ? document.items : []) {
        const productId = line?.productId ?? line?.product_id ?? line?.itemId;
        const product = productId == null ? byName.get(String(line?.name || "").trim().toLowerCase()) : byId.get(String(productId));
        if (!product || Number(product.stock_enabled) === 0) continue;
        const amount = Number(line?.quantity ?? 0);
        if (!Number.isFinite(amount) || amount === 0) continue;
        const key = String(product.id);
        const period = stockMovementPeriod(document?.date || document?.createdAt);
        if (period === "future") continue;
        const movement = totals.get(key) || { prior_in: 0, prior_out: 0, stock_in: 0, stock_out: 0 };
        movement[period === "prior" ? `prior_${direction}` : direction === "in" ? "stock_in" : "stock_out"] += amount;
        totals.set(key, movement);
      }
    }
  }
  return rows.map((product) => {
    const movement = totals.get(String(product.id)) || { prior_in: 0, prior_out: 0, stock_in: 0, stock_out: 0 };
    const opening = Number(product.opening_stock_qty ?? product.stock_qty ?? 0) + movement.prior_in - movement.prior_out;
    const tracked = Number(product.stock_enabled) !== 0;
    return { ...product, opening_stock_qty: tracked ? opening : 0, stock_in: tracked ? movement.stock_in : 0, stock_out: tracked ? movement.stock_out : 0, stock_qty: tracked ? opening + movement.stock_in - movement.stock_out : 0 };
  });
}

function StaffStockPage({ branch, user, onChangeBranch, onDeleteAccount, accountDeletionBusy, accountDeletionError }) {
  const [products, setProducts] = React.useState([]);
  const [loading, setLoading] = React.useState(true);
  const [error, setError] = React.useState("");
  const [lastSynced, setLastSynced] = React.useState(null);
  const [settingsOpen, setSettingsOpen] = React.useState(false);
  const [profileOpen, setProfileOpen] = React.useState(false);
  const [deleteAccountConfirm, setDeleteAccountConfirm] = React.useState(false);
  const [detailsOpen, setDetailsOpen] = React.useState(false);
  const [searchOpen, setSearchOpen] = React.useState(false);
  const [searchQuery, setSearchQuery] = React.useState("");
  const searchOpenRef = React.useRef(false);
  const syncNowRef = React.useRef(() => {});
  const syncInFlight = React.useRef(false);
  searchOpenRef.current = searchOpen;
  const branchId = branch?.id || "";

  React.useEffect(() => {
    if (!branchId) {
      setProducts([]);
      setLoading(false);
      setError("Choose a branch to view its stock summary.");
      return undefined;
    }
    let active = true;
    const loadProducts = () => {
      if (document.visibilityState !== "visible" || syncInFlight.current) return;
      if (window.AppAuth?.loadBranchStock) {
        syncInFlight.current = true;
        setLoading(true);
        window.AppAuth.loadBranchStock(branchId);
      } else {
        setLoading(false);
        setError("Stock sync isn't available in this app version.");
      }
    };
    syncNowRef.current = loadProducts;
    const cachedProducts = readBranchProductCache(user.id, branchId);
    setProducts(cachedProducts);
    setLoading(cachedProducts.length === 0);
    setError("");
    window.onBranchStockResult = (resultBranchId, payloadJson, message) => {
      if (!active || resultBranchId !== branchId) return;
      syncInFlight.current = false;
      setLoading(false);
      if (message) {
        const cachedProducts = readBranchProductCache(user.id, branchId);
        if (cachedProducts.length) setProducts(cachedProducts);
        setError(cachedProducts.length
          ? `Showing the last saved inventory from this phone. ${message}`
          : message);
        return;
      }
      try {
        const payload = JSON.parse(payloadJson || "{}");
        if (!Array.isArray(payload.products)) throw new Error("Invalid product list");
        const rows = withStaffBranchStock(payload.products, payload.branchData || {});
        setProducts(rows);
        saveBranchProductCache(user.id, branchId, rows);
        setLastSynced(new Date());
        setError("");
      } catch (_) {
        setError("Couldn't read this branch's inventory.");
      }
    };
    window.handleDashboardBack = () => {
      if (searchOpenRef.current) {
        setSearchOpen(false);
        setSearchQuery("");
        return true;
      }
      return false;
    };
    loadProducts();
    const timer = window.setInterval(loadProducts, 15_000);
    const onVisibilityChange = () => { if (document.visibilityState === "visible") loadProducts(); };
    document.addEventListener("visibilitychange", onVisibilityChange);
    return () => {
      active = false;
      window.clearInterval(timer);
      document.removeEventListener("visibilitychange", onVisibilityChange);
      syncInFlight.current = false;
      syncNowRef.current = () => {};
      delete window.onBranchStockResult;
      delete window.handleDashboardBack;
    };
  }, [branchId, user.id]);

  const byUnit = new Map();
  const normalizedQuery = searchQuery.trim().toLowerCase();
  const visibleProducts = products.filter((product) => !normalizedQuery
    || [product.name, product.category, product.size, product.code].some((value) => String(value || "").toLowerCase().includes(normalizedQuery)));
  visibleProducts.forEach((product) => {
    const unit = product.unit || "Unit not set";
    byUnit.set(unit, (byUnit.get(unit) || 0) + Number(product.stock_qty || 0));
  });
  const quantity = (value) => Number(value || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
  const totalText = [...byUnit.entries()].map(([unit, value]) => `${quantity(value)} ${unit}`).join(" · ") || "0";

  return h("main", { className: "staff-stock-page" },
    h("header", { className: "staff-stock-header" },
      h("div", null,
        h("span", null, "STAFF · VIEW ONLY"),
        h("h1", null, "Stock summary"),
        h("p", null, branch?.name || "Choose branch"),
      ),
      h("div", { className: "staff-stock-header-actions" },
        h("button", { type: "button", className: searchOpen ? "staff-stock-search-toggle selected" : "staff-stock-search-toggle", onClick: () => { setSearchOpen((open) => !open); setSearchQuery(""); }, "aria-label": searchOpen ? "Close item search" : "Search items", "aria-expanded": searchOpen }, searchOpen ? h("span", { className: "close-mark" }, "×") : h(Icon, { name: "search", size: 20 })),
        h("button", { type: "button", className: "staff-stock-search-toggle", onClick: () => { setSettingsOpen(true); setProfileOpen(false); }, "aria-label": "Settings" }, h(Icon, { name: "settings", size: 20 })),
        h("button", { type: "button", className: "staff-branch-change", onClick: onChangeBranch }, h(Icon, { name: "branch", size: 18 }), "Branch"),
      ),
    ),
    h("section", { className: "staff-stock-body", "aria-label": `${branch?.name || "Branch"} stock summary` },
      searchOpen ? h("label", { className: "inventory-search-field staff-stock-search" }, h(Icon, { name: "search", size: 19 }), h("input", { type: "search", autoFocus: true, value: searchQuery, placeholder: "Search name, code, category or size", onChange: (event) => setSearchQuery(event.target.value), "aria-label": "Search stock by name, code, category or size" }), searchQuery ? h("button", { type: "button", onClick: () => setSearchQuery(""), "aria-label": "Clear item search" }, "×") : null) : null,
      h("div", { className: "staff-stock-intro" },
        h("strong", null, normalizedQuery ? `${visibleProducts.length} of ${products.length} items` : `${products.length} ${products.length === 1 ? "item" : "items"}`),
        h("div", { className: "staff-stock-sync" },
          h("span", null, loading ? "Syncing stock…" : error ? "Sync needs attention" : lastSynced ? `Updated ${lastSynced.toLocaleTimeString("en-IN", { hour: "numeric", minute: "2-digit" })}` : "Current branch inventory"),
          h("button", { type: "button", onClick: () => syncNowRef.current(), disabled: loading, "aria-label": "Sync stock now" }, loading ? "…" : "Sync"),
        ),
      ),
      loading && !products.length
        ? h("p", { className: "staff-stock-message", role: "status" }, "Loading this branch's stock…")
        : null,
      error ? h("p", { className: "staff-stock-message", role: "status" }, error) : null,
      visibleProducts.length
            ? h("div", { className: "staff-stock-list" }, visibleProducts.map((product) => h("article", { className: `staff-stock-row${isLowBoxBagStock(product) ? " staff-stock-row-low-stock" : ""}`, key: product.id },
                h("div", null,
                  h("strong", null, product.name || "Inventory item"),
                  h("span", null, `${product.category || "Uncategorised"} · ${product.unit || "Unit not set"}`),
                  isLowBoxBagStock(product) ? h("span", { className: "low-stock-tag" }, "Low stock") : null,
                ),
                h("strong", { className: `staff-stock-quantity${isLowBoxBagStock(product) ? " low-stock-text" : ""}` }, `${quantity(product.stock_qty)} ${product.unit || ""}`.trim()),
              )))
            : !loading && !error ? h("p", { className: "staff-stock-message" }, normalizedQuery ? "No matching items. Try another name, code, category or size." : "No stock items have been saved for this branch.") : null,
    ),
    h("footer", { className: "staff-stock-total" },
      h("button", { type: "button", className: "staff-stock-details-toggle", onClick: () => setDetailsOpen((open) => !open), "aria-expanded": detailsOpen },
        h("span", null, detailsOpen ? "Less Details" : "More Details"),
        h("span", { className: detailsOpen ? "staff-stock-details-caret expanded" : "staff-stock-details-caret", "aria-hidden": "true" }, "⌃"),
      ),
      detailsOpen ? h("div", { className: "staff-stock-details-content" },
        h("span", null, "Closing stock quantity"),
        h("strong", null, totalText),
      ) : null,
    ),
    h(PoweredByFooter),
    settingsOpen ? h("div", { className: "role-backdrop", onClick: () => setSettingsOpen(false) },
      h("section", { className: "role-dialog staff-settings-dialog", role: "dialog", "aria-modal": "true", "aria-labelledby": "staff-settings-title", onClick: (event) => event.stopPropagation() },
        profileOpen ? h(React.Fragment, null,
          h("button", { type: "button", className: "staff-settings-back", onClick: () => setProfileOpen(false) }, "‹  Settings"),
          h("h2", { className: "role-dialog-title", id: "staff-settings-title" }, "Profile"),
          h("div", { className: "staff-profile" },
            h("div", { className: "staff-profile-avatar", "aria-hidden": "true" }, String(user.name || user.email || "S").trim().charAt(0).toUpperCase()),
            h("strong", null, user.name || "Staff account"),
            h("span", null, user.email || "Email not added"),
          ),
          h("dl", { className: "staff-profile-details" },
            h("div", null, h("dt", null, "Access"), h("dd", null, "Staff · View only")),
            h("div", null, h("dt", null, "Branch"), h("dd", null, branch?.name || "Not selected")),
            h("div", null, h("dt", null, "Account ID"), h("dd", null, String(user.id))),
          ),
        ) : h(React.Fragment, null,
          h("h2", { className: "role-dialog-title", id: "staff-settings-title" }, "Settings"),
          h("p", { className: "role-dialog-copy" }, "Your account and app information."),
          h("button", { type: "button", className: "staff-settings-row", onClick: () => setProfileOpen(true) }, h("span", null, h("strong", null, "Profile"), h("small", null, user.name || user.email || "Staff account")), h(Icon, { name: "chevron-right", size: 19 })),
          h("button", { type: "button", className: "staff-settings-row", onClick: () => { setSettingsOpen(false); window.AppAuth?.openPrivacyPolicy?.(); } }, h("span", null, h("strong", null, "Privacy policy")), h(Icon, { name: "chevron-right", size: 19 })),
          h("button", { type: "button", className: "staff-settings-row staff-settings-delete", onClick: () => { setSettingsOpen(false); setDeleteAccountConfirm(true); } }, h("span", null, h("strong", null, "Delete account")), h(Icon, { name: "chevron-right", size: 19 })),
        ),
        h("button", { type: "button", className: "staff-settings-close", onClick: () => setSettingsOpen(false) }, "Close"),
      ),
    ) : null,
    deleteAccountConfirm ? h(ConfirmActionDialog, {
      title: "Delete this account?",
      message: "This permanently deletes this sign-in and its saved data from the server, then clears this app's saved data on this phone.",
      confirmLabel: "Delete account and data",
      busy: accountDeletionBusy,
      error: accountDeletionError,
      onCancel: () => setDeleteAccountConfirm(false),
      onConfirm: onDeleteAccount,
    }) : null,
  );
}

function ReportDetailPage({ report, branch, products, productsLoading, productsError, onBack }) {
  if (report.id === "accountsReceivable") return h(AccountsReceivablePage, { branch, onBack });
  if (report.id === "accountsPayable") return h(AccountsPayablePage, { branch, onBack });
  if (report.id === "accountLedger") return h(AccountLedgerReport, { branch, onBack });
  if (report.id === "inventoryLedger") return h(InventoryLedgerPage, { branch, products, onBack });
  if (report.id === "purchaseAnalysis") return h(PurchaseAnalysisPage, { branch, onBack });
  if (report.id === "profitLoss") return h(ProfitLossPage, { branch, products, onBack });
  if (report.id === "stockSummary") return h(StockSummaryPage, { branch, products, productsLoading, productsError, onBack });
  const branchId = branch?.id || "no-branch";
  const invoices = readLocalList(`unnati.invoices.${branchId}`);
  const bills = readLocalList(`unnati.bills.${branchId}`);
  const bankCash = readLocalList(`unnati.bankCash.${branchId}`);
  const money = (value) => {
    const amount = Number(value || 0);
    const formatted = Math.abs(amount).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
    return amount < 0 ? `−₹${formatted}` : `₹${formatted}`;
  };
  const documents = (values, kind) => values.map((entry) => ({
    id: `${kind}-${entry.id}`,
    title: `${kind} ${entry.number || ""}`.trim(),
    subtitle: `${entry.account?.name || "Account"} · ${entry.date ? orderDateLabel(entry.date) : "Date not set"}`,
    amount: Number(entry.total || 0),
    quantity: Number(entry.quantity || 0),
    sortDate: entry.date ? new Date(`${entry.date}T00:00:00`).getTime() || 0 : 0,
  }));
  const invoiceRows = documents(invoices, "Invoice");
  const billRows = documents(bills, "Bill");
  const salesTotal = invoices.reduce((sum, entry) => sum + Number(entry.total || 0), 0);
  const billTotal = bills.reduce((sum, entry) => sum + Number(entry.total || 0), 0);
  const stockRows = products.map((product) => ({
    id: `product-${product.id}`,
    title: product.name,
    subtitle: product.category || "Inventory item",
    amount: Number(product.stock_qty || 0) * Number(product.purchase_price || 0),
    quantity: Number(product.stock_qty || 0),
    rate: Number(product.purchase_price || 0),
    unit: product.unit || "",
  }));

  let heading = report.label;
  let summaryLabel = "Entries";
  let summaryValue = 0;
  let rows = [];
  let note = "This report uses records saved for the selected branch.";
  let summaryDisplay = null;
  const needsInventory = ["inventoryLedger", "stockSummary", "stockValuation"].includes(report.id);
  if (report.id === "accountLedger") {
    rows = [...invoiceRows, ...billRows].sort((a, b) => b.sortDate - a.sortDate);
    summaryLabel = "Document total";
    summaryValue = salesTotal + billTotal;
    note = "Invoices and bills appear here. Payment and account ledger entries are not tracked yet.";
  } else if (report.id === "accountsReceivable") {
    rows = invoiceRows;
    summaryLabel = "Invoice total";
    summaryValue = salesTotal;
    note = "This is the total saved invoice value. Payments and outstanding balances are not recorded yet.";
  } else if (report.id === "accountsPayable") {
    rows = billRows;
    summaryLabel = "Bill total";
    summaryValue = billTotal;
    note = "This is the total saved bill value. Payments and outstanding balances are not recorded yet.";
  } else if (report.id === "trialBalance") {
    const bankTotal = bankCash.filter((entry) => entry.type === "bank").reduce((sum, entry) => sum + Number(entry.balance || 0), 0);
    const cashTotal = bankCash.filter((entry) => entry.type === "cash").reduce((sum, entry) => sum + Number(entry.balance || 0), 0);
    rows = [
      { id: "cash", title: "Cash opening balances", subtitle: branch?.name || "Selected branch", amount: cashTotal },
      { id: "bank", title: "Bank opening balances", subtitle: branch?.name || "Selected branch", amount: bankTotal },
      { id: "sales", title: "Saved invoices", subtitle: `${invoices.length} invoices`, amount: salesTotal },
      { id: "purchases", title: "Saved bills", subtitle: `${bills.length} bills`, amount: billTotal },
    ];
    summaryLabel = "Records summarized";
    summaryValue = rows.length;
    note = "This is a basic summary of opening balances and saved documents, not a full accounting trial balance.";
  } else if (report.id === "salesAnalysis") {
    return null;
  } else if (report.id === "purchaseAnalysis") {
    rows = billRows;
    summaryLabel = "Bill total";
    summaryValue = billTotal;
    note = "Purchase figures use saved bills for this branch.";
  } else if (report.id === "profitLoss") {
    rows = [
      { id: "sales", title: "Invoice total", subtitle: `${invoices.length} saved invoices`, amount: salesTotal },
      { id: "bills", title: "Bill total", subtitle: `${bills.length} saved bills`, amount: -billTotal },
    ];
    summaryLabel = "Sales less bills";
    summaryValue = salesTotal - billTotal;
    note = "This is an estimate from invoices minus bills only. Expenses, inventory cost, tax and adjustments are not included.";
  } else if (report.id === "inventoryLedger") {
    rows = stockRows;
    summaryLabel = "Items in stock";
    summaryValue = products.filter((product) => Number(product.stock_qty || 0) !== 0).length;
    note = "Current quantities are shown. Stock movement history is not recorded yet.";
  } else if (report.id === "stockSummary") {
    const categories = new Map();
    products.forEach((product) => {
      const category = product.category || "Uncategorised";
      const unit = product.unit || "Unit not set";
      const key = `${category}::${unit}`;
      const current = categories.get(key) || { category, unit, quantity: 0, count: 0 };
      current.quantity += Number(product.stock_qty || 0);
      current.count += 1;
      categories.set(key, current);
    });
    rows = [...categories.values()].map((entry) => ({
      id: `${entry.category}-${entry.unit}`,
      title: `${entry.category} · ${entry.unit}`,
      subtitle: `${entry.count} ${entry.count === 1 ? "item" : "items"}`,
      quantity: entry.quantity,
    }));
    summaryLabel = "Products";
    summaryValue = products.length;
    note = "Quantities are grouped by item category.";
  } else if (report.id === "stockValuation") {
    rows = stockRows;
    summaryLabel = "Purchase value";
    summaryValue = stockRows.reduce((sum, entry) => sum + entry.amount, 0);
    note = "Estimated from current stock quantity × saved purchase price.";
  } else if (report.id === "gstSales") {
    rows = invoiceRows;
    summaryLabel = "Invoices";
    summaryValue = invoices.length;
    note = "Tax amounts are not saved on invoices yet, so this page shows invoice values only.";
  } else if (report.id === "gstPurchase") {
    rows = billRows;
    summaryLabel = "Bills";
    summaryValue = bills.length;
    note = "Tax amounts are not saved on bills yet, so this page shows bill values only.";
  } else if (report.id === "gstSummary") {
    rows = [...invoiceRows, ...billRows];
    summaryLabel = "Tax total";
    summaryDisplay = "Not recorded";
    note = "GST amounts are not saved on documents yet. The list shows invoice and bill values.";
  }
  const summaryText = summaryDisplay || (["trialBalance", "inventoryLedger", "stockSummary", "gstSales", "gstPurchase"].includes(report.id)
    ? Number(summaryValue).toLocaleString("en-IN") : money(summaryValue));
  const fixedReportLayout = ["accountLedger", "trialBalance", "stockValuation", "gstSales", "gstPurchase", "gstSummary"].includes(report.id);

  return h("section", { className: fixedReportLayout ? "report-detail-page report-detail-fixed" : "report-detail-page", "aria-label": report.label },
    h("div", { className: "report-detail-topbar" },
      h("header", { className: "report-detail-heading" },
        h("button", { type: "button", className: "report-detail-back", "aria-label": "Back to reports", onClick: onBack }, h(Icon, { name: "chevron-right", size: 21, className: "sales-back-icon" })),
        h("h1", null, heading),
        h("button", { type: "button", className: "report-detail-export", "aria-label": "Save, share or print report", onClick: () => openDocumentExport(
          heading,
          `${branch?.name || "Branch"} · ${note} · ${summaryLabel}: ${summaryText}`,
          ["Record", "Details", "Amount", "Quantity", "Unit"],
          [
            ...rows.map((entry) => [entry.title, entry.subtitle || "", entry.amount == null ? "" : money(entry.amount), entry.quantity == null ? "" : Number(entry.quantity).toLocaleString("en-IN"), entry.unit || ""]),
            [summaryLabel, "", summaryText, "", ""],
          ],
        ) }, h(Icon, { name: "share", size: 21 })),
      ),
      h("p", { className: "report-detail-branch" }, branch?.name || "Choose branch"),
    ),
    h("section", { className: "report-summary-card" },
      h("span", null, summaryLabel),
      h("strong", null, summaryText),
    ),
    h("p", { className: "report-detail-note" }, note),
    h("section", { className: "report-detail-list", "aria-label": `${report.label} entries` },
      needsInventory && productsLoading ? h("p", { className: "report-detail-status", role: "status" }, "Loading this branch's inventory…")
        : needsInventory && productsError ? h("p", { className: "report-detail-status", role: "alert" }, productsError)
          : rows.length ? rows.map((entry) => h("article", { className: "report-detail-row", key: entry.id },
        h("div", { className: "report-detail-row-copy" },
          h("strong", null, entry.title),
          h("span", null, entry.subtitle || ""),
          report.id === "stockValuation" ? h("span", { className: "report-detail-row-quantity" }, `Remaining: ${Number(entry.quantity || 0).toLocaleString("en-IN")} ${entry.unit || "units"}`) : null,
        ),
        report.id === "stockValuation"
          ? h("div", { className: "report-detail-row-values" },
              h("strong", { className: "report-detail-row-value" }, money(entry.amount)),
              h("span", { className: "report-detail-row-rate" }, `${money(entry.rate)} / ${entry.unit || "unit"}`),
            )
          : h("strong", { className: "report-detail-row-value" }, report.id === "inventoryLedger"
              ? `${Number(entry.quantity || 0).toLocaleString("en-IN")} ${entry.unit}`.trim()
              : report.id === "stockSummary"
                ? Number(entry.quantity || 0).toLocaleString("en-IN")
                : money(entry.amount)),
      )) : h("div", { className: "report-detail-empty" },
        h(Icon, { name: "empty-doc", size: 54, strokeWidth: 1.4 }),
        h("strong", null, "No records yet"),
        h("p", null, "Entries for this branch will appear here when you save them."),
      ),
    ),
  );
}

function WorkspaceSettingsPage({ user, onBack, onJoined }) {
  const userId = String(user?.id || "");
  const [workspace, setWorkspace] = React.useState(null);
  const [inviteCode, setInviteCode] = React.useState("");
  const [joinCode, setJoinCode] = React.useState("");
  const [loading, setLoading] = React.useState(true);
  const [busy, setBusy] = React.useState(false);
  const [message, setMessage] = React.useState("");

  React.useEffect(() => {
    window.onWorkspaceResult = (callbackUserId, operation, payloadJson, resultMessage) => {
      if (callbackUserId !== userId) return;
      setBusy(false);
      if (operation === "load") setLoading(false);
      if (resultMessage) {
        setMessage(resultMessage);
        return;
      }
      try {
        const result = JSON.parse(payloadJson || "{}");
        if (operation === "load") setWorkspace(result);
        if (operation === "invite") {
          setWorkspace(result.workspace || null);
          setInviteCode(result.code || "");
          setMessage(result.code ? "Share this code with the other phone. It can be used to join this business." : "Couldn't create a join code.");
        }
        if (operation === "join") {
          setWorkspace(result.workspace || null);
          setMessage("This phone is now linked to the shared business.");
          onJoined?.();
        }
      } catch (_) {
        setMessage("Couldn't read the workspace details. Try again.");
      }
    };
    if (window.AppAuth?.loadWorkspace) window.AppAuth.loadWorkspace(userId);
    else {
      setLoading(false);
      setMessage("Shared workspace settings are available in the Android app.");
    }
    return () => { delete window.onWorkspaceResult; };
  }, [userId]);

  const createInvite = () => {
    if (busy || !window.AppAuth?.createWorkspaceInvite) return;
    setBusy(true);
    setInviteCode("");
    setMessage("Creating a new join code…");
    window.AppAuth.createWorkspaceInvite(userId);
  };

  const join = () => {
    if (busy || !window.AppAuth?.joinWorkspace) return;
    if (joinCode.replace(/[^a-f0-9]/gi, "").length !== 20) {
      setMessage("Enter the full 20-character join code.");
      return;
    }
    setBusy(true);
    setMessage("Linking this phone to the shared business…");
    window.AppAuth.joinWorkspace(userId, joinCode);
  };

  const canJoin = workspace?.role === "owner" && Number(workspace?.member_count || 1) === 1;
  const formattedInvite = inviteCode.match(/.{1,4}/g)?.join(" ") || inviteCode;
  return h("main", { className: "workspace-page" },
    h("header", { className: "workspace-header" },
      h("button", { type: "button", className: "workspace-back", "aria-label": "Back to settings", onClick: onBack }, h(Icon, { name: "chevron-left", size: 23 })),
      h("div", null, h("p", null, "ACCOUNT SETTINGS"), h("h1", null, "Shared business")),
    ),
    h("div", { className: "workspace-body" },
      h("p", { className: "workspace-intro" }, "Use a different phone number on each phone. Join each account to the same workspace so all phones see the same business records and inventory."),
      loading
        ? h("p", { className: "workspace-status", role: "status" }, "Loading workspace…")
        : workspace
          ? h("section", { className: "workspace-summary" },
              h("span", { className: "workspace-summary-label" }, workspace.role === "owner" ? "WORKSPACE OWNER" : "LINKED TO"),
              h("strong", null, workspace.owner_name || "Business owner"),
              workspace.owner_email ? h("span", { className: "workspace-owner-email" }, workspace.owner_email) : null,
              h("span", { className: "workspace-member-count" }, `${Number(workspace.member_count || 1)} phone account${Number(workspace.member_count || 1) === 1 ? "" : "s"} connected`),
            )
          : null,
      workspace?.role === "owner"
        ? h("section", { className: "workspace-section" },
            h("h2", null, "Connect another phone"),
            h("p", null, inviteCode ? "Keep this code private. Anyone with it can join this business." : workspace?.has_join_code ? "Create a fresh code to share with another phone. This replaces the previous code." : "Create a code on this phone, then enter it on each phone signed in with a different number."),
            h("button", { type: "button", className: "workspace-primary", disabled: busy, onClick: createInvite }, busy ? "Please wait…" : workspace?.has_join_code ? "Create a new join code" : "Create join code"),
            inviteCode ? h("div", { className: "workspace-invite" },
                h("span", null, "JOIN CODE"),
                h("strong", { className: "workspace-invite-code" }, formattedInvite),
                h("button", { type: "button", className: "workspace-share", onClick: () => window.AppAuth?.shareText?.(inviteCode) }, h(Icon, { name: "share", size: 18 }), "Share code"),
              ) : null,
          )
        : workspace?.role === "member"
          ? h("section", { className: "workspace-section" },
              h("h2", null, "This phone is connected"),
              h("p", null, "Business data and inventory changes sync across all connected phone accounts while they are online."),
            )
          : null,
      canJoin
        ? h("section", { className: "workspace-section workspace-join" },
            h("h2", null, "Join another business"),
            h("p", null, "On this phone, sign in with its own number, then enter the code created on the main phone."),
            h("label", { className: "workspace-code-field" },
              h("span", null, "20-character join code"),
              h("input", { type: "text", value: joinCode, maxLength: 23, autoCapitalize: "characters", autoCorrect: "off", spellCheck: false, placeholder: "AB12 CD34 …", onChange: (event) => setJoinCode(event.target.value.toUpperCase()) }),
            ),
            h("button", { type: "button", className: "workspace-primary", disabled: busy, onClick: join }, busy ? "Please wait…" : "Join shared business"),
          )
        : workspace?.role === "owner" && Number(workspace?.member_count || 1) > 1
          ? h("p", { className: "workspace-status" }, "This workspace already has connected phones. Use its join code on the other phone accounts." )
          : null,
      message ? h("p", { className: "workspace-status", role: "status" }, message) : null,
      h("p", { className: "workspace-footnote" }, "After joining, new records sync online between these accounts. Existing records are combined when the phone joins."),
    ),
  );
}

function AdminDashboard({ user, branch, quickMethod, onChangeBranch, onChangeRole, onSetQuickLogin, onLogOut, onDeleteAccount, accountDeletionBusy, accountDeletionError }) {
  const [activeTab, setActiveTab] = React.useState("home");
  const [showSalesAnalysis, setShowSalesAnalysis] = React.useState(false);
  const [showTodaySales, setShowTodaySales] = React.useState(false);
  const [showBankCash, setShowBankCash] = React.useState(false);
  const [bankCashInitialFilter, setBankCashInitialFilter] = React.useState("all");
  const [bankCashInitialType, setBankCashInitialType] = React.useState("bank");
  const [showSalesOrder, setShowSalesOrder] = React.useState(false);
  const [editingSalesOrder, setEditingSalesOrder] = React.useState(null);
  const [showInvoice, setShowInvoice] = React.useState(false);
  const [showQuotation, setShowQuotation] = React.useState(false);
  const [showBill, setShowBill] = React.useState(false);
  const [showMasterItem, setShowMasterItem] = React.useState(false);
  const [editingMasterItem, setEditingMasterItem] = React.useState(null);
  const [masterView, setMasterView] = React.useState("list");
  const [itemSearchOpen, setItemSearchOpen] = React.useState(false);
  const [itemSearchQuery, setItemSearchQuery] = React.useState("");
  const [activeReport, setActiveReport] = React.useState(null);
  const [overdueTab, setOverdueTab] = React.useState("receive");
  const [periodOffset, setPeriodOffset] = React.useState(0);
  const [dialog, setDialog] = React.useState(null);
  const [deleteAccountConfirm, setDeleteAccountConfirm] = React.useState(false);
  const [billTemplate, setBillTemplate] = React.useState(() => {
    return savedDocumentTemplate();
  });
  const [workspaceOpen, setWorkspaceOpen] = React.useState(false);
  const [activeDocument, setActiveDocument] = React.useState(null);
  const [products, setProducts] = React.useState([]);
  const [productsLoading, setProductsLoading] = React.useState(false);
  const [productsError, setProductsError] = React.useState("");
  const [cloudSyncMessage, setCloudSyncMessage] = React.useState("");
  const [cloudDataLoadedFor, setCloudDataLoadedFor] = React.useState("");
  const [cloudDataVersion, setCloudDataVersion] = React.useState(0);
  const [dashboardDate, setDashboardDate] = React.useState(() => localDateValue());
  const [visibleActions, setVisibleActions] = React.useState({
    "sales-order": true, invoice: true, quotation: true, bill: true,
  });
  const methodLabel = quickMethod === "passcode" ? "6-digit passcode" : "Not set up";
  const inventoryProducts = withLocalBranchStock(products, branch?.id);
  const lifetimeInvoices = readLocalList(`unnati.invoices.${branch?.id || "no-branch"}`);
  const pendingApprovalOrders = readLocalList(`unnati.salesOrders.${branch?.id || "no-branch"}`)
    .filter((order) => !order.convertedToInvoiceId && !order.convertedAt);
  const todaySales = lifetimeInvoices
    .filter((invoice) => invoiceDateValue(invoice) === dashboardDate)
    .reduce((sum, invoice) => sum + Number(invoice.total || 0), 0);
  const lifetimeSales = lifetimeInvoices.reduce((sum, invoice) => sum + Number(invoice.total || 0), 0);
  const lifetimeItemsSold = lifetimeInvoices.reduce((sum, invoice) => sum + Number(invoice.quantity ?? (Array.isArray(invoice.items)
    ? invoice.items.reduce((itemSum, item) => itemSum + Number(item.quantity || 0), 0)
    : 0)), 0);
  const lifetimeSalesLabel = `₹${lifetimeSales.toLocaleString("en-IN", { maximumFractionDigits: 0 })}`;
  const visibleInventoryProducts = inventoryProducts.filter((product) => !itemSearchQuery.trim()
    || [product.name, product.code, product.category, product.size].some((value) => String(value || "").toLowerCase().includes(itemSearchQuery.trim().toLowerCase())));

  React.useEffect(() => {
    const refreshDate = () => {
      const currentDate = localDateValue();
      setDashboardDate((previousDate) => previousDate === currentDate ? previousDate : currentDate);
    };
    const timer = window.setInterval(refreshDate, 30_000);
    return () => window.clearInterval(timer);
  }, []);

  React.useEffect(() => {
    const onBranchDataChanged = (event) => {
      const match = String(event?.detail?.key || "").match(CLOUD_DATA_KEY_PATTERN);
      if (match && match[2] === branch?.id) setCloudDataVersion((version) => version + 1);
    };
    window.addEventListener("unnati:branch-data-changed", onBranchDataChanged);
    return () => window.removeEventListener("unnati:branch-data-changed", onBranchDataChanged);
  }, [branch?.id, user?.id]);

  React.useEffect(() => {
    const ownerId = String(user?.id || "");
    const loadKey = `${ownerId}:${branch?.id || ""}`;
    const allowed = claimCloudDataOwner(ownerId);
    let selectedBranchLoaded = false;
    let checkInFlight = false;
    window.currentCloudDataOwner = allowed ? ownerId : "";
    setCloudSyncMessage(allowed ? "Loading saved data…" : "Cloud sync isn't available on this phone.");
    window.onCloudDataLoaded = (callbackUserId, branchId, payloadJson, message) => {
      if (callbackUserId !== ownerId || !CLOUD_BRANCH_IDS.includes(branchId) || !allowed) return;
      if (branchId === branch?.id) checkInFlight = false;
      let didChange = false;
      if (!message) {
        try {
          const payload = JSON.parse(payloadJson || "{}");
          const cloudData = payload.data || {};
          window.cloudDataRevisions = window.cloudDataRevisions || {};
          window.cloudDataRevisions[`${ownerId}:${branchId}`] = payload.revisions || {};
          for (const dataKey of CLOUD_DATA_NAMES) {
            if (!Object.prototype.hasOwnProperty.call(cloudData, dataKey) || !Array.isArray(cloudData[dataKey])) continue;
            const pendingKey = pendingCloudKey(ownerId, branchId, dataKey);
            let pending = null;
            try { pending = JSON.parse(window.localStorage.getItem(pendingKey) || "null"); } catch (_) {}
            if (pending?.value && window.AppAuth?.saveCloudData) {
              sendPendingCloudData(ownerId, branchId, dataKey, pending);
              continue;
            }
            const storageKey = `unnati.${dataKey}.${branchId}`;
            let localData = null;
            try { localData = JSON.parse(window.localStorage.getItem(storageKey) || "null"); } catch (_) {}
            if (stableJson(localData) !== stableJson(cloudData[dataKey])) {
              window.localStorage.setItem(storageKey, JSON.stringify(cloudData[dataKey]));
              didChange = true;
            }
          }
          if (Array.isArray(payload.products)) {
            window.cloudProductSnapshots = window.cloudProductSnapshots || {};
            const snapshotKey = `${ownerId}:${branchId}`;
            const productSnapshot = stableJson(payload.products);
            if (window.cloudProductSnapshots[snapshotKey] !== productSnapshot) {
              window.cloudProductSnapshots[snapshotKey] = productSnapshot;
              if (branchId === branch?.id) {
                window.onBranchProductsResult?.(branchId, JSON.stringify(payload.products), "");
                didChange = true;
              }
            }
          }
        } catch (_) {
          if (branchId === branch?.id) {
            selectedBranchLoaded = true;
            checkInFlight = false;
            setCloudSyncMessage("Couldn't read saved Cloudflare data. Your phone's copy is still available.");
            setCloudDataLoadedFor(loadKey);
          }
          return;
        }
      }
      if (branchId === branch?.id) {
        selectedBranchLoaded = true;
        if (didChange) setCloudDataVersion((version) => version + 1);
        setCloudSyncMessage(message || (didChange ? "Updated from Cloudflare." : "Cloudflare data is up to date."));
        setCloudDataLoadedFor(loadKey);
      }
    };
    window.onCloudDataChecked = (callbackUserId, branchId, revisionsJson, message) => {
      if (callbackUserId !== ownerId || branchId !== branch?.id || !allowed) return;
      checkInFlight = false;
      if (!message) {
        try {
          window.cloudDataRevisions = window.cloudDataRevisions || {};
          window.cloudDataRevisions[`${ownerId}:${branchId}`] = JSON.parse(revisionsJson || "{}");
        } catch (_) {}
      } else {
        setCloudSyncMessage(message);
      }
    };
    window.onCloudDataSaveResult = (callbackUserId, branchId, dataKey, token, revision, success, message) => {
      if (callbackUserId !== ownerId) return;
      const requestKey = `${ownerId}:${branchId}:${dataKey}`;
      if (window.cloudSaveInFlight?.[requestKey] === token) delete window.cloudSaveInFlight[requestKey];
      const match = `unnati.${dataKey}.${branchId}`.match(CLOUD_DATA_KEY_PATTERN);
      if (!match || !allowed) return;
      const pendingKey = pendingCloudKey(ownerId, branchId, dataKey);
      if (success) {
        try {
          const pending = JSON.parse(window.localStorage.getItem(pendingKey) || "null");
          if (pending?.token === token) window.localStorage.removeItem(pendingKey);
        } catch (_) {}
        if (revision > 0) {
          window.cloudDataRevisions = window.cloudDataRevisions || {};
          const revisionKey = `${ownerId}:${branchId}`;
          window.cloudDataRevisions[revisionKey] = {
            ...(window.cloudDataRevisions[revisionKey] || {}),
            [dataKey]: revision,
          };
        }
      }
      if (branchId === branch?.id) {
        setCloudSyncMessage(success ? "Saved to Cloudflare." : message || "Saved on this phone. Cloudflare will retry automatically when the phone is online.");
      }
    };
    window.onBranchProductsResult = (branchId, jsonText, message) => {
      if (branchId !== branch?.id) return;
      setProductsLoading(false);
      if (message) {
        const cachedProducts = readBranchProductCache(ownerId, branchId);
        if (cachedProducts.length) setProducts(cachedProducts);
        setProductsError(cachedProducts.length
          ? `Showing the last saved inventory from this phone. ${message}`
          : message);
        return;
      }
      try {
        const nextProducts = JSON.parse(jsonText);
        if (!Array.isArray(nextProducts)) throw new Error("Invalid product list");
        window.cloudProductSnapshots = window.cloudProductSnapshots || {};
        window.cloudProductSnapshots[`${ownerId}:${branchId}`] = stableJson(nextProducts);
        setProducts(nextProducts);
        saveBranchProductCache(ownerId, branchId, nextProducts);
        setProductsError("");
      } catch (_) {
        setProductsError("Couldn't read this branch's inventory.");
      }
    };
    const pollCloudData = () => {
      if (!selectedBranchLoaded || !branch?.id || document.visibilityState !== "visible") return;
      if (window.navigator?.onLine !== false) retryPendingCloudData(ownerId);
      if (checkInFlight || !window.AppAuth?.checkBranchCloudData) return;
      checkInFlight = true;
      const revisions = window.cloudDataRevisions?.[`${ownerId}:${branch.id}`] || {};
      window.AppAuth.checkBranchCloudData(ownerId, branch.id, JSON.stringify(revisions));
    };
    const pollTimer = allowed && branch?.id ? window.setInterval(pollCloudData, 15_000) : null;
    const onVisibilityChange = () => { if (document.visibilityState === "visible") pollCloudData(); };
    const onNetworkOnline = () => pollCloudData();
    document.addEventListener("visibilitychange", onVisibilityChange);
    window.addEventListener("online", onNetworkOnline);
    if (allowed && branch?.id && window.AppAuth?.loadBranchCloudData) {
      for (const branchId of CLOUD_BRANCH_IDS) {
        window.AppAuth.loadBranchCloudData(ownerId, branchId, JSON.stringify(readBranchCloudSnapshot(branchId)));
      }
    } else {
      if (branch?.id && allowed) setCloudSyncMessage("Cloud sync is available in the Android app.");
      if (branch?.id) setCloudDataLoadedFor(loadKey);
    }
    return () => {
      if (window.currentCloudDataOwner === ownerId) window.currentCloudDataOwner = "";
      if (pollTimer != null) window.clearInterval(pollTimer);
      document.removeEventListener("visibilitychange", onVisibilityChange);
      window.removeEventListener("online", onNetworkOnline);
      if (window.cloudSaveInFlight) {
        Object.keys(window.cloudSaveInFlight)
          .filter((key) => key.startsWith(`${ownerId}:`))
          .forEach((key) => delete window.cloudSaveInFlight[key]);
      }
      delete window.onCloudDataLoaded;
      delete window.onCloudDataChecked;
      delete window.onCloudDataSaveResult;
      delete window.onBranchProductsResult;
    };
  }, [user?.id, branch?.id]);

  React.useEffect(() => {
    if (!branch?.id) {
      setProducts([]);
      setProductsError("");
      setProductsLoading(false);
      return undefined;
    }
    setProducts(readBranchProductCache(user?.id, branch.id));
    setProductsError("");
    setProductsLoading(true);
    return undefined;
  }, [branch?.id, user?.id]);

  React.useEffect(() => {
    if (!branch?.id) return undefined;
    if (window.AppAuth && window.AppAuth.loadBranchProducts) {
      window.AppAuth.loadBranchProducts(branch.id);
    } else {
      setProductsLoading(false);
      setProductsError("Branch inventory is available in the app.");
    }
    return undefined;
  }, [branch?.id, user?.id, cloudDataVersion]);

  React.useEffect(() => {
    window.onBranchProductCreateResult = (branchId, jsonText, message) => {
      if (branchId !== branch?.id) return;
      if (!message) {
        try {
          const product = JSON.parse(jsonText);
          setProducts((current) => {
            const next = [product, ...current.filter((entry) => String(entry.id) !== String(product.id))];
            saveBranchProductCache(user?.id, branchId, next);
            return next;
          });
        } catch (_) {
          message = "Couldn't read the saved item. Try again.";
        }
      }
      window.onSalesOrderProductCreateResult?.(message ? "{}" : jsonText, message || "");
      window.onMasterProductCreateResult?.(message ? "{}" : jsonText, message || "");
    };
    window.onBranchProductUpdateResult = (branchId, jsonText, message) => {
      if (branchId !== branch?.id) return;
      if (!message) {
        try {
          const product = JSON.parse(jsonText);
          setProducts((current) => {
            const next = current.map((entry) => String(entry.id) === String(product.id) ? product : entry);
            saveBranchProductCache(user?.id, branchId, next);
            return next;
          });
        } catch (_) {
          message = "Couldn't read the updated item. Try again.";
        }
      }
      window.onMasterProductUpdateResult?.(message ? "{}" : jsonText, message || "");
    };
    window.onBranchProductDeleteResult = (branchId, productId, message) => {
      if (branchId !== branch?.id) return;
      if (!message) {
        setProducts((current) => {
          const next = current.filter((entry) => String(entry.id) !== String(productId));
          saveBranchProductCache(user?.id, branchId, next);
          return next;
        });
      }
      window.onMasterProductDeleteResult?.(branchId, productId, message || "");
    };
    return () => {
      delete window.onBranchProductCreateResult;
      delete window.onBranchProductUpdateResult;
      delete window.onBranchProductDeleteResult;
    };
  }, [branch?.id, user?.id]);

  React.useEffect(() => {
    window.handleDashboardBack = () => {
      if (workspaceOpen) {
        setWorkspaceOpen(false);
        return true;
      }
      if (typeof window.handleSalesOrderBack === "function" && window.handleSalesOrderBack()) return true;
      if (typeof window.handleItemSheetBack === "function" && window.handleItemSheetBack()) return true;
      if (typeof window.handleMastersBack === "function" && window.handleMastersBack()) return true;
      if (typeof window.handleLedgerAccountBack === "function" && window.handleLedgerAccountBack()) return true;
      if (typeof window.handleReceivableBack === "function" && window.handleReceivableBack()) return true;
      if (typeof window.handlePayableBack === "function" && window.handlePayableBack()) return true;
      if (typeof window.handleAdvancedReportBack === "function" && window.handleAdvancedReportBack()) return true;
      if (typeof window.handleInventoryLedgerBack === "function" && window.handleInventoryLedgerBack()) return true;
      if (activeDocument) {
        setActiveDocument(activeDocument.editing
          ? activeDocument.returnTo || { ...activeDocument, editing: false }
          : null);
        return true;
      }
      if (showMasterItem) {
        setShowMasterItem(false);
        setEditingMasterItem(null);
        return true;
      }
      if (activeTab === "masters" && itemSearchOpen) {
        setItemSearchQuery("");
        setItemSearchOpen(false);
        return true;
      }
      if (showSalesOrder) {
        setShowSalesOrder(false);
        return true;
      }
      if (showInvoice) {
        setShowInvoice(false);
        return true;
      }
      if (showQuotation) {
        setShowQuotation(false);
        return true;
      }
      if (showBill) {
        setShowBill(false);
        return true;
      }
      if (typeof window.handleBankCashBack === "function" && window.handleBankCashBack()) return true;
      if (showBankCash) {
        setShowBankCash(false);
        return true;
      }
      if (showTodaySales) {
        setShowTodaySales(false);
        return true;
      }
      if (typeof window.handleSalesAnalysisBack === "function" && window.handleSalesAnalysisBack()) return true;
      if (showSalesAnalysis) {
        setShowSalesAnalysis(false);
        return true;
      }
      if (dialog) {
        setDialog(null);
        return true;
      }
      if (activeTab === "masters" && masterView !== "list") {
        setMasterView("list");
        return true;
      }
      if (activeTab === "reports" && activeReport) {
        setActiveReport(null);
        return true;
      }
      if (activeTab !== "home") {
        setActiveTab("home");
        return true;
      }
      return false;
    };
    return () => { delete window.handleDashboardBack; };
  }, [activeTab, activeReport, activeDocument, dialog, showSalesAnalysis, showTodaySales, showBankCash, showSalesOrder, showInvoice, showQuotation, showBill, showMasterItem, masterView, workspaceOpen, itemSearchOpen]);

  const showMessage = (title, message) => setDialog({
    title,
    content: h("p", { className: "dialog-copy" }, message),
  });

  const openNotifications = () => setDialog({
    title: "Sales order approvals",
    content: pendingApprovalOrders.length
      ? h("div", { className: "approval-notice-list" }, pendingApprovalOrders.map((order) => h("article", { className: "approval-notice", key: order.id },
          h("button", { type: "button", className: "approval-notice-open", onClick: () => {
            setEditingSalesOrder(order);
            setShowSalesOrder(true);
            setDialog(null);
          } },
            h("strong", null, `Sales Order ${order.number || ""}`),
            h("span", null, `${order.account?.name || "Customer"} · ₹${Number(order.total || 0).toLocaleString("en-IN", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`),
            h("span", { className: `approval-payment-state ${order.paymentStatus === "paid" ? "is-paid" : "is-unpaid"}` }, order.paymentStatus === "paid" ? "Paid" : "Unpaid · tap to edit"),
          ),
          h("button", { type: "button", className: "approval-notice-action", onClick: () => {
            window.approveSalesOrderFromNotification?.(String(order.id), String(branch?.id || ""));
            setDialog(null);
          } }, "Approve & create invoice"),
          order.paymentStatus === "paid" ? null : h("button", { type: "button", className: "approval-notice-paid-action", onClick: () => {
            window.approveSalesOrderFromNotification?.(String(order.id), String(branch?.id || ""), true);
            setDialog(null);
          } }, "Mark paid & create invoice"),
        )))
      : h("p", { className: "dialog-copy" }, "No sales orders are waiting for approval."),
  });

  const openSettings = () => setDialog({
    title: "Settings",
    content: h("div", { className: "settings-list" },
      h("p", { className: "settings-account" }, user.email || user.name || "Admin account"),
      h("p", { className: "settings-meta" }, `Quick login: ${methodLabel}`),
      h("button", { type: "button", className: "settings-row", onClick: () => setDialog({
        title: "Choose document design",
        content: h(BillTemplatePicker, { selected: billTemplate, onSelect: (templateId) => {
          try { window.localStorage.setItem("unnati.billTemplate", templateId); } catch (_) {}
          setBillTemplate(templateId);
          setDialog(null);
        } }),
      }) }, `Document theme · ${billTemplateName(billTemplate)}`),
      h("button", { type: "button", className: "settings-row", onClick: () => { setDialog(null); setWorkspaceOpen(true); } }, "Share business across phones"),
      h("button", { type: "button", className: "settings-row", onClick: () => { setDialog(null); onSetQuickLogin(); } }, "Set up 6-digit passcode"),
      h("button", { type: "button", className: "settings-row", onClick: () => { setDialog(null); onChangeRole(); } }, "Change role"),
      h("button", { type: "button", className: "settings-row", onClick: () => window.AppAuth?.openPrivacyPolicy?.() }, "Privacy policy"),
      h("button", { type: "button", className: "settings-row settings-delete-account", onClick: () => { setDialog(null); setDeleteAccountConfirm(true); } }, "Delete account and data"),
      h("button", { type: "button", className: "settings-row settings-logout", onClick: () => { setDialog(null); onLogOut(); } }, "Log out"),
    ),
  });

  const openCustomize = () => setDialog({
    title: "Customise quick creation",
    content: h("div", { className: "customise-list" }, QUICK_ACTIONS.map((action) => h("label", { className: "customise-row", key: action.id },
      h("span", { className: "customise-title" }, h(Icon, { name: action.icon, size: 21 }), action.label),
      h("input", {
        type: "checkbox",
        checked: visibleActions[action.id],
        onChange: (event) => setVisibleActions((current) => ({ ...current, [action.id]: event.target.checked })),
        "aria-label": `Show ${action.label}`,
      }),
    ))),
  });

  const content = activeTab === "home"
    ? h(React.Fragment, null,
        h("section", { className: "dashboard-stats", "aria-label": "Business summary" },
          h("button", { type: "button", className: "stat-card stat-card-button", onClick: () => setShowSalesAnalysis(true), "aria-label": "Open Sales Analysis" },
            h("div", { className: "stat-heading" }, h("span", null, "Sales · All time"), h(Icon, { name: "chevron-right", size: 19 })),
            h("strong", { className: "stat-value" }, lifetimeSalesLabel),
            h("div", { className: "stat-divider" }),
            h("div", { className: "stat-breakdown" },
              h("div", null, h("span", null, "Invoices"), h("strong", null, lifetimeInvoices.length.toLocaleString("en-IN"))),
              h("div", null, h("span", null, "Items sold"), h("strong", null, lifetimeItemsSold.toLocaleString("en-IN", { maximumFractionDigits: 2 }))),
            ),
          ),
          h("button", { type: "button", className: "stat-card stat-card-button", onClick: () => setShowTodaySales(true), "aria-label": "Open today's sales" },
            h("div", { className: "stat-heading" }, h("span", null, "Today’s Sales"), h(Icon, { name: "chevron-right", size: 19 })),
            h("strong", { className: "stat-value" }, `₹${todaySales.toLocaleString("en-IN", { maximumFractionDigits: 0 })}`),
          ),
        ),
        h("section", { className: "quick-section" },
          h("div", { className: "section-heading" },
            h("h2", null, "Quick Creation"),
            h("button", { type: "button", className: "customise-button", onClick: openCustomize }, h(Icon, { name: "settings", size: 18 }), "Customise"),
          ),
          h("div", { className: "quick-grid" }, QUICK_ACTIONS.filter((action) => visibleActions[action.id]).map((action) => h("button", {
            type: "button",
            className: "quick-action",
            key: action.id,
            onClick: () => action.id === "sales-order"
              ? setShowSalesOrder(true)
              : action.id === "invoice"
                ? setShowInvoice(true)
                : action.id === "quotation"
                  ? setShowQuotation(true)
                  : action.id === "bill"
                    ? setShowBill(true)
                : showMessage(action.label, `${action.label} creation will be available when business records are connected.`),
          },
            h("span", { className: "quick-icon-tile" }, h(Icon, { name: action.icon, size: 27 })),
            h("span", { className: "quick-action-label" }, action.label),
          ))),
        ),
        h("section", { className: "overdue-section" },
          h("h2", null, "Overdue Tracker"),
          h("div", { className: "overdue-switch", role: "tablist", "aria-label": "Overdue type" },
            h("button", { type: "button", role: "tab", "aria-selected": overdueTab === "receive", className: overdueTab === "receive" ? "overdue-tab selected" : "overdue-tab", onClick: () => setOverdueTab("receive") }, h("span", null, "To Receive"), h("strong", null, "₹0")),
            h("button", { type: "button", role: "tab", "aria-selected": overdueTab === "pay", className: overdueTab === "pay" ? "overdue-tab selected" : "overdue-tab", onClick: () => setOverdueTab("pay") }, h("span", null, "To Pay"), h("strong", null, "₹0")),
          ),
          h("div", { className: "empty-state" },
            h(Icon, { name: "empty-doc", size: 82, strokeWidth: 1.3, className: "empty-illustration" }),
            h("strong", null, overdueTab === "receive" ? "Nothing to collect right now" : "Nothing to pay right now"),
            h("p", null, overdueTab === "receive" ? "Pending receivables will appear here when they're due." : "Unpaid bills will appear here when they're due."),
          ),
        ),
      )
    : activeTab === "masters" && masterView === "list"
      ? h(MastersPage, {
          branch,
          onMessage: showMessage,
          onOpenInventory: () => setMasterView("items"),
          onOpenBankCash: (type) => {
            setBankCashInitialFilter(type);
            setBankCashInitialType(type);
            setShowBankCash(true);
          },
          onCreateItem: () => { setEditingMasterItem(null); setShowMasterItem(true); },
        })
    : activeTab === "masters"
      ? h("section", { className: "inventory-page" },
          h("div", { className: "inventory-page-heading" },
            h("div", null,
              h("button", { type: "button", className: "inventory-back-button", onClick: () => setMasterView("list") }, h(Icon, { name: "chevron-right", size: 18, className: "sales-back-icon" }), "Masters"),
              h("h2", null, "Items"), h("p", null, branch?.name || "Choose a branch")),
            h("div", { className: "inventory-heading-actions" },
              h("span", { className: "inventory-count" }, productsLoading ? "Loading" : itemSearchOpen ? `${visibleInventoryProducts.length} of ${inventoryProducts.length}` : `${inventoryProducts.length} items`),
              h("button", { type: "button", className: itemSearchOpen ? "inventory-add-button inventory-search-toggle selected" : "inventory-add-button inventory-search-toggle", onClick: () => { setItemSearchOpen((open) => !open); setItemSearchQuery(""); }, "aria-label": itemSearchOpen ? "Close item search" : "Search items", "aria-expanded": itemSearchOpen }, itemSearchOpen ? h("span", { className: "close-mark" }, "×") : h(Icon, { name: "search", size: 20 })),
              h("button", { type: "button", className: "inventory-add-button", onClick: () => { setEditingMasterItem(null); setShowMasterItem(true); }, "aria-label": "Create item" }, h(Icon, { name: "plus", size: 20 })),
            ),
          ),
          itemSearchOpen ? h("label", { className: "inventory-search-field" }, h(Icon, { name: "search", size: 19 }), h("input", { type: "search", autoFocus: true, value: itemSearchQuery, placeholder: "Search name, code, category or size", onChange: (event) => setItemSearchQuery(event.target.value), "aria-label": "Search items by name, code, category or size" }), itemSearchQuery ? h("button", { type: "button", onClick: () => setItemSearchQuery(""), "aria-label": "Clear item search" }, "×") : null) : null,
          productsError ? h("p", { className: "inventory-message", role: "status" }, productsError) : null,
          !productsError && productsLoading ? h("p", { className: "inventory-message", role: "status" }, "Loading branch inventory…") : null,
          !productsError && !productsLoading && inventoryProducts.length === 0 ? h("div", { className: "inventory-empty" },
            h(Icon, { name: "empty-doc", size: 66, strokeWidth: 1.4 }),
            h("strong", null, "No products in this branch yet"),
            h("p", null, "Products saved to this branch will appear here."),
          ) : null,
          itemSearchOpen && itemSearchQuery.trim() && inventoryProducts.length > 0 && visibleInventoryProducts.length === 0 ? h("div", { className: "inventory-empty inventory-search-empty" },
            h(Icon, { name: "search", size: 48, strokeWidth: 1.5 }),
            h("strong", null, "No matching items"),
            h("p", null, "Try another item name, code, category or size."),
          ) : null,
          h("div", { className: "inventory-list" }, visibleInventoryProducts.map((product) => h("article", {
          className: `inventory-product inventory-product-tappable${isLowBoxBagStock(product) ? " inventory-product-low-stock" : ""}`,
            key: product.id,
            role: "button",
            tabIndex: 0,
            "aria-label": `Edit ${product.name}`,
            onClick: () => { setEditingMasterItem(product); setShowMasterItem(true); },
            onKeyDown: (event) => {
              if (event.key === "Enter" || event.key === " ") {
                event.preventDefault();
                setEditingMasterItem(product);
                setShowMasterItem(true);
              }
            },
          },
            h("div", { className: "inventory-product-info" },
              h("strong", null, product.name),
              h("span", null, [product.category, product.size].filter(Boolean).join(" · ") || "Marble and tile"),
            ),
            h("div", { className: "inventory-product-stock" },
              h("strong", { className: isLowBoxBagStock(product) ? "low-stock-text" : "" }, `${Number(product.stock_qty || 0).toLocaleString("en-IN")} ${product.unit || ""}`.trim()),
              h("span", { className: isLowBoxBagStock(product) ? "low-stock-text" : "" }, isLowBoxBagStock(product) ? "Low stock" : "In stock"),
            ),
          ))),
        )
    : activeTab === "transactions"
      ? h(TransactionsPage, {
          onCreate: (action) => {
            if (action === "invoice") setShowInvoice(true);
            else if (action === "quotation") setShowQuotation(true);
            else if (action === "sales-order") setShowSalesOrder(true);
            else if (action === "bill") setShowBill(true);
            else if (action === "bank-cash") { setBankCashInitialFilter("all"); setBankCashInitialType("bank"); setShowBankCash(true); }
          },
          onMessage: showMessage,
        })
    : activeTab === "reports"
      ? activeReport
        ? h(ReportDetailPage, {
            report: activeReport,
            branch,
            products: inventoryProducts,
            productsLoading,
            productsError,
            onBack: () => setActiveReport(null),
          })
        : h(ReportsPage, {
            onOpenReport: (report) => {
              if (report.id === "salesAnalysis") setShowSalesAnalysis(true);
              else setActiveReport(report);
            },
          })
    : h("section", { className: "dashboard-empty-page" },
        h(Icon, { name: activeTab === "transactions" ? "transactions" : activeTab === "masters" ? "masters" : "reports", size: 54, strokeWidth: 1.5 }),
        h("h2", null, activeTab[0].toUpperCase() + activeTab.slice(1)),
        h("strong", null, activeTab === "transactions" ? "No transactions yet" : activeTab === "masters" ? "No business records yet" : "Reports will appear here"),
        h("p", null, activeTab === "transactions" ? "Create an invoice or sales order to see activity here." : activeTab === "masters" ? "Customers, items and accounts will be listed here." : "Record business activity to see your reports."),
      );

  if (branch?.id && cloudDataLoadedFor !== `${String(user?.id || "")}:${branch.id}`) {
    return h("main", { className: "cloud-data-loading", role: "status" },
      h("span", { className: "cloud-data-spinner", "aria-hidden": "true" }),
      h("p", null, "Loading this branch's saved data…"),
    );
  }

  if (workspaceOpen) {
    return h(WorkspaceSettingsPage, {
      user,
      onBack: () => setWorkspaceOpen(false),
      onJoined: () => {
        const ownerId = String(user?.id || "");
        window.cloudDataRevisions = window.cloudDataRevisions || {};
        for (const branchId of CLOUD_BRANCH_IDS) {
          delete window.cloudDataRevisions[`${ownerId}:${branchId}`];
          window.AppAuth?.loadBranchCloudData?.(ownerId, branchId, JSON.stringify(readBranchCloudSnapshot(branchId)));
        }
        if (branch?.id) window.AppAuth?.loadBranchProducts?.(branch.id);
        setWorkspaceOpen(false);
      },
    });
  }

  if (activeDocument?.editing) {
    return h(SalesOrderPage, {
      key: `${activeDocument.documentType}:${activeDocument.record?.id || "new"}`,
      branch,
      products: inventoryProducts,
      productsLoading,
      productsError,
      cloudDataVersion,
      billTemplate,
      documentType: activeDocument.documentType,
      initialOrder: activeDocument.record || null,
      onBack: () => setActiveDocument(activeDocument.returnTo || { ...activeDocument, editing: false }),
      onSaved: (record) => setActiveDocument({ documentType: activeDocument.documentType, record, editing: false }),
    });
  }
  if (activeDocument?.record) {
    return h(DocumentPreviewPage, {
      branch,
      documentType: activeDocument.documentType,
      record: activeDocument.record,
      billTemplate,
      onBack: () => setActiveDocument(null),
      onEdit: () => setActiveDocument({ ...activeDocument, editing: true, returnTo: activeDocument }),
      onCreateNew: () => setActiveDocument({ documentType: activeDocument.documentType, record: null, editing: true, returnTo: activeDocument }),
      onDelete: () => setActiveDocument(null),
    });
  }
  if (showSalesAnalysis) {
    return h(SalesAnalysisPage, {
      branch,
      initialPeriodOffset: periodOffset,
      cloudDataVersion,
      onBack: () => setShowSalesAnalysis(false),
      onOpenDocument: (documentType, record) => setActiveDocument({ documentType, record, editing: false }),
    });
  }
  if (showTodaySales) {
    return h(TodaySalesPage, {
      branch,
      cloudDataVersion,
      onBack: () => setShowTodaySales(false),
      onOpenDocument: (documentType, record) => setActiveDocument({ documentType, record, editing: false }),
    });
  }
  if (activeReport?.id === "accountsReceivable") {
    return h(AccountsReceivablePage, { branch, onBack: () => setActiveReport(null) });
  }
  if (activeReport?.id === "accountsPayable") {
    return h(AccountsPayablePage, { branch, onBack: () => setActiveReport(null) });
  }
  if (activeReport?.id === "purchaseAnalysis") {
    return h(PurchaseAnalysisPage, { branch, onBack: () => setActiveReport(null), onOpenDocument: (documentType, record) => setActiveDocument({ documentType, record, editing: false }) });
  }
  if (activeReport?.id === "profitLoss") {
    return h(ProfitLossPage, { branch, products: inventoryProducts, onBack: () => setActiveReport(null) });
  }
  if (activeReport?.id === "stockSummary") {
    return h(StockSummaryPage, { branch, products: inventoryProducts, productsLoading, productsError, onBack: () => setActiveReport(null) });
  }
  if (showSalesOrder) {
    return h(SalesOrderPage, {
      branch,
      products: inventoryProducts,
      productsLoading,
      productsError,
      cloudDataVersion,
      initialOrder: editingSalesOrder,
      onBack: () => { setShowSalesOrder(false); setEditingSalesOrder(null); },
      onSaved: (record) => { setShowSalesOrder(false); setEditingSalesOrder(null); setActiveDocument({ documentType: "sales-order", record, editing: false }); },
    });
  }
  if (showInvoice) {
    return h(SalesOrderPage, {
      branch,
      products: inventoryProducts,
      productsLoading,
      productsError,
      cloudDataVersion,
      billTemplate,
      documentType: "invoice",
      onBack: () => setShowInvoice(false),
      onSaved: (record) => { setShowInvoice(false); setActiveDocument({ documentType: "invoice", record, editing: false }); },
      onManageBankCash: () => { setShowInvoice(false); setBankCashInitialFilter("all"); setBankCashInitialType("bank"); setShowBankCash(true); },
    });
  }
  if (showQuotation) {
    return h(SalesOrderPage, {
      branch,
      products: inventoryProducts,
      productsLoading,
      productsError,
      cloudDataVersion,
      documentType: "quotation",
      onBack: () => setShowQuotation(false),
    });
  }
  if (showBill) {
    return h(SalesOrderPage, {
      branch,
      products: inventoryProducts,
      productsLoading,
      productsError,
      cloudDataVersion,
      billTemplate,
      documentType: "bill",
      onBack: () => setShowBill(false),
      onSaved: (record) => { setShowBill(false); setActiveDocument({ documentType: "bill", record, editing: false }); },
    });
  }
  if (showMasterItem) {
    return h(MasterItemCreator, {
      branch,
      cloudDataVersion,
      product: editingMasterItem
        ? inventoryProducts.find((entry) => String(entry.id) === String(editingMasterItem.id)) || editingMasterItem
        : null,
      onBack: () => { setShowMasterItem(false); setEditingMasterItem(null); },
      onSaved: () => { setShowMasterItem(false); setEditingMasterItem(null); setMasterView("items"); },
      existingProducts: inventoryProducts,
      existingProductsLoading: productsLoading,
      onDeleted: () => { setShowMasterItem(false); setEditingMasterItem(null); setMasterView("items"); },
    });
  }
  if (showBankCash) {
    return h(BankCashPage, {
      branch,
      initialFilter: bankCashInitialFilter,
      initialType: bankCashInitialType,
      cloudDataVersion,
      onBack: () => setShowBankCash(false),
    });
  }

  return h("main", { className: "admin-home" },
    activeTab === "home" ? h("header", { className: "dashboard-header" },
      h("div", { className: "dashboard-topline" },
        h("button", { type: "button", className: "business-title", onClick: onChangeBranch }, "UNNATI MARBLE", h(Icon, { name: "chevron-down", size: 22 })),
        h("div", { className: "dashboard-header-actions" },
          h("button", { type: "button", className: "header-icon-button notification-button", "aria-label": `Sales order approvals${pendingApprovalOrders.length ? `, ${pendingApprovalOrders.length} pending` : ""}`, onClick: openNotifications },
            h(Icon, { name: "bell", size: 23 }),
            pendingApprovalOrders.length ? h("span", { className: "notification-count" }, pendingApprovalOrders.length > 9 ? "9+" : pendingApprovalOrders.length) : null,
          ),
          h("button", { type: "button", className: "header-icon-button", "aria-label": "Settings", onClick: openSettings }, h(Icon, { name: "settings", size: 23 })),
        ),
      ),
      h("button", { type: "button", className: "branch-chip", onClick: onChangeBranch },
        h(Icon, { name: "branch", size: 17 }),
        branch?.name || "Choose branch",
        h(Icon, { name: "chevron-down", size: 17 }),
      ),
      cloudSyncMessage ? h("p", { className: "cloud-sync-message", role: "status" }, cloudSyncMessage) : null,
      h("button", { type: "button", className: "date-chip", onClick: () => setDialog({
        title: "Date range",
        content: h("div", { className: "period-options" },
          h("button", { type: "button", className: periodOffset === 0 ? "period-option selected" : "period-option", onClick: () => { setPeriodOffset(0); setDialog(null); } }, "This month"),
          h("button", { type: "button", className: periodOffset === -1 ? "period-option selected" : "period-option", onClick: () => { setPeriodOffset(-1); setDialog(null); } }, "Previous month"),
        ),
      }) }, h(Icon, { name: "calendar", size: 18 }), formatPeriod(periodOffset)),
    ) : null,
    h("div", { className: activeTab === "home" ? "dashboard-scroll" : `dashboard-scroll dashboard-scroll-page${activeTab === "masters" && masterView === "items" ? " dashboard-scroll-inventory" : activeReport ? (["accountLedger", "trialBalance", "stockValuation", "gstSales", "gstPurchase", "gstSummary"].includes(activeReport.id) ? " dashboard-scroll-fixed-report" : " dashboard-scroll-report") : " dashboard-scroll-fixed-tabs"}` }, content, activeReport ? null : h(PoweredByFooter)),
    h("nav", { className: "dashboard-bottom-nav", "aria-label": "Main navigation" }, DASHBOARD_TABS.map((tab) => h("button", {
      type: "button",
      key: tab.id,
      className: activeTab === tab.id ? "nav-item active" : "nav-item",
      "aria-current": activeTab === tab.id ? "page" : undefined,
      onClick: () => { setActiveTab(tab.id); if (tab.id !== "reports") setActiveReport(null); },
    }, h(Icon, { name: tab.icon, size: 24, strokeWidth: activeTab === tab.id ? 2.2 : 1.8 }), h("span", null, tab.label)))),
    dialog ? h(DashboardDialog, { title: dialog.title, onClose: () => setDialog(null) }, dialog.content) : null,
    deleteAccountConfirm ? h(ConfirmActionDialog, {
      title: "Delete this account?",
      message: "This permanently deletes this sign-in and its saved business data from the server, then clears this app's saved data on this phone. This can't be undone.",
      confirmLabel: "Delete account and data",
      busy: accountDeletionBusy,
      error: accountDeletionError,
      onCancel: () => setDeleteAccountConfirm(false),
      onConfirm: onDeleteAccount,
    }) : null,
  );
}

function CodeField({ label, value, onChange, autoComplete }) {
  return h("label", { className: "code-field" },
    h("span", null, label),
    h("input", {
      type: "password",
      inputMode: "numeric",
      pattern: "[0-9]*",
      autoComplete,
      maxLength: 6,
      value,
      onChange: (event) => onChange(event.target.value.replace(/[^0-9]/g, "").slice(0, 6)),
      "aria-label": label,
    }),
  );
}

function QuickSetupDialog({ allowFingerprint, fingerprintAvailable, notice, onPasscode, onFingerprint, onSkip }) {
  return h("div", { className: "role-backdrop" },
    h("section", {
      className: "role-dialog",
      role: "dialog",
      "aria-modal": "true",
      "aria-labelledby": "quick-setup-title",
    },
      h("h2", { className: "role-dialog-title", id: "quick-setup-title" }, "Set up quick login"),
      h("p", { className: "role-dialog-copy" }, allowFingerprint ? "Choose how to unlock the app next time." : "Set a 6-digit passcode to unlock the app next time."),
      h("div", { className: "role-options" },
        h("button", { type: "button", className: "role-option role-admin", onClick: onPasscode }, "Set a 6-digit passcode"),
        allowFingerprint ? h("button", {
          type: "button",
          className: "role-option role-staff",
          disabled: !fingerprintAvailable,
          onClick: onFingerprint,
        }, "Use fingerprint") : null,
      ),
      allowFingerprint && !fingerprintAvailable ? h("p", { className: "notice", role: "status" }, "Add a fingerprint in phone settings to enable it." ) : null,
      notice ? h("p", { className: "notice", role: "status" }, notice) : null,
      h("button", { type: "button", className: "text-link modal-skip", onClick: onSkip }, "Not now"),
    ),
  );
}

function PasscodeSetupDialog({ notice, onSave, onBack }) {
  const [passcode, setPasscode] = React.useState("");
  const [confirm, setConfirm] = React.useState("");
  const [validation, setValidation] = React.useState("");

  const submit = () => {
    if (passcode.length !== 6) return setValidation("Enter a 6-digit passcode.");
    if (passcode !== confirm) return setValidation("The passcodes don't match.");
    setValidation("");
    onSave(passcode);
  };

  return h("div", { className: "role-backdrop" },
    h("section", {
      className: "role-dialog",
      role: "dialog",
      "aria-modal": "true",
      "aria-labelledby": "passcode-setup-title",
    },
      h("h2", { className: "role-dialog-title", id: "passcode-setup-title" }, "Create a passcode"),
      h("p", { className: "role-dialog-copy" }, "Use six numbers to unlock this app."),
      h("div", { className: "code-fields" },
        h(CodeField, { label: "New passcode", value: passcode, onChange: setPasscode, autoComplete: "new-password" }),
        h(CodeField, { label: "Confirm passcode", value: confirm, onChange: setConfirm, autoComplete: "new-password" }),
      ),
      validation ? h("p", { className: "notice validation", role: "alert" }, validation) : null,
      notice ? h("p", { className: "notice", role: "status" }, notice) : null,
      h("div", { className: "role-options modal-actions" },
        h("button", { type: "button", className: "role-option role-admin", onClick: submit }, "Save passcode"),
        h("button", { type: "button", className: "text-link modal-skip", onClick: onBack }, "Back"),
      ),
    ),
  );
}

function UnlockPage({ user, method, notice, onPasscode, onFingerprint, onUsePassword }) {
  const [passcode, setPasscode] = React.useState("");
  const isPasscode = method === "passcode";
  return h(AuthLayout, null,
    h("section", { className: "top-content" },
      h("h1", { className: "title" }, "Welcome back"),
      h("p", { className: "signed-in-account" }, user.email || user.name || "Unlock your account"),
      isPasscode
        ? h(CodeField, { label: "6-digit passcode", value: passcode, onChange: setPasscode, autoComplete: "current-password" })
        : h("p", { className: "quick-login-state" }, "Use the fingerprint saved on this phone."),
      notice ? h("p", { className: "notice", role: "status" }, notice) : null,
    ),
    h("section", { className: "bottom-actions" },
      isPasscode
        ? h("button", {
            type: "button",
            className: "continue-button",
            disabled: passcode.length !== 6,
            onClick: () => { onPasscode(passcode); setPasscode(""); },
          }, "Unlock")
        : h("button", { type: "button", className: "continue-button", onClick: onFingerprint }, "Unlock with fingerprint"),
      h("button", { type: "button", className: "text-link return-login", onClick: onUsePassword }, "Use account password instead"),
    ),
  );
}

function AuthField({
  type = "text", placeholder, value, onChange, inputMode, autoComplete, label,
  actionLabel, actionIcon, actionAriaLabel, actionPressed, onAction,
}) {
  const hasAction = typeof onAction === "function";
  return h("div", { className: `field-wrap${hasAction ? " has-action" : ""}` },
    h("input", {
      className: "login-field",
      type,
      inputMode,
      autoComplete,
      placeholder,
      value,
      onChange: (event) => onChange(event.target.value),
      "aria-label": label || placeholder,
    }),
    hasAction ? h("button", {
      type: "button",
      className: "field-action",
      onClick: onAction,
      "aria-label": actionAriaLabel || actionLabel,
      "aria-pressed": actionPressed,
    }, actionIcon ? h(Icon, { name: actionIcon, size: 21 }) : actionLabel) : null,
  );
}

function LoginPage({
  entry, setEntry, notice, onContinue, onCreate, onForgot, selectedRole, onBack,
}) {
  const normalized = entry.trim();
  const isEmail = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(normalized);
  const phoneDigits = normalized.replace(/\D/g, "");
  const isPhone = /^\+?[0-9 ()-]{8,18}$/.test(normalized) && (
    phoneDigits.length === 10 ||
    (phoneDigits.length === 11 && phoneDigits.startsWith("0")) ||
    (phoneDigits.length === 12 && phoneDigits.startsWith("91")) ||
    (normalized.startsWith("+") && phoneDigits.length >= 8 && phoneDigits.length <= 15)
  );
  const canContinue = isEmail || isPhone;

  return h(AuthLayout, null,
    h("section", { className: "top-content" },
      selectedRole ? h("button", { type: "button", className: "back-link", onClick: onBack }, "‹  Back to Admin/Staff") : null,
      h("h1", { className: "title" }, "Welcome to Unnati Marble"),
      h("p", { className: "signup-line" },
        "New here? ",
        h("button", { type: "button", className: "text-link", onClick: onCreate }, "Create new account"),
      ),
      h("p", { className: "auth-method-note" }, "Use your mobile number or email with your password."),
      h(AuthField, {
        placeholder: "Mobile / Email",
        label: "Mobile number or email",
        inputMode: "email",
        autoComplete: "username",
        value: entry,
        onChange: setEntry,
      }),
      h("div", { className: "secondary-actions" },
        h("button", { type: "button", className: "forgot-link", onClick: onForgot }, "Forgot Password?"),
      ),
      notice ? h("p", { className: "notice", role: "status" }, notice) : null,
    ),
    h("section", { className: "bottom-actions" },
      h("button", { type: "button", className: "continue-button", disabled: !canContinue, onClick: onContinue }, "Continue with password"),
    ),
  );
}

function PasswordPage({ identifier, notice, onBack, onForgot, onSubmit }) {
  const [password, setPassword] = React.useState("");
  const [showPassword, setShowPassword] = React.useState(false);
  return h(AuthLayout, null,
    h("section", { className: "top-content" },
      h("button", { type: "button", className: "back-link", onClick: onBack }, "‹  Back"),
      h("h1", { className: "title page-title" }, "Log in"),
      h("p", { className: "page-subtitle" }, identifier),
      h(AuthField, {
        type: showPassword ? "text" : "password",
        placeholder: "Password",
        autoComplete: "current-password",
        value: password,
        onChange: setPassword,
        actionIcon: showPassword ? "eye-off" : "eye",
        actionAriaLabel: showPassword ? "Hide password" : "Show password",
        actionPressed: showPassword,
        onAction: () => setShowPassword(!showPassword),
      }),
      h("div", { className: "secondary-actions" },
        h("button", { type: "button", className: "forgot-link", onClick: onForgot }, "Forgot Password?"),
        h("span", null),
      ),
      notice ? h("p", { className: "notice", role: "status" }, notice) : null,
    ),
    h("section", { className: "bottom-actions" },
      h("button", {
        type: "button",
        className: "continue-button",
        disabled: password.length === 0,
        onClick: () => onSubmit(identifier, password),
      }, "Log in"),
    ),
  );
}

function SignupPage({ notice, onBack, onSubmit }) {
  const [name, setName] = React.useState("");
  const [identifier, setIdentifier] = React.useState("");
  const [password, setPassword] = React.useState("");
  const [confirmPassword, setConfirmPassword] = React.useState("");
  const [showPassword, setShowPassword] = React.useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = React.useState(false);
  const [validation, setValidation] = React.useState("");

  const createAccount = () => {
    if (!name.trim()) return setValidation("Enter your name.");
    if (!identifier.trim()) return setValidation("Enter your mobile number or email.");
    if (password.length < 8) return setValidation("Use a password with at least 8 characters.");
    if (password !== confirmPassword) return setValidation("The passwords don't match.");
    setValidation("");
    onSubmit({ name: name.trim(), identifier: identifier.trim(), password });
  };

  return h(AuthLayout, null,
    h("section", { className: "top-content" },
      h("button", { type: "button", className: "back-link", onClick: onBack }, "‹  Back to login"),
      h("h1", { className: "title page-title" }, "Create account"),
      h("p", { className: "page-subtitle" }, "Enter your details to get started."),
      h("p", { className: "auth-hint" }, "No OTP is sent. Use a mobile/email you control and keep your password safe; reset is not available yet."),
      h("div", { className: "auth-fields" },
        h(AuthField, { placeholder: "Full name", autoComplete: "name", value: name, onChange: setName }),
        h(AuthField, {
          placeholder: "Mobile / Email",
          inputMode: "email",
          autoComplete: "username",
          value: identifier,
          onChange: setIdentifier,
        }),
        h(AuthField, {
          type: showPassword ? "text" : "password",
          placeholder: "Password",
          autoComplete: "new-password",
          value: password,
          onChange: setPassword,
          actionIcon: showPassword ? "eye-off" : "eye",
          actionAriaLabel: showPassword ? "Hide password" : "Show password",
          actionPressed: showPassword,
          onAction: () => setShowPassword(!showPassword),
        }),
        h(AuthField, {
          type: showConfirmPassword ? "text" : "password",
          placeholder: "Confirm password",
          autoComplete: "new-password",
          value: confirmPassword,
          onChange: setConfirmPassword,
          actionIcon: showConfirmPassword ? "eye-off" : "eye",
          actionAriaLabel: showConfirmPassword ? "Hide confirm password" : "Show confirm password",
          actionPressed: showConfirmPassword,
          onAction: () => setShowConfirmPassword(!showConfirmPassword),
        }),
      ),
      validation ? h("p", { className: "notice validation", role: "alert" }, validation) : null,
      notice ? h("p", { className: "notice", role: "status" }, notice) : null,
    ),
    h("section", { className: "bottom-actions" },
      h("button", {
        type: "button",
        className: "continue-button",
        disabled: !name || !identifier || !password || !confirmPassword,
        onClick: createAccount,
      }, "Create account"),
      h("button", { type: "button", className: "text-link return-login", onClick: onBack }, "Already have an account? Log in"),
    ),
  );
}

function ForgotPasswordPage({ identifier, onBack }) {
  const [value, setValue] = React.useState(identifier || "");
  const [notice, setNotice] = React.useState("");
  return h(AuthLayout, null,
    h("section", { className: "top-content" },
      h("button", { type: "button", className: "back-link", onClick: onBack }, "‹  Back to login"),
      h("h1", { className: "title page-title" }, "Reset password"),
      h("p", { className: "page-subtitle" }, "Enter your mobile number or email address."),
      h(AuthField, {
        placeholder: "Mobile / Email",
        inputMode: "email",
        autoComplete: "username",
        value,
        onChange: setValue,
      }),
      notice ? h("p", { className: "notice", role: "status" }, notice) : null,
    ),
    h("section", { className: "bottom-actions" },
      h("button", {
        type: "button",
        className: "continue-button",
        disabled: !value.trim(),
        onClick: () => setNotice("Password reset isn't available yet. Try your password again."),
      }, "Continue"),
    ),
  );
}

function readStartupState() {
  try {
    if (window.AppAuth && window.AppAuth.getStartupState) return JSON.parse(window.AppAuth.getStartupState());
  } catch (_) {
  }
  return {};
}

function PrivacyPolicyPage({ onBack }) {
  return h("main", { className: "app-screen privacy-screen" },
    h("header", { className: "privacy-header" },
      h("button", { type: "button", className: "privacy-back", onClick: onBack, "aria-label": "Back" }, h(Icon, { name: "chevron-right", size: 23, className: "privacy-back-icon" })),
      h("div", null, h("span", null, "UNNATI MARBLE"), h("h1", null, "Privacy policy")),
    ),
    h("section", { className: "privacy-scroll", "aria-label": "Privacy policy" },
      h("article", { className: "privacy-content" },
        h("p", { className: "privacy-updated" }, "Last updated: December 17, 2026"),
        h("p", null, "JOYAL Services operates Unnati Marble, an inventory and billing app for marble and tile businesses."),
        h("h2", null, "Information the app handles"),
        h("ul", null,
          h("li", null, h("strong", null, "Account and sign-in: "), "your name and mobile number or email address, password-derived security values, and session and failed-login records. The app does not store or send your plain-text password."),
          h("li", null, h("strong", null, "Business records: "), "products, sizes, categories, prices, stock, bills, invoices, sales and purchase records, and customer, vendor and account details that you enter. If you link another phone to a shared business, its signed-in users can access that shared business data."),
          h("li", null, h("strong", null, "Product photos: "), "photos you choose for an item are compressed on your phone and stored with that product on the app server."),
          h("li", null, h("strong", null, "Attachments and exports: "), "sales-order attachments stay in the app's private storage on your phone. Reports and bills are sent to another app only when you choose to share, save or print them. Copies handled by that app are subject to its own privacy practices."),
          h("li", null, h("strong", null, "Quick unlock: "), "if you choose fingerprint unlock, Android verifies it on your phone. Unnati Marble does not receive or store your fingerprint data."),
          h("li", null, h("strong", null, "Security and feedback: "), "the server uses a one-way hash of the network address for short-lived abuse prevention. If AppMama is installed, a deliberate shake sends the current screen as feedback, and a crash can send its error trace to AppMama."),
        ),
        h("h2", null, "How information is used and shared"),
        h("p", null, "Account and business information is used to sign you in, save and sync your business records, and show them on phones you link to the same business. Synced account, product, sign-in and business data is hosted by Cloudflare, Inc. The app uses HTTPS for connections to its server. JOYAL Services does not sell personal information and the app does not use advertising or analytics."),
        h("p", null, "When you use Android's share, save or print options, the information you choose is provided to the destination you select. Feedback screenshots and crash traces are sent to AppMama only when AppMama is installed on the phone."),
        h("h2", null, "Storage and deletion"),
        h("p", null, "The app keeps working copies of business records on the phone and excludes app data from Android backups. Server records are kept while the account is active. In the app, open Settings and choose Delete account and data to delete the account and its server records; the app also clears its saved data and quick-login details on that phone. A web deletion clears server records; local copies on phones where the app is still installed must be cleared from those phones or by uninstalling the app. Copies already shared or exported to other apps are not removed by account deletion."),
        h("p", null, "To use the web account deletion page, ", h("button", { type: "button", className: "privacy-inline-link", onClick: () => window.AppAuth?.openAccountDeletion?.() }, "open account deletion"), "."),
        h("h2", null, "Contact"),
        h("div", { className: "privacy-contact" },
          h("p", null, h("strong", null, "Application Builder: "), "JOYAL Services Private Limited"),
          h("p", null, h("strong", null, "Developer Name: "), "Prashant Kumar"),
          h("p", null, h("strong", null, "Email: "), h("a", { href: "mailto:contact@joyalservices.in" }, "contact@joyalservices.in"), ", ", h("a", { href: "mailto:prashantkumarjoyal@gmail.com" }, "prashantkumarjoyal@gmail.com")),
          h("p", null, h("strong", null, "Mobile: "), h("a", { href: "tel:+917569005335" }, "+91 75690 05335"), ", ", h("a", { href: "tel:+917545005335" }, "+91 75450 05335")),
        ),
      ),
    ),
    h(PoweredByFooter),
  );
}

function App() {
  const [startup] = React.useState(() => readStartupState());
  const startupMethod = startup.quick_method || "";
  const signedInAtLaunch = Boolean(startup.signed_in);
  const initialPage = "start";

  const [page, setPage] = React.useState(initialPage);
  const privacyReturnPage = React.useRef(initialPage);
  const [entry, setEntry] = React.useState("");
  const [notice, setNotice] = React.useState("");
  const [accountDeletionBusy, setAccountDeletionBusy] = React.useState(false);
  const [accountDeletionError, setAccountDeletionError] = React.useState("");
  const [pendingRole, setPendingRole] = React.useState("");
  const [signedInUser, setSignedInUser] = React.useState(signedInAtLaunch
    ? { id: startup.user_id || 0, name: startup.name || "", email: startup.email || "" }
    : null);
  const [role, setRole] = React.useState(startup.role || "");
  const [activeBranch, setActiveBranch] = React.useState(null);
  const [quickMethod, setQuickMethod] = React.useState(signedInAtLaunch ? startupMethod : "");
  const [launchUnlockPending, setLaunchUnlockPending] = React.useState(signedInAtLaunch && Boolean(startupMethod));
  const [setupOffered, setSetupOffered] = React.useState(Boolean(startup.quick_setup_offered));
  const [fingerprintAvailable, setFingerprintAvailable] = React.useState(Boolean(startup.fingerprint_available));
  const [roleChooserOpen, setRoleChooserOpen] = React.useState(signedInAtLaunch);
  const [adminCodeOpen, setAdminCodeOpen] = React.useState(false);
  const [branchChooserOpen, setBranchChooserOpen] = React.useState(false);
  const [workspaceJoinOpen, setWorkspaceJoinOpen] = React.useState(false);
  const [quickSetupOpen, setQuickSetupOpen] = React.useState(false);
  const [passcodeSetupOpen, setPasscodeSetupOpen] = React.useState(false);

  React.useEffect(() => {
    window.openInAppPrivacyPolicy = () => {
      privacyReturnPage.current = page;
      setPage("privacy");
    };
    return () => { delete window.openInAppPrivacyPolicy; };
  }, [page]);

  const deleteCurrentAccount = () => {
    if (accountDeletionBusy) return;
    const userId = String(signedInUser?.id || "");
    if (!userId || !window.AppAuth?.deleteAccount) {
      setAccountDeletionError("Account deletion is available in the Android app. Open the web deletion page to continue.");
      return;
    }
    setAccountDeletionBusy(true);
    setAccountDeletionError("");
    window.AppAuth.deleteAccount(userId);
  };

  const finishRoleSelection = (selectedRole) => {
    setRole(selectedRole);
    if (window.AppAuth && window.AppAuth.saveRole) window.AppAuth.saveRole(selectedRole);
    setRoleChooserOpen(false);
    setAdminCodeOpen(false);
    setBranchChooserOpen(false);
    if (selectedRole !== "admin") setActiveBranch(null);
    setNotice("");
    if (selectedRole === "staff") {
      setPage("staff-stock");
      setBranchChooserOpen(true);
    } else {
      setPage("signed-in");
    }
    if (selectedRole === "admin" && !quickMethod && !setupOffered) {
      setSetupOffered(true);
      if (window.AppAuth && window.AppAuth.markQuickSetupOffered) window.AppAuth.markQuickSetupOffered();
      setQuickSetupOpen(true);
    }
  };

  const continueAfterAdminCode = () => {
    setRole("admin");
    if (window.AppAuth && window.AppAuth.saveRole) window.AppAuth.saveRole("admin");
    setRoleChooserOpen(false);
    setAdminCodeOpen(false);
    setNotice("");
    setPage("signed-in");
    setBranchChooserOpen(true);
  };

  const chooseBranch = (branchId) => {
    const selected = BRANCHES.find((branch) => branch.id === branchId);
    if (!selected) return;
    setActiveBranch(selected);
    setBranchChooserOpen(false);
    if (role === "staff") setPage("staff-stock");
  };

  const chooseRole = (selectedRole) => {
    setRoleChooserOpen(false);
    if (selectedRole === "admin" && quickMethod === "fingerprint") {
      setPendingRole("admin");
      setRole("admin");
      setNotice("");
      if (window.AppAuth?.useAccountPassword) window.AppAuth.useAccountPassword();
      else setNotice("Log in with your account password to continue as Admin.");
      return;
    }
    if (launchUnlockPending) {
      setPendingRole(selectedRole);
      setRole(selectedRole);
      setPage("unlock");
      setNotice("");
      return;
    }
    setPendingRole("");
    setRole(selectedRole);
    setNotice("");
    if (selectedRole === "admin") {
      setAdminCodeOpen(true);
      return;
    }
    finishRoleSelection("staff");
  };

  const chooseStartRole = (selectedRole) => {
    setNotice("");
    setRole(selectedRole);
    if (selectedRole === "staff") {
      if (!signedInUser) {
        setPendingRole("staff");
        setPage("login");
        return;
      }
      setPendingRole("staff");
      setRoleChooserOpen(true);
      return;
    }
    if (!signedInUser) {
      setPendingRole(selectedRole);
      setPage("login");
      return;
    }
    if (selectedRole === "admin" && quickMethod === "fingerprint") {
      setPendingRole("admin");
      if (window.AppAuth?.useAccountPassword) window.AppAuth.useAccountPassword();
      else setNotice("Log in with your account password to continue as Admin.");
      return;
    }
    if (quickMethod) {
      setPage("unlock");
      return;
    }
    chooseRole(selectedRole);
  };

  const withOverlays = (screen) => h(React.Fragment, null,
    screen,
    roleChooserOpen && signedInUser ? h(RoleChooser, {
      user: signedInUser,
      onChoose: chooseRole,
      onStaff: () => setWorkspaceJoinOpen(true),
      preferredRole: pendingRole,
    }) : null,
    workspaceJoinOpen && signedInUser ? h(WorkspaceJoinDialog, {
      user: signedInUser,
      onClose: () => setWorkspaceJoinOpen(false),
      onJoined: () => {
        setWorkspaceJoinOpen(false);
        setRoleChooserOpen(false);
        setPendingRole("");
        setRole("staff");
        if (window.AppAuth?.saveRole) window.AppAuth.saveRole("staff");
        setNotice("");
        if (quickMethod) {
          setLaunchUnlockPending(false);
          setPage("unlock");
        } else {
          finishRoleSelection("staff");
        }
      },
    }) : null,
    adminCodeOpen ? h(AdminCodeDialog, {
      notice,
      onSubmit: (code) => {
        setNotice("Checking admin code…");
        if (window.AppAuth && window.AppAuth.verifyAdminAccessCode) window.AppAuth.verifyAdminAccessCode(code);
      },
      onCancel: () => { setAdminCodeOpen(false); setRoleChooserOpen(true); setNotice(""); },
    }) : null,
    branchChooserOpen ? h(BranchChooser, {
      currentBranchId: activeBranch?.id || "",
      onChoose: chooseBranch,
      staffView: role === "staff",
    }) : null,
    quickSetupOpen ? h(QuickSetupDialog, {
      allowFingerprint: role === "staff",
      fingerprintAvailable,
      notice,
      onPasscode: () => { setNotice(""); setQuickSetupOpen(false); setPasscodeSetupOpen(true); },
      onFingerprint: () => {
        setNotice("Checking fingerprint…");
        if (window.AppAuth && window.AppAuth.enableFingerprint) window.AppAuth.enableFingerprint();
      },
      onSkip: () => { setQuickSetupOpen(false); setNotice(""); },
    }) : null,
    passcodeSetupOpen ? h(PasscodeSetupDialog, {
      notice,
      onSave: (passcode) => {
        setNotice("Saving passcode…");
        if (window.AppAuth && window.AppAuth.savePasscode) window.AppAuth.savePasscode(passcode);
      },
      onBack: () => { setPasscodeSetupOpen(false); setQuickSetupOpen(true); setNotice(""); },
    }) : null,
  );

  const showRoleChooser = (name, email, userId) => {
    const current = readStartupState();
    const requestedRole = pendingRole;
    setSignedInUser({ id: Number(userId || current.user_id || 0), name: name || "", email: email || "" });
    setQuickMethod(current.quick_method || "");
    setSetupOffered(Boolean(current.quick_setup_offered));
    setFingerprintAvailable(Boolean(current.fingerprint_available));
    setRole(requestedRole || "");
    setActiveBranch(null);
    setWorkspaceJoinOpen(false);
    setPage("start");
    setQuickSetupOpen(false);
    setPasscodeSetupOpen(false);
    setAdminCodeOpen(false);
    setBranchChooserOpen(false);
    setNotice("");
    setRoleChooserOpen(true);
  };

  React.useEffect(() => {
    window.onPasswordAuthResult = showRoleChooser;
    window.onPasswordAuthError = (message) => setNotice(message);
    window.onAccountCreated = (name, email, loginId) => {
      setEntry(loginId || email || name || "");
      setPage("login");
      setSignedInUser(null);
      setRole("");
      setActiveBranch(null);
      setWorkspaceJoinOpen(false);
      setNotice("Your account is ready. Log in with your password.");
    };
    window.onQuickLoginSetupResult = (method, success, message) => {
      setNotice(success ? "" : message);
      if (success) {
        setQuickMethod(method);
        setQuickSetupOpen(false);
        setPasscodeSetupOpen(false);
      }
    };
    window.onAdminCodeResult = (success, message) => {
      if (!success) { setNotice(message); return; }
      continueAfterAdminCode();
    };
    window.onQuickUnlockResult = (success, message) => {
      if (!success) { setNotice(message); return; }
      setNotice("");
      if (launchUnlockPending) {
        setLaunchUnlockPending(false);
        setPage("start");
        setRoleChooserOpen(true);
        return;
      }
      if (role) {
        if (role === "staff") {
          setActiveBranch(null);
          setPage("staff-stock");
          setBranchChooserOpen(true);
        } else {
          setPage("signed-in");
          if (role === "admin") setAdminCodeOpen(true);
        }
      } else {
        setPage("login");
        setRoleChooserOpen(true);
      }
    };
    window.onAccountPasswordRequired = (message) => {
      const requestedRole = pendingRole || role;
      if (requestedRole) setPendingRole(requestedRole);
      setLaunchUnlockPending(false);
      setPage("login");
      setSignedInUser(null);
      setRole("");
      setActiveBranch(null);
      setQuickMethod("");
      setRoleChooserOpen(false);
      setAdminCodeOpen(false);
      setBranchChooserOpen(false);
      setQuickSetupOpen(false);
      setPasscodeSetupOpen(false);
      setNotice(message || "Log in with your account password to continue.");
    };
    window.onAccountDeletionResult = (deleted, message) => {
      setAccountDeletionBusy(false);
      setAccountDeletionError(deleted ? "" : message || "Couldn't delete this account. Try again.");
      if (!deleted) return;
      window.localStorage.clear();
      window.cloudDataRevisions = {};
      window.cloudProductSnapshots = {};
      window.cloudSaveInFlight = {};
      window.currentCloudDataOwner = "";
      setSignedInUser(null);
      setEntry("");
      setRole("");
      setActiveBranch(null);
      setQuickMethod("");
      setLaunchUnlockPending(false);
      setRoleChooserOpen(false);
      setAdminCodeOpen(false);
      setBranchChooserOpen(false);
      setWorkspaceJoinOpen(false);
      setQuickSetupOpen(false);
      setPasscodeSetupOpen(false);
      setPage("start");
      setNotice("Account and saved data deleted.");
    };
    return () => {
      delete window.onPasswordAuthResult;
      delete window.onPasswordAuthError;
      delete window.onAccountCreated;
      delete window.onQuickLoginSetupResult;
      delete window.onAdminCodeResult;
      delete window.onQuickUnlockResult;
      delete window.onAccountPasswordRequired;
      delete window.onAccountDeletionResult;
    };
  }, [role, pendingRole, launchUnlockPending]);

  React.useEffect(() => {
    window.handleAppBack = () => {
      if (typeof window.handleDashboardBack === "function" && window.handleDashboardBack()) return true;
      if (page === "privacy") {
        setPage(privacyReturnPage.current);
        return true;
      }
      if (workspaceJoinOpen) {
        setWorkspaceJoinOpen(false);
        return true;
      }
      if (passcodeSetupOpen) {
        setPasscodeSetupOpen(false);
        setQuickSetupOpen(true);
        setNotice("");
        return true;
      }
      if (quickSetupOpen) {
        setQuickSetupOpen(false);
        setNotice("");
        return true;
      }
      if (branchChooserOpen) {
        if (role === "staff") return true;
        setBranchChooserOpen(false);
        setAdminCodeOpen(true);
        setNotice("");
        return true;
      }
      if (adminCodeOpen) {
        setAdminCodeOpen(false);
        setRoleChooserOpen(true);
        setNotice("");
        return true;
      }
      if (roleChooserOpen) {
        setRoleChooserOpen(false);
        setPage("start");
        return true;
      }
      if (page === "login" && pendingRole) {
        setPendingRole("");
        setRole("");
        setPage("start");
        setNotice("");
        return true;
      }
      if (page === "password" || page === "signup" || page === "forgot") {
        setPage("login");
        setNotice("");
        return true;
      }
      return false;
    };
    return () => { delete window.handleAppBack; };
  }, [page, role, pendingRole, roleChooserOpen, adminCodeOpen, branchChooserOpen, workspaceJoinOpen, quickSetupOpen, passcodeSetupOpen]);

  if (page === "privacy") {
    return h(PrivacyPolicyPage, { onBack: () => setPage(privacyReturnPage.current) });
  }

  if (page === "unlock" && signedInUser) {
    return withOverlays(h(UnlockPage, {
      user: signedInUser,
      method: quickMethod,
      notice,
      onPasscode: (passcode) => {
        setNotice("Checking passcode…");
        if (window.AppAuth && window.AppAuth.verifyPasscode) window.AppAuth.verifyPasscode(passcode);
      },
      onFingerprint: () => {
        setNotice("Checking fingerprint…");
        if (window.AppAuth && window.AppAuth.unlockFingerprint) window.AppAuth.unlockFingerprint();
      },
      onUsePassword: () => {
        if (window.AppAuth && window.AppAuth.useAccountPassword) window.AppAuth.useAccountPassword();
      },
    }));
  }

  if (page === "signed-in" && signedInUser) {
    const signedInActions = {
      onChangeRole: () => setRoleChooserOpen(true),
      onSetQuickLogin: () => { setNotice(""); setQuickSetupOpen(true); },
      onLogOut: () => {
        if (window.AppAuth && window.AppAuth.useAccountPassword) window.AppAuth.useAccountPassword();
      },
    };
    if (role === "admin") {
      return withOverlays(h(AdminDashboard, {
        user: signedInUser,
        branch: activeBranch,
        quickMethod,
        onChangeBranch: () => setBranchChooserOpen(true),
        onDeleteAccount: deleteCurrentAccount,
        accountDeletionBusy,
        accountDeletionError,
        ...signedInActions,
      }));
    }
    return withOverlays(h(SignedInPage, {
      user: signedInUser,
      role,
      quickMethod,
      ...signedInActions,
    }));
  }

  if (page === "staff-stock" && signedInUser) {
    return withOverlays(h(StaffStockPage, {
      branch: activeBranch,
      user: signedInUser,
      onChangeBranch: () => setBranchChooserOpen(true),
      onDeleteAccount: deleteCurrentAccount,
      accountDeletionBusy,
      accountDeletionError,
    }));
  }

  if (page === "start") {
    return withOverlays(h(RoleStartPage, { onChoose: chooseStartRole }));
  }

  if (page === "signup") {
    return withOverlays(h(SignupPage, {
      notice,
      onBack: () => { setPage("login"); setNotice(""); },
      onSubmit: ({ name, identifier, password }) => {
        setNotice("Creating your account…");
        if (window.AppAuth && window.AppAuth.registerPassword) window.AppAuth.registerPassword(name, identifier, password);
        else setNotice("Account creation needs to be connected to the server first.");
      },
    }));
  }
  if (page === "password") {
    return withOverlays(h(PasswordPage, {
      identifier: entry,
      notice,
      onBack: () => { setPage("login"); setNotice(""); },
      onSubmit: (identifier, password) => {
        setNotice("Logging in…");
        if (window.AppAuth && window.AppAuth.loginPassword) window.AppAuth.loginPassword(identifier, password);
        else setNotice("Password login isn't available right now.");
      },
      onForgot: () => { setPage("forgot"); setNotice(""); },
    }));
  }
  if (page === "forgot") {
    return withOverlays(h(ForgotPasswordPage, { identifier: entry, onBack: () => { setPage("login"); setNotice(""); } }));
  }
  return withOverlays(h(LoginPage, {
    entry,
    selectedRole: pendingRole,
    onBack: () => {
      setPendingRole("");
      setRole("");
      setPage("start");
      setNotice("");
    },
    setEntry: (value) => { setEntry(value); setNotice(""); },
    notice,
    onContinue: () => {
      const normalized = entry.trim();
      const validEmail = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(normalized);
      const digits = normalized.replace(/\D/g, "");
      const validPhone = /^\+?[0-9 ()-]{8,18}$/.test(normalized) && (
        digits.length === 10 ||
        (digits.length === 11 && digits.startsWith("0")) ||
        (digits.length === 12 && digits.startsWith("91")) ||
        (normalized.startsWith("+") && digits.length >= 8 && digits.length <= 15)
      );
      if (!validEmail && !validPhone) {
        setNotice("Enter a valid mobile number or email address.");
        return;
      }
      setNotice("");
      setPage("password");
    },
    onCreate: () => { setNotice(""); setPage("signup"); },
    onForgot: () => { setNotice(""); setPage("forgot"); },
  }));
}

ReactDOM.createRoot(document.getElementById("root")).render(h(App));
