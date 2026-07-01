# Product Requirements Document (PRD)
## Student Design Competition Discovery & Submission Platform

### 1. Introduction & Context
Design competitions are crucial for students to gain exposure, build their portfolios, and showcase creative ideas. However, information about these opportunities is currently fragmented across web portals, social media platforms, and educational institutions, making discovery challenging. Additionally, submission processes vary wildly, leading to tracking issues and missed deadlines.

The **Student Design Competition Discovery & Submission Platform** aims to solve these problems by centralizing design competition listings, simplifying discovery, providing a unified submission interface, and enabling students to track applications and deadlines.

---

### 2. Objectives
- **Centralized Hub**: Provide a single repository for student design competitions.
- **Discovery**: Allow students to search, filter, and discover relevant competitions by category, eligibility, and deadline.
- **Unified Submissions**: Standardize the project submission workflow (title, details, design assets, external links).
- **Tracking**: Keep students informed of application statuses and upcoming deadlines through interactive countdowns and status trackers.
- **Exposure**: Provide platform features (like a submission gallery or admin approvals) that validate and showcase design submissions.

---

### 3. Scope of Phase 1

#### In Scope
- **User Authentication**: Secure mock registration and login for Students and Administrators.
- **Competition Discovery**: Listing, searching, sorting, and filtering competitions.
- **Submission Management**: Interface to upload files (PDFs, images) or supply design links (Figma, Behance) with real-time status.
- **Deadline Tracking**: Interactive dashboard displaying critical closing timelines.
- **Student Dashboard**: Individualized status panels showing active registrations, submissions, and deadlines.
- **Admin Management Panel**: Metrics dashboard, competition builder form, submission verification board, and event logging.

#### Out of Scope
- Direct academic evaluation/judging panels.
- Automated prize money distribution.
- AI-based recommendation engines.
- Native mobile applications.

---

### 4. Functional Requirements

#### 4.1 Student/User Module
- Sign up with educational/profile details (skills, interests, school).
- Log in and manage active session details.
- View and update profile attributes.
- Browse listings and register interest in competitions.
- Submit design assets and track submission progress.

#### 4.2 Competition Listing Module
- Rich detailed view of competitions (eligibility, deadlines, host organization, prize pool, FAQ, brief).
- Structured categorization (UI/UX, Architecture, Graphic Design, etc.).
- Active status and deadline badges.

#### 4.3 Submission & Upload Module
- Draft support and final submission locking.
- Support for multiple asset types (mock file upload progress, Behance/Figma link registration).
- Field validation and error states.

#### 4.4 Search & Filter Module
- Real-time search query matching titles and hosts.
- Quick filter tabs for categories.
- Advanced sidebar filter (eligibility parameters, active status).
- Sorting: closing soonest, latest added, largest prize pool.

#### 4.5 Admin Module
- Add and edit design competitions.
- Review submitted entries: change status (Approved, Rejected, Re-submission Required).
- Provide feedback/review comments to students.
- System Activity Log.
- Reports generation: Export data tables summarizing active items.

---

### 5. Non-Functional Requirements
- **Usability**: Visually stunning dark-mode interface with clean glassmorphic components, fluid hover transitions, and intuitive layouts.
- **Performance**: Instant mock file uploads, fast routing, and client-side database queries.
- **Security**: Basic validation for email, passwords, and form data.
- **Accessibility**: Fully responsive design adapting to mobile, tablet, and desktop viewports.
- **Persistence**: Stable client-side database state persisting to browser `localStorage`.

---

### 6. System Architecture (Phase 1 client-side SPA)
To build a highly responsive and portable experience, Phase 1 is designed as a client-side Single Page Application (SPA) utilizing ES Modules and Vanilla CSS:
```
├── index.html            # Main entry point and frame
├── css/
│   └── style.css         # Token system, layouts, glassmorphism, fonts
└── js/
    ├── app.js            # Router, state controller, route guards
    ├── store.js          # LocalStorage database, initial seeds
    └── views/
        ├── login.js      # Auth screen
        ├── dashboard.js  # Student center
        ├── listings.js   # Discovery page
        ├── details.js    # Competition specs
        ├── submission.js # Asset upload form
        ├── tracking.js   # Live status stepper
        └── admin.js      # Admin panel
```

---

### 7. Key Performance Indicators (KPIs)
- **Listed Competitions**: Total count of active opportunities.
- **Registration Metric**: Total number of registered student accounts.
- **Submissions Metric**: Total project entries submitted for review.
- **Success Rate**: Ratio of completed submissions to registered entries.
- **System Activity**: Volume of actions recorded in the admin log.
