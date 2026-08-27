CREATE DATABASE threatsense_db;

USE threatsense_db;
CREATE DATABASE threatsense_db;

USE threatsense_db;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    role VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE devices (
    device_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    device_name VARCHAR(100) NOT NULL,
    device_type VARCHAR(50) NOT NULL,
    operating_system VARCHAR(50),
    ip_address VARCHAR(45),
    status VARCHAR(20) DEFAULT 'Active',
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE security_events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    device_id INT NOT NULL,
    event_type VARCHAR(50) NOT NULL,
    event_description TEXT,
    severity VARCHAR(20) NOT NULL,
    source_ip VARCHAR(45),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (device_id) REFERENCES devices(device_id)
);
CREATE TABLE threats (
    threat_id INT AUTO_INCREMENT PRIMARY KEY,
    threat_name VARCHAR(100) NOT NULL,
    threat_category VARCHAR(50) NOT NULL,
    description TEXT,
    risk_level VARCHAR(20) NOT NULL,
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE attack_techniques (
    technique_id INT AUTO_INCREMENT PRIMARY KEY,
    technique_name VARCHAR(100) NOT NULL UNIQUE,
    technique_category VARCHAR(100),
    description TEXT
);
CREATE TABLE threat_techniques (
    threat_id INT NOT NULL,
    technique_id INT NOT NULL,
    PRIMARY KEY (threat_id, technique_id),

    FOREIGN KEY (threat_id) REFERENCES threats(threat_id),
    FOREIGN KEY (technique_id) REFERENCES attack_techniques(technique_id)
);
CREATE TABLE alerts (
    alert_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    threat_id INT,
    alert_title VARCHAR(150) NOT NULL,
    alert_description TEXT,
    severity VARCHAR(20) NOT NULL,
    alert_status VARCHAR(20) DEFAULT 'Open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (event_id) REFERENCES security_events(event_id),
    FOREIGN KEY (threat_id) REFERENCES threats(threat_id)
);
CREATE TABLE incidents (
    incident_id INT AUTO_INCREMENT PRIMARY KEY,
    alert_id INT NOT NULL,
    incident_title VARCHAR(150) NOT NULL,
    incident_type VARCHAR(50) NOT NULL,
    severity VARCHAR(20) NOT NULL,
    status VARCHAR(20) DEFAULT 'Open',
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,

    FOREIGN KEY (alert_id) REFERENCES alerts(alert_id)
);
INSERT INTO users (full_name, email, role) VALUES
('Arun Mathew', 'arun.mathew@example.com', 'Security Analyst'),
('Meera Nair', 'meera.nair@example.com', 'Network Analyst'),
('Rahul Das', 'rahul.das@example.com', 'System Administrator'),
('Anjali Menon', 'anjali.menon@example.com', 'Security Engineer'),
('Vivek Kumar', 'vivek.kumar@example.com', 'SOC Analyst');
SELECT * FROM users;
INSERT INTO devices
(user_id, device_name, device_type, operating_system, ip_address, status)
VALUES
(1, 'ARUN-LAPTOP', 'Laptop', 'Windows 11', '192.168.1.10', 'Active'),
(2, 'MEERA-LAPTOP', 'Laptop', 'Windows 10', '192.168.1.11', 'Active'),
(3, 'RAHUL-SERVER', 'Server', 'Ubuntu Linux', '192.168.1.20', 'Active'),
(4, 'ANJALI-DESKTOP', 'Desktop', 'Windows 11', '192.168.1.12', 'Active'),
(5, 'VIVEK-LAPTOP', 'Laptop', 'Ubuntu Linux', '192.168.1.13', 'Active');
INSERT INTO security_events
(device_id, event_type, event_description, severity, source_ip)
VALUES
(1, 'Failed Login', 'Multiple failed login attempts detected', 'Medium', '185.72.14.21'),
(2, 'Suspicious Login', 'Login detected from an unusual location', 'High', '103.45.67.89'),
(3, 'Port Scan', 'Multiple ports scanned on the server', 'High', '45.122.31.17'),
(4, 'Malware Detection', 'Potential malicious file detected', 'Critical', '91.203.45.66'),
(5, 'Unusual Network Traffic', 'Abnormal outbound traffic detected', 'Medium', '172.16.5.44');
INSERT INTO threats
(threat_name, threat_category, description, risk_level)
VALUES
('Brute Force Attack', 'Credential Attack',
 'Repeated login attempts to guess a valid user password',
 'High'),

('Phishing Campaign', 'Social Engineering',
 'Fraudulent messages designed to steal sensitive information',
 'High'),

('Port Scanning Activity', 'Reconnaissance',
 'Systematic scanning of network ports to identify services',
 'Medium'),

('Trojan Malware', 'Malware',
 'Malicious software disguised as a legitimate application',
 'Critical'),

('Data Exfiltration', 'Data Theft',
 'Unauthorized transfer of sensitive data outside the network',
 'Critical');
 INSERT INTO attack_techniques
(technique_name, technique_category, description)
VALUES
('Password Guessing', 'Credential Access',
 'Attempting to gain access by repeatedly guessing passwords'),

('Spearphishing Link', 'Initial Access',
 'Using a targeted malicious link to trick a user into revealing information'),

('Network Service Scanning', 'Discovery',
 'Scanning network services and ports to identify accessible systems'),

('Malicious File Execution', 'Execution',
 'Executing a malicious file on a target device'),

('Data Transfer Over Web Service', 'Exfiltration',
 'Transferring sensitive data through an external web service');
 INSERT INTO threat_techniques (threat_id, technique_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(1, 3),
(4, 5);
INSERT INTO alerts
(event_id, threat_id, alert_title, alert_description, severity, alert_status)
VALUES
(1, 1, 'Multiple Failed Login Attempts',
 'Repeated unsuccessful login attempts detected on the device',
 'High', 'Open'),

(2, 2, 'Suspicious Login Detected',
 'Login activity from an unusual source was detected',
 'High', 'Investigating'),

(3, 3, 'Network Port Scan Detected',
 'Multiple network ports were scanned from an external source',
 'Medium', 'Open'),

(4, 4, 'Potential Trojan Malware',
 'A potentially malicious file was detected on the device',
 'Critical', 'Investigating'),

(5, 5, 'Possible Data Exfiltration',
 'Unusual outbound network traffic may indicate unauthorized data transfer',
 'Critical', 'Open');
 INSERT INTO incidents
(alert_id, incident_title, incident_type, severity, status, detected_at, resolved_at)
VALUES
(1, 'Brute Force Login Incident', 'Credential Attack', 'High', 'Resolved',
 '2026-08-20 09:15:00', '2026-08-20 11:30:00'),

(2, 'Suspicious Login Incident', 'Account Compromise', 'High', 'Investigating',
 '2026-08-21 14:20:00', NULL),

(4, 'Trojan Malware Incident', 'Malware Infection', 'Critical', 'Contained',
 '2026-08-22 10:45:00', '2026-08-22 13:10:00'),

(5, 'Potential Data Exfiltration Incident', 'Data Theft', 'Critical', 'Open',
 '2026-08-23 16:30:00', NULL);
 SHOW TABLES;