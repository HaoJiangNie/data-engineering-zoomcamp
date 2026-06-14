CREATE OR REPLACE EXTERNAL TABLE `mikata-dez.homework.external_yellow_tripdata_2024`
OPTIONS (
  format = 'PARQUET',
  uris = ['gs://mikata-learning-dez/yellow_tripdata_2024/yellow_tripdata_2024-*.parquet']
);