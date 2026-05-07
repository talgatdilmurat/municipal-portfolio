-- ============================================================
-- Project 2: Seed Data — London, Ontario (Fictional)
-- ============================================================

-- DEPARTMENTS
INSERT INTO departments (department_id, department_name, phone, email, manager_name, issue_categories) VALUES
(1, 'Transportation & Roads',   '519-661-2500', 'roads@london.ca',       'Sandra Mitchell',   'POTHOLE,SIDEWALK,DRAINAGE'),
(2, 'Electrical Services',      '519-661-2501', 'electrical@london.ca',  'David Osei',        'STREETLIGHT'),
(3, 'Parks & Recreation',       '519-661-2502', 'parks@london.ca',       'Laura Chen',        'PARKS_MAINTENANCE,GARBAGE'),
(4, 'By-Law & Property',        '519-661-2503', 'bylaw@london.ca',       'Tom Hadley',        'GRAFFITI,ABANDONED_VEHICLE,NOISE_COMPLAINT'),
(5, 'Water & Wastewater',       '519-661-2504', 'water@london.ca',       'Priya Sharma',      'DRAINAGE'),
(6, 'Waste Management',         '519-661-2505', 'waste@london.ca',       'Carl Johansson',    'GARBAGE');

-- ASSETS
INSERT INTO assets (asset_id, asset_type, asset_name, address, ward, latitude, longitude, condition_rating, department_id) VALUES
(1,  'ROAD',       'Oxford St E Segment',     '645 Oxford St E, London, ON',        'Ward 12', 42.9905, -81.2210, 'POOR',     1),
(2,  'STREETLIGHT','Dundas-Clarence Light',   '200 Dundas St, London, ON',          'Ward 13', 42.9857, -81.2462, 'POOR',     2),
(3,  'SIDEWALK',   'Jalna Blvd South Walk',   '1900 Jalna Blvd, London, ON',        'Ward 16', 42.9412, -81.2598, 'CRITICAL', 1),
(4,  'PARK',       'Springbank Park',         '1421 Springbank Dr, London, ON',     'Ward 11', 42.9766, -81.3043, 'GOOD',     3),
(5,  'ROAD',       'Wellington Rd S Corridor','1050 Wellington Rd S, London, ON',   'Ward 17', 42.9309, -81.2423, 'FAIR',     1),
(6,  'PARK',       'Victoria Park',           'Clarence St, London, ON',            'Ward 13', 42.9843, -81.2484, 'GOOD',     3),
(7,  'DRAINAGE',   'Commissioners Rd Drain',  '900 Commissioners Rd E, London, ON', 'Ward 8',  42.9601, -81.1981, 'POOR',     5),
(8,  'ROAD',       'Horton St E Segment',     '487 Horton St E, London, ON',        'Ward 7',  42.9793, -81.2346, 'FAIR',     4);

-- CREWS
INSERT INTO crews (crew_id, crew_name, specialty, crew_size, is_available, department_id) VALUES
(1, 'Crew A', 'Paving & Pothole Repair',     3, TRUE,  1),
(2, 'Crew B', 'Electrical & Lighting',       2, FALSE, 2),
(3, 'Crew C', 'Parks & Arborist',            4, TRUE,  3),
(4, 'Crew D', 'Drainage & Stormwater',       3, FALSE, 5),
(5, 'Crew E', 'By-Law Enforcement',          2, TRUE,  4),
(6, 'Crew F', 'Sidewalk & Curb Repair',      3, TRUE,  1);

