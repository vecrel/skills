# vecrel/skills

可独立安装的 Agent Skills。每个技能只处理一类问题，支持在 Codex 等兼容工具中按项目选用。

| 技能 | 适用场景 | 示例 |
| --- | --- | --- |
| [webapp-design](skills/webapp-design/SKILL.md) | 跨页面组件与实体一致性、后台布局、表单联动、动效和视觉回归 | 用 `$webapp-design` 改进策略选择器，快速切换后保留最后一次选择 |
| [realtime-data-ui](skills/realtime-data-ui/SKILL.md) | 表格信息密度、日志聚合、实时刷新与交互稳定性 | 用 `$realtime-data-ui` 修复连接表刷新抖动，测量 60 秒的列宽偏移 |

## 安装

在目标项目根目录运行 [Skills CLI](https://github.com/vercel-labs/skills)。先列出可用技能，或进入交互选择。

```sh
npx skills add vecrel/skills --list
npx skills add vecrel/skills
```

只安装一个到当前项目的 Codex 环境，或明确选中两个。以下命令任选一条。

```sh
npx skills add vecrel/skills --skill realtime-data-ui -a codex -y
npx skills add vecrel/skills --skill webapp-design realtime-data-ui -a codex -y
```

省略 `-a codex` 可按 CLI 提示选择工具。需要跨项目使用时可加 `-g`。安装后按客户端要求重新加载技能列表。

## Vecrel Design System · v0.7

[Vecrel UI](skills/webapp-design/references/design-system.md) 与所有脚手架共用同一份源码，包含 Button、IconButton、SegmentedControl、EntityLabel、StatusBadge、Select、DatePicker、Switch、Input 和 Tooltip，以及弹窗、抽屉、浮层、提示、实时表格、分页、应用框架、侧栏、顶栏、图表、迷你趋势图和指标卡。预览包含模拟监控台、组件示例和可搜索文档。支持明暗主题和减少动效模式。示例只使用模拟数据。

已安装 webapp-design 的项目可生成独立预览。在本仓库运行时将下方的 .agents/skills 换成 skills。

```sh
node .agents/skills/webapp-design/scripts/ui.cjs preview ui-preview
cd ui-preview
npm install
npm run dev
```

已有 React 19 + TypeScript 项目也可以只导出组件和 CSS。请在包含 src 的项目根目录运行，目标目录必须尚未创建。新表单控件依赖 @base-ui/react 1.9.0 和 lucide-react 1.91.0。导出后手动引入一次样式。已使用本仓库脚手架的项目直接使用内置组件即可。

```sh
node .agents/skills/webapp-design/scripts/ui.cjs export src/vecrel
```

在仓库根目录运行 `node tests/scaffold.cjs` 可验证预览、源码导出和八种脚手架组合的组件一致性。安装 Playwright 后，运行 `node tests/catalog.cjs http://localhost:5173` 可验证已启动的预览页，按实际地址调整端口。

## Web 应用脚手架

`webapp-design` 优先参考 [ReUI Full-page Templates](https://reui.io/templates) 的页面组织和技术栈。已核对 [24 个模板的公开标签与来源](skills/webapp-design/references/reui-inventory.md)。全部使用 React、TypeScript 和 Tailwind CSS，23 个使用 Base UI，20 个采用 Nova 风格，18 个选用 Lucide。版本由本仓库独立选定。模板均标注 Ultimate 授权，仓库只提供原创示例。

新项目默认 Vite 8，按需选择 Next.js 16。生成器预置 shadcn/ui 的 `base-nova` 配置、ReUI 注册表、主题变量、键盘可操作的 Tab 和固定布局表格。建议使用 Node 24 LTS。下列命令从安装技能的项目根目录执行。

```sh
node .agents/skills/webapp-design/scripts/scaffold.cjs --plan --preset dashboard --with query
node .agents/skills/webapp-design/scripts/scaffold.cjs my-app --preset dashboard --with query
cd my-app
npm install
npm run dev
```

| 预设 | 适用场景 | 基础栈之外的依赖 |
| --- | --- | --- |
| minimal | 轻量单页 | 无 |
| dashboard | 看板、数据分析 | TanStack Table、Recharts |
| operations | 运维、监控和基础设施管理 | dashboard 加 TanStack Query、React Hook Form、Zod、Vitest、Geist 与 Geist Mono |
| workflow | 节点编辑、流程编排 | React Flow、Motion、dnd-kit、React Hook Form、Zod |

`dashboard` 和 `operations` 默认生成[内嵌式应用框架](skills/webapp-design/references/app-shell.md)，包含可折叠图标栏、页面搜索、独立手机抽屉和一体化指标区。桌面导航偏好在本地保存。

[运维工作区](skills/webapp-design/references/operations.md)参考 ServerOS 的布局，桌面使用独立全局顶栏和居中搜索，页面操作留在内容区，手机搜索收进抽屉。使用 `--preset operations` 生成。其他预设可用 `--with typography` 单独选择本地字体。`minimal` 和 `workflow` 保留简洁布局。执行 `--plan` 可查看布局和依赖。安装 Playwright 后，可对已启动的示例运行 `node tests/app-shell.cjs http://127.0.0.1:5173`，检查导航、搜索、移动抽屉和减少动效模式。

所有预设都会生成 [Button、IconButton 和 SegmentedControl](skills/webapp-design/references/surfaces.md)，以及支持明暗主题的 `src/surfaces.css`。示例包括表格排序、重置和主题按钮。现有项目可单独复用样式变量与组件。

通过 `--framework next` 选择 App Router。用 `--with motion,forms` 组合功能。已有项目先用 `--plan`，避免覆盖或更换现有框架。预设声明应用依赖，安装技能本身不会安装这些包。参见[选择指南](skills/webapp-design/references/scaffold.md)和[版本清单](skills/webapp-design/assets/starter/stack.json)。

## 按需审查产品界面

主入口只列出选择指南。两个技能可独立使用，额外的检查函数通过已有浏览器测试执行，不会自动安装依赖或访问站点。按任务选择相应的检查。

| 遇到的问题 | 使用指南 | 浏览器检查 |
| --- | --- | --- |
| 同一控件在不同页面样式不一 | [优先复用设计系统](skills/webapp-design/references/design-system.md) · [实体一致性](skills/webapp-design/references/entity-consistency.md) | 比对同状态元素与伪元素的计算样式 |
| 图表的月份、日期选择器、请求范围不一致 | [交互语义](skills/webapp-design/references/interaction-semantics.md) | 用受控响应核对值、操作顺序和最终结果 |
| 侧栏底部、弹层或窄屏视图容易遗漏 | [产品完整性](skills/webapp-design/references/product-completeness.md) · [视觉回归示例](skills/webapp-design/references/visual-regression.md) | 检查裁剪、视口、文本对比度与组件差异 |
| 列宽稳定但关键信息常被截断 | [信息密度与测量示例](skills/realtime-data-ui/references/data-density.md) | 按列报告样本量、字符数分位数、可见行数与截断比例 |
| 日志刷屏或翻页丢失位置 | [日志查看器](skills/realtime-data-ui/references/log-viewer.md) | 核对分组前后条数、翻页、跟随与暂停 |

测试使用合成数据。检查结果是复核线索，无法判断的情况单独标记。图标的视觉对齐、浮层遮挡、渐变和图片背景等仍需结合截图判断。

## 原生控件审查

`webapp-design` 自带[源码扫描和浏览器检查](skills/webapp-design/references/audit.md)。在项目根目录指定前端源码目录即可扫描。使用 Node.js 18+，扫描本身无需安装依赖。

```sh
node .agents/skills/webapp-design/scripts/scan-controls.cjs src
```

扫描列出候选位置。交付前还需要检查展开的菜单、日期面板和弹窗，确认隐藏的原生控件没有重复焦点或影响提交。可选的 `--strict` 仅针对疑似浏览器弹窗调用返回失败。

## 动效验收

切页、标签、菜单、日期面板和抽屉需要检查中间帧、最终状态、快速反向操作和减少动态效果模式。参见[动效说明和逐帧检查脚本](skills/webapp-design/references/motion.md)。

## 按需安装第三方技能

安装 `webapp-design` 时只安装主技能。支持运行本地命令的助手在实际使用时按[任务选择指南](skills/webapp-design/references/dependencies.md)调用脚本。日常小改动通常无需外部技能，每个任务最多选两个，视觉审查和深度改版互斥。

| 任务 | 参数 | 官方来源 |
| --- | --- | --- |
| 视觉审查 | visual | [unslop](https://github.com/heydamir/unslop) |
| 深度视觉改版 | redesign | [Impeccable](https://github.com/pbakaus/impeccable) |
| 复杂动效 | motion | [Emil Design Engineering](https://github.com/emilkowalski/skills/tree/main/skills/emil-design-eng) |
| 浏览器兼容性 | compat | [Modern Web Guidance](https://github.com/GoogleChrome/modern-web-guidance) |
| 已使用 shadcn/ui 的组件 | shadcn | [shadcn](https://github.com/shadcn-ui/ui/tree/main/skills/shadcn) |
| 综合界面审查 | review | [Web Design Guidelines](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) |

也可在目标项目手动运行。需要 Node.js 18+，首次下载需要支持稀疏检出的 Git 和 GitHub 网络访问。多包仓库请从应用子目录执行，并调整脚本路径。

```sh
node .agents/skills/webapp-design/scripts/ensure-skills.cjs motion compat --check
node .agents/skills/webapp-design/scripts/ensure-skills.cjs motion compat
node .agents/skills/webapp-design/scripts/ensure-skills.cjs motion compat --offline --json
```

- `--check` 只检查。设置 `WEBAPP_DESIGN_OFFLINE=1` 可关闭下载。缺失时助手继续使用主技能。
- 先核对项目和用户目录下已有技能。缺失或版本不同时，将[指定提交](skills/webapp-design/dependencies.json)的副本下载到项目 `.agents/.webapp-design/`，验证 SHA-256 后直接读取所需章节。原有安装保持不变。
- 辅助副本不注册进全局或项目的技能列表，避免额外自动触发。脚本不执行上游代码，也不安装 UI 库。助手会根据用户要求和项目规范选用建议。
- `shadcn` 仅在应用目录存在对应的 components.json 配置或 package.json 依赖时安装。其他项目返回 `not-applicable`。

## 维护

新增技能请看 [贡献指南](CONTRIBUTING.md)。仓库级测试、文档和开发工具放在技能目录外，单独安装即可获得运行时需要的文件。
