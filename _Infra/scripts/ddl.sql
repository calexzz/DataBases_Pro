do $$
begin

begin
	drop table if exists dim_ranges;
	drop table if exists dim_vendors;
	drop table if exists dim_category;
	drop table if exists dim_product;
	drop table if exists dim_personnel;
	drop table if exists dim_transtype;
	drop table if exists dim_storage;
	drop table if exists dim_jobs;
	drop table if exists dim_company;
	
	drop sequence if exists seq_dim_ranges;
	drop sequence if exists seq_dim_vendors;
	drop sequence if exists seq_dim_category;
	drop sequence if exists seq_dim_product;
	drop sequence if exists seq_dim_personnel;
	drop sequence if exists seq_dim_transtype;
	drop sequence if exists seq_dim_storage;
	drop sequence if exists seq_dim_jobs;
	drop sequence if exists seq_dim_company;
end;

begin
create sequence seq_dim_ranges;

-- РЕСУРСЫ единицы измерения
create table dim_ranges
(
	-- внутренний код
	id bigint primary key default nextval('public.seq_dim_ranges'),
	external_id bigint,
	name text,
	factor float,
	-- дата добавления
	date_add timestamp default now()
);

-- поставщики
create sequence seq_dim_vendors;

create table dim_vendors
(
	-- внутренний код
	id bigint primary key default nextval('public.seq_dim_vendors'),
	external_id bigint,
	name text,
	parent_id text,
	parent_name text,
	-- дата добавления
	date_add timestamp default now()
);

-- категории
create sequence seq_dim_category;

create table dim_category
(
	-- внутренний код
	id bigint primary key default nextval('public.seq_dim_category'),
	external_id bigint,
	name text,
	parent_id text,
	-- дата добавления
	date_add timestamp default now()
);

-- продукты 
create sequence seq_dim_product;

create table dim_product
(
	-- внутренний код
	id bigint primary key default nextval('public.seq_dim_product'),
	external_id bigint,
	product_name text,
	category_id bigint,
	category_name text,
	-- дата добавления
	date_add timestamp default now()
);

-- сотрудники
create sequence seq_dim_personnel;

create table dim_personnel
(
	-- внутренний код
	id bigint primary key default nextval('public.seq_dim_personnel'),
	external_id bigint,
	fullname text,
	-- дата добавления
	date_add timestamp default now()
);

-- склад
create sequence seq_dim_storage;

create table dim_storage
(
	-- внутренний код
	id bigint primary key default nextval('public.seq_dim_storage'),
	external_id bigint,
	company_id bigint,
	name text,
	-- дата добавления
	date_add timestamp default now()
);
end;

-- Должности
begin
	create sequence seq_dim_jobs;
	
	create table dim_jobs
	(
		id bigint primary key default nextval('public.seq_dim_jobs'),
		external_id bigint not null,
		job_title text not null,
		-- дата добавления
		date_add timestamp default now()
	);

	comment on sequence seq_dim_jobs is 'Счётчик для таблицы dim_jobs';
	comment on table dim_jobs is 'Ресурс должности';
	comment on column dim_jobs.id is 'Код';
	comment on column dim_jobs.external_id is 'Внешний код должности';
	comment on column dim_jobs.job_title is 'Название должности';
	comment on column dim_jobs.date_add is 'Дата вставки';
end;

-- Компании
begin
	create sequence seq_dim_company;
	
	create table dim_company
	(
		id bigint primary key default nextval('public.seq_dim_company'),
		external_id bigint not null,
		company_name text not null,
		-- дата добавления
		date_add timestamp default now()
	);

	comment on sequence seq_dim_company is 'Счётчик для таблицы dim_company';
	comment on table dim_company is 'Ресурс компании';
	comment on column dim_company.id is 'Код';
	comment on column dim_company.external_id is 'Внешний код компании';
	comment on column dim_company.company_name is 'Название компании';
	comment on column dim_company.date_add is 'Дата вставки';
end;

end $$;