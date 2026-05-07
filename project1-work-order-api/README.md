# Project 1 — Municipal Work Order Tracking REST API

**Stack:** Java 17 · Spring Boot 3.2 · Spring Data JPA · H2 (dev) / MySQL (prod) · Postman

A fully functional REST API for managing municipal service requests and work orders. Staff can create, view, update, delete, and filter requests by type, priority, status, ward, and department.

---

## Quick Start

```bash
# Clone and run
mvn spring-boot:run

# API is live at:
http://localhost:8080/api/v1/work-orders

# H2 database console:
http://localhost:8080/h2-console
# JDBC URL: jdbc:h2:mem:workorderdb  |  User: sa  |  Password: (blank)
```

---

## Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/v1/work-orders` | List all work orders (supports filters) |
| GET | `/api/v1/work-orders/{id}` | Get single work order by ID |
| POST | `/api/v1/work-orders` | Create new work order |
| PUT | `/api/v1/work-orders/{id}` | Full update |
| PATCH | `/api/v1/work-orders/{id}/status` | Update status only |
| DELETE | `/api/v1/work-orders/{id}` | Delete work order |
| GET | `/api/v1/work-orders/search?q=keyword` | Keyword search |
| GET | `/api/v1/work-orders/reports/summary` | Analytics summary |

## Query Filters

```
GET /api/v1/work-orders?status=OPEN
GET /api/v1/work-orders?priority=HIGH
GET /api/v1/work-orders?issueType=POTHOLE
GET /api/v1/work-orders?status=OPEN&priority=HIGH
GET /api/v1/work-orders?department=Transportation%20%26%20Roads
GET /api/v1/work-orders?ward=Ward%2012
```

## Issue Types
`POTHOLE` · `STREETLIGHT` · `SIDEWALK` · `PARKS_MAINTENANCE` · `GARBAGE` · `GRAFFITI` · `DRAINAGE` · `ABANDONED_VEHICLE` · `NOISE_COMPLAINT` · `OTHER`

## Priority Levels
`LOW` · `MEDIUM` · `HIGH` · `CRITICAL`

## Status Values
`OPEN` · `IN_PROGRESS` · `ON_HOLD` · `RESOLVED` · `CLOSED` · `CANCELLED`

---

## Sample Request Body (POST / PUT)

```json
{
  "title": "Pothole on Adelaide St N",
  "description": "Large pothole near bus stop, ~30cm wide.",
  "issueType": "POTHOLE",
  "priority": "HIGH",
  "address": "875 Adelaide St N, London, ON",
  "ward": "Ward 6",
  "requesterName": "Ahmed Hassan",
  "requesterEmail": "ahassan@email.com",
  "requesterPhone": "519-555-0201",
  "assignedDepartment": "Transportation & Roads",
  "estimatedResolutionDays": 5
}
```

## PATCH Status

```json
PATCH /api/v1/work-orders/1/status
{ "status": "IN_PROGRESS" }
```

---

## Production MySQL Setup

1. Create database: `CREATE DATABASE municipal_workorders;`
2. Comment out H2 config in `application.properties`
3. Uncomment MySQL config block and set your credentials
4. Run: `mvn spring-boot:run`

---

## Testing with Postman

Import `Municipal_WorkOrder_API.postman_collection.json` into Postman. All 15 requests are pre-configured.

Run tests: `mvn test`

---

## Project Structure

```
src/main/java/com/municipal/workorder/
├── WorkOrderApplication.java       # Entry point
├── controller/
│   └── WorkOrderController.java    # REST endpoints
├── service/
│   └── WorkOrderService.java       # Business logic
├── repository/
│   └── WorkOrderRepository.java    # JPA data access
├── model/
│   └── WorkOrder.java              # Entity + enums
├── dto/
│   └── WorkOrderRequestDTO.java    # Request payload
└── exception/
    ├── WorkOrderNotFoundException.java
    └── GlobalExceptionHandler.java
```
