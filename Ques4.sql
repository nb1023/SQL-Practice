SET @today_date = '2022-01-01';
SET @n = 3;

SELECT DATE_ADD(
    @today_date,
    INTERVAL (
        7 * (@n - 1)
        + (6 - WEEKDAY(@today_date) + 7) % 7
    ) DAY
) AS result;