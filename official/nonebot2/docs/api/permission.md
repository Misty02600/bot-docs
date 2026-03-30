---
mdx:
    format: md
sidebar_position: 6
description: nonebot.permission 模块
---

# nonebot.permission

本模块是 nonebot.matcher.Matcher.permission 的类型定义。

每个事件响应器
拥有一个 nonebot.permission.Permission，其中是 `PermissionChecker` 的集合。
只要有一个 `PermissionChecker` 检查结果为 `True` 时就会继续运行。

## _class_ `Message(<auto>)` {#Message}

- **说明:** 检查是否为消息事件

- **参数**

  auto

## _class_ `Notice(<auto>)` {#Notice}

- **说明:** 检查是否为通知事件

- **参数**

  auto

## _class_ `Request(<auto>)` {#Request}

- **说明:** 检查是否为请求事件

- **参数**

  auto

## _class_ `MetaEvent(<auto>)` {#MetaEvent}

- **说明:** 检查是否为元事件

- **参数**

  auto

## _var_ `MESSAGE` {#MESSAGE}

- **类型:** Permission

- **说明**

  匹配任意 `message` 类型事件

  仅在需要同时捕获不同类型事件时使用，优先使用 message type 的 Matcher。

## _var_ `NOTICE` {#NOTICE}

- **类型:** Permission

- **说明**

  匹配任意 `notice` 类型事件

  仅在需要同时捕获不同类型事件时使用，优先使用 notice type 的 Matcher。

## _var_ `REQUEST` {#REQUEST}

- **类型:** Permission

- **说明**

  匹配任意 `request` 类型事件

  仅在需要同时捕获不同类型事件时使用，优先使用 request type 的 Matcher。

## _var_ `METAEVENT` {#METAEVENT}

- **类型:** Permission

- **说明**

  匹配任意 `meta_event` 类型事件

  仅在需要同时捕获不同类型事件时使用，优先使用 meta_event type 的 Matcher。

## _class_ `SuperUser(<auto>)` {#SuperUser}

- **说明:** 检查当前事件是否是消息事件且属于超级管理员

- **参数**

  auto

## _var_ `SUPERUSER` {#SUPERUSER}

- **类型:** Permission

- **说明:** 匹配任意超级用户事件
