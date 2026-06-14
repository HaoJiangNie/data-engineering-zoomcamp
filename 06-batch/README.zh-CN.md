# Module 6 中文阅读版：Batch Processing

> 原文：[README.md](README.md)

## 6.1 介绍

本模块介绍批处理，以及 Apache Spark 在批处理场景中的使用。

视频：

- 6.1.1 Introduction to Batch Processing
- 6.1.2 Introduction to Spark

## 6.2 安装

按照 [setup/](setup/) 中对应系统的说明安装 Spark：

- [Windows](setup/windows.md)
- [Linux](setup/linux.md)
- [MacOS](setup/macos.md)

可选视频：在 Linux 上安装 Spark。

如果本地安装不顺利，也可以在 Google Colab 中运行 Spark。

> 注意：课程建议优先花时间配置本地环境，不要一开始就跳到 Colab。这样更接近真实开发体验。

补充链接：

- [Google Colab Instructions](https://medium.com/gitconnected/launch-spark-on-google-colab-and-connect-to-sparkui-342cad19b304)
- [Google Colab Starter Notebook](https://github.com/aaalexlit/medium_articles/blob/main/Spark_in_Colab.ipynb)

## 6.3 Spark SQL 与 DataFrames

本节进入 PySpark 和 Spark DataFrame 的实际使用。

视频内容：

- 6.3.1 First Look at Spark/PySpark
- 6.3.2 Spark Dataframes
- 6.3.3 可选：准备 Yellow 和 Green Taxi 数据
- 6.3.4 SQL with Spark

准备数据的脚本：

- [download_data.sh](code/download_data.sh)

> 注意：除了用 pandas 推断 CSV schema，也可以在 Spark 读取文件时设置 `inferSchema` 为 `true`。

## 6.4 Spark 内部机制

本节帮助理解 Spark 集群和常见操作背后的执行机制。

视频内容：

- 6.4.1 Anatomy of a Spark Cluster
- 6.4.2 GroupBy in Spark
- 6.4.3 Joins in Spark

## 6.5 可选：RDD

RDD 是 Spark 更底层的抽象。本节可选，适合想理解 Spark 基础执行模型的同学。

视频内容：

- 6.5.1 Operations on Spark RDDs
- 6.5.2 Spark RDD mapPartition

## 6.6 在云端运行 Spark

本节介绍 Spark 与云服务的结合。

视频内容：

- 6.6.1 连接 Google Cloud Storage
- 6.6.2 创建本地 Spark Cluster
- 6.6.3 设置 Dataproc Cluster
- 6.6.4 将 Spark 连接到 BigQuery

## 作业

- [2026 作业](../cohorts/2026/06-batch/homework.md)

## 社区笔记

原文 Community notes 部分包含往届学员关于 Spark 安装、批处理、Docker Compose、Windows/MacOS 环境和 Dataproc 的笔记。遇到环境问题时尤其值得参考。

