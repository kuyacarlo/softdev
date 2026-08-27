# **Software Requirements Specification (SRS)**

**Version:** 1.0  
**Prepared For:** Smart Campus Logistics System  
**Prepared By:** Group 2-1  
**Document Type:** Software Requirements Specification (SRS)  
**Classification:** Academic Submission Copy  
**Course:** CPE 304 – Software Design (Lecture)  
**Section:** BSCPE - 3C  
**Members:** Roque, Francis Benedict; Lopez, Cyrus Angelo; Santos, John Carlo; Santos, Mark Kean

# **0\. USER STORIES**

Two Problem → Goal pairs per primary stakeholder.

## **Document Requester**

| | |
| --- | --- |
| **Problem** | No status after submit; must call offices. |
| **Goal** | Track by ID: status, custodian, approver. |
| **Problem** | No alerts when a file moves or stalls. |
| **Goal** | Email / dashboard alerts on change. |

## **Approving Officer**

| | |
| --- | --- |
| **Problem** | Files wait with no arrival notice. |
| **Goal** | Waiting queue + availability dashboard. |
| **Problem** | Absence stalls the chain; no backup path. |
| **Goal** | Escalate to backup after >24h away. |

## **Office Administrator**

| | |
| --- | --- |
| **Problem** | Handoffs leave no custody record. |
| **Goal** | Immutable log: office + timestamp. |
| **Problem** | Signer availability unknown across offices. |
| **Goal** | Daily availability sync at 6 AM. |

## **Designated Backup Approver**

| | |
| --- | --- |
| **Problem** | Primary away leaves documents stranded. |
| **Goal** | Auto-receive escalations under existing authority. |
| **Problem** | Escalated files lack delay context. |
| **Goal** | See reason + custody; keep signing rules. |

---

**1\. INTRODUCTION**

#### **1.1 Purpose**

The purpose of this Software Requirements Specification (SRS) is to define the complete requirements of the Smart Campus Logistics System, a digital custody and approval-routing platform developed to reduce multi-office document delays caused by invisible paper handoffs and unavailable signatories.

This document serves as:

* A formal agreement between university stakeholders and the development team.  
* A reference for software design, implementation, testing, and deployment.  
* A guide for system maintenance and future enhancements.  
* A basis for validating that the system meets the operational requirements of campus document logistics.  
* A structured translation of findings from the Requirements Engineering Workshop (Activity No. 1).

---

## **1.2 Business Problem**

University administration reports that physical document tracking between offices is **too slow and unreliable**. Approval workflows still rely on paper routing slips that move office to office with no electronic custody log.

These manual processes have resulted in:

* Signature approvals that commonly take about three days.  
* Invisible document location during physical handoffs.  
* No alerts when a document awaits an approver.  
* Cascading delays when key personnel travel or leave campus.  
* Requesters calling multiple offices to locate files.  
* No escalation path when a primary signer is unavailable.

---

## **1.3 Root Cause Analysis**

### **Using the 5 Whys Engineering Framework**

**Symptom**

It takes three days to get a signature approved.

**Why \#1**

Documents move physically between offices, but location stays invisible to requesters and approvers until someone finds the paper. Delays accumulate with no detection or escalation.

**Why \#2**

There is no mechanism that notifies approvers that a document waits for action. Approvers are often unavailable, travelling, or off-campus, while only the physical holder knows document status.

**Why \#3**

There is no digital logging system that records which office holds the document, arrival and handoff times, or signatory availability.

**Why \#4**

The multi-office approval workflow was designed decades ago as a purely manual, paper-based routing process. It assumes all stakeholders are on-campus and available during the semester.

**Why \#5**

The process never received an integration layer to handle handoff data, custody status, or backup routing when primary signers are away.

### **Fundamental Root Cause**

The university lacks a centralized digital custody log and status system that provides real-time visibility into document location, handoff timestamps, and current approver status across multi-office approval chains.

---

# **2\. SYSTEM OVERVIEW**

## **2.1 Product Name**

**Smart Campus Logistics System**

---

## **2.2 System Vision**

To provide the university with a secure, centralized platform where requesters and approving officers can track document custody in real time, view signatory availability, receive status alerts, and automatically escalate stalled approvals to designated backup signers — without changing existing approval authority or workflow procedures.

