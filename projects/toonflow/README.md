# Toonflow 项目文档

> AI 短剧工厂 — 小说→角色→剧本→分镜→视频 全链路创作平台
> 接入日期：2026-04-13 | 版本：v1.1.4

---

## 基本信息

| 项目 | 内容 |
|------|------|
| 官方仓库 | https://github.com/HBAI-Ltd/Toonflow-app |
| 最新版本 | v1.1.4（2026-04-11 发布）|
| 安装包大小 | Windows x64: 285.1 MB |
| 开源协议 | Apache-2.0 |
| GitHub Stars | 6775 |
| 技术栈 | Electron + TypeScript + Express + SQLite |

---

## 架构分析

### 源码结构
```
data/          (319 files) — SQLite 种子数据 + 技能库 + 模型
  skills/     (291 files) — 核心技能定义（角色/剧本/分镜提示词模板）
  models/     (9 files)   — 模型配置
  vendor/     (9 files)   — AI 服务商配置
  web/        (7 files)   — 前端静态资源

src/           (227 files)
  agents/     (7 files)   — AI Agent 核心逻辑
  routes/     (177 files) — API 路由（novel/script/storyboard/workbench/setting...）
  lib/        (4 files)   — 工具库
  utils/      (20 files)  — 通用工具
  socket/     (8 files)   — WebSocket 通信
  types/      (2 files)   — TypeScript 类型定义
```

### 核心依赖
```
@ai-sdk/*         — 多 Provider AI SDK（OpenAI/Anthropic/DeepSeek/Zhipu/Qwen等）
@huggingface/transformers — 本地模型推理支持
ai (Vercel)       — LLM 调用封装
better-sqlite3    — 本地 SQLite 数据库
express + socket.io — HTTP + WebSocket API 服务
sharp             — 图片处理
axios             — HTTP 请求
```

---

## 能力边界

### ✅ 可以离线运行
- 小说解析与角色生成（接本地 LLM 或带 API key 的模型）
- 剧本结构生成与编辑
- 分镜提示词工程
- SQLite 本地存储（项目、剧本、分镜数据全部本地）
- 艺术风格管理（291 个内置技能模板）

### ⚠️ 必须联网（云端 API）
- AI 图像生成（需配置图片生成服务商）
- AI 视频生成（Minimax，需 API Key）
- 在线更新检查
- 用户认证（可选）

### ❌ 暂不支持
- 本地视频生成（无 ComfyUI/OpenVoice 集成）
- 中文小说细节适配（取决于使用的 LLM）
- 一键导出到专业剪辑软件

---

## 与现有工具的关系

| 工具 | 职责 | 与 Toonflow 的关系 |
|------|------|--------------------|
| Toonflow | 内容创意层（小说→剧本→分镜）| 新增，核心引入 |
| ComfyUI（秋叶包）| 本地图像/视频生成执行层 | 互补：Toonflow 出提示词→ComfyUI 出图 |
| akshare | 财经数据 | 独立，无交集 |
| mm/img | 图像生成（云端）| 与 Toonflow 图片 API 二选一 |

**核心互补路径：**
```
Toonflow（内容创意）
  → 角色设定（本地/云端 LLM）
  → 剧本（本地/云端 LLM）
  → 分镜提示词（本地/云端 LLM）
  → AI 图像（云端或 ComfyUI）
  → AI 视频（云端或 ComfyUI）
```

---

## 安装状态

| 项目 | 状态 | 路径 |
|------|------|------|
| 安装包下载 | 🔄 进行中（断点续传）| `toolbox/ToonFlow-1.1.4-win-x64-setup.exe` |
| VC++ 运行库 | ❓ 待确认（安装时检查）| 缺失则安装 |
| LLM API | ❌ 未配置 | 需配置后使用 |
| 图片生成 API | ❌ 未配置 | 需配置后使用 |
| 视频生成 API | ❌ 未配置 | 需配置后使用 |

---

## 使用前提

1. **安装**：双击 `ToonFlow-1.1.4-win-x64-setup.exe`
2. **LLM 配置**：设置 → 服务商配置（推荐 DeepSeek / Zhipu / Qwen）
3. **图片生成配置**：设置 → 服务商配置（推荐即梦 / 通义万相 / OpenAI DALL-E）
4. **视频生成配置**：设置 → 服务商配置（Minimax）

---

## 待办

- [ ] 安装包下载完成后执行安装
- [ ] 安装 VC++ 运行库（如需要）
- [ ] 首次启动测试
- [ ] 配置 LLM 服务商
- [ ] 测试小说→剧本完整流程
- [ ] 对接 ComfyUI（如计划本地视频生成）
- [ ] 与 ComfyUI 秋叶包整合测试
