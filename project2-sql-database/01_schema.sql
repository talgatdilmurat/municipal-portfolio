-- ============================================================
-- Project 2: Municipal Service Request SQL Database
-- Schema — 6 normalized tables
-- Compatible with: MySQL 8+ / PostgreSQL / SQL Server
-- ============================================================

-- Drop tables in reverse dependency order
DROP TABLE IF EXISTS status_history;
DROP TABLE IF EXISTS service_requests;
DROP TABLE IF EXISTS citizens;
DROP TABLE IF EXISTS crews;
DROP TABLE IF EXISTS assets;
DROP TABLE IF EXISTS departments;

-- ============================================================
-- TABLE 1: departments
-- Stores city departments responsible for different issue types
-- ============================================================
CREATE TABLE departments (
    department_id   INT             PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100)    NOT NULL UNIQUE,
    phone           VARCHAR(20),
    email           VARCHAR(100),
    manager_name    VARCHAR(100),
    issue_categories VARCHAR(255)   COMMENT 'Comma-separated issue types handled',
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE 2: assets
-- Physical city infrastructure assets that can be reported on
-- ============================================================
CREATE TABLE assets (
    asset_id        INT             PRIMARY KEY AUTO_INCREMENT,
    asset_type      ENUM('ROAD','SIDEWALK','STREETLIGHT','PARK','DRAINAGE','OTHER') NOT NULL,
    asset_name      VARCHAR(150),
    address         VARCHAR(255)    NOT NULL,
    ward            VARCHAR(50),
    latitude        DECIMAL(10, 7),
    longitude       DECIMAL(10, 7),
    condition_rating ENUM('GOOD','FAIR','POOR','CRITICAL') DEFAULT 'FAIR',
    last_inspected  DATE,
    department_id   INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- ============================================================
-- TABLE 3: crews
-- Field crews assigned to resolve work orders
-- ============================================================
CREATE TABLE crews (
    crew_id         INT             PRIMARY KEY AUTO_INCREMENT,
    crew_name       VARCHAR(50)     NOT NULL UNIQUE,
    specialty       VARCHAR(100)    COMMENT 'e.g. Paving, Electrical, Arborist',
    crew_size       INT             DEFAULT 2,
    is_available    BOOLEAN         DEFAULT TRUE,
    department_id   INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- ============================================================
-- TABLE 4: citizens
-- Residents/requesters who submit service requests
-- ============================================================
CREATE TABLE citizens (
    citizen_id      INT             PRIMARY KEY AUTO_INCREMENT,
    full_name       VARCHAR(100),
    email           VARCHAR(150)    UNIQUE,
    phone           VARCHAR(20),
    address         VARCHAR(255),
    ward            VARCHAR(50),
    preferred_contact ENUM('EMAIL','PHONE','NONE') DEFAULT 'EMAIL',
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    is_anonymous    BOOLEAN         DEFAULT FALSE
);

-- ============================================================
-- TABLE 5: service_requests  (main table)
-- Core work order / service request records
-- ============================================================
CREATE TABLE service_requests (
    request_id          INT             PRIMARY KEY AUTO_INCREMENT,
    title               VARCHAR(200)    NOT NULL,
    description         TEXT,
    issue_type          ENUM(
                            'POTHOLE','STREETLIGHT','SIDEWALK',
                            'PARKS_MAINTENANCE','GARBAGE','GRAFFITI',
                            'DRAINAGE','ABANDONED_VEHICLE',
                            'NOISE_COMPLAINT','OTHER'
                        ) NOT NULL,
    priority            ENUM('LOW','MEDIUM','HIGH','CRITICAL') NOT NULL DEFAULT 'MEDIUM',
    status              ENUM('OPEN','IN_PROGRESS','ON_HOLD','RESOLVED','CLOSED','CANCELLED') NOT NULL DEFAULT 'OPEN',
    address             VARCHAR(255)    NOT NULL,
    ward                VARCHAR(50),
    latitude            DECIMAL(10, 7),
    longitude           DECIMAL(10, 7),

    -- Relationships
    citizen_id          INT,
    department_id       INT,
    assigned_crew_id    INT,
    asset_id            INT,

    -- Timestamps
    created_at          DATETIME        DEFAULT CURRENT_TIMESTAMP,
    updated_at          DATETIME        DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    target_resolution   DATE,
    resolved_at         DATETIME,

    -- Metadata
    estimated_days      INT,
    resolution_notes    TEXT,
    source_channel      ENUM('PHONE','WEB_PORTAL','MOBILE_APP','EMAIL','WALK_IN','STAFF') DEFAULT 'WEB_PORTAL',

    FOREIGN KEY (citizen_id)       REFERENCES citizens(citizen_id),
    FOREIGN KEY (department_id)    REFERENCES departments(department_id),
    FOREIGN KEY (assigned_crew_id) REFERENCES crews(crew_id),
    FOREIGN KEY (asset_id)         REFERENCES assets(asset_id)
);

-- Index for common filter queries
CREATE INDEX idx_sr_status       ON service_requests(status);
CREATE INDEX idx_sr_priority     ON service_requests(priority);
CREATE INDEX idx_sr_issue_type   ON service_requests(issue_type);
CREATE INDEX idx_sr_ward         ON service_requests(ward);
CREATE INDEX idx_sr_created_at   ON service_requests(created_at);
CREATE INDEX idx_sr_dept         ON service_requests(department_id);

-- ============================================================
-- TABLE 6: status_history
-- Audit trail of every status change on a request
-- ============================================================
CREATE TABLE status_history (
    history_id      INT             PRIMARY KEY AUTO_INCREMENT,
    request_id      INT             NOT NULL,
    old_status      ENUM('OPEN','IN_PROGRESS','ON_HOLD','RESOLVED','CLOSED','CANCELLED'),
    new_status      ENUM('OPEN','IN_PROGRESS','ON_HOLD','RESOLVED','CLOSED','CANCELLED') NOT NULL,
    changed_by      VARCHAR(100)    COMMENT 'Staff name or system',
    change_note     TEXT,
    changed_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (request_id) REFERENCES service_requests(request_id) ON DELETE CASCADE
);
