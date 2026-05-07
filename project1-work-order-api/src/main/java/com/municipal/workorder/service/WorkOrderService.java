package com.municipal.workorder.service;

import com.municipal.workorder.dto.WorkOrderRequestDTO;
import com.municipal.workorder.exception.WorkOrderNotFoundException;
import com.municipal.workorder.model.WorkOrder;
import com.municipal.workorder.model.WorkOrder.IssueType;
import com.municipal.workorder.model.WorkOrder.Priority;
import com.municipal.workorder.model.WorkOrder.Status;
import com.municipal.workorder.repository.WorkOrderRepository;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * Service layer — business logic for work order operations.
 */
@Service
public class WorkOrderService {

    private final WorkOrderRepository repository;

    public WorkOrderService(WorkOrderRepository repository) {
        this.repository = repository;
    }

    // --- CRUD ---

    public List<WorkOrder> getAllWorkOrders() {
        return repository.findAll();
    }

    public WorkOrder getWorkOrderById(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new WorkOrderNotFoundException(id));
    }

    public WorkOrder createWorkOrder(WorkOrderRequestDTO dto) {
        WorkOrder wo = mapDtoToEntity(dto, new WorkOrder());
        if (wo.getStatus() == null) {
            wo.setStatus(Status.OPEN);
        }
        return repository.save(wo);
    }

    public WorkOrder updateWorkOrder(Long id, WorkOrderRequestDTO dto) {
        WorkOrder existing = getWorkOrderById(id);
        mapDtoToEntity(dto, existing);
        return repository.save(existing);
    }

    public WorkOrder patchStatus(Long id, Status newStatus) {
        WorkOrder wo = getWorkOrderById(id);
        wo.setStatus(newStatus);
        return repository.save(wo);
    }

    public void deleteWorkOrder(Long id) {
        if (!repository.existsById(id)) {
            throw new WorkOrderNotFoundException(id);
        }
        repository.deleteById(id);
    }

    // --- Filter ---

    public List<WorkOrder> filterByStatus(Status status) {
        return repository.findByStatus(status);
    }

    public List<WorkOrder> filterByPriority(Priority priority) {
        return repository.findByPriority(priority);
    }

    public List<WorkOrder> filterByIssueType(IssueType issueType) {
        return repository.findByIssueType(issueType);
    }

    public List<WorkOrder> filterByDepartment(String department) {
        return repository.findByAssignedDepartment(department);
    }

    public List<WorkOrder> filterByWard(String ward) {
        return repository.findByWard(ward);
    }

    public List<WorkOrder> filterByStatusAndPriority(Status status, Priority priority) {
        return repository.findByStatusAndPriority(status, priority);
    }

    public List<WorkOrder> search(String keyword) {
        return repository.searchByKeyword(keyword);
    }

    // --- Reporting ---

    public List<Object[]> getStatusSummary() {
        return repository.countByStatus();
    }

    public List<Object[]> getIssueTypeSummary() {
        return repository.countByIssueType();
    }

    public List<Object[]> getOpenByDepartment() {
        return repository.openRequestsByDepartment();
    }

    public Double getAverageResolutionDays() {
        return repository.averageResolutionDays();
    }

    // --- Mapper ---

    private WorkOrder mapDtoToEntity(WorkOrderRequestDTO dto, WorkOrder wo) {
        wo.setTitle(dto.getTitle());
        wo.setDescription(dto.getDescription());
        wo.setIssueType(dto.getIssueType());
        wo.setPriority(dto.getPriority());
        if (dto.getStatus() != null) wo.setStatus(dto.getStatus());
        wo.setAddress(dto.getAddress());
        wo.setWard(dto.getWard());
        wo.setRequesterName(dto.getRequesterName());
        wo.setRequesterEmail(dto.getRequesterEmail());
        wo.setRequesterPhone(dto.getRequesterPhone());
        wo.setAssignedDepartment(dto.getAssignedDepartment());
        wo.setAssignedCrew(dto.getAssignedCrew());
        wo.setEstimatedResolutionDays(dto.getEstimatedResolutionDays());
        return wo;
    }
}
