# Bot Docs Index

这是给 AI 和维护者使用的稳定入口。

如果你只知道“要按我们沉淀过的做法来”，先从这里开始，而不是直接翻某个官方文档目录。

## 先看哪一类

- 想确认上游 API、框架说明、适配器行为：
  - 看 `official/`
- 想确认我们已经验证过的平台事实：
  - 看 `notes/platforms/`
- 想确认跨项目复用的工程实践：
  - 看 `notes/recipes/`

## 当前导航

- 官方资料
  - [NapCat OpenAPI](./official/napcat/api.openapi.json)
  - [NoneBot OneBot Adapter Docs](./official/nonebot-onebot-adapter/docs/index.md)
  - [NoneBot2 Docs](./official/nonebot2/docs/)

- 工程笔记
  - [OneBot11 平台笔记](./notes/platforms/onebot11/)
  - [OneBot11 实现配方](./notes/recipes/onebot11/)

## 写作原则

- `platforms/` 只写“平台事实”和验证结论
- `recipes/` 只写“推荐实现方式”和测试要求
- 一个结论如果依赖某个平台事实，优先在 `recipes/` 里链接到对应 `platforms/` 文档，而不是重复长篇背景
