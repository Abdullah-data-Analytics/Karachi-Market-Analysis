select
	monthname(daily_rates) as Month,
    round(avg(Dollar_price),2) as avg_usd,
    round(avg(pixel_7a),1) as pixel_score,
    round(avg(iphone_15),1) as iphone_score,
    round(avg(samsung_s24),1) as samsung_score
from master_market_data
group by year(daily_rates) , month(daily_rates), month
order by year(daily_rates) , month(daily_rates);