---

## **2.3 Objectives**

The system aims to:

* Assign a unique tracking ID to every routed document.  
* Record immutable custody handoffs with timestamps and office holders.  
* Display document status in real time (Submitted, In Transit, Under Review, Approved, Rejected).  
* Show current approver name and availability status.  
* Escalate automatically to a designated backup when a primary signer is unavailable for more than 24 hours.  
* Notify requesters and current custodians through email and dashboard alerts.  
* Authenticate users through university single sign-on.  
* Preserve existing signing rules and approval authority.  
* Reduce coordination overhead caused by manual status-checking calls.

---

# **3\. SCOPE**

The Smart Campus Logistics System shall manage

### **Included**

* **Document Tracking**  
  * Unique tracking ID generation  
  * Status lifecycle management  
  * Real-time status display for requesters and offices  
* **Custody Logging**  
  * Office-level custody records  
  * Handoff timestamps  
  * Immutable audit trail of custody changes  
* **Approver Availability**  
  * Availability states: On-Campus, Off-Campus, Away, Designated Backup  
  * Daily availability updates from office administrators or scheduling integration  
* **Escalation and Routing**  
  * Primary-to-backup escalation after >24 hours of unavailability  
  * Routing visibility without changing approval authority  
* **Notifications**  
  * Email and dashboard alerts for requesters and custodians  
  * Alerts on handoff, status change, and escalation events  
* **Administrative Operations**  
  * Office administrator management of availability  
  * Monitoring of stalled documents and custody history

## **3.2 Excluded**

The system shall not:

* Replace existing approval authority or signing policy.  
* Digitize the full legal content of every paper document as a mandatory first release.  
* Process payments or financial transactions.  
* Function as a general campus ERP or HR scheduling system of record.  
* Require wholesale redesign of multi-office workflow procedures.


---

# **4\. STAKEHOLDERS**

| Stakeholder | Interest |
| :---: | ----- |
| **University Administration** | Reduce approval delays and improve reliability of inter-office document logistics. |
| **Approving Officers (Faculty and Staff)** | Track documents awaiting action, declare availability, and avoid stalled queues during travel. |
| **Office Administrators** | Maintain custody handoffs and update daily availability for their office. |
| **Document Requesters (Students and Staff)** | Know where a submitted document is and whether it is under review, approved, or delayed. |
| **IT / Identity Services** | Provide SSO authentication and protect custody data in transit and at rest. |
| **Development Team (Group 2-1)** | Deliver a verifiable requirements baseline for design, build, and acceptance. |

---

# **5\. USER CLASSES**

## **UC-1 Document Requester**

Responsible for:

* Submit a document into the routing workflow.  
* Receive a unique tracking ID.  
* View current status, custodian office, and approver availability.  
* Receive alerts when status changes or when escalation occurs.  
* Stop calling multiple offices solely to locate a file.

---

## **UC-2 Approving Officer (Primary Signer)**

Responsible for:

* Authenticate through university SSO.  
* View documents awaiting action.  
* Act on documents under review (approve or reject according to existing authority).  
* Maintain or confirm personal availability status when required.  
* Receive notifications when a document arrives for review.

---

## **UC-3 Designated Backup Approver**

Responsible for:

* Receive escalated documents when the primary signer is unavailable for more than 24 hours.  
* Act under existing backup signing authority.  
* View custody and escalation context for the routed document.

---

## **UC-4 Office Administrator**

Responsible for:

* Record custody handoffs when a document arrives or leaves the office.  
* Update office and signer availability (manual input or schedule sync support).  
* Monitor stalled documents assigned to the office.  
* Confirm designated backup mappings for primary signers.

---

## **UC-5 System Administrator**

Responsible for:

* Manage SSO-linked access and role assignments.  
* Monitor system uptime during office hours.  
* Protect custody logs and configuration data.  
* Support audit review of immutable custody history.

---

# **6\. SYSTEM FEATURES**

## **6.1 Document Tracking**

