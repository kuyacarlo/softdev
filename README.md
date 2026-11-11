# SoftDev

Coursework repository for **CPE 304/304L — Software Design**, Group 2-1 (BSCpE 3C), Bulacan State University. Instructor: Engr. William C. Dionisio.

**Group members:** Roque, Francis Benedict S.; Lopez, Cyrus Angelo S.; Santos, John Carlo (Leader); Santos, Mark Kean G.

The repo holds two things: the graded activity documentation for all three assigned mini-systems (`docs/`), and a working monorepo implementation of the Course Final Project system (`backend/`, `frontend/`, `packages/`).

## System status

| System | Role | Docs | Code |
| --- | --- | --- | --- |
| **Casa de Stella Catering Services** | Course Final Project (client system) | [SRS](docs/03-srs/srs-client-stella-catering.md) | Implemented — Hono/D1 backend + Astro frontend, see below |
| **Study Pod Reservation System** | Final Examination system | [SRS](docs/03-srs/srs-study-pod.md) | Docs + Figma prototype only — backend/frontend not yet built |
| **Smart Campus Logistics System** | Requirements Engineering Workshop system | [SRS](docs/03-srs/srs-campus-logistics.md) | Documentation only (not a build target) |

## Running the implemented system (Stella Catering)

This is a pnpm workspace monorepo targeting the Cloudflare edge stack (Astro Pages + Hono Workers + D1 + Drizzle), with a shared `@stella/schema` package as the single source of truth for validation and types between frontend and backend.

```bash
pnpm install

# Apply D1 migrations (schema + seeded catalog) to your local database
pnpm --filter "./backend" db:migrate:local

# Run backend (Hono/Workers, wrangler dev) and frontend (Astro) together
pnpm dev

# Or individually
pnpm dev:backend
pnpm dev:frontend
```

Backend tests: `pnpm --filter "./backend" test`. See [docs/05-tech-stack-and-deployment/](docs/05-tech-stack-and-deployment) for the architecture, coding-standard guardrails, and known edge-runtime pitfalls.

## Repository Contents

- **[docs/01-system-architecture/](docs/01-system-architecture)**: System architecture and UML specifications ([01SystemArchitecture.md](docs/01-system-architecture/01SystemArchitecture.md) & [01SystemArchitectureUML.md](docs/01-system-architecture/01SystemArchitectureUML.md)).
  - **[system_architecture_deck.md](docs/01-system-architecture/system_architecture_deck.md)**: A Marp-based presentation summarizing the system design and UML components.
  - **[source/](docs/01-system-architecture/source)**: Archived submission artifacts for Lab Activity No. 1 (System Architecture Blueprinting) — the graded PDF and its Visual Paradigm `.vpp` project file (`Group2-1_CourierSystem`).
- **[docs/02-requirements-workshop/](docs/02-requirements-workshop)**: The Requirements Engineering Workshop activity ([requirements_engineering_workshop.md](docs/02-requirements-workshop/requirements_engineering_workshop.md)) that produced the Smart Campus Logistics System problem statement.
  - **[requirements_engineering_workshop_deck.md](docs/02-requirements-workshop/requirements_engineering_workshop_deck.md)**: A Marp-based presentation summarizing the requirements workshop.
  - **[source/](docs/02-requirements-workshop/source)**: Archived submission PDFs for Lecture Activity No. 1 and Quiz No. 1 (Problem Discovery & Requirement Definition).
- **[docs/03-srs/](docs/03-srs/)**: Software Requirements Specifications for all three systems, one file per system:
  - **[srs-client-stella-catering.md](docs/03-srs/srs-client-stella-catering.md)**: Stella's Event Management Services Website (client system) — kept in sync with the implemented backend schema (see its Revision History).
  - **[srs-study-pod.md](docs/03-srs/srs-study-pod.md)**: Study Pod Reservation System.
  - **[srs-campus-logistics.md](docs/03-srs/srs-campus-logistics.md)**: Smart Campus Logistics System (document custody & approval tracker) — formalizes the Requirements Engineering Workshop problem statement.
  - **[source/](docs/03-srs/source)**: Archived submission PDFs for Lecture Activity No. 2 (Mini-SRS Design) and Lab Activity No. 2 (Data Modeling), plus the formal Study Pod SRS document.
- **[docs/04-system-engineering-blueprint/](docs/04-system-engineering-blueprint)**: Midterm System Engineering Blueprint exam — a point-in-time historical record (not updated to track later implementation changes), including the client counterpart specification for Casa de Stella Catering Services.
- **[docs/05-tech-stack-and-deployment/](docs/05-tech-stack-and-deployment)**: Architecture/scaffolding notes, backend constraints and OpenAPI plan, and deployment pitfalls/mitigations for the implemented system — living documents, kept current with the code.
- **[docs/06-ui-ux-wireframing/](docs/06-ui-ux-wireframing)**: Archived submissions for Lab Activity No. 3 (Low-Fidelity Wireframing in Figma) and Lecture Activity No. 3 (Implementation Architecture & UI/UX Synthesis, Study Pod).
- **[docs/07-ux-evaluation/](docs/07-ux-evaluation)**: Our Activity No. 5 usability evaluation of a peer group's client system. (The reciprocal peer evaluation of our Study Pod prototype, received from another group, is kept out of this public repo for their privacy — the one real finding it surfaced, a broken admin-dashboard nav, is noted in git history for when the Study Pod prototype gets built.)
- **[docs/08-final-deliverables/](docs/08-final-deliverables)**: The Course Final Project brief (client system: Casa de Stella Catering) and Final Examination brief (Study Pod Reservation System) — the grading rubrics this repo is built against.
- **[lib/](lib)**: Central Marp compilation backend containing symlinks to the presentation decks in `lib/src/`.

## Implementation (Stella Catering)

- **`backend/`** — Hono + Cloudflare Workers, Drizzle ORM over D1, JWT admin auth, OpenAPI/Scalar docs.
- **`frontend/`** — Astro + Tailwind, public catalog/booking wizard, self-service tracking, staff admin portal.
- **`packages/schema/`** — `@stella/schema`: shared Zod schemas, inferred types, and domain constants consumed by both.
