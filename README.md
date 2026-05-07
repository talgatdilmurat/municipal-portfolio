# Municipal Services Portfolio

A 4-part portfolio simulating real municipal government IT systems — the kind built and maintained by City of London, Ontario technology teams.

## Projects

| # | Project | Tech Stack | What it does |
|---|---------|-----------|--------------|
| 1 | [Work Order REST API](./project1-work-order-api) | Java, Spring Boot 3, JPA, H2/MySQL | Full CRUD API for tracking city service requests |
| 2 | [SQL Database & Reporting](./project2-sql-database) | MySQL 8, SQL | Schema design, seed data, analytics queries |
| 3 | [GIS Service Request Map](./project3-gis-dashboard) | Leaflet.js, HTML, CSV | Interactive map of London ON service requests |
| 4 | [Workflow Analysis](./project4-workflow-analysis) | BPMN, SVG, Word | Case study on municipal work order process improvement |

---

## Project 1 — Work Order REST API

Spring Boot REST API with 8 endpoints for managing municipal work orders (potholes, streetlights, graffiti, etc.).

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
# Get all open high-priority work orders
curl "http://localhost:8081/api/v1/work-orders?status=OPEN&priority=HIGH"

# Create a new work order
curl -X POST http://localhost:8081/api/v1/work-orders \
  -H "Content-Type: application/json" \
  -d '{"title":"Pothole on Main St","issueType":"POTHOLE","priority":"HIGH","address":"123 Main St","status":"OPEN"}'

# Analytics report
curl http://localhost:8081/api/v1/work-orders/reports/summary
```

---

## Project 2 — SQL Database & Reporting

MySQL schema for a full municipal service request system with realistic seed data and reporting queries.

See [project2-sql-database/README.md](./project2-sql-database/README.md)

---

## Project 3 — GIS Dashboard

Interactive Leaflet.js map showing London ON service request locations. Open `project3-gis-dashboard/index.html` in any browser — no server needed.

---

## Project 4 — Workflow Analysis

Case study analyzing the current vs. proposed municipal work order workflow, with BPMN process diagram and recommendations.

---

## Tech Stack Summary

- **Backend:** Java 17, Spring Boot 3.2, Spring Data JPA, Hibernate 6
- **Database:** H2 (dev), MySQL 8 (production config included)
- **Frontend:** Leaflet.js, HTML5, CSS3
- **Build:** Apache Maven 3.9
- **Tools:** H2 Console, Postman collection included
