---
sidebar_position: 7
description: onebot.v11.helpers 模块
---

# nonebot.adapters.onebot.v11.helpers

OneBot v11 流程辅助。

## _def_ `extract_image_urls(message)` {#extract-image-urls}

- **说明:** 提取消息中的图片链接

- **参数**

  - `message` ([Message](message.md#Message)): 消息对象

- **返回**

  - list[str]: 图片链接列表

## _def_ `ImageURLs(prompt=None)` {#ImageURLs}

- **说明:** 提取消息中图片链接`extract_image_urls`的依赖注入版本

- **参数**

  - `prompt` (str | None): 当不存在图片链接时发送给用户的错误消息. 默认为 `None`.

- **返回**

  - untyped

## _def_ `extract_numbers(message)` {#extract-numbers}

- **说明:** 提取消息中的数字

- **参数**

  - `message` ([Message](message.md#Message)): 消息对象

- **返回**

  - list[float]: 数字列表, 可以是浮点数或整数

## _def_ `Numbers(prompt=None)` {#Numbers}

- **说明:** 提取消息中的数字`extract_numbers`的依赖注入版本

- **参数**

  - `prompt` (str | None): 当不存在数字时发送给用户的错误消息.

- **返回**

  - list[float]

## _def_ `convert_chinese_to_bool(message)` {#convert-chinese-to-bool}

- **说明:** 将中文中表示判断的词语转换为布尔值

- **参数**

  - `message` ([Message](message.md#Message) | str): 消息对象或消息文本

- **返回**

  - bool | None: 是表达同意的布尔值, 如果无法确认判断的词语, 则返回 `None`

## _def_ `remove_empty_lines(message, include_stripped=False)` {#remove-empty-lines}

- **说明:** 移除消息中的空行

- **参数**

  - `message` ([Message](message.md#Message) | str): 消息对象或消息文本

  - `include_stripped` (bool): 是否包含只有空格的行

- **返回**

  - str: 移除空行后的消息文本

## _def_ `is_cancellation(message)` {#is-cancellation}

- **说明:** 判断消息是否表示取消

- **参数**

  - `message` ([Message](message.md#Message) | str): 消息对象或消息文本

- **返回**

  - bool: 是否表示取消的布尔值

## _def_ `HandleCancellation(cancel_prompt=None)` {#HandleCancellation}

- **说明:** 检查消息是否表示取消`is_cancellation`的依赖注入版本

- **参数**

  - `cancel_prompt` (str | None): 当消息表示取消时发送给用户的取消消息

- **返回**

  - bool

## _enum_ `CooldownIsolateLevel` {#CooldownIsolateLevel}

- **说明:** 命令冷却的隔离级别

- **参数**

  auto

  - `GLOBAL: 1`

  - `GROUP: 2`

  - `USER: 3`

  - `GROUP_USER: 4`

## _def_ `Cooldown(cooldown=5, *, prompt=None, isolate_level=CooldownIsolateLevel.USER, parallel=1)` {#Cooldown}

- **说明:** 依赖注入形式的事件冷却

- **参数**

  - `cooldown` (float): 冷却间隔

  - `prompt` (str | None): 当触发冷却时发送给用户的提示消息

  - `isolate_level` (CooldownIsolateLevel): 事件冷却的隔离级别, 参考 `CooldownIsolateLevel`

  - `parallel` (int): 并行执行的命令数量

- **返回**

  - None

- **用法**

  ```python
  @matcher.handle(parameterless=[Cooldown(cooldown=11.4514, ...)])
  async def handle_command(matcher: Matcher, message: Message):
      ...
  ```

## _async def_ `autorevoke_send(bot, event, message, at_sender=False, revoke_interval=60, **kwargs)` {#autorevoke-send}

- **说明:** 发出消息指定时间后自动撤回

- **参数**

  - `bot` ([Bot](bot.md#Bot)): 实例化的Bot类

  - `event` ([Event](event.md#Event)): 事件对象

  - `message` (str | [Message](message.md#Message) | [MessageSegment](message.md#MessageSegment)): 消息对象或消息文本

  - `at_sender` (bool): 是否在消息中添加 @ 用户

  - `revoke_interval` (int): 撤回消息的间隔时间, 单位为秒

  - `**kwargs`

- **返回**

  - asyncio.TimerHandle: [`TimerHandle`](https://docs.python.org/zh-cn/3/library/asyncio-eventloop.html#asyncio.TimerHandle) 对象, 可以用来取消定时撤回任务
