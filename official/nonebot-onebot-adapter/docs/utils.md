---
sidebar_position: 9
description: onebot.v11.utils 模块
---

# nonebot.adapters.onebot.v11.utils

OneBot v11 杂项。

## _def_ `log(<auto>)` {#log}



- **参数**

  auto

- **返回**

  - untyped

## _def_ `escape(s, *, escape_comma=True)` {#escape}

- **说明:** 对字符串进行 CQ 码转义。

- **参数**

  - `s` (str): 需要转义的字符串

  - `escape_comma` (bool): 是否转义逗号（`,`）。

- **返回**

  - str

## _def_ `unescape(s)` {#unescape}

- **说明:** 对字符串进行 CQ 码去转义。

- **参数**

  - `s` (str): 需要转义的字符串

- **返回**

  - str

## _def_ `handle_api_result(result)` {#handle-api-result}

- **说明:** 处理 API 请求返回值。

- **参数**

  - `result` (dict[str, Any] | None): API 返回数据

- **返回**

  - Any: API 调用返回数据

- **异常**

  - [ActionFailed](exception.md#ActionFailed): API 调用失败
