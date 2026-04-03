select
    order_id,
    sales,
    quantity,
    discount
from {{ ref('stg_superstore_raw') }}
where sales < 0
   or quantity <= 0
   or discount < 0
   or discount > 1
