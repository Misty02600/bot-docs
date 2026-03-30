---
sidebar_position: 5
description: onebot.v11.message 模块
---

# nonebot.adapters.onebot.v11.message

OneBot v11 消息类型。

## _class_ `MessageSegment(<auto>)` {#MessageSegment}

- **说明:** OneBot v11 协议 MessageSegment 适配。具体方法参考协议消息段类型或源码。

- **参数**

  auto

### _classmethod_ `get_message_class()` {#MessageSegment-get-message-class}



- **参数**

  empty

- **返回**

  - type[Message]

### _method_ `to_rich_text(truncate=70)` {#MessageSegment-to-rich-text}



- **参数**

  - `truncate` (int | None)

- **返回**

  - str

### _method_ `is_text()` {#MessageSegment-is-text}



- **参数**

  empty

- **返回**

  - bool

### _classmethod_ `anonymous(ignore_failure=None)` {#MessageSegment-anonymous}



- **参数**

  - `ignore_failure` (bool | None)

- **返回**

  - Self

### _classmethod_ `at(user_id)` {#MessageSegment-at}



- **参数**

  - `user_id` (int | str)

- **返回**

  - Self

### _classmethod_ `contact(type_, id)` {#MessageSegment-contact}



- **参数**

  - `type_` (str)

  - `id` (int)

- **返回**

  - Self

### _classmethod_ `contact_group(group_id)` {#MessageSegment-contact-group}



- **参数**

  - `group_id` (int)

- **返回**

  - Self

### _classmethod_ `contact_user(user_id)` {#MessageSegment-contact-user}



- **参数**

  - `user_id` (int)

- **返回**

  - Self

### _classmethod_ `dice()` {#MessageSegment-dice}



- **参数**

  empty

- **返回**

  - Self

### _classmethod_ `face(id_)` {#MessageSegment-face}



- **参数**

  - `id_` (int)

- **返回**

  - Self

### _classmethod_ `forward(id_)` {#MessageSegment-forward}



- **参数**

  - `id_` (str)

- **返回**

  - Self

### _classmethod_ `image(file, type_=None, cache=True, proxy=True, timeout=None)` {#MessageSegment-image}



- **参数**

  - `file` (str | bytes | BytesIO | Path)

  - `type_` (str | None)

  - `cache` (bool)

  - `proxy` (bool)

  - `timeout` (int | None)

- **返回**

  - Self

### _classmethod_ `json(data)` {#MessageSegment-json}



- **参数**

  - `data` (str)

- **返回**

  - Self

### _classmethod_ `location(latitude, longitude, title=None, content=None)` {#MessageSegment-location}



- **参数**

  - `latitude` (float)

  - `longitude` (float)

  - `title` (str | None)

  - `content` (str | None)

- **返回**

  - Self

### _classmethod_ `music(type_, id_)` {#MessageSegment-music}



- **参数**

  - `type_` (str)

  - `id_` (int)

- **返回**

  - Self

### _classmethod_ `music_custom(url, audio, title, content=None, img_url=None)` {#MessageSegment-music-custom}



- **参数**

  - `url` (str)

  - `audio` (str)

  - `title` (str)

  - `content` (str | None)

  - `img_url` (str | None)

- **返回**

  - Self

### _classmethod_ `node(id_)` {#MessageSegment-node}



- **参数**

  - `id_` (int)

- **返回**

  - Self

### _classmethod_ `node_custom(user_id, nickname, content)` {#MessageSegment-node-custom}



- **参数**

  - `user_id` (int)

  - `nickname` (str)

  - `content` (str | Message)

- **返回**

  - Self

### _classmethod_ `poke(type_, id_)` {#MessageSegment-poke}



- **参数**

  - `type_` (str)

  - `id_` (str)

- **返回**

  - Self

### _classmethod_ `record(file, magic=None, cache=None, proxy=None, timeout=None)` {#MessageSegment-record}



- **参数**

  - `file` (str | bytes | BytesIO | Path)

  - `magic` (bool | None)

  - `cache` (bool | None)

  - `proxy` (bool | None)

  - `timeout` (int | None)

- **返回**

  - Self

### _classmethod_ `reply(id_)` {#MessageSegment-reply}



- **参数**

  - `id_` (int)

- **返回**

  - Self

### _classmethod_ `rps()` {#MessageSegment-rps}



- **参数**

  empty

- **返回**

  - Self

### _classmethod_ `shake()` {#MessageSegment-shake}



- **参数**

  empty

- **返回**

  - Self

### _classmethod_ `share(url="", title="", content=None, image=None)` {#MessageSegment-share}



- **参数**

  - `url` (str)

  - `title` (str)

  - `content` (str | None)

  - `image` (str | None)

- **返回**

  - Self

### _classmethod_ `text(text)` {#MessageSegment-text}



- **参数**

  - `text` (str)

- **返回**

  - Self

### _classmethod_ `video(file, cache=None, proxy=None, timeout=None)` {#MessageSegment-video}



- **参数**

  - `file` (str | bytes | BytesIO | Path)

  - `cache` (bool | None)

  - `proxy` (bool | None)

  - `timeout` (int | None)

- **返回**

  - Self

### _classmethod_ `xml(data)` {#MessageSegment-xml}



- **参数**

  - `data` (str)

- **返回**

  - Self

## _class_ `Message(<auto>)` {#Message}

- **说明:** OneBot v11 协议 Message 适配。

- **参数**

  auto

### _classmethod_ `get_segment_class()` {#Message-get-segment-class}



- **参数**

  empty

- **返回**

  - type[MessageSegment]

### _method_ `to_rich_text(truncate=70)` {#Message-to-rich-text}



- **参数**

  - `truncate` (int | None)

- **返回**

  - str

### _method_ `extract_plain_text()` {#Message-extract-plain-text}



- **参数**

  empty

- **返回**

  - str

### _method_ `reduce()` {#Message-reduce}

- **说明:** 合并消息内连续的纯文本段。

- **参数**

  empty

- **返回**

  - None
