# Module 2 中文阅读版：Workflow Orchestration

> 原文：[README.md](README.md)

## 介绍

本模块学习使用 [Kestra](https://go.kestra.io/de-zoomcamp/github) 做工作流编排。

工作流编排器可以把数据工程中的多个步骤串起来，例如抽取数据、运行转换、加载到数据库、调度定时任务、处理失败和查看日志。Kestra 使用 YAML 描述 workflow，把编排逻辑也纳入 Infrastructure as Code。

建议先按原文顺序观看视频，再结合本文档快速定位每一节要完成的内容。

## 课程结构

- 2.1 工作流编排简介
- 2.2 Kestra 入门
- 2.3 动手项目：使用 Kestra 构建 ETL 数据管道
- 2.4 Kestra 中的 ELT 管道：Google Cloud Platform
- 2.5 在 Kestra 中使用 AI 做数据工程
- 2.6 Bonus：部署到云端

## 2.1 工作流编排简介

这一节解释为什么数据工程需要 workflow orchestration。

可以把 orchestrator 理解成乐团指挥：不同工具负责不同任务，编排器负责让它们按正确顺序、依赖关系、触发条件和失败处理策略运行。

Kestra 适合本课程的原因：

- 可以用 YAML、No-code 或 AI Copilot 构建 workflow
- 提供大量插件，方便连接数据库、云服务和脚本
- 支持任意编程语言
- 支持定时触发和事件触发

资源：

- [Quickstart Guide](https://go.kestra.io/de-zoomcamp/quickstart)
- [What is an Orchestrator?](https://go.kestra.io/de-zoomcamp/what-is-an-orchestrator)

## 2.2 Kestra 入门

本节会安装 Kestra，并学习构建第一个 workflow 所需的核心概念。

启动 Kestra：

```bash
cd 02-workflow-orchestration
docker compose up -d
```

容器启动后访问：

```text
http://localhost:8080
```

关闭 Kestra：

```bash
docker compose down
```

参考配置：[docker-compose.yml](docker-compose.yml)

### Kestra 核心概念

- [Flow](https://go.kestra.io/de-zoomcamp/flow)：任务和编排逻辑的容器
- [Tasks](https://go.kestra.io/de-zoomcamp/tasks)：flow 中的步骤
- [Inputs](https://go.kestra.io/de-zoomcamp/inputs)：运行时传入的参数
- [Outputs](https://go.kestra.io/de-zoomcamp/outputs)：在任务之间传递的数据
- [Triggers](https://go.kestra.io/de-zoomcamp/triggers)：自动启动 flow 的机制
- [Execution](https://go.kestra.io/de-zoomcamp/execution)：flow 的一次具体运行
- [Variables](https://go.kestra.io/de-zoomcamp/variables)：flow 内可复用的键值
- [Plugin Defaults](https://go.kestra.io/de-zoomcamp/plugin-defaults)：给同类任务设置默认参数
- [Concurrency](https://go.kestra.io/de-zoomcamp/concurrency)：控制并发执行数量

示例 flow：

- [01_hello_world.yaml](flows/01_hello_world.yaml)：展示 input、output、trigger、变量和并发限制
- [02_python.yaml](flows/02_python.yaml)：展示如何在 Kestra 中执行 Python 代码

资源：

- [Install Kestra with Docker Compose](https://go.kestra.io/de-zoomcamp/docker-compose)
- [Tutorial](https://go.kestra.io/de-zoomcamp/tutorial)
- [Workflow Components Documentation](https://go.kestra.io/de-zoomcamp/workflow-components)
- [How-to Guide: Python](https://go.kestra.io/de-zoomcamp/python)

## 2.3 使用 Kestra 构建 ETL 数据管道

这一节开始构建 NYC Taxi 数据管道。目标是从 CSV 文件抽取 Yellow Taxi 和 Green Taxi 数据，加载到本地 Postgres，并学习调度和 backfill。

主要 flow：

- [03_getting_started_data_pipeline.yaml](flows/03_getting_started_data_pipeline.yaml)：通过 HTTP API 抽取数据，用 Python 转换，再用 DuckDB 查询
- [04_postgres_taxi.yaml](flows/04_postgres_taxi.yaml)：把 taxi CSV 数据加载到本地 Postgres
- [05_postgres_taxi_scheduled.yaml](flows/05_postgres_taxi_scheduled.yaml)：加入调度和 backfill

注意：课程使用的是 GitHub 上的 [NYC TLC CSV 数据](https://github.com/DataTalksClub/nyc-tlc-data/releases)，不是 nyc.gov 当前提供的 Parquet 数据。

资源：

- [ETL Tutorial Video](https://go.kestra.io/de-zoomcamp/etl-tutorial)
- [ETL in 3 Minutes](https://go.kestra.io/de-zoomcamp/etl-get-started)

## 2.4 Kestra 中的 ELT 管道：GCP

学会本地 ETL 后，本节把同样的数据管道迁移到 Google Cloud：

- 使用 Google Cloud Storage（GCS）作为数据湖
- 使用 BigQuery 作为数据仓库

在本地 Postgres 练习中，流程是 ETL：

- Extract：从 GitHub 抽取数据
- Transform：用 Python 转换
- Load：加载到 Postgres

在云端更常见的是 ELT：

- Extract：从 GitHub 抽取数据
- Load：先加载到 GCS 或 BigQuery
- Transform：在 BigQuery 中转换和建模

这样可以利用云端存储和计算能力处理更大的数据集。

主要 flow：

- [06_gcp_kv.yaml](flows/06_gcp_kv.yaml)：配置 GCP project、location、bucket、dataset 等 KV 值
- [07_gcp_setup.yaml](flows/07_gcp_setup.yaml)：创建 GCS bucket 和 BigQuery dataset
- [08_gcp_taxi.yaml](flows/08_gcp_taxi.yaml)：把 taxi 数据加载到 GCS 和 BigQuery
- [09_gcp_taxi_scheduled.yaml](flows/09_gcp_taxi_scheduled.yaml)：调度并 backfill 全量数据

> 警告：`GCP_CREDS` service account 是敏感信息，不要提交到 Git。

资源：

- [ETL vs ELT Video](https://go.kestra.io/de-zoomcamp/etl-vs-elt)
- [Data Warehouse 101 Video](https://go.kestra.io/de-zoomcamp/data-warehouse-101)
- [Data Lakes 101 Video](https://go.kestra.io/de-zoomcamp/data-lakes-101)
- [Set up Google Cloud Service Account in Kestra](https://go.kestra.io/de-zoomcamp/google-sa)

## 2.5 在 Kestra 中使用 AI 做数据工程

本节展示如何用 AI 加速 workflow 开发，同时强调 context engineering 的重要性。

主要内容：

- 直接让通用 ChatGPT 生成 Kestra flow 时，可能因为缺少最新上下文而生成过时语法或不存在的配置
- Kestra AI Copilot 带有 Kestra 当前插件、语法和最佳实践上下文，更适合生成可运行的 flow
- RAG（Retrieval Augmented Generation）可以把文档或 release notes 检索结果加入 prompt，减少幻觉

相关 flow：

- [10_chat_without_rag.yaml](flows/10_chat_without_rag.yaml)：不使用 RAG 的 AI 回答示例
- [11_chat_with_rag.yaml](flows/11_chat_with_rag.yaml)：使用 RAG 补充上下文的 AI 回答示例

资源：

- [AI Tools Overview](https://go.kestra.io/de-zoomcamp/ai-tools)
- [AI Copilot](https://go.kestra.io/de-zoomcamp/ai-copilot)
- [RAG Workflows](https://go.kestra.io/de-zoomcamp/rag-workflows)
- [AI Workflows](https://go.kestra.io/de-zoomcamp/ai-workflows)
- [Kestra Blueprints](https://go.kestra.io/de-zoomcamp/blueprints)

## 2.6 Bonus：部署到云端

本节是可选内容。完成本地和 GCP pipeline 后，可以把 Kestra 部署到云端，让它持续运行定时 workflow，并从 Git repository 同步 flows。

部署前要确认 workflow 中没有明文敏感信息。密钥、service account 和 API key 应放在 Secrets 或 KV Store 中。

资源：

- [Install Kestra on Google Cloud](https://go.kestra.io/de-zoomcamp/gcp-install)
- [Moving from Development to Production](https://go.kestra.io/de-zoomcamp/dev-to-prod)
- [Using Git in Kestra](https://go.kestra.io/de-zoomcamp/git)
- [Deploy Flows with GitHub Actions](https://go.kestra.io/de-zoomcamp/deploy-github-actions)

## 故障排查

如果 Kestra 无法启动，先检查端口和镜像：

- `localhost:8080` 是否被其他服务占用
- `docker-compose.yml` 中是否固定了课程使用的 Kestra 和 Postgres 镜像版本
- Module 1 中的 pgAdmin 是否和 Kestra 端口冲突

如果 BigQuery 报 CSV 列数量不匹配，可能是 CSV 下载或上传不完整。可以重新运行 execution，让 flow 重新下载并上传数据。

## 作业

- [2026 作业](../cohorts/2026/02-workflow-orchestration/homework.md)

## 社区笔记

原文包含 Community notes、往届 cohort notes 和视频链接。学习时可以先完成官方 flow，再回到原文对应区域找补充材料。
