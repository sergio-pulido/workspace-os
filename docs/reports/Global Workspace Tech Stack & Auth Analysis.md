# Workspace Technology & Auth Analysis

This report provides a bird's-eye view of all products in the `nekotori/dev` workspace, analyzing the technological evolution and current fragmentation.

## 📊 Workspace Matrix

| Product | Frontend Stack | Backend Stack | Database | Auth Pattern |
| :--- | :--- | :--- | :--- | :--- |
| **Areti Platform** | **Next.js 15** | Server Actions | **SQLite** (Drizzle) | JWT Cookies + Passkeys |
| **Samplevo Platform** | **Next.js 15** | **Hono** | **Postgres** (Drizzle) | Opaque Sessions (DB) |
| **Alodai** | Next.js | **NestJS** | Postgres (Drizzle) | Passport JWT |
| **Jesiland** | React (Vite) | Express | **MongoDB** (Mongoose) | JWT (Standard) |
| **Mubland** | Next.js 15.5 / Vite | Express | **MongoDB** (Mongoose) | JWT (Standard) |
| **AliasAwake** | Turbo/Next.js | Turbo/Next.js | SQL-based | Shared Auth Package |
| **Thormint** | Next.js 15 | - | - | Minimal / Setup phase |

---

## 🔍 Key Findings

### 1. The "Auth Gap"
There is a clear divide between the **Legacy Stack** (Express/JWT/MongoDB) and the **Strategic Stack** (Next.js/Drizzle/SQL).
*   **Legacy**: Jesiland and Mubland use standard JWTs stored in memory or localStorage. This is prone to XSS and harder to revoke.
*   **Strategic**: Samplevo and Areti have moved to HTTP-Only cookies. Samplevo is the most secure with server-side session revocation.

### 2. Database Transition
You are successfully migrating from **MongoDB** to **Drizzle + SQL**. 
*   **Postgres** is used for heavier apps (Samplevo, Alodai).
*   **SQLite** is used for lighter or simpler deployments (Areti).
*   **Recommendation**: Standardize on Postgres for all production platforms to leverage Drizzle's power across the board.

### 3. API Paradigms
*   **Express**: Used in legacy apps (Jesiland, Mubland). Very manual, often leads to large monolithic files.
*   **NestJS**: Used in Alodai. Very structured, but perhaps too heavy for small/medium tools.
*   **Hono**: Used in Samplevo. **The Winner.** It's ultra-fast, has built-in Zod validation, and excellent type-safety.

---

## 🎯 Proposed Unified Stack (The "Nekotori Standard")

To maximize your autonomy and speed as a solo founder, I recommend this canonical stack for ALL new projects:

| Layer | Technology | Why? |
| :--- | :--- | :--- |
| **Frontend** | **Next.js 15 (App Router)** | Best SEO, SSR performance, and Server Actions. |
| **Backend API** | **Hono** | Modular, fast, and type-safe with `@hono/zod-validator`. |
| **Logic** | **Server Actions** | For simple POSTs/Forms to reduce API boilerplate. |
| **Database** | **PostgreSQL (Drizzle)** | Industry standard, robust relations, great migrations. |
| **Authentication**| **Opaque sessions in DB** + **Passkeys** | Highest security (Samplevo) + Best UX (Areti). |
| **Styling** | **Tailwind CSS** | Consistency across all projects. |

---

## 🚧 Immediate Roadmap
1.  **Migrate Jesiland/Mubland** away from MongoDB to Postgres+Drizzle to align with the rest of the workspace.
2.  **Port Areti's Passkey module** into a shared library that can be plugged into Hono (Samplevo style).
3.  **Sanitize Mubland-Web-UI** (the newest Next.js 15.5 app) by implementing the "Nekotori Standard" auth early.

> [!NOTE]
> This workspace is in a healthy transition state. The move towards Hono and Drizzle is a massive step up in maintainability.
