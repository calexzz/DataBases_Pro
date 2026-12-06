do $$
begin
	begin
		drop table if exists fact_sales;
		drop table if exists fact_personnel;
	
		drop sequence if exists seq_fact_sales;
		drop sequence if exists seq_fact_personnel;
	end;

	-- Факты по продажам
	begin
		create sequence seq_fact_sales;
		comment on sequence seq_fact_sales is 'Счётчик для таблицы fact_sales';
		
		create table fact_sales
		(
			id bigint primary key default nextval('public.seq_fact_sales'),
			company_id bigint not null,
			storage_id bigint not null,
			product_id bigint not null,
			category_group_id bigint not null,
			employee_id bigint not null,
			size_id bigint not null,
			quantity decimal(10,4) not null,
			amount decimal(14,2) not null,
			time_id bigint not null
		);
		comment on table fact_sales is 'Факты продаж';
		comment on column fact_sales.id is 'Код';
		comment on column fact_sales.company_id is 'Код компании';
		comment on column fact_sales.storage_id is 'Код склада';
		comment on column fact_sales.product_id is 'Код номенклатуры';
		comment on column fact_sales.category_group_id is 'Код группы номенклатуры';
		comment on column fact_sales.employee_id is 'Код сотрудника';
		comment on column fact_sales.size_id is 'Код единицы измерения';
		comment on column fact_sales.quantity is 'Количество';
		comment on column fact_sales.amount is 'Сумма';
		comment on column fact_sales.time_id is 'Код временного отрезка';
	end;

	begin
		alter table fact_sales add constraint fk_fact_sales_company
			foreign key (company_id) references dim_company(id);
			
		alter table fact_sales add constraint fk_fact_sales_storage
			foreign key (storage_id) references dim_storage(id);
			
		alter table fact_sales add constraint fk_fact_sales_product
			foreign key (product_id) references dim_product(id);
			
		alter table fact_sales add constraint fk_fact_sales_category_group
			foreign key (category_group_id) references dim_category(id);
			
		alter table fact_sales add constraint fk_fact_sales_employee
			foreign key (employee_id) references dim_personnel(id);
			
		alter table fact_sales add constraint fk_fact_sales_size
			foreign key (size_id) references dim_ranges(id);
			
		alter table fact_sales add constraint fk_fact_sales_time
			foreign key (time_id) references dim_time(id);
	
		comment on constraint fk_fact_sales_company on fact_sales is 'Связь с ресурсом "Компании"';
		comment on constraint fk_fact_sales_storage on fact_sales is 'Связь с ресурсом "Склады"';
		comment on constraint fk_fact_sales_product on fact_sales is 'Связь с ресурсом "Номенклатура"';
		comment on constraint fk_fact_sales_category_group on fact_sales is 'Связь с ресурсом "Категории"';
		comment on constraint fk_fact_sales_employee on fact_sales is 'Связь с ресурсом "Персонал"';
		comment on constraint fk_fact_sales_size on fact_sales is 'Связь с ресурсом "Единицы измерения"';
		comment on constraint fk_fact_sales_time on fact_sales is 'Связь с ресурсом "Время"';
	end;

	-- Факты по персоналу
	begin
		create sequence seq_fact_personnel;
		comment on sequence seq_fact_personnel is 'Счётчик для таблицы fact_personnel';
		
		create table fact_personnel
		(
			id bigint primary key default nextval('public.seq_fact_personnel'),
			employee_id bigint not null,
			job_id bigint not null,
			working_hours decimal(18,2) not null,
			amount decimal(14,2) not null,
			time_id bigint not null
		);

		comment on table fact_personnel is 'Факты персонала';
		comment on column fact_personnel.id is 'Код';
		comment on column fact_personnel.employee_id is 'Код сотрудника';
		comment on column fact_personnel.job_id is 'Код должности';
		comment on column fact_personnel.working_hours is 'Количество отработанных часов';
		comment on column fact_personnel.amount is 'Сумма выплаченной зарплаты';
		comment on column fact_personnel.time_id is 'Код временного отрезка';
	end;

	begin
		alter table fact_personnel add constraint fk_fact_personnel_employee
			foreign key (employee_id) references dim_personnel(id);
			
		alter table fact_personnel add constraint fk_fact_personnel_job
			foreign key (job_id) references dim_jobs(id);

		alter table fact_personnel add constraint fk_fact_personnel_time
			foreign key (time_id) references dim_time(id);

		comment on constraint fk_fact_personnel_employee on fact_personnel is 'Связь с ресурсом "Персонал"';
		comment on constraint fk_fact_personnel_job on fact_personnel is 'Связь с ресурсом "Должности"';
		comment on constraint fk_fact_personnel_time on fact_personnel is 'Связь с ресурсом "Время"';
	end;

end $$;