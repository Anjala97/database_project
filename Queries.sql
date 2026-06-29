--TaskD1. Here we have to list the country that has more than average number of people taking vaccines in each observation day.
 
SELECT
    c.loc_name  'Countrys Name (CN)',
    t.Total_vaccination  'Total Vaccinations (upto date)',
    d.Daily_vaccinations  'Daily Vaccinations',
    t.Date AS 'Date'
FROM
    C_vaccine_info t
JOIN
    Location c ON t.iso_code = c.iso_code
JOIN Vaccinations d ON t.iso_code = d.iso_code
and t.date = d.Date
WHERE
    t.Total_vaccination > (
        SELECT AVG(Total_vaccination)
        FROM C_vaccine_info
        WHERE Date = t.Date
    )
ORDER BY
    t.Date, c.loc_name;
    
--Task D2.here we can find the countries with more than the average cumulative numbers of COVID-19 doses administered by 
--each country (Note: the result may include multiple countries or a single country). Produces a result set 
--containing the name of each country and the cumulative number of doses administered in that country.
SELECT
    l.loc_name AS "Country Name",
    SUM(total_vaccinations) AS "Cumulative Dose"
FROM
    Vaccinations v
JOIN
    Location l ON v.iso_code = l.iso_code
GROUP BY    "Country Name"
HAVING    SUM(total_vaccinations) > (
            SELECT AVG(total_vaccinations)
            FROM Vaccinations
            )
ORDER BY    "Cumulative Dose" DESC


--TaskD3.Here we have to produce a list of countries with the vaccine types being taken in each country. For a country that has 
--taken in multiple vaccine types, the result set is required to show several tuples reporting each vaccine types in a 
--separate tuple. 

SELECT
        b.loc_name AS "Country Name",
        a.vaccines AS "Vaccine Type"
FROM    Location b
        JOIN
        location_vaccine_Info a ON b.iso_code = a.iso_code
ORDER BY  b.loc_name, a.vaccines;


--Task D.4 here there are different data sources used to produce the dataset. Produce a report showing the biggest total 
--number of vaccines administered in each country according to each data source (i.e., each unique URL). Order the 
--result set by source name that is the URL.
SELECT
        DISTINCT l.loc_name AS "Country",
        b.source_name AS "Source Name ",
        MAX(a.total_vaccinations) AS "Largest total Administered Vaccines"
FROM    Vaccinations a
        JOIN
        locationinfo b ON a.iso_code = b.iso_code
        JOIN
        Location l ON a.iso_code = l.iso_code
GROUP BY    l.loc_name, b.source_name
HAVING    MAX(a.total_vaccinations) = (
        SELECT MAX(a1.total_vaccinations)
        FROM Vaccinations a1
        WHERE a1.iso_code = a.iso_code
        )
ORDER BY    b.source_name;
