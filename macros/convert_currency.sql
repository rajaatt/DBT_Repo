{% macro convert_to_eur(column_name, exchange_rate=0.92) %}
    
    ROUND({{ column_name }} * {{ exchange_rate }}, 2)

{% endmacro %}