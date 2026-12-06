-- единицы измерения
select id, sizeid as name,
portionrate as factor from [size]

select 'insert into dim_ranges(external_id, name, factor) values (''' 
+ cast(id as varchar(max)) + ''',''' 
+ [sizeid] + ''','''
+ cast(portionrate as varchar(max)) + ''');' 
as [sql]
from [size]

-- категории
select * from
(
select id, description as name, 
    case when coalesce(ParentID,0) = 0 
        then null else parentId end as parent_id 
            from category
) t1
order by parent_id, name

select 'insert into dim_category(external_id, name, parent_id) values (''' 
+ cast(id as varchar(max)) + ''',''' 
+ [description] + ''','''
+ cast(ParentID as varchar(max)) + ''');' 
as [sql]
from [category]

-- поставщики
select * from
(
    select id, clientid as name, 
    clientgroup as parent_id,
    t2.[description] as parent_name
    from vendors t1
    inner join vendorgroup t2 on t1.clientgroup = t2.vendorgroupid
) as t1 order by parent_id

select 'insert into dim_vendors(external_id, name, parent_id, parent_name) values (''' 
+ cast(id as varchar(max)) + ''',''' 
+ [clientid] + ''','''
+ cast(clientgroup as varchar(max)) + ''','''
+ cast(t2.[description] as varchar(max)) + ''');' 
as [sql]
from [vendors] t1
inner join vendorgroup t2 on t1.clientgroup = t2.vendorgroupid

-- продукты 
select * from (
    select t1.id, t1.[description] as product_name, 
    t1.CategoryID, t2.[description] as category_name
    from product t1
    inner join category t2 on t1.CategoryID = t2.id
) as t order by id

select 'insert into dim_product(external_id, product_name, category_id, category_name) values (''' 
+ cast(t1.id as varchar(max)) + ''',''' 
+ cast(t1.[description] as varchar(max)) + ''','''
+ cast(t1.CategoryID as varchar(max)) + ''','''
+ cast(t2.[description] as varchar(max)) + ''');' 
as [sql]
from [product] t1
inner join category t2 on t1.CategoryID = t2.id
inner join size t3 on t1.SizeID = t3.ID

-- сотрудники
select personid, concat_ws(' ', lastname, firstname, middlename) as fullname from personnel

select 'insert into dim_personnel(external_id, fullname) values (''' 
+ cast(personid as varchar(max)) + ''','''
+ cast(concat_ws(' ', lastname, firstname, middlename) as varchar(max)) + ''');' 
as [sql]
from personnel

-- склад
select id, CompanyID, description from storages;

select 'insert into dim_storage(external_id, company_id, name) values (''' 
+ cast(t1.ID as varchar(max)) + ''','''
+ cast(t1.CompanyID as varchar(max)) + ''','''
+ cast(t1.[description] as varchar(max)) + ''');' 
as [sql]
from storages t1

-- должности
select 'insert into dim_jobs(external_id, job_title) values (''' 
+ cast(JobID as varchar(max)) + ''','''
+ cast(JobTitle as varchar(max)) + ''');' 
as [sql]
from (
	select distinct JobID, JobTitle
    from vw_BarnetPortal_ExportList
    where PreviewGroupType = 'Cash'
    and PaymentTypeID in (386, 387)
    and JobID <> 0
    and JobTitle <> ''
) t