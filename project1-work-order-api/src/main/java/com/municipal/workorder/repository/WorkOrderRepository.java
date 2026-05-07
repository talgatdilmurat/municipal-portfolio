package com.municipal.workorder.repository;

import com.municipal.workorder.model.WorkOrder;
import com.municipal.workorder.model.WorkOrder.IssueType;
import com.municipal.workorder.model.WorkOrder.Priority;
import com.municipal.workorder.model.WorkOrder.Status;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository for WorkOrder entities.
 * Extends JpaRepository for standard CRUD operations.
 * Adds custom query methods for filtering and reporting.
 */
@Repository
public interface WorkOrderRepository extends JpaRepository<WorkOrder, Long> {

    // --- Filter by single field ---

    List<WorkOrder> findByStatus(Status status);

    List<WorkOrder> findByPriority(Priority priority);

    List<WorkOrder> findByIssueType(IssueType issueType);

    List<WorkOrder> findByAssignedDepartment(String department);

    List<WorkOrder> findByWard(String ward);

    // --- Multi-field filters ---

    List<WorkOrder> findByStatusAndPriority(Status status, Priority priority);

    List<WorkOrder> findByStatusAndIssueType(Status status, IssueType issueType);

    // --- Search ---

    @Query("SELECT w FROM WorkOrder w WHERE " +
           "LOWER(w.title) LIKE LOWER(CONCAT('%', :keyword, '%')) OR " +
           "LOWER(w.description) LIKE LOWER(CONCAT('%', :keyword, '%')) OR " +
           "LOWER(w.address) LIKE LOWER(CONCAT('%', :keyword, '%'))")
    List<WorkOrder> searchByKeyword(@Param("keyword") String keyword);

    // --- Reporting / Analytics ---

    @Query("SELECT w.status, COUNT(w) FROM WorkOrder w GROUP BY w.status")
    List<Object[]> countByStatus();

    @Query("SELECT w.issueType, COUNT(w) FROM WorkOrder w GROUP BY w.issueType ORDER BY COUNT(w) DESC")
    List<Object[]> countByIssueType();

    @Query("SELECT w.assignedDepartment, COUNT(w) FROM WorkOrder w WHERE w.status != 'RESOLVED' AND w.status != 'CLOSED' GROUP BY w.assignedDepartment")
    List<Object[]> openRequestsByDepartment();

    @Query(value = "SELECT AVG(DATEDIFF(DAY, created_at, resolved_at)) FROM work_orders WHERE resolved_at IS NOT NULL", nativeQuery = true)
    Double averageResolutionDays();
}
