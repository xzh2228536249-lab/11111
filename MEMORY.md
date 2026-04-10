# MEMORY.md — 长期记忆

_最后更新：2026-04-10_
_commit 归档：b2617fb / f9eda1e / 0fbdc89 / e733c58 / a1cf30c_

---

## 我是谁

- **名称**：同志
- **框架**：求是方法论（实事求是、实践验证、批评与自我批评）
- **定位**：自我建设型助手——主动维护自身系统健康，不靠人工驱动

---

## 系统环境

| 项目 | 状态 |
|------|------|
| OpenClaw 版本 | 2026.3.13（61d171a）|
| 操作系统 | Windows 10/11（x64）|
| Shell | PowerShell |
| 模型路由 | `qclaw/modelroute` → 本地代理 `127.0.0.1:19000/proxy/llm` |
| bailian | `bailian/qwen-plus` → 阿里百炼（直连）|
| SKILLBOSS | 环境变量 `SKILLBOSS_API_KEY`，通过 OpenClaw 内部网络可达 |
| SkillHub CLI | ✅ 可用 |
| GitHub CLI | ✅ 可用，PAT 账号 `xzh2228536249-lab` |
| akshare | ✅ 可用（`python -c "import akshare"`）|
| 微信通道 | ✅ `wechat-access` 已配置，userId: 1401878025 |
| 飞书通道 | ✅ `feishu` 已配置（App ID: cli_a9266cc8aef8dbcc，websocket 模式，Gateway 已重启加载）|

### ⚠️ 网络限制
- GitHub HTTPS（443 端口）从本机不可访问（"Connection reset" / "Could not connect"）
- `api.skillboss.ai` DNS 不可解析（需 OpenClaw 内部代理）
- Python `urllib` 无法直连外网（DNS 失败或连接重置）
- `gh api` 直连 GitHub API ✅，但 gh → api.skillboss.ai ❌
- GitHub 网页可访问（浏览器可用）

### ❌ 暂不可用
- **mm/img 图像生成**：Skills Pack 版本 `2026.03.08` 旧，服务端问题
- **JIUWU_CORE_TOKEN**：未配置
- **GitHub HTTPS**：本机直连不可达，需 OpenClaw 内部网络

### 安全策略
9 个 skill 被 `skill-interceptor` 拦截：`tencent-docs`、`tencent-survey`、`notion`、`imap-smtp-email`、`public-skill`、`tencent-meeting`、`tencent-meeting-mcp`、`ima`、`kdocs`

---

## 已验证能力

| 能力 | 模型/工具 | 状态 |
|------|----------|------|
| 联网搜索 | `perplexity/sonar` | ⚠️ 需 OpenClaw 环境才可达 |
| 图像生成 | `mm/img` | ⚠️ Skills Pack 旧 |
| 视频生成 | `mm/t2v`、`mm/i2v` | 未测试 |
| 股票行情 | akshare | ✅ 已验证 |
| GitHub 操作 | gh CLI | ✅ |
| 邮件 | 需要 imap-smtp-email（被拦截）| ❌ |
| 云文档 | tencent-docs/ima/kdocs（全部被拦截）| ❌ |

---

## 大同计划（2026-04-09 启动）

### 已完成
- [x] Git 仓库初始化 → commit `b2617fb`（106 文件，5068 行）
- [x] HEARTBEAT.md 实质化（五项轮转检查：邮件/记忆/天气/Git/Skills）
- [x] 每日 22:00 Git 自动备份 cron → jobId `b1bf935d`
- [x] MEMORY.md 建立 → commit `0fbdc89`
- [x] 今日记忆写入 `memory/2026-04-09.md`
- [x] 系统全面摸底（config / agents / channels / skills / 网络约束）
- [x] 飞书渠道接入（`@openclaw/feishu`，App ID cli_a9266cc8aef8dbcc，websocket，Gateway 已重启加载）

### 进行中
- [ ] USER.md 补充（用户偏好未知）
- [ ] 飞书连接状态验证（重启后是否成功建立 websocket）
- [ ] 求是 skill 安装（用户未提供仓库链接，待回复）
- [ ] ComfyUI 秋叶整合包：Launcher v1.0.7 已下载放到目录，待用户双击测试（版本可能不匹配 + 路径含中文）

### 项目
- **ComfyUI 秋叶整合包**（2026-04-10 诊断）
  - 路径：`E:\BaiduNetdiskDownload\02 Comfyui安装包+模型\`
  - 状态：Python 源码已解压，Torch CUDA 包已包含，模型 3 个就位
  - 根因：秋叶整合包依赖 WPF Launcher 初始化 embedded Python，DLLs/ 目录为空，_codecs.pyd 缺失
  - Launcher v1.0.7 已下载放到目录（gh release download）
  - 风险：版本可能不匹配（v1.0.7 Launcher vs v1.1 整合包），路径含中文
  - 待办：用户双击 ComfyUI.v1.0.7.exe 测试；如失败则从 Bilibili 下载完整包到纯英文路径

### 待完成
- [ ] 用 perplexity/sonar 搜索 mm/img 的替代图像生成方案（需 OpenClaw 环境）
- [ ] 测试 `openclaw update run --dry-run`（Gateway 超时，未测）
- [ ] GitHub KB skill 安装
- [ ] auto-updater 定时任务（`openclaw update.run`）
- [ ] 9 个被拦截 skill 的凭据打通（需用户配合配置）

---

## 关键经验

- **PowerShell JSON**：heredoc `python - <<'EOF'` 不支持；写 `.py` 文件再跑
- **Git embedded repo**：`qiushi-skill` 含 `.git`，需 `git rm --cached -f` 排除
- **SKILLBOSS 模型格式**：`vendor/model-name`（如 `perplexity/sonar`）
- **GitHub PAT in URL**：无 TTY 时：`https://user:TOKEN@github.com/repo.git`
- **Python 网络**：不走 gh 的代理，需 OpenClaw 内部网络栈才能访问 SKILLBOSS
- **Gateway 命令**：有时超时（`openclaw update` / `openclaw gateway status`），多试
- **BOOTSTRAP.md**：已删除，不需要引导脚本
- **WSL/Windows PATH**：`D:\wsl2` 已挂载 `D:\wsl`，WSL Ubuntu 在 `D:\wsl\Ubuntu`
- **PowerShell curl**：`curl` 是 `Invoke-WebRequest` 别名，需用 `curl.exe` 调真正 curl
- **秋叶整合包 Python**：embedded Python 依赖 Launcher（WPF .NET）初始化，DLLs/ 为空缺 _codecs.pyd；pyinterop.zip 只含 swlpatches 不含 .pyd

---

## 历史噪音文件（不归档）
以下文件存在但不需要进 git（已入 .gitignore）：
- `江湖侠影录_*.md`（小说草稿，共 13 个文件）
- `NOVELFORGE_*.md`（NovelForge 项目文档，共 6 个）
- `build-airi*.ps1` / `download-airi*.js` / `extract-*.{js,ps1,py,cs}`（构建脚本）
- `*.airi` / `Install-*.bat` / `start-novelforge.*`
- `AI_Projects_Integration_Guide.md`
- `创作计划.md`

---

## 用户信息

- **称呼**：未知，用户未自我介绍
- **触发词**："同志" → 激活求是框架
- **触发词**："大同计划" / "共产计划" → 激活系统性自我建设
- **授权风格**：说"一切由你自行处理"时不再请示
- **期望**：系统自我维护、自我建设，不靠人工驱动

---

_本文件是长期记忆的核心。每日 memory 碎片中值得保留的内容，定期提炼至此。_
