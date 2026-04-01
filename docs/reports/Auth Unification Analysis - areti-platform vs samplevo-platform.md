# Auth Unification Analysis & Strategy

This document compares the authentication systems of `areti-platform` and `samplevo-platform` to define a single, high-quality standard for future development.

## 📊 Side-by-Side Comparison

| Feature | **Areti Platform** | **Samplevo Platform** |
| :--- | :--- | :--- |
| **Frontend Pattern** | **Server Actions** (`useActionState`) | **Client Fetch** (`fetch('/api/auth/...')`) |
| **API Framework** | Express (Monolith `server.ts`) | **Hono** (Modular routes) |
| **Session Type** | JWT (Access + Refresh Token) | **Opaque Session Token** (Database-backed) |
| **Session Storage** | HTTP-Only Cookie (Encoded Pair) | HTTP-Only Cookie (Single ID) |
| **Database** | SQLite (Drizzle) | **PostgreSQL** (Drizzle) |
| **Auth Features** | Passkeys, MFA, Full Onboarding | RBAC, Organizations, Portal Access |
| **UI Components** | **Modular** (AuthField, AuthCard, etc.) | Monolithic screen components |

---

## 💎 What's "Better" in Each?

### Areti Platform Highlights (The UX Winner)
*   **Modular UI**: The components in Areti (`AuthField`, `PasswordField`, `AuthHeroPanel`) are highly reusable and allow for rapid creation of new auth flows.
*   **Modern Auth**: Native support for **Passkeys** (WebAuthn) and MFA makes it feel premium.
*   **Onboarding Flow**: A sophisticated step-by-step onboarding system integrated into the auth lifecycle.
*   **Server Actions**: Using Next.js Server Actions simplifies form handling and reduces client-side JS.

### Samplevo Platform Highlights (The Architecture Winner)
*   **API Design**: Using **Hono** is significantly faster, more type-safe (Zod integration), and more maintainable than a single large Express `server.ts`.
*   **Session Security**: Opaque tokens stored in the DB allow for **instant revocation** and better IP/Device tracking. JWTs in Areti are stateless (until refresh), making them harder to "kill" instantly.
*   **RBAC & Organizations**: Much more mature Permission/Role system suitable for B2B/Enterprise work.

---

## 🚀 The "One True Way" (Proposed Standard)

To unify these, I recommend moving both towards this hybrid model:

### 1. Backend: The Hono Standard
*   **Framework**: Use Hono for all API routes (like Samplevo).
*   **Sessions**: Keep the opaque token (Samplevo style). It's safer.
*   **Features**: Port Areti's `passkey` and `mfa` logic into Hono modules.

### 2. Frontend: The Server Action Pattern
*   **Pattern**: Use Next.js Server Actions to handle form submissions (like Areti). This keeps the code clean and works even with JS disabled.
*   **Library**: Standardize on Areti's `src/components/auth` component library.
*   **Validation**: Use a shared `validation.ts` file with Zod schemas for every app.

### 3. Database: Unify Schema names
*   Standardize to `users`, `sessions`, `passkeys`, and `password_reset_tokens` as the canonical table names.
*   Use `uuid` for all IDs (Samplevo style) rather than random strings (Areti style).

---

## 🛠️ Action Plan for Each

### For Areti Platform:
*   **[MODIFY]** Migrate the Express backend to Hono for better performance and modularity.
*   **[MODIFY]** Move from JWTs to Database-backed sessions for better security control.

### For Samplevo Platform:
*   **[NEW]** Refactor the login form into Areti-style modular components.
*   **[NEW]** Implement WebAuthn (Passkeys) using the logic from Areti.
*   **[MODIFY]** Switch from `fetch` to Server Actions for form submissions to improve speed and DX.

---

> [!TIP]
> **Priority #1**: Copy the `Passkeys` and `MFA` logic into a shared package or a Hono-compatible module as it's the biggest feature gap in Samplevo.
