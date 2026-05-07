package com.municipal.workorder.controller;

import com.municipal.workorder.dto.WorkOrderRequestDTO;
import com.municipal.workorder.model.WorkOrder;
import com.municipal.workorder.model.WorkOrder.IssueType;
import com.municipal.workorder.model.WorkOrder.Priority;
import com.municipal.workorder.model.WorkOrder.Status;
import com.municipal.workorder.service.WorkOrderService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * REST Controller — Municipal Work Order API
 *
 * Base URL: /api/v1/work-orders
 *
 * Endpoints:
 *   GET    /api/v1/work-orders                      - List all (optional filters via query params)
 *   GET    /api/v1/work-orders/{id}                 - Get by ID
 *   POST   /api/v1/work-orders                      - Create new work order
 *   PUT    /api/v1/work-orders/{id}                 - Full update
 *   PATCH  /api/v1/work-orders/{id}/status          - Update status only
 *   DELETE /api/v1/work-orders/{id}                 - Delete
 *   GET    /api/v1/work-orders/search?q=keyword     - Keyword search
 *   GET    /api/v1/work-orders/reports/summary      - Status/type summary
 */
@RestController
@RequestMapping("/api/v1/work-orders")
@CrossOrigin(origins = "*")
public class WorkOrderController {

    private final WorkOrderService service;

    public WorkOrderController(WorkOrderService service) {
        this.service = service;
    }

    // ----------------------------------------------------------------
    // GET all — supports optional query param filters
    // Examples:
    //   GET /api/v1/work-orders
    //   GET /api/v1/work-orders?status=OPEN
    //   GET /api/v1/work-orders?priority=HIGH
    //   GET /api/v1/work-orders?issueType=POTHOLE
    //   GET /api/v1/work-orders?department=Transportation+%26+Roads
    //   GET /api/v1/work-orders?ward=Ward+12
    //   GET /api/v1/work-orders?status=OPEN&priority=HIGH
    // ----------------------------------------------------------------
    @GetMapping
    public ResponseEntity<List<WorkOrder>> getAll(
            @RequestParam(required = false) Status status,
            @RequestParam(required = false) Priority priority,
            @RequestParam(required = false) IssueType issueType,
            @RequestParam(required = false) String department,
            @RequestParam(required = false) String ward) {

        List<WorkOrder> results;

        if (status != null && priority != null) {
            results = service.filterByStatusAndPriority(status, priority);
        } else if (status != null) {
            results = service.filterByStatus(status);
        } else if (priority != null) {
            results = service.filterByPriority(priority);
        } else if (issueType != null) {
            results = service.filterByIssueType(issueType);
        } else if (department != null) {
            results = service.filterByDepartment(department);
        } else if (ward != null) {
            results = service.filterByWard(ward);
        } else {
            results = service.getAllWorkOrders();
        }

        return ResponseEntity.ok(results);
    }

    // ----------------------------------------------------------------
    // GET by ID
    // ----------------------------------------------------------------
    @GetMapping("/{id}")
    public ResponseEntity<WorkOrder> getById(@PathVariable Long id) {
        return ResponseEntity.ok(service.getWorkOrderById(id));
    }

    // ----------------------------------------------------------------
    // POST — Create new work order
    // ----------------------------------------------------------------
    @PostMapping
    public ResponseEntity<WorkOrder> create(@Valid @RequestBody WorkOrderRequestDTO dto) {
        WorkOrder created = service.createWorkOrder(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }

    // ----------------------------------------------------------------
    // PUT — Full update
    // ----------------------------------------------------------------
    @PutMapping("/{id}")
    public ResponseEntity<WorkOrder> update(
            @PathVariable Long id,
            @Valid @RequestBody WorkOrderRequestDTO dto) {
        return ResponseEntity.ok(service.updateWorkOrder(id, dto));
    }

    // ----------------------------------------------------------------
    // PATCH — Update status only
    // Body: { "status": "IN_PROGRESS" }
    // ----------------------------------------------------------------
    @PatchMapping("/{id}/status")
    public ResponseEntity<WorkOrder> patchStatus(
            @PathVariable Long id,
            @RequestBody Map<String, String> body) {
        Status newStatus = Status.valueOf(body.get("status").toUpperCase());
        return ResponseEntity.ok(service.patchStatus(id, newStatus));
    }

    // ----------------------------------------------------------------
    // DELETE
    // ----------------------------------------------------------------
    @DeleteMapping("/{id}")
    public ResponseEntity<Map<String, String>> delete(@PathVariable Long id) {
        service.deleteWorkOrder(id);
        Map<String, String> response = new HashMap<>();
        response.put("message", "Work order " + id + " deleted successfully");
        return ResponseEntity.ok(response);
    }

    // ----------------------------------------------------------------
    // SEARCH — keyword search across title, description, address
    // GET /api/v1/work-orders/search?q=pothole
    // ----------------------------------------------------------------
    @GetMapping("/search")
    public ResponseEntity<List<WorkOrder>> search(@RequestParam("q") String keyword) {
        return ResponseEntity.ok(service.search(keyword));
    }

    // ----------------------------------------------------------------
    // REPORTS
    // GET /api/v1/work-orders/reports/summary
    // ----------------------------------------------------------------
    @GetMapping("/reports/summary")
    public ResponseEntity<Map<String, Object>> getSummary() {
        Map<String, Object> summary = new HashMap<>();

        // Status counts
        Map<String, Long> statusCounts = new HashMap<>();
        for (Object[] row : service.getStatusSummary()) {
            statusCounts.put(row[0].toString(), (Long) row[1]);
        }
        summary.put("byStatus", statusCounts);

        // Issue type counts
        Map<String, Long> typeCounts = new HashMap<>();
        for (Object[] row : service.getIssueTypeSummary()) {
            typeCounts.put(row[0].toString(), (Long) row[1]);
        }
        summary.put("byIssueType", typeCounts);

        // Open by department
        Map<String, Long> deptCounts = new HashMap<>();
        for (Object[] row : service.getOpenByDepartment()) {
            if (row[0] != null) {
                deptCounts.put(row[0].toString(), (Long) row[1]);
            }
        }
        summary.put("openByDepartment", deptCounts);

        // Average resolution time
        summary.put("averageResolutionDays", service.getAverageResolutionDays());

        return ResponseEntity.ok(summary);
    }
}
