-- ============================================================
-- Seed Data — Municipal Work Order API
-- ============================================================

INSERT INTO work_orders (id, title, description, issue_type, priority, status, address, ward, requester_name, requester_email, requester_phone, assigned_department, assigned_crew, created_at, updated_at, resolved_at, estimated_resolution_days)
VALUES
(1, 'Large pothole on Oxford St E', 'Deep pothole causing vehicle damage near intersection of Oxford and Richmond', 'POTHOLE', 'HIGH', 'OPEN', '645 Oxford St E, London, ON', 'Ward 12', 'Maria Santos', 'msantos@email.com', '519-555-0101', 'Transportation & Roads', NULL, '2024-03-01T08:00:00', '2024-03-01T08:00:00', NULL, 5),
(2, 'Streetlight out on Dundas St', 'Two streetlights are non-functional between Clarence and Richmond', 'STREETLIGHT', 'MEDIUM', 'IN_PROGRESS', '200 Dundas St, London, ON', 'Ward 13', 'James Okonkwo', 'jokonkwo@email.com', '519-555-0102', 'Electrical Services', 'Crew B', '2024-03-02T09:30:00', '2024-03-03T10:00:00', NULL, 3),
(3, 'Broken sidewalk near school', 'Cracked and heaved sidewalk creating trip hazard near White Oaks PS', 'SIDEWALK', 'HIGH', 'OPEN', '1900 Jalna Blvd, London, ON', 'Ward 16', 'Patricia Lemay', 'plemay@email.com', NULL, 'Transportation & Roads', NULL, '2024-03-03T07:45:00', '2024-03-03T07:45:00', NULL, 7),
(4, 'Overflowing garbage bin in park', 'Springbank Park bin overflowing, attracting wildlife', 'GARBAGE', 'LOW', 'RESOLVED', '1421 Springbank Dr, London, ON', 'Ward 11', 'Anon Resident', NULL, NULL, 'Parks & Recreation', 'Crew A', '2024-03-01T11:00:00', '2024-03-02T13:00:00', '2024-03-02T13:00:00', 1),
(5, 'Graffiti on transit shelter', 'Offensive graffiti on bus shelter on Wellington Rd S', 'GRAFFITI', 'MEDIUM', 'OPEN', '1050 Wellington Rd S, London, ON', 'Ward 17', 'Tony Reyes', 'treyes@email.com', '519-555-0105', 'By-Law & Property', NULL, '2024-03-04T14:00:00', '2024-03-04T14:00:00', NULL, 4),
(6, 'Parks maintenance - fallen tree', 'Large tree branch blocking pathway in Victoria Park', 'PARKS_MAINTENANCE', 'HIGH', 'RESOLVED', 'Victoria Park, London, ON', 'Ward 13', 'City Staff', NULL, NULL, 'Parks & Recreation', 'Crew C', '2024-03-01T06:00:00', '2024-03-01T09:00:00', '2024-03-01T09:00:00', 1),
(7, 'Water pooling on Commissioners Rd', 'Standing water after rain, possible blocked drain', 'DRAINAGE', 'MEDIUM', 'IN_PROGRESS', '900 Commissioners Rd E, London, ON', 'Ward 8', 'Sue Park', 'spark@email.com', '519-555-0107', 'Water & Wastewater', 'Crew D', '2024-03-05T10:00:00', '2024-03-06T08:00:00', NULL, 5),
(8, 'Abandoned vehicle on Horton St', 'Silver sedan, no plates, parked for 2 weeks', 'ABANDONED_VEHICLE', 'LOW', 'OPEN', '487 Horton St E, London, ON', 'Ward 7', 'Bill Nguyen', 'bnguyen@email.com', NULL, 'By-Law & Property', NULL, '2024-03-06T12:00:00', '2024-03-06T12:00:00', NULL, 10);

-- Reset auto-increment sequence past the seeded IDs so new records don't collide
ALTER TABLE work_orders ALTER COLUMN id RESTART WITH 9;
