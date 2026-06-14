CREATE OR REPLACE EXTERNAL TABLE `mikata-dez.zoomcamp.fhv_tripdata`
OPTIONS (
  format = 'CSV',
  uris = ['gs://mikata-learning-dez/trip data/fhv_tripdata_2019-*.csv']
);


SELECT count(*) FROM `mikata-dez.zoomcamp.fhv_tripdata`;


SELECT COUNT(DISTINCT(dispatching_base_num)) FROM `mikata-dez.zoomcamp.fhv_tripdata`;


CREATE OR REPLACE TABLE `mikata-dez.zoomcamp.fhv_nonpartitioned_tripdata`
AS SELECT * FROM `mikata-dez.zoomcamp.fhv_tripdata`;

CREATE OR REPLACE TABLE `mikata-dez.zoomcamp.fhv_partitioned_tripdata`
PARTITION BY DATE(dropoff_datetime)
CLUSTER BY dispatching_base_num AS (
  SELECT * FROM `mikata-dez.zoomcamp.fhv_tripdata`
);

SELECT count(*) FROM  `mikata-dez.zoomcamp.fhv_nonpartitioned_tripdata`
WHERE DATE(dropoff_datetime) BETWEEN '2019-01-01' AND '2019-03-31'
  AND dispatching_base_num IN ('B00987', 'B02279', 'B02060');


SELECT count(*) FROM `mikata-dez.zoomcamp.fhv_partitioned_tripdata`
WHERE DATE(dropoff_datetime) BETWEEN '2019-01-01' AND '2019-03-31'
  AND dispatching_base_num IN ('B00987', 'B02279', 'B02060');
