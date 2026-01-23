---
sidebar_position: 8
description: onebot.v11.exception 模块
---

# nonebot.adapters.onebot.v11.exception

OneBot v11 错误类型。

## _class_ `OneBotV11AdapterException(<auto>)` {#OneBotV11AdapterException}



- **参数**

  auto

## _class_ `NoLogException(<auto>)` {#NoLogException}



- **参数**

  auto

## _class_ `NetworkError(<auto>)` {#NetworkError}

- **说明:** 网络错误。

- **参数**

  auto

### _instance-var_ `msg` {#NetworkError-msg}

- **类型:** str | None

- **说明:** 错误原因

## _class_ `ApiNotAvailable(<auto>)` {#ApiNotAvailable}



- **参数**

  auto

## _class_ `ActionFailed(<auto>)` {#ActionFailed}

- **说明:** API 请求返回错误信息。

- **参数**

  - `retcode` (int): 错误码

  - `kwargs`: 其他协议端提供信息

### _instance-var_ `info` {#ActionFailed-info}

- **类型:** untyped

- **说明:** 所有错误信息
