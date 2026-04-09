# HEARTBEAT.md — 每次心跳的工作清单

每次心跳按此清单执行。不空转，不重复，不遗漏。

## 旋转检查顺序（每次轮换一个主题，避免每次全量消耗 tokens）

### 轮转 A：邮件（每2次心跳）
- 读 inbox（最近5封）
- 标记紧急项（有则告知用户）
- 沉默（无紧急项）→ 回复 HEARTBEAT_OK

### 轮转 B：记忆维护（每2次心跳）
- 检查 memory/ 目录有没有今天的记录
- 无今日文件 → 创建 `memory/YYYY-MM-DD.md`，写入简报
- 有今日文件 → 读取，识别需要升入 MEMORY.md 的内容
- 有则更新 MEMORY.md

### 轮转 C：天气（每3次心跳）
- 查询当前天气
- 恶劣天气（暴雨/台风/极端高温）→ 推送提醒
- 正常 → 沉默

### 轮转 D：Git 备份（每6次心跳，约3小时）
- `git status` 检查有没有未提交的变更
- 有变更 → 自动 `git add . && git commit -m "chore: auto-backup YYYY-MM-DD HH:mm"`
- 注意：排除 .openclaw/ 和临时文件
- push 到 GitHub（网络允许时）

### 轮转 E：Skills 自检（每6次心跳，与 D 交替）
- 检查 HEARTBEAT.md 本文件确认上次检查时间
- 检查 skillhub CLI 是否可用（`skb --version`）
- 检查 akshare 是否可用（`python -c "import akshare; print('ok')"`）
- 异常则记录到今日 memory

## 触发即时通知的条件
- 重要邮件到达
- 日历事件 < 2 小时
- 天气剧变
- 手动要求

## 沉默条件
- 深夜 23:00–08:00（非紧急）
- 刚检查完 < 30 分钟前
- 无新内容

## 状态记录
记录到 `memory/heartbeat-state.json`：
```json
{
  "lastChecks": {
    "email": null,
    "memory": null,
    "weather": null,
    "git": null,
    "skills": null
  }
}
```
