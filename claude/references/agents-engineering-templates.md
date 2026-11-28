# 工程模板（按需读取）

仅在对应交付需要模板时读取其小节。示例数值为演示，不覆盖用户或项目的验收要求。

## 1. 证据表（CSV 头）

```csv
id,type,source,title,version,publish_date,access_date,link,applies_to
```

## 2. 技术选型对比矩阵（CSV 头）

```csv
option,version,maturity,community_health,performance,security,maintainability,learning_cost,ecosystem,compatibility,cost,risk,score,notes,evidences
```

## 3. 性能基准配置（YAML 示例）

```yaml
target: service-x
workload:
  rps: [100, 500, 1000]
  duration: 5m
metrics:
  - p50_latency_ms
  - p95_latency_ms
  - p99_latency_ms
  - throughput_rps
  - cpu_pct
  - mem_mb
pass_thresholds:
  p99_latency_ms: 200
  throughput_rps: 800
```

## 4. 风险登记表（CSV 头）

```csv
id,description,category,likelihood,impact,mitigation,owner,status
```

## 5. ADR 模板（Markdown）

```markdown
# ADR-NN: <决策标题>

日期：YYYY-MM-DD  | 状态：提议/通过/废弃

## 背景
<业务背景与问题描述>

## 备选方案
- 方案A：优缺点
- 方案B：优缺点

## 决策
<选定方案与理由（含权衡矩阵得分）>

## 后果
<正/负面影响、迁移/回滚影响>

## 引用
- [证据#] ...
```

## 6. SDS 目录

- 概述与目标（含 SLO/SLI 与成功标准）
- 架构与部署（Mermaid/PlantUML）
- 数据流/时序与错误路径
- 接口契约、错误码、限流策略
- 数据模型与一致性/事务策略
- 观测性与容量规划
- 安全与合规
- 风险与缓解措施
- 验收与发布计划

## 7. API 文档模板

每个 API 使用独立的接口名称标题，并按以下顺序编写三个章节。保留 `API URI`、`API Request`、`API Response` 及表头 `name | type | desc | example` 的英文名称和顺序；正文、字段说明使用中文。模板中的花括号内容仅用于提示，正式文档须替换为已核实的接口信息，不能留下模板空行或虚构契约。

````markdown
## {API Name}

### 1. API URI

```http
{METHOD} {path}
```

### 2. API Request

| name | type | desc | example |
| --- | --- | --- | --- |
| {parameter_name} | {parameter_type} | {参数位置、用途、必填性及约束} | {parameter_example} |

### 3. API Response

HTTP 状态码：`{status_code}`。

| name | type | desc | example |
| --- | --- | --- | --- |
| {field_name} | {field_type} | {字段含义、可空性及约束} | {field_example} |
````

填写要求：

- **API URI**：写实际 HTTP 方法和路径，不把所有接口固定写成 `GET`。路径参数在请求表中对应说明；不写入真实内部地址或凭据。
- **API Request**：覆盖实际需要的 Path、Query、Header 和 Body 参数。简单请求使用一张表，在 `desc` 中标明参数位置；复杂请求可在本章节内用加粗标签分组，每组仍使用相同的四列表头。必填性、默认值、范围、单位、格式和互斥或依赖关系仅在有依据时填写。无参数时明确写「无请求参数」，不保留空表。
- **API Response**：先说明实际 HTTP 状态码，再列出响应字段。嵌套字段使用 `data.id`、`items[].id` 等路径，类型与真实契约一致，说明可空性及缺省行为。无响应体时明确写「无响应体」，不保留空表。
- **成功与错误响应**：按需要在 API Response 内用加粗标签区分成功、各类错误或不同响应结构；字段表仍保持四列。HTTP 状态码与业务错误码分开说明，不将「已受理」写成「已完成」，不虚构重试或恢复策略。
- **示例与补充说明**：仅在确有帮助时，在对应章节内补充 `curl`、JSON 请求或响应示例、鉴权及分页说明，不新增与三个主章节平级的章节。示例须与字段表一致，使用虚构或脱敏数据；凭据以环境变量引用，不展示真实值。未知信息写明「待确认」及缺失依据。
- **多接口文档**：每个接口重复完整的三个章节，编号从 1 重新开始；不得用一组 Request、Response 表描述多个不同接口。
