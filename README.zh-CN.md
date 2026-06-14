# Data Engineering Zoomcamp 中文阅读版

> 原文：[README.md](README.md)

Data Engineering Zoomcamp 是 DataTalks.Club 提供的免费数据工程基础课程。课程通过从零构建端到端数据管道，帮助你掌握数据工程常用工具、云平台、编排、仓库建模、批处理、流处理和最终项目实践。

## 如何报名

### 2026 Cohort

- **开始时间**：2026 年 1 月 12 日
- **报名入口**：[Sign up](https://airtable.com/shr6oVXeQvSI5HuWD)

### 自学方式

所有课程材料都可以免费自学。建议按以下顺序进行：

1. 观看课程视频。
2. 加入 [DataTalks.Club Slack 社区](https://datatalks.club/slack.html)。
3. 遇到问题时参考 [FAQ](https://datatalks.club/faq/data-engineering-zoomcamp.html)。

## 课程概览

这门课由多个模块、动手 workshop 和最终项目组成。学习目标是搭建一条真实的数据工程管道，而不是只看概念。

### 前置要求

建议你具备：

- 基础编程经验
- SQL 基础
- Python 经验会有帮助，但不是硬性要求

不需要有数据工程工作经验。

## 模块

### [Module 1：容器化与基础设施即代码](01-docker-terraform/)

- GCP 简介
- Docker 与 Docker Compose
- 使用 Docker 运行 PostgreSQL
- 使用 Terraform 搭建基础设施
- 作业

### [Module 2：工作流编排](02-workflow-orchestration/)

- 数据湖与工作流编排
- 使用 Kestra 做工作流编排
- 作业

### [Workshop 1：数据摄取](cohorts/2026/workshops/dlt.md)

- 读取 API 与管道扩展性
- 数据规范化与增量加载
- 作业

### [Module 3：数据仓库](03-data-warehouse/)

- BigQuery 入门
- 分区、聚簇与最佳实践
- BigQuery 中的机器学习

### [Module 4：分析工程](04-analytics-engineering/)

- Analytics Engineering 与数据建模
- 使用 dbt 结合 DuckDB 和 BigQuery
- 测试、文档与部署

### [Module 5：数据平台](05-data-platforms/)

- 使用 Bruin 构建端到端数据管道
- 数据摄取、转换和质量检查
- 部署到云端 BigQuery

### [Module 6：批处理](06-batch/)

- Apache Spark 入门
- DataFrames 与 SQL
- GroupBy 和 Join 的内部机制

### [Module 7：流处理](07-streaming/)

- Kafka 入门
- Kafka Streams 与 KSQL
- 使用 Avro 做 Schema 管理

### [最终项目](projects/)

- 使用课程中学到的概念完成真实数据项目
- 通过同学互评获得反馈

## 社区与支持

主要交流渠道是 DataTalks.Club Slack 的 `#course-data-engineering` 频道：

- [加入 Slack](https://datatalks.club/slack.html)
- [课程频道](https://app.slack.com/client/T01ATQK62F8/C01FABYF2RG)
- [提问指南](asking-questions.md)
- [社区准则](https://datatalks.club/slack/guidelines.html)

## 讲师

当前讲师包括 Alexey Grigorev、Michael Shoemaker、Will Russell、Anna Geller、Juan Manuel Perafan 和 Arsalan Noorafkan。原文中也列出了往届讲师名单。

## 赞助与支持

课程感谢 Kestra、Bruin、dltHub 等赞助方和支持方。更多信息见原文赞助部分。

## 关于 DataTalks.Club

[DataTalks.Club](https://datatalks.club/) 是一个全球数据学习社区，主要活动在 Slack 上进行，也会组织线上活动、免费课程和社区项目。

常用链接：

- [网站](https://datatalks.club/)
- [Slack 社区](https://datatalks.club/slack.html)
- [Newsletter](https://us19.campaign-archive.com/home/?u=0d7822ab98152f5afc118c176&id=97178021aa)
- [活动列表](http://lu.ma/dtc-events)
- [YouTube](https://www.youtube.com/@DataTalksClub/featured)
- [GitHub](https://github.com/DataTalksClub)
- [LinkedIn](https://www.linkedin.com/company/datatalks-club/)
- [Twitter](https://twitter.com/DataTalksClub)

