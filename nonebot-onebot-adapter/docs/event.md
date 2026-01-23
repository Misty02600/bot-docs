---
sidebar_position: 4
description: onebot.v11.event 模块
---

# nonebot.adapters.onebot.v11.event

OneBot v11 事件模型。

## _class_ `Event(<auto>)` {#Event}

- **说明**

  OneBot v11 协议事件，字段与 OneBot 一致。各事件字段参考 [OneBot 文档]

  [OneBot 文档]: https://github.com/botuniverse/onebot-11/blob/master/README.md

- **参数**

  auto

### _method_ `get_type()` {#Event-get-type}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_event_name()` {#Event-get-event-name}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_event_description()` {#Event-get-event-description}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_message()` {#Event-get-message}



- **参数**

  empty

- **返回**

  - [Message](message.md#Message)

### _method_ `get_user_id()` {#Event-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#Event-get-session-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `is_tome()` {#Event-is-tome}



- **参数**

  empty

- **返回**

  - bool

## _class_ `Sender(<auto>)` {#Sender}



- **参数**

  auto

## _class_ `Reply(<auto>)` {#Reply}



- **参数**

  auto

## _class_ `Anonymous(<auto>)` {#Anonymous}



- **参数**

  auto

## _class_ `File(<auto>)` {#File}



- **参数**

  auto

## _class_ `Status(<auto>)` {#Status}



- **参数**

  auto

## _class_ `MessageEvent(<auto>)` {#MessageEvent}

- **说明:** 消息事件

- **参数**

  auto

### _class-var_ `to_me` {#MessageEvent-to-me}

- **类型:** bool

- **说明**

  :说明: 消息是否与机器人有关

  :类型: ``bool``

### _class-var_ `reply` {#MessageEvent-reply}

- **类型:** Reply | None

- **说明**

  :说明: 消息中提取的回复消息，内容为 ``get_msg`` API 返回结果

  :类型: ``Optional[Reply]``

### _classmethod_ `check_message(values)` {#MessageEvent-check-message}



- **参数**

  - `values` (dict[str, Any])

- **返回**

  - dict[str, Any]

### _method_ `get_event_name()` {#MessageEvent-get-event-name}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_message()` {#MessageEvent-get-message}



- **参数**

  empty

- **返回**

  - [Message](message.md#Message)

### _method_ `get_user_id()` {#MessageEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#MessageEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `is_tome()` {#MessageEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

## _class_ `PrivateMessageEvent(<auto>)` {#PrivateMessageEvent}

- **说明:** 私聊消息

- **参数**

  auto

### _method_ `get_event_description()` {#PrivateMessageEvent-get-event-description}



- **参数**

  empty

- **返回**

  - str

## _class_ `GroupMessageEvent(<auto>)` {#GroupMessageEvent}

- **说明:** 群消息

- **参数**

  auto

### _method_ `get_event_description()` {#GroupMessageEvent-get-event-description}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#GroupMessageEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `NoticeEvent(<auto>)` {#NoticeEvent}

- **说明:** 通知事件

- **参数**

  auto

### _method_ `get_event_name()` {#NoticeEvent-get-event-name}



- **参数**

  empty

- **返回**

  - str

## _class_ `GroupUploadNoticeEvent(<auto>)` {#GroupUploadNoticeEvent}

- **说明:** 群文件上传事件

- **参数**

  auto

### _method_ `get_user_id()` {#GroupUploadNoticeEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#GroupUploadNoticeEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `GroupAdminNoticeEvent(<auto>)` {#GroupAdminNoticeEvent}

- **说明:** 群管理员变动

- **参数**

  auto

### _method_ `is_tome()` {#GroupAdminNoticeEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

### _method_ `get_user_id()` {#GroupAdminNoticeEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#GroupAdminNoticeEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `GroupDecreaseNoticeEvent(<auto>)` {#GroupDecreaseNoticeEvent}

- **说明:** 群成员减少事件

- **参数**

  auto

### _method_ `is_tome()` {#GroupDecreaseNoticeEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

### _method_ `get_user_id()` {#GroupDecreaseNoticeEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#GroupDecreaseNoticeEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `GroupIncreaseNoticeEvent(<auto>)` {#GroupIncreaseNoticeEvent}

- **说明:** 群成员增加事件

- **参数**

  auto

### _method_ `is_tome()` {#GroupIncreaseNoticeEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

### _method_ `get_user_id()` {#GroupIncreaseNoticeEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#GroupIncreaseNoticeEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `GroupBanNoticeEvent(<auto>)` {#GroupBanNoticeEvent}

- **说明:** 群禁言事件

- **参数**

  auto

### _method_ `is_tome()` {#GroupBanNoticeEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

### _method_ `get_user_id()` {#GroupBanNoticeEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#GroupBanNoticeEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `FriendAddNoticeEvent(<auto>)` {#FriendAddNoticeEvent}

- **说明:** 好友添加事件

- **参数**

  auto

### _method_ `get_user_id()` {#FriendAddNoticeEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#FriendAddNoticeEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `GroupRecallNoticeEvent(<auto>)` {#GroupRecallNoticeEvent}

- **说明:** 群消息撤回事件

- **参数**

  auto

### _method_ `is_tome()` {#GroupRecallNoticeEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

### _method_ `get_user_id()` {#GroupRecallNoticeEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#GroupRecallNoticeEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `FriendRecallNoticeEvent(<auto>)` {#FriendRecallNoticeEvent}

- **说明:** 好友消息撤回事件

- **参数**

  auto

### _method_ `get_user_id()` {#FriendRecallNoticeEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#FriendRecallNoticeEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `NotifyEvent(<auto>)` {#NotifyEvent}

- **说明:** 提醒事件

- **参数**

  auto

### _method_ `get_user_id()` {#NotifyEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#NotifyEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `PokeNotifyEvent(<auto>)` {#PokeNotifyEvent}

- **说明:** 戳一戳提醒事件

- **参数**

  auto

### _method_ `is_tome()` {#PokeNotifyEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

### _method_ `get_session_id()` {#PokeNotifyEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `LuckyKingNotifyEvent(<auto>)` {#LuckyKingNotifyEvent}

- **说明:** 群红包运气王提醒事件

- **参数**

  auto

### _method_ `is_tome()` {#LuckyKingNotifyEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

### _method_ `get_user_id()` {#LuckyKingNotifyEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#LuckyKingNotifyEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

## _class_ `HonorNotifyEvent(<auto>)` {#HonorNotifyEvent}

- **说明:** 群荣誉变更提醒事件

- **参数**

  auto

### _method_ `is_tome()` {#HonorNotifyEvent-is-tome}



- **参数**

  empty

- **返回**

  - bool

## _class_ `RequestEvent(<auto>)` {#RequestEvent}

- **说明:** 请求事件

- **参数**

  auto

### _method_ `get_event_name()` {#RequestEvent-get-event-name}



- **参数**

  empty

- **返回**

  - str

## _class_ `FriendRequestEvent(<auto>)` {#FriendRequestEvent}

- **说明:** 加好友请求事件

- **参数**

  auto

### _method_ `get_user_id()` {#FriendRequestEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#FriendRequestEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

### _async method_ `approve(bot, remark="")` {#FriendRequestEvent-approve}



- **参数**

  - `bot` ([Bot](bot.md#Bot))

  - `remark` (str)

- **返回**

  - untyped

### _async method_ `reject(bot)` {#FriendRequestEvent-reject}



- **参数**

  - `bot` ([Bot](bot.md#Bot))

- **返回**

  - untyped

## _class_ `GroupRequestEvent(<auto>)` {#GroupRequestEvent}

- **说明:** 加群请求/邀请事件

- **参数**

  auto

### _method_ `get_user_id()` {#GroupRequestEvent-get-user-id}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_session_id()` {#GroupRequestEvent-get-session-id}



- **参数**

  empty

- **返回**

  - str

### _async method_ `approve(bot)` {#GroupRequestEvent-approve}



- **参数**

  - `bot` ([Bot](bot.md#Bot))

- **返回**

  - untyped

### _async method_ `reject(bot, reason="")` {#GroupRequestEvent-reject}



- **参数**

  - `bot` ([Bot](bot.md#Bot))

  - `reason` (str)

- **返回**

  - untyped

## _class_ `MetaEvent(<auto>)` {#MetaEvent}

- **说明:** 元事件

- **参数**

  auto

### _method_ `get_event_name()` {#MetaEvent-get-event-name}



- **参数**

  empty

- **返回**

  - str

### _method_ `get_log_string()` {#MetaEvent-get-log-string}



- **参数**

  empty

- **返回**

  - str

## _class_ `LifecycleMetaEvent(<auto>)` {#LifecycleMetaEvent}

- **说明:** 生命周期元事件

- **参数**

  auto

## _class_ `HeartbeatMetaEvent(<auto>)` {#HeartbeatMetaEvent}

- **说明:** 心跳元事件

- **参数**

  auto
