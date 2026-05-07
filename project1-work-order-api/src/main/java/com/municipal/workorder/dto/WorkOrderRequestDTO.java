package com.municipal.workorder.dto;

import com.municipal.workorder.model.WorkOrder.IssueType;
import com.municipal.workorder.model.WorkOrder.Priority;
import com.municipal.workorder.model.WorkOrder.Status;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

/**
 * Data Transfer Object for creating and updating work orders.
 * Decouples the API contract from the entity model.
 */
public class WorkOrderRequestDTO {

    @NotBlank(message = "Title is required")
    private String title;

    private String description;

    @NotNull(message = "Issue type is required")
    private IssueType issueType;

    @NotNull(message = "Priority is required")
    private Priority priority;

    private Status status;

    @NotBlank(message = "Address is required")
    private String address;

    private String ward;
    private String requesterName;
    private String requesterEmail;
    private String requesterPhone;
    private String assignedDepartment;
    private String assignedCrew;
    private Integer estimatedResolutionDays;

    // Getters and Setters

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public IssueType getIssueType() { return issueType; }
    public void setIssueType(IssueType issueType) { this.issueType = issueType; }

    public Priority getPriority() { return priority; }
    public void setPriority(Priority priority) { this.priority = priority; }

    public Status getStatus() { return status; }
    public void setStatus(Status status) { this.status = status; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getWard() { return ward; }
    public void setWard(String ward) { this.ward = ward; }

    public String getRequesterName() { return requesterName; }
    public void setRequesterName(String requesterName) { this.requesterName = requesterName; }

    public String getRequesterEmail() { return requesterEmail; }
    public void setRequesterEmail(String requesterEmail) { this.requesterEmail = requesterEmail; }

    public String getRequesterPhone() { return requesterPhone; }
    public void setRequesterPhone(String requesterPhone) { this.requesterPhone = requesterPhone; }

    public String getAssignedDepartment() { return assignedDepartment; }
    public void setAssignedDepartment(String assignedDepartment) { this.assignedDepartment = assignedDepartment; }

    public String getAssignedCrew() { return assignedCrew; }
    public void setAssignedCrew(String assignedCrew) { this.assignedCrew = assignedCrew; }

    public Integer getEstimatedResolutionDays() { return estimatedResolutionDays; }
    public void setEstimatedResolutionDays(Integer estimatedResolutionDays) { this.estimatedResolutionDays = estimatedResolutionDays; }
}
