
# PL/SQL Practicum: Collections, Records & GOTO

## Overview
This practicum demonstrates these PL/SQL concepts:
- **Collections**: associative arrays and nested tables used for batch-processing.
- **Records**: strongly-typed composite structures representing rows.
- **GOTO**: labeled control transfer for demonstrating legacy-style flow control and error branching.

  **NB**: PL/SQL restricts GOTO so it cannot cross block boundaries (for example, jumping from an EXCEPTION section back into the main body).
This ensures that error-handling sections stay structured.
In practice, we use GOTO sparingly, but here it helps illustrate legacy-style control flow.

The scenario is a small inventory/order system. You'll:
- Load orders into PL/SQL collections.
- Build record-based summaries per customer.
- Use GOTO to skip or jump to cleanup/error handling for specific conditions.

## Files
- `schema.sql` — Create tables and sample constraints.
- `sample_data.sql` — Insert sample rows.
- `solution_plsql.sql` — Package and procedures implementing the solution.
- `test_script.sql` — Script to run example flows and display output.
- `expected_output.txt` — Example output from running `test_script.sql`.

## Requirements
- Oracle Database (12c or later recommended)
- SQL*Plus, SQL Developer, or SQLcl to run scripts.

## How to run
1. Connect to your Oracle instance.
2. Run `schema.sql`.
3. Run `sample_data.sql`.
4. Run `solution.sql` to create the package and procedures.
5. Run `test_script.sql` to execute demonstration steps and view output.

## Learning Objectives
After running these scripts you should be able to:
- Define and use PL/SQL RECORD types.
- Create and populate associative arrays and nested table collections.
- Use GOTO labels for error/flow control (and explain when NOT to use GOTO in production).
- Produce a report summarizing orders per customer using PL/SQL processing rather than pure SQL.

