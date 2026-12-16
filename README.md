# GlobalAgent

跨境电商运营 Agent。面向订单履约异常和财务对账，帮助运营人员完成异常诊断、方案生成、人工审批、异步执行和结果回流。

## 功能

- 诊断待发货超时、缺货和物流不可达，给出继续履约、跨仓调拨或取消退款的方案。
- 核对应结与实结差异，生成带证据的结算申诉建议。
- 查询订单、库存、物流和账单；调拨、退款、申诉必须经过人工审批后才执行。
- 按履约规范和结算 SOP 做全文检索与向量检索，用 RRF 合并排序。
- 模型超时、工具慢调用时自动重试，失败后返回已有诊断，不中断整条链路。
- 会话状态和重复请求由 Redis 去重；长任务经 Kafka 与 Asynq 异步执行。
- 页面用 SSE 持续展示进度，OpenTelemetry 与 Langfuse 记录完整调用链路。

## 系统流程

```mermaid
sequenceDiagram
    actor Operator as 运营人员
    participant Web as 控制台
    participant Agent as Agent
    participant Search as 知识检索
    participant Biz as 业务系统

    Operator->>Web: 提交异常订单或差异账单
    Web->>Agent: 开始诊断
    Agent->>Search: 检索履约规范或结算 SOP
    Agent->>Biz: 查询订单、库存、物流或账单
    alt 需要调拨、退款或申诉
        Agent-->>Web: 返回审批卡片
        Operator->>Web: 批准或拒绝
        Web->>Biz: 异步执行一次写操作
    else 只需诊断
        Agent-->>Web: 返回方案、成本与风险
    end
    Web-->>Operator: 展示结果，并留下可追溯记录
```

## 启动方式

```bash
make bootstrap
make crossborder-up
make crossborder-install
make crossborder-e2e
```

运营控制台：<http://localhost:8181>

需要同时查看链路 Trace 时：

```bash
make up
make demo
```

- 运营控制台：<http://localhost:8080>
- Langfuse：<http://localhost:3000>
