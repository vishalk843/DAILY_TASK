# DBMS Day 2 - Normalization (Comparison Version)

This is an independently modified practice version of the supplied project.
It demonstrates normalization using a different college dataset and additional
verification queries.

## Files
- `Sample.sql` - Creates the database, original tables, and sample records.
- `Before_normalization.sql` - Displays the original student-department table.
- `After_3nf.sql` - Separates Department and Student data and demonstrates JOINs.
- `Before_Bcnf.sql` - Displays the original Teaching relation.
- `After_bcnf.sql` - Decomposes the relation into InstructorCourse and StudentCourse.

## Run order in MySQL Workbench
1. Open and execute `Sample.sql`.
2. Execute `Before_normalization.sql`.
3. Execute `After_3nf.sql`.
4. Execute `Before_Bcnf.sql`.
5. Execute `After_bcnf.sql`.

Run each script in the same MySQL connection/session. The database name in this
version is `college_normalization_comparison`, so it does not overwrite the
friend's `college_normalization_friend4` database.

## What was changed
- New database name, student IDs, names, department IDs, and course IDs.
- Added an IT department and additional sample records.
- Added ordered output and summary/count verification queries.
- Added clearer comments and named foreign-key constraints.

## Important
The BCNF example assumes the functional dependency `instructor_id -> course_id`
for this sample. The decomposed tables are joined to reconstruct the displayed
student-course-instructor records.
