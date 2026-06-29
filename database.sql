-- Creating the Location table
CREATE TABLE IF NOT EXISTS Location (
    iso_code TEXT PRIMARY KEY,
    loc_name TEXT
);

-- Creating the C_vaccine_info table
CREATE TABLE IF NOT EXISTS C_vaccine_info (
    iso_code TEXT,
    Date DATE,
    Total_vaccination INTEGER,
    People_vaccinated INTEGER,
    People_fully_vaccinated INTEGER,
    Total_boosters INTEGER,
    Source_URL TEXT,
    PRIMARY KEY (iso_code, Date),
    FOREIGN KEY (iso_code) REFERENCES Location(iso_code)
);
--creating the C_vaccine_dateinfo table
CREATE TABLE IF NOT EXISTS C_vaccine_dateinfo (
iso_code TEXT,
Date DATE,
Vaccine TEXT,
PRIMARY KEY (iso_code, Date, Vaccine),
FOREIGN KEY (iso_code,Date) REFERENCES Country_vaccine_details(iso_code,Date)
);
-- Creating the Vaccinations_by_manufacturer table
CREATE TABLE IF NOT EXISTS Vaccinations_by_manufacturer (
    iso_code TEXT,
    Date DATE,
    Vaccine TEXT,
    total_vaccinations INTEGER,
    PRIMARY KEY (iso_code, Date, Vaccine),
    FOREIGN KEY (iso_code) REFERENCES Location(iso_code)
);

-- Creating the LocationInfo table
CREATE TABLE IF NOT EXISTS LocationInfo (
    iso_code TEXT PRIMARY KEY,
    last_observation_date DATE,
    source_name TEXT,
    source_website TEXT,
    FOREIGN KEY (iso_code) REFERENCES Location(iso_code)
);

-- Creating the Location_vaccine_Info table
CREATE TABLE IF NOT EXISTS Location_vaccine_Info (
    iso_code TEXT,
    vaccines TEXT,
    PRIMARY KEY (iso_code, vaccines),
    FOREIGN KEY (iso_code) REFERENCES Location(iso_code)
);

-- Creating the Vaccination_by_age table
CREATE TABLE IF NOT EXISTS Vaccination_by_age (
    iso_code TEXT,
    Date DATE,
    Age_group TEXT,
    People_vaccinated_per_hundred REAL,
    People_fully_vaccinated_per_hundred REAL,
    People_with_booster_per_hundred REAL,
    PRIMARY KEY (iso_code, Date, Age_group),
    FOREIGN KEY (iso_code) REFERENCES Location(iso_code)
);

-- Creating the State_info table
CREATE TABLE IF NOT EXISTS State_info (
    state_name TEXT,
    iso_code TEXT,
    Date DATE,
    Total_vaccinations INTEGER,
    Daily_vaccinations INTEGER,
    People_vaccinated INTEGER,
    People_fully_vaccinated INTEGER,
    Total_distributed INTEGER,
    Total_boosters INTEGER,
    Total_population INTEGER,
    PRIMARY KEY (state_name, iso_code, Date),
    FOREIGN KEY (iso_code) REFERENCES Location(iso_code)
);

-- Creating the Vaccinations table
CREATE TABLE IF NOT EXISTS Vaccinations (
    iso_code TEXT,
    Date DATE,
    Total_vaccinations INTEGER,
    Daily_vaccinations INTEGER,
    People_vaccinated INTEGER,
    People_fully_vaccinated INTEGER,
    Total_boosters INTEGER,
    daily_people_vaccinated INTEGER,
    Total_population INTEGER,
    PRIMARY KEY (iso_code, Date),
    FOREIGN KEY (iso_code) REFERENCES Location(iso_code)
);
