# Bot-Docs

这是一个为 AI 索引提供最新 API 信息的文档库。

## 📁 文档结构

```
bot-docs/
├── napcat/              # NapCat API 文档
│   └── api.openapi.json # OpenAPI 规范文件
├── nonebot-onebot-adapter/  # NoneBot OneBot 适配器
│   └── docs/            # 适配器使用文档
└── nonebot2/            # NoneBot2 框架
    └── docs/            # 框架核心文档
```

## 📚 文档内容

### NapCat
- NapCat 的 OpenAPI 规范文件，定义了可用的 API 接口

### NoneBot-OneBot-Adapter
- OneBot 协议适配器的使用文档
- 包含 Bot、Event、Message、Config 等模块说明

### NoneBot2
- NoneBot2 框架官方文档
- 包含快速入门、进阶教程、API 参考、最佳实践等

## 🎯 用途

为 AI 助手提供上下文索引，以便在开发 NoneBot 相关项目时获取准确的 API 信息和使用指南。

## 🔄 更新

文档从各项目官方源同步，可使用提供的脚本进行更新：
- `clone-docs.bat` / `clone-docs.sh` - 克隆文档
- `generate-api.bat` / `generate-api.sh` - 生成 API 文档
