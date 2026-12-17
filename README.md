<div align="center">

# 🚀 Job Match Automation

### Quality Engineering & Intelligent Job Matching

_Automating job discovery through software quality,
business rules and intelligent matching._

![Python](https://img.shields.io/badge/Python-3.14-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pytest](https://img.shields.io/badge/Pytest-9.2.0-0A9EDC?style=for-the-badge&logo=pytest&logoColor=white)
![BDD](https://img.shields.io/badge/BDD-Gherkin-23A455?style=for-the-badge&logo=cucumber&logoColor=white)
![Git](https://img.shields.io/badge/Git-Version_Control-F05032?style=for-the-badge&logo=git&logoColor=white)

![Tests](https://img.shields.io/badge/Tests-10_Passed-brightgreen?style=flat-square)
![Status](https://img.shields.io/badge/Status-In_Development-yellow?style=flat-square)
![Matching](https://img.shields.io/badge/Matching-70%25_or_higher-blueviolet?style=flat-square)

</div>

---

## 📑 Table of Contents

- [About the Project](#-about-the-project)
- [Project Objectives](#-project-objectives)
- [Technology Stack](#-technology-stack)
- [Business Rules](#-business-rules)
- [Architecture](#-architecture)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [Test Strategy](#-test-strategy)
- [Test Results](#-test-results)
- [Project Roadmap](#-project-roadmap)
- [Author](#-author)

---

## 📖 About the Project

Job Match Automation is a Quality Engineering
portfolio project designed to automate job searches
and evaluate their compatibility with a candidate's
professional profile.

The main goal is to identify job opportunities
with a compatibility score of **70% or higher**.

This project demonstrates practical knowledge of
software development, test automation, software
architecture and quality engineering.

> 🚧 This project is currently under development.
> The initial compatibility threshold and automated
> acceptance tests have been implemented.

---

## 🎯 Project Objectives

- Automate job searches across multiple platforms.
- Identify relevant professional opportunities.
- Calculate job compatibility scores.
- Apply software testing best practices.
- Implement automated acceptance tests.
- Build a scalable and maintainable framework.
- Implement continuous integration.
- Generate automated test reports.

---

## 🛠️ Technology Stack

### ✅ Currently implemented

<div align="center">

<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/python/python-original.svg" width="50" alt="Python" title="Python"/>
&nbsp;
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/pytest/pytest-original.svg" width="50" alt="Pytest" title="Pytest"/>
&nbsp;
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/cucumber/cucumber-plain.svg" width="50" alt="Gherkin" title="Gherkin"/>
&nbsp;
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/git/git-original.svg" width="50" alt="Git" title="Git"/>
&nbsp;
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/vscode/vscode-original.svg" width="50" alt="VS Code" title="VS Code"/>

</div>

| Technology | Purpose                   |
| ---------- | ------------------------- |
| Python     | Main programming language |
| Pytest     | Automated test execution  |
| Pytest-BDD | BDD test implementation   |
| Gherkin    | Acceptance scenarios      |
| Git        | Version control           |
| VS Code    | Development environment   |

### 📋 Planned technologies

<div align="center">

<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/playwright/playwright-original.svg" width="50" alt="Playwright" title="Playwright"/>
&nbsp;
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/sqlite/sqlite-original.svg" width="50" alt="SQLite" title="SQLite"/>
&nbsp;
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/docker/docker-original.svg" width="50" alt="Docker" title="Docker"/>
&nbsp;
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/githubactions/githubactions-original.svg" width="50" alt="GitHub Actions" title="GitHub Actions"/>
&nbsp;
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/flask/flask-original.svg" width="50" alt="Flask" title="Flask"/>

</div>

| Technology     | Planned purpose             |
| -------------- | --------------------------- |
| Playwright     | End-to-end testing          |
| REST API       | Job platform integrations   |
| SQLite         | Data persistence            |
| Docker         | Environment standardization |
| GitHub Actions | CI/CD pipeline              |
| Flask          | Web dashboard               |
| Allure Report  | Automated test reports      |

---

## 📋 Business Rules

### BR001 - Job compatibility threshold

| Compatibility Score | Result      |
| ------------------- | ----------- |
| Below 0%            | ⚠️ Invalid  |
| 0% to below 70%     | ❌ Rejected |
| 70% to 100%         | ✅ Approved |
| Above 100%          | ⚠️ Invalid  |

### User Story

**As a** QA Engineer,

**I want** to evaluate job compatibility,

**So that** I can identify relevant job opportunities.

### Acceptance Criteria

- Scores must be between 0 and 100.
- Valid scores of 70 or higher must be approved.
- Valid scores below 70 must be rejected.
- Scores outside the valid range must return invalid.

---

## 🏗️ Architecture

### Current implementation

```mermaid
flowchart TD
    A[BDD Feature File] --> B[Pytest-BDD Step Definitions]
    B --> C[Matching Function]
    C --> D{Score >= 70?}
    D -->|Yes| E[Approved]
    D -->|No| F[Rejected]
    E --> G[Assertion]
    F --> G
    G --> H[Test Result]
```

### Planned architecture

```mermaid
flowchart TD
    A[Job Platform 1] --> D[API Clients]
    B[Job Platform 2] --> D
    C[Job Platform 3] --> D
    D --> E[Data Normalization]
    E --> F[Eligibility Filter]
    G[Candidate Profile] --> H[Matching Engine]
    F --> H
    H --> I{Compatibility Score >= 70?}
    I -->|Yes| J[Approved Jobs]
    I -->|No| K[Rejected Jobs]
    J --> L[(SQLite Database)]
    K --> L
    L --> M[Web Dashboard]
```

---

## 📁 Project Structure

```text
job-match-automation/
│
├── tests/
│   ├── features/
│   │   └── job_matching.feature
│   │
│   └── test_matching_steps.py
│
├── .gitignore
├── matching.py
├── requirements.txt
└── README.md
```

| File                   | Responsibility                |
| ---------------------- | ----------------------------- |
| matching.py            | Compatibility threshold logic |
| job_matching.feature   | BDD acceptance scenarios      |
| test_matching_steps.py | Automated step definitions    |
| requirements.txt       | Project dependencies          |
| .gitignore             | Git exclusion rules           |
| README.md              | Project documentation         |

---

## ⚙️ Getting Started

### Prerequisites

- Python 3.14
- Git
- Terminal
- VS Code (optional)

### 1. Create a virtual environment

```bash
python -m venv .venv
```

### 2. Activate the virtual environment

Windows using Git Bash:

```bash
source .venv/Scripts/activate
```

Linux or macOS:

```bash
source .venv/bin/activate
```

### 3. Install the dependencies

```bash
python -m pip install -r requirements.txt
```

### 4. Run the automated tests

```bash
python -m pytest -v
```

---

## 🧪 Test Strategy

The project follows Behavior-Driven Development
(BDD) principles to validate business requirements
through automated acceptance scenarios.

### Testing approaches

- Behavior-Driven Development (BDD)
- Acceptance Testing
- Boundary Value Analysis
- Equivalence Partitioning

### BDD Example

```gherkin
Feature: Job matching

  Scenario Outline: Evaluate job compatibility
    Given a job with <score> percent compatibility
    When the matching engine evaluates the job
    Then the result should be "<result>"

    Examples:
      | score | result   |
      | 100   | approved |
      | 85    | approved |
      | 70    | approved |
      | 69    | rejected |
      | 0     | rejected |
```

### Planned test layers

| Test Type           | Framework         | Status         |
| ------------------- | ----------------- | -------------- |
| Acceptance Testing  | Pytest-BDD        | ✅ Implemented |
| Unit Testing        | Pytest            | 📋 Planned     |
| API Testing         | Pytest / Requests | 📋 Planned     |
| Integration Testing | Pytest            | 📋 Planned     |
| End-to-End Testing  | Playwright        | 📋 Planned     |

---

## 📊 Test Results

Latest verified local execution:

| Score | Expected Result | Status    |
| ----- | --------------- | --------- |
| -1    | Invalid         | ✅ PASSED |
| 0     | Rejected        | ✅ PASSED |
| 1     | Rejected        | ✅ PASSED |
| 69    | Rejected        | ✅ PASSED |
| 70    | Approved        | ✅ PASSED |
| 71    | Approved        | ✅ PASSED |
| 85    | Approved        | ✅ PASSED |
| 99    | Approved        | ✅ PASSED |
| 100   | Approved        | ✅ PASSED |
| 101   | Invalid         | ✅ PASSED |

### 🧪 Execution Summary

```text
=========================
10 passed in 0.06s
=========================
```

**Total Tests:** 10

**Passed:** 10

**Failed:** 0

**Pass Rate:** 100% (10 of 10 scenarios)

#### 🛡️ Testing Techniques

- Boundary Value Analysis
- Equivalence Partitioning
- Acceptance Testing
- Regression Testing

---

## 🛡️ Quality Engineering Practices

#### Currently applied

- Business rule validation
- BDD acceptance scenarios
- Boundary Value Analysis
- Automated assertions
- Dependency versioning
- Git exclusion rules
- Technical documentation

### Planned practices

- Page Object Model (POM)
- SOLID principles
- Test Data Management
- API Contract Testing
- Test fixtures and mocks
- Continuous Integration
- Automated test reporting
- Code Review
- Pull Requests

---

## 🗺️ Project Roadmap

### Phase 01 - Project Foundation

- [x] Project initialization
- [x] Virtual environment configuration
- [x] Initial business rule
- [x] BDD scenarios
- [x] Automated acceptance tests
- [x] Dependency management
- [x] Gitignore configuration
- [x] Initial technical documentation
- [ ] GitHub repository publication

### Phase 02 - Matching Engine

- [ ] Candidate profile configuration
- [ ] Skills extraction
- [ ] Weighted compatibility calculation
- [ ] Eligibility filters
- [ ] Unit tests

### Phase 03 - API Integration

- [ ] First job platform integration
- [ ] Second job platform integration
- [ ] Third job platform integration
- [ ] Data normalization
- [ ] Duplicate detection
- [ ] API contract testing

### Phase 04 - Database and Dashboard

- [ ] SQLite integration
- [ ] SQL queries
- [ ] Job history
- [ ] Web dashboard
- [ ] Compatibility visualization

### Phase 05 - Automation and CI/CD

- [ ] Playwright integration
- [ ] Page Object Model
- [ ] End-to-end testing
- [ ] GitHub Actions
- [ ] Docker
- [ ] Allure Report

---

## 👨‍💻 Author

<div align="center">

### Anderson Garcia Soares

**QA Engineer | Test Automation | Quality Engineering**

![QA](https://img.shields.io/badge/Quality_Engineering-QA-0078D4?style=for-the-badge)
![Automation](https://img.shields.io/badge/Test_Automation-SDET-23A455?style=for-the-badge)

_Building quality through automation,
continuous learning and engineering best practices._

</div>

---

<div align="center">

⭐ **Quality is not an act, it is a habit.**

🚀 Job Match Automation | 2026

</div>
```
