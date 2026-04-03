select
    order_id,
    sales,
    order_value_band
from {{ ref('obt_superstore_profit_analysis') }}
where (sales >= 500 and order_value_band <> 'high_value_order')
   or (sales >= 100 and sales < 500 and order_value_band <> 'medium_value_order')
   or (sales < 100 and order_value_band <> 'low_value_order')
