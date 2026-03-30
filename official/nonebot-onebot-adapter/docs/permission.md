---
sidebar_position: 6
description: onebot.v11.permission 模块
---

# nonebot.adapters.onebot.v11.permission

OneBot v11 权限辅助。

## _var_ `PRIVATE` {#PRIVATE}

- **类型:** Permission

- **说明:** 匹配任意私聊消息类型事件

## _var_ `PRIVATE_FRIEND` {#PRIVATE-FRIEND}

- **类型:** Permission

- **说明:** 匹配任意好友私聊消息类型事件

## _var_ `PRIVATE_GROUP` {#PRIVATE-GROUP}

- **类型:** Permission

- **说明:** 匹配任意群临时私聊消息类型事件

## _var_ `PRIVATE_OTHER` {#PRIVATE-OTHER}

- **类型:** Permission

- **说明:** 匹配任意其他私聊消息类型事件

## _var_ `GROUP` {#GROUP}

- **类型:** Permission

- **说明:** 匹配任意群聊消息类型事件

## _var_ `GROUP_MEMBER` {#GROUP-MEMBER}

- **类型:** Permission

- **说明**

  匹配任意群员群聊消息类型事件

  :::warning 警告
  该权限通过 event.sender 进行判断且不包含管理员以及群主！
  :::

## _var_ `GROUP_ADMIN` {#GROUP-ADMIN}

- **类型:** Permission

- **说明:** 匹配任意群管理员群聊消息类型事件

## _var_ `GROUP_OWNER` {#GROUP-OWNER}

- **类型:** Permission

- **说明:** 匹配任意群主群聊消息类型事件
