## Starting Requirements
1. python version = 3.12.10
2. git

## Terminal Commands
1. pip install uv
2. uv init
3. uv sync (Rememeber to change the python-version to your preferred version)
4. .venv/Scripts/Activate  (Activating virtual environment)
5. uv add dbt-core  (All dependencies will be visible in pyproject.toml)
6. uv add dbt-snowflake  (There's a catch - This will give error as uv says the project name and folder name is same so
                        change the project folder name and then update same name in pyproject.toml file to run this command)

## After initial commit in main branch-> shifted to feature branch
dbt init  (to start the project)
   - Account Name and Password from account details
   - Warehouse name is the compute name
   - database name will be the one you gave
   - schema name will be 'dbt-schema' (this is temporary and will be changed dynamically for different schemas used)

## Configurations - 
   - Install "Power User for dbt" extension
   - In settings -> File Association -> provide key value pair association for sql and yaml
            *.sql -> jinja-sql
            *.yml -> jinja-yaml

## Creation of files - sources/sources.yml and model/properties.yml
1. sources/sources.yml - this is created to keep the information of all sources i.e. tables present in snowflake along with the hierarchy  ((Go to google -> dbt sources 
            for code))
2. model/properties.yml - this is the model folder level configuration of sql files which will provide the materialization that sql files will be treated as table or view in snowflake

Hierarchy is such
1. First time the configuration in dbt_project.yml will be checked. This will be define a common materialization of whole folder
2. Second time the configuration in properties.yml file. This will help when we have to keep materialization of set of/single    sql file as different as here we have to define for every sql file
3. Third configuration will be in per file level -> {{ config(materialized='table') }}
((Go to google -> dbt materialization 
for code))

## Lineage
When the code will be written -> SELECT * FROM {{ source('staging','listings') }}
Then lineage will be listings (source) -> bronze_listings (what we created)

## Run dbt
1. dbt debug
2. dbt compile
(These two will check for any errors as dbt run command will directly interact with snowflake enviroment and make changes in that hierarchy)
3. dbt run  (This will push all the tables created to snowflake with hierarchy = dbt_schema->tables->{tablenames})
         But we want to give the schema name as bronze -> for that we will add "+schema" variable in same files as we add materialized
         But that will create hierarchy as = dbt_schema_bronze->tables->{tablenames}

         To remove this prefix of default schema name that we have defined while initializing the project-> use macros
         Go to google-> custom schemas in dbt

         --- to run for selected folders/files
               dbt run --select bronze

## Macros (from dbt docs)
Copy the code from custom schemas -> add that code in a sql file under macros folder with "{{ default_schema }}_ " removed

Now run -------------------> dbt run

## Macros (Custom functions)
Macros are just reusable functions that we can define one time under macros folder (After writing the code , just run dbt compile to get that function registered)

## UPSERT
UPsert is Update + Insert

- For this we just have to add unique key in config query at file level like
   {{config (materialized = 'incremental',
            unique_key = 'date_day')}}
=============== Used in silver_bookings.sql

## Metadata driven pipeline
The pipeline which has everything in a reusable format and repititive tasks are not hardcoded
-> obt.sql is an example

## EPHEMERAL
These are the piece of code that will not be added as any table/view in database, These will only run when called

## Snapshots
Applying SCD to check for updated column data in new data pull and check for update

## DBT clean
Folders that are created in target folder with each command run can be referenced by dbt like cache and can cause unexpected behaviour
so run "dbt clean" and it will clear the target folder

## Here's the view of structure of this project:
<img width="1861" height="975" alt="image" src="https://github.com/user-attachments/assets/a4e9a41e-054d-4127-89fc-a4aaacb3e0fa" />

## Here's how the structure look in Snowflake
<img width="1916" height="867" alt="image" src="https://github.com/user-attachments/assets/6c465001-e357-40c7-a221-976cbcef1cc4" />

