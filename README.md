# AdventureWorks – Project

## Overview

This repository demonstrates a **table splitting and data population approach** using the Microsoft **AdventureWorks** sample database. The goal of the project is to showcase how a large or complex table can be logically split into multiple related tables, how data can be populated into those tables using stored procedures, and how the final structure can be documented visually.

The repository is intended for learning, database design practice, and SQL Server experimentation.

---

## Repository Contents

### 1. `AdventureWorks_TableSplit`

Contains the **SQL scripts for splitting tables** derived from the AdventureWorks schema.

**Purpose:**

* Normalize data by separating logically distinct attributes
* Improve maintainability and clarity of the data model
* Demonstrate real-world table split scenarios

**Includes:**

* `CREATE TABLE` scripts
* Primary and foreign key definitions
* Constraints relevant to the split tables

---

### 2. `AdventureWorks_TableFillingProcedures`

Contains **stored procedures used to populate the split tables**.

**Purpose:**

* Move data from the original AdventureWorks tables into the new split structure
* Ensure consistent and repeatable data loading
* Demonstrate procedural data transformation in SQL Server

**Includes:**

* `INSERT` logic
* Joins between source and destination tables
* Basic validation logic where applicable

---

### 3. `AdventureWorks_TableSplitDiagram`

Contains a **visual diagram** of the table split design.

**Purpose:**

* Provide a clear overview of table relationships
* Help understand foreign key dependencies
* Serve as documentation for the final schema

**Includes:**

* Entity relationships
* Key columns
* Logical grouping of split tables

---

## Requirements

* Microsoft SQL Server
* AdventureWorks sample database installed (https://github.com/microsoft/sql-server-samples/releases?utm_source)
* SQL Server Management Studio (SSMS) or equivalent

---

## How to Use

1. Restore or install the AdventureWorks database.
2. Run the scripts from `AdventureWorks_TableSplit` to create the new tables.
3. Execute the stored procedures from `AdventureWorks_TableFillingProcedures` to populate data.
4. Review `AdventureWorks_TableSplitDiagram` to understand the final structure.

---

## Notes

* This project is for **educational and demonstration purposes**.
* Scripts may need small adjustments depending on the AdventureWorks version.
* No original AdventureWorks data is modified; data is copied into new structures.

---

## Author

Created by **Nicolae Rusu**

---

## License

This project is provided as-is, without warranty, for learning and practice purposes.
