package com.municipal.workorder;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.municipal.workorder.dto.WorkOrderRequestDTO;
import com.municipal.workorder.model.WorkOrder.IssueType;
import com.municipal.workorder.model.WorkOrder.Priority;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
public class WorkOrderControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    private static final String BASE_URL = "/api/v1/work-orders";

    @Test
    void getAllWorkOrders_shouldReturn200() throws Exception {
        mockMvc.perform(get(BASE_URL))
                .andExpect(status().isOk())
                .andExpect(content().contentType(MediaType.APPLICATION_JSON));
    }

    @Test
    void getWorkOrderById_existingId_shouldReturn200() throws Exception {
        mockMvc.perform(get(BASE_URL + "/1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(1));
    }

    @Test
    void getWorkOrderById_nonExistingId_shouldReturn404() throws Exception {
        mockMvc.perform(get(BASE_URL + "/9999"))
                .andExpect(status().isNotFound());
    }

    @Test
    void createWorkOrder_validData_shouldReturn201() throws Exception {
        WorkOrderRequestDTO dto = new WorkOrderRequestDTO();
        dto.setTitle("Test pothole on King St");
        dto.setDescription("Large pothole near bus stop");
        dto.setIssueType(IssueType.POTHOLE);
        dto.setPriority(Priority.HIGH);
        dto.setAddress("123 King St, London, ON");
        dto.setWard("Ward 5");
        dto.setRequesterName("Test User");

        mockMvc.perform(post(BASE_URL)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.title").value("Test pothole on King St"))
                .andExpect(jsonPath("$.status").value("OPEN"));
    }

    @Test
    void createWorkOrder_missingTitle_shouldReturn400() throws Exception {
        WorkOrderRequestDTO dto = new WorkOrderRequestDTO();
        dto.setIssueType(IssueType.POTHOLE);
        dto.setPriority(Priority.HIGH);
        dto.setAddress("123 King St, London, ON");

        mockMvc.perform(post(BASE_URL)
                .contentType(MediaType.APPLICATION_JSON)
                .content(objectMapper.writeValueAsString(dto)))
                .andExpect(status().isBadRequest());
    }

    @Test
    void filterByStatus_shouldReturnFilteredResults() throws Exception {
        mockMvc.perform(get(BASE_URL + "?status=OPEN"))
                .andExpect(status().isOk());
    }

    @Test
    void deleteWorkOrder_nonExistingId_shouldReturn404() throws Exception {
        mockMvc.perform(delete(BASE_URL + "/9999"))
                .andExpect(status().isNotFound());
    }

    @Test
    void getSummaryReport_shouldReturn200() throws Exception {
        mockMvc.perform(get(BASE_URL + "/reports/summary"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.byStatus").exists())
                .andExpect(jsonPath("$.byIssueType").exists());
    }
}
