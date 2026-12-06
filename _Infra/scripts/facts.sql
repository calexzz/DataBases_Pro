do $$
begin

-- ddl
begin
	drop table if exists fact_purchases;
	drop sequence if exists seq_fact_purchases;
	
	create sequence seq_fact_purchases;
	
	create table fact_purchases
	(
		id bigint primary key default nextval('public.seq_fact_purchases'),
		product_id bigint,
		size_id bigint,
		category_group_id bigint,
		vendor_id bigint,
		quantity decimal(10,4),
		amount decimal(14,2),
		date_add timestamp default now(),
		time_id bigint
	);
end;

-- связи
begin
	alter table fact_purchases add constraint fk_fact_purchases_product
	foreign key (product_id) references dim_product(id);
	
	alter table fact_purchases add constraint fk_fact_purchases_size
	foreign key (size_id) references dim_ranges(id);
	
	alter table fact_purchases add constraint fk_fact_purchases_category_group
	foreign key (category_group_id) references dim_category(id);
	
	alter table fact_purchases add constraint fk_fact_purchases_vendor
	foreign key (vendor_id) references dim_vendors(id);
	
	alter table fact_purchases add constraint fk_fact_purchases_time
	foreign key (time_id) references dim_time(id);
end;

-- комментарии
begin
	comment on sequence seq_fact_purchases is 'Счётчик для таблицы fact_purchases';
	comment on table fact_purchases is 'Факты закупок';
	
	comment on column fact_purchases.id is 'Код';
	comment on column fact_purchases.product_id is 'Код номенклатуры';
	comment on column fact_purchases.size_id is 'Код единицы измерения';
	comment on column fact_purchases.category_group_id is 'Код группы номенклатуры';
	comment on column fact_purchases.vendor_id is 'Код поставщика';
	comment on column fact_purchases.quantity is 'Количество';
	comment on column fact_purchases.amount is 'Сумма';
	comment on column fact_purchases.date_add is 'Дата вставки';
	comment on column fact_purchases.time_id is 'Код временного отрезка';
	
	comment on constraint fk_fact_purchases_product on fact_purchases is 'Связь с ресурсом "Номенклатура"';
	comment on constraint fk_fact_purchases_size on fact_purchases is 'Связь с ресурсом "Единицы измерения"';
	comment on constraint fk_fact_purchases_vendor on fact_purchases is 'Связь с ресурсом "Поставщики"';
	comment on constraint fk_fact_purchases_category_group on fact_purchases is 'Связь с ресурсом "Категории"';
	comment on constraint fk_fact_purchases_time on fact_purchases is 'Связь с ресурсом "Время"';
end;
end $$;

-- select * from fact_purchases;