-- CITIZENS
INSERT INTO citizens (citizen_id, full_name, email, phone, address, ward, preferred_contact, is_anonymous) VALUES
(1,  'Maria Santos',     'msantos@email.com',  '519-555-0101', '22 Maple Ave, London, ON',       'Ward 12', 'EMAIL', FALSE),
(2,  'James Okonkwo',    'jokonkwo@email.com', '519-555-0102', '88 Elm St, London, ON',          'Ward 13', 'PHONE', FALSE),
(3,  'Patricia Lemay',   'plemay@email.com',   NULL,           '55 Birchwood Cres, London, ON',  'Ward 16', 'EMAIL', FALSE),
(4,  'Tony Reyes',       'treyes@email.com',   '519-555-0105', '312 Wellington Rd S, London, ON','Ward 17', 'EMAIL', FALSE),
(5,  'Sue Park',         'spark@email.com',    '519-555-0107', '19 Riverview Rd, London, ON',    'Ward 8',  'PHONE', FALSE),
(6,  'Bill Nguyen',      'bnguyen@email.com',  NULL,           '44 Horton Crt, London, ON',      'Ward 7',  'EMAIL', FALSE),
(7,  'Ahmed Hassan',     'ahassan@email.com',  '519-555-0201', '875 Adelaide St N, London, ON',  'Ward 6',  'EMAIL', FALSE),
(8,  'Fatima Ali',       'fali@email.com',     '519-555-0202', '120 Clarke Rd, London, ON',      'Ward 4',  'EMAIL', FALSE),
(9,  'Ravi Patel',       'rpatel@email.com',   '519-555-0203', '500 Wonderland Rd N, London, ON','Ward 9',  'PHONE', FALSE),
(10, 'Anonymous User',   NULL,                 NULL,           NULL,                             NULL,      'NONE',  TRUE);

