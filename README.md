# Restaurant Database Management System

A Microsoft SQL Server database project designed for a restaurant management system. The project covers full relational database design along with advanced SQL Server features such as functions, stored procedures, and triggers.

## Database Schema

The system consists of 20 interrelated tables covering four main areas:

- **Customers & Orders**: `Customer`, `Address`, `Complain`, `Comment`, `Orders`, `OrderDetail`, `Payment`, `Take_Away`
- **Reservations**: `Reservation`, `Table_`, `Make`
- **Restaurant & Staff**: `Restaurant`, `Employee`, `Shift`, `Work`, and role-specific tables (`Chef`, `Waiter`, `Cashier`, `Cleaner`, `CargoOfficer`)
- **Menu**: `Menu`, `Products`, `Skills`

All tables are connected through primary and foreign key relationships to maintain data integrity.

## Files

| File | Description |
|------|-------------|
| `SQLQuery_CreateTables.sql` | Table definitions with primary/foreign keys |
| `SQLQuery_InsertTables.sql` | Sample data for all tables |
| `SQLQuery_ComplexSqlQuery.sql` | JOIN queries (INNER/LEFT/RIGHT), aggregations, GROUP BY/HAVING |
| `SQLQuery_FunctionAndProcedure.sql` | Scalar and table-valued functions, stored procedures |
| `SQLQuery_Triggers.sql` | AFTER INSERT/UPDATE triggers with change-log tables |

## Key Features

- **Complex Queries**: Multi-table joins, aggregate functions (COUNT, AVG, MAX, MIN), GROUP BY with HAVING clauses
- **Functions**: `GetFullName` (scalar function), `GetEmployeeByRestaurant` (table-valued function)
- **Stored Procedures**: 
  - `sp_AddReservation` — adds a new reservation with conflict checking
  - `sp_GetWaiterPerformance` — evaluates waiter performance based on complaint count
  - `sp_UpdateCustomerAddress` — updates customer address with validation
- **Triggers**: 
  - `trg_AfterCustomerInsert` — logs new customer registrations
  - `trg_After_Address_Update` — tracks address changes with before/after values

## Technology
- Microsoft SQL Server
- T-SQL (Transact-SQL)

## How to Run
1. Open the `.sql` files in SQL Server Management Studio (SSMS)
2. Run `SQLQuery_CreateTables.sql` first to create the schema
3. Run `SQLQuery_InsertTables.sql` to populate sample data
4. Run `SQLQuery_ComplexSqlQuery.sql`, `SQLQuery_FunctionAndProcedure.sql`, and `SQLQuery_Triggers.sql` to test queries, functions, procedures, and triggers
