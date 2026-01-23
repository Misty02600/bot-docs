---
sidebar_position: 1
description: onebot.v11.adapter 模块
---

# nonebot.adapters.onebot.v11.adapter

OneBot v11 适配器。

## _class_ `Adapter(driver, **kwargs)` {#Adapter}



- **参数**

  - `driver` (Driver)

  - `**kwargs` (Any)

### _instance-var_ `onebot_config` {#Adapter-onebot-config}

- **类型:** [Config](config.md#Config)

- **说明:** OneBot V11 配置

### _classmethod_ `get_name()` {#Adapter-get-name}

- **说明:** 适配器名称: `OneBot V11`

- **参数**

  empty

- **返回**

  - str

### _classmethod_ `add_custom_model(*model)` {#Adapter-add-custom-model}

- **说明:** 插入或覆盖一个自定义的 Event 类型。

- **参数**

  - `*model` (type[[Event](event.md#Event)]): 自定义的 Event 类型

- **返回**

  - None

### _classmethod_ `get_event_model(data)` {#Adapter-get-event-model}

- **说明:** 根据事件获取对应 `Event Model` 及 `FallBack Event Model` 列表。

- **参数**

  - `data` (dict[str, Any])

- **返回**

  - Generator[type[[Event](event.md#Event)], None, None]

### _classmethod_ `json_to_event(json_data)` {#Adapter-json-to-event}

- **说明**

  将 json 数据转换为 Event 对象。

  如果为 API 调用返回数据且提供了 Event 对应 Bot，则将数据存入 ResultStore。

- **参数**

  - `json_data` (Any): json 数据

  - `self_id`: 当前 Event 对应的 Bot

- **返回**

  - [Event](event.md#Event) | None: Event 对象，如果解析失败或为 API 调用返回数据，则返回 None

### _classmethod_ `custom_send(send_func)` {#Adapter-custom-send}

- **说明:** 自定义 Bot 的回复函数。

- **参数**

  - `send_func` (([Bot](bot.md#Bot), [Event](event.md#Event), str | [Message](message.md#Message) | [MessageSegment](message.md#MessageSegment)) -> Any)

- **返回**

  - untyped