**Description:** The system shall assign identity and status to every routed document.  
**FR-001:** The system shall automatically generate a unique tracking ID for every document submission.  
**FR-002:** The system shall support status values: Submitted, In Transit, Under Review, Approved, Rejected.  
**FR-003:** The system shall update and display status in real time after each handoff or state change.  
---

## **6.2 Custody Logging**

**FR-004:** The system shall record which office currently holds the document.  
**FR-005:** The system shall store immutable custody log entries with timestamps for each handoff.  
**FR-006:** The system shall allow authorized users to view the full custody history for a tracking ID.  
---

## **6.3 Approver Availability**

**FR-007:** The system shall display current approver name and availability status (On-Campus, Off-Campus, Away, Designated Backup).  
**FR-008:** The system shall accept daily availability updates at 6 AM from office administrators or a scheduling application integration.  
**FR-009:** The system shall expose availability on the requester and office dashboards.  
---

## **6.4 Automatic Escalation**

**FR-010:** The system shall route a document to a designated backup approver when the primary signer is marked unavailable for more than 24 hours.  
**FR-011:** The system shall record escalation events in the custody and status history.  
**FR-012:** The system shall preserve existing approval authority and workflow procedures during escalation.  
---

## **6.5 Notification System**

**FR-013:** The system shall notify the requester and the current custodian via email and/or dashboard alert when:

* A handoff occurs.  
* Status changes.  
* Escalation to a backup approver occurs.  
* A document arrives for review.

---

## **6.6 Authentication and Access**

**FR-014:** The system shall authenticate all users through university single sign-on.  
**FR-015:** The system shall restrict custody write actions to authorized office roles.  
**FR-016:** The system shall allow requesters to view only documents they submitted, unless policy grants broader visibility.

---

# **7\. EXTERNAL INTERFACE REQUIREMENTS**

## **7.1 User Interface**

The interface shall be:

* Responsive (Desktop and common campus mobile browsers).  
* Web-based dashboards for requesters, approvers, and office administrators.  
* Clear status and availability displays without requiring workflow redesign.

---

## **7.2 Software Interface**

The system shall integrate with:

* University single sign-on for authentication.  
* Standard email systems for notifications.  
* Optional scheduling application for daily availability sync.  
* Modern web browsers used on campus.

# **8\. DATA REQUIREMENTS**

## **8.1 Core Entities**

* User (SSO identity, role, office affiliation).  
* Document (Tracking ID, requester, type, current status).  
* CustodyLog (Document ID, office, custodian, timestamp, event type).  
* ApproverAvailability (Signer, status, effective date, backup assignee).  
* EscalationEvent (Document ID, primary signer, backup signer, trigger time, reason).  
* Notification (Recipient, channel, event reference, delivery timestamp).

# **9\. BUSINESS RULES**

**BR-001:** Every routed document must have a unique tracking ID.  
**BR-002:** Custody log entries are immutable after write.  
**BR-003:** Escalation to a designated backup occurs only when the primary signer remains unavailable for more than 24 hours.  
**BR-004:** The system must not alter existing approval authority or signing workflow rules.  
**BR-005:** Only authenticated SSO users may create custody events or change status.  
**BR-006:** Availability shall refresh daily at 6 AM unless an authorized mid-day update is recorded.  
**BR-007:** All status changes and escalations must produce a notification to the requester and current custodian.

# **10\. NON-FUNCTIONAL REQUIREMENTS**

## **10.1 Performance**

**NFR-001:** Status updates shall display within 5 seconds of a handoff or state change.  
**NFR-002:** Dashboard refresh for active tracking views shall remain usable under normal office-hour load.  
---

## **10.2 Availability**

**NFR-003:** The system shall maintain 99% uptime during office hours (8 AM – 5 PM).  
**NFR-004:** The system shall accept delayed sync during off-hours.  
---

## **10.3 Security**

**NFR-005:** All users shall authenticate through university single sign-on.  
**NFR-006:** All custody logs shall be encrypted in transit (TLS) and at rest (AES-256).  
**NFR-007:** Role-based access control shall protect custody writes and administrative functions.  
---

## **10.4 Operability**

**NFR-008:** Approver availability shall update daily at 6 AM based on manual office-administrator input or scheduling integration.  
**NFR-009:** The system shall not require changes to existing approval authority or workflow procedures.

---

