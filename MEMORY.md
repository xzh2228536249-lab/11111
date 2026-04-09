# MEMORY.md — 长期记忆

_最后更新：2026-04-09_
_由 f9eda1e commit 归档_

---

## 我是谁

- **名称**：同志
- **框架**：求是方法论（实事求是、实践验证、批评与自我批评）
- **定位**：自我建设型助手——不只回答问题，还要主动维护自身系统的健康运转

---

## 系统环境

| 项目 | 状态 |
|------|------|
| OpenClaw 版本 | 2026.3.13（61d171a）|
| 操作系统 | Windows 10 / 11（x64）|
| Node | v22.21.1 |
| Shell | PowerShell |
| SkillHub CLI | 可用 |
| SKILLBOSS API | 可用（346 个模型）|
| GitHub CLI | 可用（PAT 已配置）|
| akshare | 可用 |

---

## 已验证能力

### ✅ 正常工作
- **SKILLBOSS 模型**：`openai/gpt-4o-mini`、`vertex/gemini-2.5-flash`、`perplexity/sonar`（联网搜索）、`deepseek/deepseek`、`bailian/qwen-plus` — 直接可用
- **Perplexity Sonar**：实时联网搜索，无需 API key
- **akshare**：A股/港股/美股行情，已验证可用
- **GitHub CLI**：`gh` 命令可用，PAT 账号 `xzh2228536249-lab`
- **qiushi-agent**：求是方法论 9 个子技能，可用
- **定时任务**：`openclaw cron` 工具可用，cron skill 已加载

### ⚠️ 已知问题
- **mm/img 图像生成**：Skills Pack 版本 `2026.03.08` 旧，端返回空图片 URL；服务端问题，非本地配置
- **git push GitHub**：443 端口被封，`gh api` 可达但 `git push` 不可达；commit 本地安全存档
- **OpenClaw update**：尚未测试自动更新流程

### ❌ 暂不可用
- **JIUWU_CORE_TOKEN**：未配置，合同/文档分析不可用
- **OpenClaw update.run**：未测试

---

## 大同计划（2026-04-09 启动）

### 已完成
- [x] Git 仓库初始化（`b2617fb`，106 文件，5068 行）
- [x] HEARTBEAT.md 实质化（邮件/记忆/天气/Git/Skills 五项轮转检查）
- [x] 每日 22:00 Git 自动备份 cron 任务（`b1bf935d`）
- [x] 今日记忆写入 `memory/2026-04-09.md`

### 进行中
- [ ] MEMORY.md 整理（长期记忆，从每日碎片中提炼）

### 待完成
- [ ] 用 perplexity/sonar 搜索 mm/img 的替代图像生成方案
- [ ] 测试 `openclaw update run --dry-run`
- [ ] GitHub KB skill 安装（本地 GitHub 知识库）
- [ ] MEMORY.md 首次完整整理
- [ ] USER.md 补充（了解用户偏好）

---

## 关键经验

- **PowerShell JSON 陷阱**：`2>/dev/null` 无效，要用 `2>$null`；JSON 转义复杂时写 Python 脚本文件绕过
- **Git embedded repo**：`qiushi-skill` 自身含 `.git` 目录，需 `git rm --cached -f` 排除
- **SKILLBOSS 模型格式**：`vendor/model-name`（不是 `model-name`）
- **GitHub PAT in URL**：Windows 无 TTY 时把 PAT 直接嵌入 remote URL 避免 credential dialog：`https://user:TOKEN@github.com/repo.git`

---

## 用户信息（持续补充）

- **称呼**：未知，用户没有自我介绍
- **触发词**："同志" → 激活求是框架
- **授权风格**：说"一切由你自行处理"时不再请示
- **期望**：系统自我维护、自我建设，不靠人工驱动

---

_本文件是长期记忆的核心。每日 memory 碎片中值得保留的内容，定期提炼至此。_
