USE olist_database;

LOAD DATA LOCAL INFILE 'D:/Olist Project/datasets/cleaned_datasets/geolocation_cleaned.csv'
INTO TABLE geolocation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
);

SELECT COUNT(*) AS total_rows FROM olist_database.geolocation; # 720370


SELECT * FROM olist_database.geolocation;
