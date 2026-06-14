# Module 4 中文阅读版：Analytics Engineering

> 原文：[README.md](README.md)

目标：把数据仓库中的数据转换成可分析的视图，并完成一个 [dbt 项目](taxi_rides_ny/)。

## 前置要求

前置条件取决于你选择的环境。

### 云端方案：BigQuery

你需要完成 [Module 3：Data Warehouse](../03-data-warehouse/)，并具备：

- 已启用 BigQuery 的 GCP 项目
- 具有 BigQuery 权限的 service account
- 已加载到 BigQuery 的 NYC taxi 数据，包含 2019 到 2020 年 yellow 和 green taxi 数据

### 本地方案：DuckDB

不需要前置条件。本地安装指南会带你下载并加载数据。

> 注意：本模块专注于 2019 到 2020 年的 yellow 和 green taxi 数据。即使 Module 3 中可能包含 FHV 数据，本 dbt 项目也不会使用它。

## 设置环境

选择一种安装路径：

### [本地安装](setup/local_setup.md)

- **技术栈**：DuckDB + dbt Core
- **成本**：免费
- [开始](setup/local_setup.md)

### [云端安装](setup/cloud_setup.md)

- **技术栈**：BigQuery + dbt Cloud
- **成本**：dbt Cloud Developer 有免费层，BigQuery 成本取决于用量
- **要求**：已完成 Module 3，并且 BigQuery 中已有数据
- [开始](setup/cloud_setup.md)

## 内容

本模块视频覆盖：

- Analytics Engineering 简介
- 数据建模简介
- 什么是 dbt
- dbt Core 和 dbt Cloud 的区别
- 项目设置：BigQuery + dbt Platform，或 DuckDB + dbt Core
- dbt 项目结构
- dbt Sources
- dbt Models
- Seeds 和 Macros
- dbt Tests
- 文档
- dbt Packages
- dbt Commands

## 故障排查

- [DuckDB Troubleshooting Guide](setup/duckdb_troubleshooting.md)：如果使用 DuckDB 执行 `dbt build` 时遇到内存不足问题，可以先看这里。

## 额外资源

如果上面的视频一开始看起来信息量太大，建议先完成 [dbt Fundamentals](https://learn.getdbt.com/courses/dbt-fundamentals) 课程，再回来看本模块。它会补齐本模块需要的核心概念。

## SQL 复习

本模块作业大量使用 window functions 和 CTE。如果需要复习，可以参考：

- [SQL refresher](refreshers/SQL.md)

## 作业

- [2026 作业](../cohorts/2026/04-analytics-engineering/homework.md)

## 社区笔记

原文 Community notes 部分包含往届 slides、学习笔记、dbt 设置教程、转录稿和博客。建议先完成本模块项目，再用这些材料查漏补缺。
