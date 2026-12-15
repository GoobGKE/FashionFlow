# FashionFlow: Integrated Fashion Operations Platform

A desktop application that manages production and the supply chain for a fashion business, from user accounts and quality control inspections to business charts and reports. Built in Delphi 12 with a Microsoft Access database as my Grade 12 IT practical assessment task (PAT) in 2026.

![FashionFlow main screen](screenshots/main-screen.png)
<!-- TODO: add a screenshot of your main form or dashboard and save it in a "screenshots" folder -->

## Features

- **Secure login and registration:** users create an account and sign in.
- **Administrator verification:** new accounts are checked and approved by an administrator before they can be used.
- **Production and supply chain management:** nine forms covering the day-to-day operations of the business.
- **Quality control inspection matrix:** a structured way to record and review product inspections.
- **Charts drawn in code:** business data is displayed in custom charts drawn on a canvas (`TPaintBox`), with no third-party chart component.
- **Report export:** data can be exported to a text file report.
- **Data seeding:** the database can be filled with sample data so the program can be tested straight away.

## Built with

| Area | Tools |
| --- | --- |
| Language | Delphi 12 (Object Pascal) |
| IDE | RAD Studio |
| Interface | VCL (Visual Component Library) |
| Database | Microsoft Access, 12 related tables |
| Data access | SQL |

## Screenshots

| Login | Dashboard |
| --- | --- |
| ![Login](screenshots/login.png) | ![Dashboard](screenshots/dashboard.png) |

<!-- TODO: replace with your own screenshots, for example the quality control screen and a chart -->

## Project structure

The code is split into separate units with a consistent naming convention:

| Unit | Purpose |
| --- | --- |
| `uGlobals` | Global variables and shared settings |
| `uClasses` | Classes that model the business objects |
| `uDataModule` | Database connection and queries |
| `uSeeder` | Fills the database with sample data |
| `uLogin`, `uRegister`, `uAdminVerify` | Login, registration and administrator verification forms |

## Database

The system uses a Microsoft Access database with 12 related tables.

<!-- TODO (optional): add a screenshot of your relationship diagram, or list your main tables here -->

## How to run it

1. Install Delphi 12 (RAD Studio), for example the free Community Edition.
2. Clone or download this repository.
3. Open the project file (`.dpr` or `.dproj`) in RAD Studio.
4. The program reads the database from a folder path set in the code. Change it to the folder where you saved the `.accdb` file on your computer (see `uGlobals` and `uDataModule`).
5. Make sure the Microsoft Access database engine is installed, then build and run (F9).
6. Use the data seeder to add sample data if the database is empty.

<!-- TODO: add a demo login for testing, for example "Username: demo / Password: demo123". Never put a real password here. -->

## What I learned

- Designing a relational database and linking it to an application with SQL.
- Planning a project in phases, from documentation to coding, and finishing it on time.
- Keeping a large codebase organised with separate units and consistent naming.
- Drawing charts directly in code instead of relying on a ready-made component.
- Building login and administrator approval flows.

## Known limitations

- The database location is set in the code, so it must be changed to run the project on another computer.
- Email notifications (Gmail SMTP using Indy) are included in the code but are not fully working yet.

## Next steps

- Make the database path configurable without editing code.
- Finish the email notification feature.
- Add more report and export options.

## Author

**Gustav Eisenberg**, Gqeberha, South Africa
LinkedIn: [linkedin.com/in/gustaveisenberg](https://www.linkedin.com/in/gustaveisenberg)
