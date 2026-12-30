# Database README
This directory contains all database scripts for the application.  Scripts are divided by subject area.  Each subject area contains sub-folders that serve different purposes.
| Folder | Contains | Use |
| ------ | ------- | --- |
| schema | basic table definitions | restoring or creating the db from scratch |
| schema/scripts | scripts that alter table defintions| restoring or creating the db from scratch |

## Database Design
The application utilizes PostgreSQL v18.1 for databases.  Each application area (SWGOH, DDV) has its own database within a single postgres instance.

## Restoring/Creating from Scratch
In order to restore or create the database from scratch, run the scripts in the following order.

1. Run scripts under the top level `schema` folder first. `schema_order.md` will contain the suggested order to run the schema scripts.
1. Run scripts under `schema\scripts` in order, starting with the script beginning with `001`.  All scripts will begin with a number to indicate the order they should be ran in
