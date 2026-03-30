# Bot Docs

这是一个给人和 AI 共用的机器人开发文档库。

它现在分成两层：

- `official/`
  - 上游官方文档、API 规范和同步脚本
  - 尽量保持接近原始来源，不在这里混入项目决策
- `notes/`
  - 基于官方资料和实际验证整理出的平台事实、工程结论和实现配方
  - 用来沉淀可复用的“我们怎么做”

稳定入口见 [index.md](./index.md)。

## 目录结构

```text
bot-docs/
├── index.md
├── official/
│   ├── napcat/
│   ├── nonebot-onebot-adapter/
│   └── nonebot2/
└── notes/
    ├── platforms/
    │   └── onebot11/
    │       └── napcat/
    └── recipes/
        └── onebot11/
```

## 使用方式

- 查官方接口、类型、框架行为：先看 `official/`
- 沉淀平台事实、缓存行为、限制条件：写进 `notes/platforms/`
- 沉淀跨项目可复用的工程实践：写进 `notes/recipes/`

## 文档约定

- `official/` 里的内容优先保持原样，不把项目特定结论写进去
- `notes/platforms/` 写“平台本身怎么工作”
- `notes/recipes/` 写“因此我们在项目里怎么做”
- 每篇 `notes/` 文档尽量包含：
  - 适用范围
  - 已确认事实
  - 工程决策
  - 不推荐做法
  - 最小测试清单
  - 最后验证时间