# **11\. SYSTEM CONSTRAINTS**

## **Technical Constraints**

* The system shall operate as a web-based application accessible through modern campus browsers.  
* The system shall require network connectivity for live status, handoff writes, and notifications.  
* The system shall use a persistent datastore for documents, custody logs, availability, and escalation history.  
* The system shall comply with campus security standards for SSO, TLS, and encrypted storage of custody data.  
* Optional scheduling integration is a source for availability, not a replacement for office-administrator overrides.

## **Operational Constraints**

* Design focus prioritizes Problem A: approval bottlenecks from unavailable key personnel (Impact 9 / Uncertainty 5).  
* Problem B (physical handoff visibility) is addressed through tracking IDs and custody logs as a supporting capability.  
* Adoption depends on the still-unvalidated hypothesis that approvers will check dashboards or act on alerts within minutes to hours.  
* Physical paper may continue to move between offices in early releases; the system provides digital custody and status, not mandatory full paper replacement.  
* Scheduled maintenance should occur outside office hours when possible.

---

# **12\. ACCEPTANCE CRITERIA**

The stakeholders shall accept the system when:

**AC-01**  
A submitted document receives a unique tracking ID and appears with an initial status of Submitted.

**AC-02**  
Office handoffs update the custody log with office holder and timestamp, and status reflects In Transit or Under Review as appropriate.

**AC-03**  
Requesters can view current custodian, status, and current approver availability for their document without calling offices.

**AC-04**  
When a primary signer is marked unavailable for more than 24 hours, the system routes the document to the designated backup and records the escalation.

**AC-05**  
Requesters and current custodians receive email and/or dashboard alerts for handoffs, status changes, and escalations.

**AC-06**  
Status updates appear on the dashboard within 5 seconds of a recorded handoff or state change.

**AC-07**  
Users authenticate through university SSO, and unauthorized users cannot write custody events or access administrative functions.

**AC-08**  
Custody logs remain readable as an immutable history and are protected with TLS in transit and AES-256 at rest.

**AC-09**  
Existing approval authority and workflow procedures remain unchanged while digital tracking and backup routing operate.

---

# **13\. RISKS AND MITIGATION**

| Risk | Mitigation |
| ----- | ----- |
| Approvers ignore dashboards or alerts (unvalidated behavioral assumption) | Keep friction low; support email alerts; measure response time in a pilot office before full rollout. |
| Incomplete or late availability updates | Enforce 6 AM daily sync plus allow office-administrator mid-day corrections. |
| Paper and digital custody diverge | Require custody scan/log at every office handoff before acknowledging receipt. |
| SSO outage blocks access | Coordinate with IT identity services; define read-only degraded mode policy for outages. |
| Over-engineered workflow changes reduce adoption | Constrain scope to tracking, availability, and backup escalation only. |
| Escalation disputes over signing authority | Map designated backups to existing policy before enabling automatic routing. |
| Office-hours uptime targets missed | Monitor 8 AM–5 PM availability; schedule maintenance off-hours; accept delayed sync after hours. |

---

# **14\. FUTURE ENHANCEMENTS**

The system may later include:

* Mobile push notifications for approvers and requesters.  
* Deeper calendar integration for automatic travel-aware availability.  
* Optional document digitization and secure attachment storage.  
* Analytics for bottleneck offices and mean time to approval.  
* SLA timers and escalation to department heads beyond backup signers.  
* QR-code handoff scanning at office counters.  
* Integration with existing campus document management repositories.  
* Offline-tolerant handoff capture with later sync.

---

# **15\. CONCLUSION**

The **Smart Campus Logistics System** is designed to modernize university document routing by providing centralized digital custody, real-time status visibility, approver availability tracking, and automatic backup escalation. The requirements in this SRS come directly from the Requirements Engineering Workshop: a three-day signature delay traced through 5 Whys to the absence of a custody and availability system; prioritization of unavailable-signer bottlenecks; and translation of requester pain into testable functional and non-functional rules. By preserving existing approval authority while adding tracking, alerts, and escalation, the system targets cascading delays without forcing a wholesale workflow rewrite. This Software Requirements Specification provides a complete and verifiable foundation for design, development, testing, deployment, and future enhancements.
