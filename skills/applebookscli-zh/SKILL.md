---
name: applebookscli-zh
description: 使用本地 AppleBooksCLI 查询、导出和安全管理 Apple Books 书库、阅读进度、EPUB 正文、批注、藏书及备份。
license: AGPL-3.0-only
metadata:
  repository: "https://github.com/chiimagnus/AppleBooksCLI"
  language: "zh"
---

# AppleBooksCLI

通过实际执行版本的 `applebookscli --help` 发现能力，再查阅该版本声明的具体命令帮助。
不根据新版本仓库文档推断旧版本能力，也不盲目试跑未声明的帮助选项。

- 通过 CLI 获取书籍、批注、藏书和备份的准确标识，不把数字形式的稳定 ID 猜成数据库主键。
- 按实际帮助解析结构化结果并使用返回的游标。满足用户请求即停止；完整产物使用导出。
- 写入和恢复须有用户授权，不直接修改 Books 数据库，不绕过 DRM 或强制下载 iCloud 占位资源。
- 区分本地提交和云端确认，遵循实际 CLI 的写入、批处理、同步和操作历史说明。
  结果不确定或部分成功时先核实实际状态，绝不盲目重放写入。
- 仅对真实访问或能力故障执行诊断，不把正常空结果视为错误。
  验证生成文件，保留无关书籍及用户笔记。
