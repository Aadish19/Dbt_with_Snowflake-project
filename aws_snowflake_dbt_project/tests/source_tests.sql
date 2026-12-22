{{ config(severity = 'error') }}


SELECT 1
FROM {{ source('staging','bookings') }} AS bookings
where BOOKING_AMOUNT < 0