-- SERVICE REQUESTS (20 records)
INSERT INTO service_requests (request_id, title, description, issue_type, priority, status, address, ward, latitude, longitude, citizen_id, department_id, assigned_crew_id, asset_id, created_at, target_resolution, resolved_at, estimated_days, source_channel, resolution_notes) VALUES
(1,  'Large pothole on Oxford St E',        'Deep pothole near Richmond intersection, ~30cm wide',          'POTHOLE',          'HIGH',     'OPEN',        '645 Oxford St E, London, ON',        'Ward 12', 42.9905, -81.2210, 1,  1, NULL, 1,    '2024-03-01 08:00:00', '2024-03-06', NULL,                5,  'WEB_PORTAL', NULL),
(2,  'Streetlight out on Dundas St',        'Two lights non-functional between Clarence and Richmond',       'STREETLIGHT',      'MEDIUM',   'IN_PROGRESS', '200 Dundas St, London, ON',          'Ward 13', 42.9857, -81.2462, 2,  2, 2,    2,    '2024-03-02 09:30:00', '2024-03-05', NULL,                3,  'PHONE',      NULL),
(3,  'Broken sidewalk near school',         'Cracked and heaved sidewalk, trip hazard near White Oaks PS',  'SIDEWALK',         'HIGH',     'OPEN',        '1900 Jalna Blvd, London, ON',        'Ward 16', 42.9412, -81.2598, 3,  1, NULL, 3,    '2024-03-03 07:45:00', '2024-03-10', NULL,                7,  'WEB_PORTAL', NULL),
(4,  'Overflowing garbage bin in park',     'Springbank Park bin overflowing, attracting wildlife',          'GARBAGE',          'LOW',      'RESOLVED',    '1421 Springbank Dr, London, ON',     'Ward 11', 42.9766, -81.3043, 10, 3, 3,    4,    '2024-03-01 11:00:00', '2024-03-02', '2024-03-02 13:00:00',1,  'MOBILE_APP', 'Bin emptied and sanitized'),
(5,  'Graffiti on transit shelter',         'Offensive graffiti on bus shelter on Wellington Rd S',          'GRAFFITI',         'MEDIUM',   'OPEN',        '1050 Wellington Rd S, London, ON',   'Ward 17', 42.9309, -81.2423, 4,  4, NULL, 5,    '2024-03-04 14:00:00', '2024-03-08', NULL,                4,  'EMAIL',      NULL),
(6,  'Fallen tree blocking pathway',        'Large branch blocking main pathway in Victoria Park',           'PARKS_MAINTENANCE', 'HIGH',   'RESOLVED',    'Victoria Park, London, ON',          'Ward 13', 42.9843, -81.2484, 10, 3, 3,    6,    '2024-03-01 06:00:00', '2024-03-01', '2024-03-01 09:00:00',1,  'STAFF',      'Branch removed, pathway cleared'),
(7,  'Water pooling on Commissioners Rd',   'Standing water after rain, possible blocked drain',              'DRAINAGE',         'MEDIUM',   'IN_PROGRESS', '900 Commissioners Rd E, London, ON', 'Ward 8',  42.9601, -81.1981, 5,  5, 4,    7,    '2024-03-05 10:00:00', '2024-03-10', NULL,                5,  'PHONE',      NULL),
(8,  'Abandoned vehicle on Horton St',      'Silver sedan, no plates, parked for 2 weeks',                   'ABANDONED_VEHICLE', 'LOW',    'OPEN',        '487 Horton St E, London, ON',        'Ward 7',  42.9793, -81.2346, 6,  4, NULL, 8,    '2024-03-06 12:00:00', '2024-03-16', NULL,                10, 'WEB_PORTAL', NULL),
(9,  'Pothole on Adelaide St N',            'Large pothole near bus stop, risk to cyclists',                  'POTHOLE',          'HIGH',     'OPEN',        '875 Adelaide St N, London, ON',      'Ward 6',  42.9987, -81.2511, 7,  1, NULL, NULL, '2024-03-07 08:00:00', '2024-03-12', NULL,                5,  'WEB_PORTAL', NULL),
(10, 'Noise complaint - construction',      'Loud construction noise after 9pm on Clarke Rd',                'NOISE_COMPLAINT',  'MEDIUM',   'CLOSED',      '120 Clarke Rd, London, ON',          'Ward 4',  42.9512, -81.1876, 8,  4, 5,    NULL, '2024-02-20 21:00:00', '2024-02-21', '2024-02-21 10:00:00',1,  'PHONE',      'Warning issued to contractor'),
(11, 'Streetlight flickering on Kipps Ln', 'Light flickers intermittently, causing distraction',              'STREETLIGHT',      'MEDIUM',   'OPEN',        '500 Kipps Ln, London, ON',           'Ward 5',  42.9934, -81.2312, 9,  2, NULL, NULL, '2024-03-08 19:00:00', '2024-03-13', NULL,                3,  'MOBILE_APP', NULL),
(12, 'Pothole cluster on Wharncliffe Rd',   'Multiple potholes near traffic circle, Ward 6',                  'POTHOLE',          'CRITICAL', 'IN_PROGRESS', '400 Wharncliffe Rd S, London, ON',   'Ward 6',  42.9721, -81.2598, 1,  1, 1,    NULL, '2024-03-09 07:00:00', '2024-03-11', NULL,                2,  'WEB_PORTAL', NULL),
(13, 'Park bench vandalized',              'Bench at Gibbons Park has broken slats, safety hazard',          'PARKS_MAINTENANCE', 'LOW',    'OPEN',        'Gibbons Park, London, ON',           'Ward 12', 42.9901, -81.2476, 10, 3, NULL, NULL, '2024-03-10 10:00:00', '2024-03-20', NULL,                10, 'EMAIL',      NULL),
(14, 'Sidewalk heave on Fanshawe Park Rd', 'Frost heave created 5cm lip, elderly resident tripped',          'SIDEWALK',         'HIGH',     'ON_HOLD',     '1200 Fanshawe Park Rd, London, ON',  'Ward 5',  43.0212, -81.2712, 3,  1, 6,    NULL, '2024-03-05 14:00:00', '2024-03-15', NULL,                7,  'PHONE',      'On hold pending budget approval'),
(15, 'Garbage overflowing at bus terminal', 'Multiple bins at Downtown terminal overflowing',                 'GARBAGE',          'HIGH',     'RESOLVED',    '101 Dundas St, London, ON',          'Ward 13', 42.9843, -81.2464, 2,  6, 3,    NULL, '2024-03-11 08:00:00', '2024-03-11', '2024-03-11 14:00:00',1,  'STAFF',      'All bins emptied, extra pickup scheduled'),
(16, 'Graffiti on underpass wall',         'Large graffiti tag under CN Rail overpass, Dundas St W',          'GRAFFITI',         'LOW',      'IN_PROGRESS', '300 Dundas St W, London, ON',        'Ward 14', 42.9856, -81.2698, 10, 4, 5,    NULL, '2024-03-12 09:00:00', '2024-03-19', NULL,                5,  'WEB_PORTAL', NULL),
(17, 'Drainage backup — Pond Mills Rd',    'Stormwater backing up into residential properties after rain',   'DRAINAGE',         'CRITICAL', 'OPEN',        '890 Pond Mills Rd, London, ON',      'Ward 3',  42.9324, -81.2087, 5,  5, NULL, NULL, '2024-03-13 16:00:00', '2024-03-15', NULL,                2,  'PHONE',      NULL),
(18, 'Abandoned RV on industrial lot',     'Large RV abandoned on vacant lot, Sovereign Rd',                 'ABANDONED_VEHICLE', 'MEDIUM',  'OPEN',        '210 Sovereign Rd, London, ON',       'Ward 2',  42.9645, -81.2012, 6,  4, NULL, NULL, '2024-03-14 11:00:00', '2024-03-24', NULL,                10, 'EMAIL',      NULL),
(19, 'Playground equipment damaged',       'Swing set missing a seat at Sifton Bog park, child safety',      'PARKS_MAINTENANCE', 'HIGH',   'IN_PROGRESS', 'Sifton Bog, London, ON',             'Ward 9',  43.0032, -81.2845, 9,  3, 3,    NULL, '2024-03-15 09:00:00', '2024-03-18', NULL,                3,  'WEB_PORTAL', NULL),
(20, 'Pothole causing flat tires',         'Multiple residents reporting flats — Brydges St near Clarke',    'POTHOLE',          'HIGH',     'OPEN',        '600 Brydges St, London, ON',         'Ward 4',  42.9512, -81.1934, 8,  1, NULL, NULL, '2024-03-16 07:30:00', '2024-03-21', NULL,                5,  'MOBILE_APP', NULL);

