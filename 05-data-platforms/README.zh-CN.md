# Module 5 中文阅读版：Data Platforms

> 原文：[README.md](README.md)

## 概览

本模块介绍数据平台：这类工具用于管理从数据摄取到分析的完整数据生命周期。

课程使用 [Bruin](https://getbruin.com/) 作为数据平台示例。Bruin 把多种能力放在一个平台中：

- 数据摄取：从源系统抽取数据到数据仓库
- 数据转换：清洗、建模和聚合
- 数据编排：调度和依赖管理
- 数据质量：内置检查和校验
- 元数据管理：血缘和文档

## 教程

完整动手教程见：

[Bruin Data Engineering Zoomcamp Template](https://github.com/bruin-data/bruin/tree/main/templates/zoomcamp)

这个模板是一个基于 TODO 的学习练习。运行：

```bash
bruin init zoomcamp my-taxi-pipeline
```

然后根据代码中的注释补全配置和代码。[notes](notes/) 目录包含完成后的参考实现。

## 视频

### 5.1 Bruin 简介

介绍 Bruin 数据平台：它是什么，现代数据栈通常包含什么，例如 ETL/ELT、编排、数据质量，以及 Bruin 如何把这些能力整合到一个项目中。

- [笔记](notes/01-introduction.md)

### 5.2 Bruin 入门

安装 Bruin，配置 VS Code/Cursor 扩展和 Bruin MCP，并使用 `bruin init` 创建第一个项目。内容包括 environments、connections（DuckDB、Chess.com）、pipeline YAML 配置，以及运行 Python、YAML ingestor 和 SQL assets。

- [笔记](notes/02-getting-started.md)

### 5.3 使用 NYC Taxi 数据构建端到端管道

使用 NYC taxi 数据和 DuckDB 构建一个三层架构的数据管道：ingestion、staging、reports。

- [笔记](notes/03-nyc-taxi-pipeline.md)

### 5.4 使用 Bruin MCP 和 AI Agents

在 Cursor/VS Code 中安装 Bruin MCP，用 AI agent 从头到尾构建 NYC taxi pipeline。你可以用自然语言查询数据、询问管道逻辑和排查问题。

- [笔记](notes/04-bruin-mcp.md)

### 5.5 部署到 Bruin Cloud

注册 Bruin Cloud，连接 GitHub 仓库，配置数据仓库连接，并在托管基础设施上部署和监控管道。

- [笔记](notes/05-bruin-cloud.md)

## Bruin 核心概念

这些短视频介绍 Bruin 的基本概念：projects、pipelines、assets、variables 和 commands。

### Projects

Project 是创建 Bruin 数据管道的根目录。你会学习项目初始化、`.bruin.yml` 配置、environments 和 connections。

- [笔记](notes/06-core-01-projects.md)

### Pipelines

Pipeline 是根据执行计划组织 assets 的分组机制。每个 pipeline 有一个调度计划和自己的配置文件。

- [笔记](notes/06-core-02-pipelines.md)

### Assets

Asset 是执行具体任务的单个文件，用于在数据库中创建或更新表和视图。课程会覆盖 SQL、Python 和 YAML asset 类型。

- [笔记](notes/06-core-03-assets.md)

### Variables

Variables 是每次 pipeline 运行时初始化的动态值。你会学习内置变量，例如 `start_date`、`end_date`，以及用于参数化管道的自定义变量。

- [笔记](notes/06-core-04-variables.md)

### Commands

Bruin CLI 命令用于操作项目，例如 `bruin run`、`bruin validate`、`bruin lineage` 等。

- [笔记](notes/06-core-05-commands.md)

## 资源

- [Bruin Documentation](https://getbruin.com/docs)
- [Bruin GitHub Repository](https://github.com/bruin-data/bruin)
- [Bruin MCP（AI 集成）](https://getbruin.com/docs/bruin/getting-started/bruin-mcp)
- [Bruin Cloud](https://getbruin.com/)：托管部署和监控

## 作业

- [2026 作业](../cohorts/2026/05-data-platforms/homework.md)

## 社区笔记

原文中保留了 Community notes 区域，后续可以添加自己的学习笔记。

