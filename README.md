# SoftDev

A repository for storage of requirements for partial fulfilment of Software Design Course (CPE 304/304L). At the moment, this houses the submission for various activities in markdown form.

## Repository Contents
- **[docs/01-system-architecture/](docs/01-system-architecture)**: Contains system architecture and UML specifications ([01SystemArchitecture.md](docs/01-system-architecture/01SystemArchitecture.md) & [01SystemArchitectureUML.md](docs/01-system-architecture/01SystemArchitectureUML.md)).
  - **[system_architecture_deck.md](docs/01-system-architecture/system_architecture_deck.md)**: A Marp-based presentation summarizing the system design and UML components.
  - **[source/](docs/01-system-architecture/source)**: Archived submission artifacts for Lab Activity No. 1 (System Architecture Blueprinting) — the graded PDF and its Visual Paradigm `.vpp` project file (`Group2-1_CourierSystem`).
- **[docs/02-requirements-workshop/](docs/02-requirements-workshop)**: Contains the Requirements Engineering Workshop activity details ([requirements_engineering_workshop.md](docs/02-requirements-workshop/requirements_engineering_workshop.md)).
  - **[requirements_engineering_workshop_deck.md](docs/02-requirements-workshop/requirements_engineering_workshop_deck.md)**: A Marp-based presentation summarizing the requirements workshop.
  - **[source/](docs/02-requirements-workshop/source)**: Archived submission PDFs for Lecture Activity No. 1 and Quiz No. 1 (Problem Discovery & Requirement Definition).
- **[docs/03-srs/](docs/03-srs/)**: Software Requirements Specifications for all three systems, one file per system:
  - **[srs-client-stella-catering.md](docs/03-srs/srs-client-stella-catering.md)**: Stella's Event Management Services Website (client system) — converted from the client's PDF requirements and reformatted to the CPE 304/304L SRS template.
  - **[srs-study-pod.md](docs/03-srs/srs-study-pod.md)**: Study Pod Reservation System.
  - **[srs-campus-logistics.md](docs/03-srs/srs-campus-logistics.md)**: Smart Campus Logistics System (document custody & approval tracker) — formalizes the Requirements Engineering Workshop problem statement.
  - **[source/](docs/03-srs/source)**: Archived submission PDFs for Lecture Activity No. 2 (Mini-SRS Design) and Lab Activity No. 2 (Data Modeling), plus the formal Study Pod SRS document.
- **[docs/04-system-engineering-blueprint/](docs/04-system-engineering-blueprint)**: Midterm System Engineering Blueprint, including the client counterpart specification for Casa de Stella Catering Services.
- **[docs/05-tech-stack-and-deployment/](docs/05-tech-stack-and-deployment)**: Architecture/scaffolding notes, backend constraints and OpenAPI plan, and deployment pitfalls/mitigations for the implemented system.
- **[docs/06-ui-ux-wireframing/](docs/06-ui-ux-wireframing)**: Archived submissions for Lab Activity No. 3 (Low-Fidelity Wireframing in Figma) and Lecture Activity No. 3 (Implementation Architecture & UI/UX Synthesis, Study Pod).
- **[docs/07-ux-evaluation/](docs/07-ux-evaluation)**: Our Activity No. 5 usability evaluation of a peer group's client system. (The reciprocal peer evaluation of our Study Pod prototype, received from another group, is kept out of this public repo for their privacy — see local notes if you need the bug it surfaced.)
- **[docs/08-final-deliverables/](docs/08-final-deliverables)**: The Course Final Project brief (client system: Casa de Stella Catering) and Final Examination brief (Study Pod Reservation System).
- **[lib/](lib)**: Central Marp compilation backend containing symlinks to the presentation decks in `lib/src/`.
