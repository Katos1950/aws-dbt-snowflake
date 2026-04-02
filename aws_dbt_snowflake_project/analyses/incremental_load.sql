{% set increment_flag = 1 %}
{% set increment_col = 'CREATED_AT' %}

SELECT * FROM {{source('staging','bookings')}}

{% if increment_flag == 1%}
    WHERE {{increment_col}} > (SELECT COALESCE(MAX({{increment_col}}), '1900-01-01') FROM {{ref('bronze_bookings')}}) 
{% endif%}