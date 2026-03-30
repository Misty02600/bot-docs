# NapCat `set_group_ban` 行为确认

## 适用范围

- NapCatQQ latest release：`v4.17.53`
- 该 release 页面指向的代码提交：`0baf800d212fb035c656a573038786c881b4d724`
- NoneBot OneBot v11 适配器只用于确认 `status=failed` 时是否会转成 `ActionFailed`
- 最后验证时间：2026-03-30

## 已确认事实

### 1. 群主会被 NapCat 在 action 层显式拦截

`SetGroupBan` 会先把 `user_id` 转成 uid，再取目标成员角色；如果角色是 `4`，直接抛错 `cannot ban owner`。

- `KOWNER = 4`：[group.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-core/types/group.ts#L540-L545)
- 群主前置拦截：[SetGroupBan.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-onebot/action/group/SetGroupBan.ts#L30-L37)

这说明“目标是群主”不是依赖底层 QQ 服务报错，而是 NapCat 自己先挡掉了。

### 2. 管理员没有被 NapCat 在 action 层单独前置拦截

同一段代码只检查了 `member_role === 4`，没有 `member_role === 3` 的分支。

- `KADMIN = 3`：[group.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-core/types/group.ts#L540-L545)
- 实际判断只有 owner：[SetGroupBan.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-onebot/action/group/SetGroupBan.ts#L32-L33)

这意味着“目标是管理员”是否能禁言，不是由这一层源码显式决定，而是继续交给后面的底层 `setMemberShutUp` 结果来决定。

补充说明：

- 源码层面只能确认“管理员不会被前置拦截”
- 真实运行中还可能出现一种更糟的情况：调用被 NapCat 视为成功，但管理员实际上没有被禁言
- 如果你在 NoneBot 侧没有收到 `ActionFailed`，同时 QQ 页面出现了禁言成功提示，但目标管理员实际仍可发言，那么这更像是一次“假阳性成功”，而不是正常失败分支

### 3. bot 自己没管理时，NapCat 依赖底层 QQ 返回错误

`SetGroupBan` 在调用 `banMember -> setMemberShutUp` 后，只要 `ret.result !== 0` 就抛错；源码注释直接给了一个例子：无管理员权限时，底层返回 `120101005`，`errMsg` 为 `ERR_NOT_GROUP_ADMIN`。

- `banMember -> setMemberShutUp`：[group.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-core/apis/group.ts#L468-L470)
- 无管理权限注释与错误抛出：[SetGroupBan.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-onebot/action/group/SetGroupBan.ts#L34-L37)

这里有个重要细节：NapCat 没有把底层 `ret.result` 原样继续往 OneBot v11 返回，而是只保留了 `errMsg` 文本。

### 4. NapCat 对外会返回 `status: "failed"`，但 retcode 是它自己的包装值

`OneBotAction` 捕获 `_handle` 抛出的异常后，会统一走 `OB11Response.error(...)`：

- HTTP 风格 `handle(...)`：包装成 `status="failed"`，`retcode=200`
- WebSocket 风格 `websocketHandle(...)`：包装成 `status="failed"`，`retcode=1200`

源码：

- 失败响应结构：[OneBotAction.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-onebot/action/OneBotAction.ts#L40-L41)
- HTTP 包装：[OneBotAction.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-onebot/action/OneBotAction.ts#L100-L100)
- WebSocket 包装：[OneBotAction.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-onebot/action/OneBotAction.ts#L114-L114)

因此：

- 群主场景常见会得到 `message="cannot ban owner"`
- bot 无管理场景常见会得到 `message="ERR_NOT_GROUP_ADMIN"`
- 但最终给 OneBot v11 客户端看的 `retcode` 往往是 NapCat 包装出来的 `1200` 或 `200`，不是底层注释里的 `120101005`

## `ActionFailed` 是否会抛出

会，只要调用侧使用的是 NoneBot 的 OneBot v11 适配器，并且收到的响应 `status == "failed"`。

适配器的处理逻辑很直接：

- `status == "failed"` 时直接 `raise ActionFailed(**result)`：[utils.py](https://github.com/nonebot/adapter-onebot/blob/d41d0d02a6569b6507c39d47317fb54b6709b44b/nonebot/adapters/onebot/v11/utils.py#L57-L58)
- `ActionFailed` 会把完整响应放进 `self.info`：[exception.py](https://github.com/nonebot/adapter-onebot/blob/d41d0d02a6569b6507c39d47317fb54b6709b44b/nonebot/adapters/onebot/v11/exception.py#L42-L52)

所以在 NoneBot 侧：

- 群主前置拦截：通常会表现为 `ActionFailed(info={"status": "failed", "retcode": 1200/200, "message": "cannot ban owner", ...})`
- bot 无管理：通常会表现为 `ActionFailed(info={"status": "failed", "retcode": 1200/200, "message": "ERR_NOT_GROUP_ADMIN", ...})`
- 目标是管理员：源码没有前置拦截；如果底层拒绝，会表现为 `ActionFailed`；如果底层错误地返回成功，则可能出现 NoneBot 侧成功、QQ 页面提示成功、但实际未生效的假阳性

## 结论

- 群主情景：会处理，而且是 NapCat 显式前置处理；不会走成功分支。
- bot 无管理情景：会处理，但不是前置判断，而是调用底层 `setMemberShutUp` 后根据错误结果失败返回。
- 目标是管理员情景：NapCat 最新源码没有显式前置判断；是否成功取决于底层 QQ/NapCat 内核调用结果，且实测存在“返回成功但实际未生效”的可能。
- 对 NoneBot 来说，只要 NapCat 返回 `status="failed"`，就会抛 `ActionFailed`。
- 不要把 `ActionFailed.retcode` 当成底层 QQ 内核错误码。NapCat 在 OneBot v11 层已经做了统一包装，真正更有用的是 `message` / `wording`。

## 不推荐做法

- 不要假设 NapCat 已经完整区分了 `member/admin/owner` 三种目标再决定是否执行。当前源码只显式区分了 `owner`。
- 不要只靠 `retcode` 判断失败原因。至少在 NapCat OneBot v11 这一层，`retcode` 已经被包装过。

## 最小测试清单

- bot 是普通成员，禁言普通群员：应失败，且 `ActionFailed.info["message"]` 预期接近 `ERR_NOT_GROUP_ADMIN`
- bot 是管理员，禁言群主：应失败，且 `ActionFailed.info["message"]` 预期接近 `cannot ban owner`
- bot 是管理员，禁言普通成员：应成功
- bot 是管理员，禁言管理员：
  - 记录 OneBot 返回是否为 `ok`
  - 记录目标管理员是否真的进入禁言状态
  - 如果返回 `ok` 但实际未禁言，应视为平台假阳性并记录日志/截图

## 来源

- NapCat latest release：[releases/latest](https://github.com/NapNeko/NapCatQQ/releases/latest)
- NapCat `SetGroupBan` 源码：[SetGroupBan.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-onebot/action/group/SetGroupBan.ts)
- NapCat OneBot Action 包装逻辑：[OneBotAction.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-onebot/action/OneBotAction.ts)
- NapCat 群成员角色枚举：[group.ts](https://github.com/NapNeko/NapCatQQ/blob/0baf800d212fb035c656a573038786c881b4d724/packages/napcat-core/types/group.ts)
- NoneBot OneBot v11 `ActionFailed` 触发逻辑：[utils.py](https://github.com/nonebot/adapter-onebot/blob/d41d0d02a6569b6507c39d47317fb54b6709b44b/nonebot/adapters/onebot/v11/utils.py)
