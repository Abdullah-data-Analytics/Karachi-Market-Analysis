create or replace view master_market_data as
select 
	u.date_val as Daily_Rates,
    u.usd_rate as Dollar_price,
    t.pixel_7a,
    t.iphone_15,
    t.samsung_s24
from usd_rates u 
left join mobile_trends t on t.time = (
	select max(time)
	from mobile_trends
	where time <= u.date_val
);

