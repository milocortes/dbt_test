{% macro split_name(column, part) %}
    SPLIT_PART({{ column }}, ' ', {{ part }})
{% endmacro %}