## 课程项目中文阅读版

> 原文：[README.md](README.md)

[Projects how-to 视频](https://www.youtube.com/watch?v=BL0E8xO8OnE)

## 目标

项目目标是使用课程中学到的内容，构建一条端到端数据管道。

## 问题陈述

你需要选择一个感兴趣的数据集，并开发一个至少包含两个图表/卡片的 dashboard。项目应包括：

- 选择数据集，参考 [Datasets](#datasets)
- 创建处理该数据集并写入 data lake 的管道
- 创建从 data lake 移动数据到 data warehouse 的管道
- 在 data warehouse 中转换数据，为 dashboard 做准备
- 构建 dashboard 展示数据

## 不能使用的数据集

NYC taxi 数据集已经在课程模块和作业中大量使用，因此最终项目不能使用它。请选择其他数据集。

## 数据管道

首先需要决定你的管道是 **stream** 还是 **batch**：

- **Stream**：如果你想实时消费数据并写入 data lake
- **Batch**：如果你想按固定周期运行，例如每小时或每天

## 技术选型

不需要只使用课程中讲过的技术，也可以使用替代方案：

- **Cloud**：AWS、GCP、Azure 等
- **Infrastructure as Code**：Terraform、Pulumi、CloudFormation 等
- **Workflow orchestration**：Airflow、Prefect、Luigi 等
- **Data Warehouse**：BigQuery、Snowflake、Redshift 等
- **Batch processing**：Spark、Flink、AWS Batch 等
- **Stream processing**：Kafka、Pulsar、Kinesis 等

如果使用课程没有覆盖的工具，需要解释该工具的作用。

如果不确定工具选择，可以在 Slack 中提问。

## Dashboard

可以使用课程中展示过的 Looker Studio 或 Streamlit，也可以使用其他 BI 工具。若使用其他工具，请说明，并确保同学可以访问 dashboard。

Dashboard 至少应包含两个 tile。建议包含：

- 一个展示分类数据分布的图
- 一个展示数据随时间变化的图

图表需要易懂，并加入必要的标题和说明。

## 同学互评

> 重要：项目评估使用 peer reviewing。你需要评审 3 个同学的项目才能获得项目分数。每完成一个额外评审，可以获得额外分数。

## 评分标准

### Problem description

- 0 分：没有描述问题
- 2 分：描述了问题，但过短或不清楚
- 4 分：问题描述清楚，能看出项目要解决什么问题

### Cloud

- 0 分：没有使用云，所有内容只在本地运行
- 2 分：项目在云端开发
- 4 分：项目在云端开发，并使用 IaC 工具

### Data ingestion

选择 batch 或 stream。

Batch / Workflow orchestration：

- 0 分：没有 workflow orchestration
- 2 分：部分步骤被编排，部分步骤手动执行
- 4 分：端到端 pipeline，有多个 DAG 步骤，并把数据上传到 data lake

Stream：

- 0 分：没有流处理系统，例如 Kafka、Pulsar 等
- 2 分：一个简单 pipeline，包含一个 producer 和一个 consumer
- 4 分：使用 consumer/producer 和流处理技术，例如 Kafka Streams、Spark Streaming、Flink 等

### Data warehouse

- 0 分：没有使用 DWH
- 2 分：在 DWH 中创建了表，但没有优化
- 4 分：根据上游查询需要合理设置分区和聚簇，并给出解释

### Transformations

- 0 分：没有转换
- 2 分：简单 SQL 转换，没有使用 dbt 或类似工具
- 4 分：使用 dbt、Spark 或类似技术定义转换

### Dashboard

- 0 分：没有 dashboard
- 2 分：dashboard 有 1 个 tile
- 4 分：dashboard 有 2 个 tile

### Reproducibility

- 0 分：完全没有运行说明
- 2 分：有部分说明，但不完整
- 4 分：说明清楚，容易运行，代码可用

> 注意：强烈建议为项目创建一个新的仓库，而不是放在现有仓库里面。仓库名应有意义，例如 "Quake Analytics Dashboard" 或 "Bike Data Insights"。README 中尽量写清楚细节。这样不仅方便展示给潜在雇主，也更容易被收录到 Projects Gallery App。如果 README 为空或信息太少，可能会按评分标准扣分。

## Going the extra mile（可选）

以下内容课程不覆盖，也不参与评分，但能显著提升项目质量：

- 添加测试
- 使用 `make`
- 添加 CI/CD pipeline

如果打算把项目放进作品集，这些额外能力会让项目更突出。

## 来自互评者的建议

这些建议来自评审过多个项目的同学，能帮助你避免常见问题：

- 提交前从干净 clone 测试自己的仓库。不要引用未提交的文件或目录。
- 不要硬编码本地路径或个人 cloud project ID，使用环境变量。
- 处理外部 API 失败。如果脚本从 URL 拉数据，需要优雅处理 404 或 500。
- 提交前至少运行一次 `docker compose up`，避免配置语法错误导致容器无法启动。
- README 要和代码保持一致。检查 docker-compose、`.env.example`、端口和目录路径是否一致。
- 如果 dbt 项目使用外部 packages，确保某处执行了 `dbt deps`。

## 作弊和抄袭

任何形式的抄袭都不允许，包括：

- 直接或部分拿别人的 notebooks 和项目作为 capstone project
- 重复使用自己在其他课程或 bootcamp 中完成的项目
- 重复使用 ML Zoomcamp 的 midterm project
- 重复使用往届 ML Zoomcamp 项目

违反这些规则会导致项目得 0 分。

## 资源

### Datasets

可选数据集参考：[datasets](datasets.md)

### Helpful Links

原文列出了 Airflow 测试、CI/CD、Terraform CD、Spark + Airflow 等资料链接。做项目时可以按技术栈回到原文查阅。

### Projects Gallery

社区项目集合展示了不同主题、工具和实现方式的项目。你可以参考别人如何处理真实数据问题、组织代码和展示结果。

[Projects Gallery App](https://datatalksclub-projects.streamlit.app/)

### 往届项目

- [2023 Projects](../cohorts/2023/project.md)
- [2022 Projects](../cohorts/2022/project.md)

