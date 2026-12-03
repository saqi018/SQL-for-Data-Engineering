-- String Functions: CONCAT, SUBSTRING, UPPER, LOWER, REPLACE

SELECT
        UPPER(emp_name) AS upper_name, -- use for latter to upper case
        CONCAT(emp_name, ' ( ', city,' )' ) AS emp_info, -- to concat column(plus to or more column)
        UPPER(SUBSTRING(city, 1, 3)) AS city_code, --  to remove or cat same latter from words ( Always start from 1 index)
        REPLACE(phone_number, '-', '') AS Clean_Number -- to replace same latter from words
from employees