# Municipal Services Portfolio — City of London, ON

> A cohesive 4-project portfolio simulating real municipal IT systems — the kind built and maintained by GIS analysts and business systems teams at the City of London, Ontario.

Built by **Talgat Dilmurat** · [talgat.ca](https://talgat.ca) · [Live GIS Map](https://talgat.maps.arcgis.com/apps/mapviewer/index.html?webmap=f8924e3a2b9140aeb9e65f0b9888b2aa) · [Live Dashboard](https://talgat.maps.arcgis.com/apps/dashboards/152147e339b24fb2ae2f9cb491468849)

---

## What This Demonstrates

| Skill Area | Evidence |
|---|---|
| GIS & Spatial Data | ArcGIS Online hosted feature layer, live map, operational dashboard |
| Backend Development | 8-endpoint REST API in Java / Spring Boot |
| Database Design | Normalized MySQL schema with audit trail and analytics queries |
| Business Analysis | Workflow case study, BPMN process diagram, SLA framework |
| Systems Thinking | All 4 projects connect — API → DB → GIS → Analysis |

---

## Projects

| # | Project | Tech Stack | Outcome |
|---|---------|-----------|---------|
| 1 | [Work Order REST API](./project1-work-order-api) | Java 17, Spring Boot 3, JPA, MySQL | Production-ready backend, 8 endpoints, plugs into any GIS frontend |
| 2 | [SQL Database & Reporting](./project2-sql-database) | MySQL 8, SQL | 12 analytical queries — resolution time, SLA compliance, ward-level volume |
| 3 | [GIS Service Request Map](./project3-gis-dashboard) | ArcGIS Online, Leaflet.js, CSV | Live publicly accessible spatial layer + operational dashboard |
| 4 | [Workflow Analysis](./project4-workflow-analysis) | BPMN, SVG, Business Analysis | Redesigned workflow cuts triage time from 2 days to under 4 hours |

---

## How the Projects Connect

```
CSV Data
  └─► ArcGIS Online Hosted Feature Layer  ──► Live Map + Dashboard (Project 3)
  └─► MySQL Database (Project 2)
        └─► REST API on top (Project 1)
              └─► Workflow Analysis documenting it all (Project 4)
```

All four pieces reflect a single system — the same 50 service requests appear across every project.

---

## Project 1 — Work Order REST API

Spring Boot REST API with 8 endpoints for managing municipal work orders.

**Outcome:** Production-ready backend designed to plug directly into a GIS frontend or CRM system.

### Run it
```bash
cd project1-work-order-api
mvn spring-boot:run
# API available at http://localhost:8081
```

### Endpoints
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/v1/work-orders` | List all (supports `?status=`, `?priority=`, `?issueType=` filters) |
| GET | `/api/v1/work-orders/{id}` | Get by ID |
| POST | `/api/v1/work-orders` | Create new work order |
| PUT | `/api/v1/work-orders/{id}` | Full update |
| PATCH | `/api/v1/work-orders/{id}/status` | Update status only |
| DELETE | `/api/v1/work-orders/{id}` | Delete |
| GET | `/api/v1/work-orders/search?q=` | Keyword search |
| GET | `/api/v1/work-orders/reports/summary` | Analytics summary |

### Quick test
```bash
curl "http://localhost:8081/api/v1/work-orders?status=OPEN&priority=HIGH"

curl -X POST http://localhost:8081/api/v1/work-orders \
  -H "Content-Type: application/json" \
  -d '{"title":"Pothole on Main St","issueType":"POTHOLE","priority":"HIGH","address":"123 Main St","status":"OPEN"}'

curl http://localhost:8081/api/v1/work-orders/reports/summary
```

---

## Project 2 — SQL Database & Reporting

**Outcome:** Analytical queries surface average resolution time, SLA breach rates, and ward-level volume — the kind of reporting a GIS analyst hands to a manager.

See [project2-sql-database/README.md](./project2-sql-database/README.md)

---

## Project 3 — GIS Service Request Map & Dashboard

**Outcome:** Raw CSV turned into a live, publicly accessible spatial layer — viewable by anyone with a browser, no desktop GIS required.

**Live links:**
- 🗺 [ArcGIS Map Viewer](https://talgat.maps.arcgis.com/apps/mapviewer/index.html?webmap=f8924e3a2b9140aeb9e65f0b9888b2aa)
- 📊 [ArcGIS Operations Dashboard](https://talgat.maps.arcgis.com/apps/dashboards/152147e339b24fb2ae2f9cb491468849)

Open `project3-gis-dashboard/index.html` in any browser for the Leaflet.js version — no server needed.

---

## Project 4 — Workflow Analysis

**Outcome:** The proposed redesign cuts estimated triage time from 2 days to under 4 hours.

Full business analysis case study. Open `process_diagram.svg` in a browser to view the swimlane diagram. The Word document contains the complete 7-section analysis.

---

## Tech Stack Summary

- **Backend:** Java 17, Spring Boot 3.2, Spring Data JPA, Hibernate 6
- **Database:** H2 (dev), MySQL 8 (production config included)
- **GIS:** ArcGIS Online, Hosted Feature Layer, ArcGIS Dashboards
- **Frontend:** Leaflet.js, HTML5, CSS3
- **Analysis:** BPMN, SVG, Business Systems Analysis
- **Build:** Apache Maven 3.9
