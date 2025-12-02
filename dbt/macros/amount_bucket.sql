{% macro amount_bucket(amount_column) %}
    case
        when {{ amount_column }} < 50 then 'micro'
        when {{ amount_column }} < 200 then 'small'
        when {{ amount_column }} < 500 then 'medium'
        when {{ amount_column }} < 1000 then 'large'
        else 'xlarge'
    end
{% endmacro %}


{% macro risk_level(fraud_rate_column) %}
    case
        when {{ fraud_rate_column }} >= 10 then 'HIGH'
        when {{ fraud_rate_column }} >= 5 then 'MEDIUM'
        else 'LOW'
    end
{% endmacro %}
