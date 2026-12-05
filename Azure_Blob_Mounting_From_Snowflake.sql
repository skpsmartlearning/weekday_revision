create database snoflake_demo

use database snoflake_demo

create or replace storage integration azure_demo_integration1
TYPE = External_Stage
storage_provider = Azure
Enabled = TRUE
Azure_Tenant_Id = '20a26aec-a0a5-49e9-871d-cd1c88a471f5'
Storage_allowed_Locations = ('azure://skpb37blob.blob.core.windows.net/snowflakedemo/')

desc storage integration azure_demo_integration1

create or replace file format snoflake_demo.public.fileformat_azure
Type = CSV
Field_Delimiter = ','
Skip_Header = 1

create or replace stage snoflake_demo.public.stage_table_azure
Storage_Integration = azure_demo_integration1
URL = 'azure://skpb37blob.blob.core.windows.net/snowflakedemo/'
File_Format = fileformat_azure

List @snoflake_demo.public.stage_table_azure

select $1,$2,$3,$4,$5,$6,$7 from @snoflake_demo.public.stage_table_azure

CREATE or REPLACE table snoflake_demo.public.FinalOfficeData
(
    employee_id varchar,
    employee_name varchar,
    department varchar,
    state varchar,
    salary number(6,0),
    age number(6,0),
    bonus number(6,0)
)

select * from snoflake_demo.public.FinalOfficeData

copy into snoflake_demo.public.FinalOfficeData from @snoflake_demo.public.stage_table_azure
