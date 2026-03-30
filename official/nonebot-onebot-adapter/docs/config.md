---
sidebar_position: 2
description: onebot.v11.config 模块
---

# nonebot.adapters.onebot.v11.config

OneBot v11 适配器配置项。

## _class_ `Config(<auto>)` {#Config}

- **说明:** OneBot 配置类。

- **参数**

  auto

### _class-var_ `onebot_access_token` {#Config-onebot-access-token}

- **类型:** str | None

- **说明:** OneBot 协议授权令牌

### _class-var_ `onebot_secret` {#Config-onebot-secret}

- **类型:** str | None

- **说明:** OneBot HTTP 上报数据签名口令

### _class-var_ `onebot_ws_urls` {#Config-onebot-ws-urls}

- **类型:** set[WSUrl]

- **说明:** OneBot 正向 Websocket 连接目标 URL 集合

### _class-var_ `onebot_api_roots` {#Config-onebot-api-roots}

- **类型:** dict[str, AnyUrl]

- **说明:** OneBot HTTP API 请求地址字典
