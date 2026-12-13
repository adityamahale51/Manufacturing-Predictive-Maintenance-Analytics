CREATE DATABASE IF NOT EXISTS manufacturing_analytics;
USE manufacturing_analytics;

-- 1. Create Tables
CREATE TABLE IF NOT EXISTS machines (
    machine_id VARCHAR(20) PRIMARY KEY,
    machine_type VARCHAR(50),
    plant_zone VARCHAR(50),
    install_year INT,
    vendor VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS clean_sensor_logs (
    log_id INT PRIMARY KEY,
    timestamp DATETIME,
    machine_id VARCHAR(20),
    shift VARCHAR(30),
    temperature_c DECIMAL(5,2),
    vibration_mm_s DECIMAL(5,2),
    units_produced INT,
    defect_units INT,
    month VARCHAR(10),
    defect_rate_pct DECIMAL(5,2),
    high_risk_flag TINYINT,
    FOREIGN KEY (machine_id) REFERENCES machines(machine_id)
);

CREATE TABLE IF NOT EXISTS maintenance_tickets (
    ticket_id VARCHAR(20) PRIMARY KEY,
    machine_id VARCHAR(20),
    failure_date DATE,
    failure_reason VARCHAR(50),
    downtime_hours DECIMAL(5,1),
    repair_cost_inr DECIMAL(10,2),
    FOREIGN KEY (machine_id) REFERENCES machines(machine_id)
);