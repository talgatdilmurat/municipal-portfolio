package com.municipal.workorder;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Municipal Work Order Tracking REST API
 *
 * Provides CRUD endpoints for managing municipal service requests and work orders.
 * Issue types include: potholes, streetlights, sidewalks, parks, garbage, graffiti,
 * drainage, and abandoned vehicles.
 *
 * Access H2 console at: http://localhost:8080/h2-console
 * API base URL:         http://localhost:8080/api/v1/work-orders
 */
@SpringBootApplication
public class WorkOrderApplication {

    public static void main(String[] args) {
        SpringApplication.run(WorkOrderApplication.class, args);
    }
}
