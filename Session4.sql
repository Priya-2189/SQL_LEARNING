/*My SQL Indexes
CREATE INDEX statement in SQL is used to create indexes in tables.
The indexes are used to retrieve data from the database more quickly than others.
The user can not see the indexes, and they are just used to speed up queries /searches.
Note: Updating the table with indexes takes a lot of time than updating a table without i
It is because the indexes also need an update.
So, only create indexes on those columns that will be frequently searched against.
*/
use sql_practice;
select *from person;
create index index_first_name
on person(first_name);
desc person;
show index from person;
-- For Multiple fields
create index index_age_last_name
on person (age,last_name);

-- drop the index
alter table person
drop index index_age_last_name;