-- STATUS HISTORY
INSERT INTO status_history (request_id, old_status, new_status, changed_by, change_note, changed_at) VALUES
(2,  'OPEN',        'IN_PROGRESS', 'David Osei',      'Crew B dispatched to inspect',                '2024-03-03 10:00:00'),
(4,  'OPEN',        'IN_PROGRESS', 'Laura Chen',      'Crew C assigned',                             '2024-03-02 08:00:00'),
(4,  'IN_PROGRESS', 'RESOLVED',   'Laura Chen',      'Bin emptied and sanitized. Closed.',          '2024-03-02 13:00:00'),
(6,  'OPEN',        'IN_PROGRESS', 'Laura Chen',      'Emergency response dispatched',               '2024-03-01 07:00:00'),
(6,  'IN_PROGRESS', 'RESOLVED',   'Laura Chen',      'Branch removed. Pathway clear.',              '2024-03-01 09:00:00'),
(7,  'OPEN',        'IN_PROGRESS', 'Priya Sharma',    'Crew D inspecting drain',                     '2024-03-06 08:00:00'),
(10, 'OPEN',        'IN_PROGRESS', 'Tom Hadley',      'By-law officer dispatched',                   '2024-02-21 08:00:00'),
(10, 'IN_PROGRESS', 'CLOSED',     'Tom Hadley',      'Warning issued. Contractor compliant.',       '2024-02-21 10:00:00'),
(12, 'OPEN',        'IN_PROGRESS', 'Sandra Mitchell', 'Crew A mobilized for critical repair',        '2024-03-10 07:00:00'),
(14, 'OPEN',        'ON_HOLD',    'Sandra Mitchell', 'Awaiting budget approval for full repair',    '2024-03-07 09:00:00'),
(15, 'OPEN',        'IN_PROGRESS', 'Carl Johansson',  'Crew assigned for emergency pickup',          '2024-03-11 09:00:00'),
(15, 'IN_PROGRESS', 'RESOLVED',   'Carl Johansson',  'All bins emptied. Extra scheduled.',          '2024-03-11 14:00:00'),
(16, 'OPEN',        'IN_PROGRESS', 'Tom Hadley',      'By-law crew scheduled for removal',           '2024-03-13 10:00:00'),
(19, 'OPEN',        'IN_PROGRESS', 'Laura Chen',      'Crew C ordered replacement part',             '2024-03-16 08:00:00');
