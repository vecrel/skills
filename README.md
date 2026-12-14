# vecrel/skills

可独立安装的 Agent Skills。每个技能只处理一类问题，支持在 Codex 等兼容工具中按项目选用。

| 技能 | 适用场景 | 示例 |
| --- | --- | --- |
| [webapp-design](skills/webapp-design/SKILL.md) | 原生控件排查、统一表单与浮层、键盘交互和切换动效 | 用 `$webapp-design` 改进策略选择器，快速切换后保留最后一次选择 |
| [realtime-data-ui](skills/realtime-data-ui/SKILL.md) | 轮询和推送造成的列宽、顺序、焦点、滚动或图表问题 | 用 `$realtime-data-ui` 修复连接表刷新抖动，测量 60 秒的列宽偏移 |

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

## 原生控件审查

`webapp-design` 自带[源码扫描和浏览器检查](skills/webapp-design/references/audit.md)。在项目根目录指定前端源码目录即可扫描。使用 Node.js 18+，扫描本身无需安装依赖。

```sh
node .agents/skills/webapp-design/scripts/scan-controls.cjs src
```

扫描列出候选位置。交付前还需要检查展开的菜单、日期面板和弹窗，确认隐藏的原生控件没有重复焦点或影响提交。可选的 `--strict` 仅针对疑似浏览器弹窗调用返回失败。

## 动效验收

切页、标签、菜单、日期面板和抽屉需要检查中间帧、最终状态、快速反向操作和减少动态效果模式。参见[动效说明和逐帧检查脚本](skills/webapp-design/references/motion.md)。

## 控制上下文

先按问题选一个主技能。客户端通常会在发现阶段读取技能名称与描述，具体加载行为取决于客户端。详细用法放在技能内部的 references 中，只读当前分支。两个技能之间没有强制依赖，安装它们不会拉取第三方技能、UI 组件库或应用框架。

| 需要补充的判断 | 可选来源 |
| --- | --- |
| 已有界面的视觉审查 | [unslop](https://heydamir.design/unslop) 或 [Impeccable](https://github.com/pbakaus/impeccable)，择一 |
| 动效的触发、方向和中断 | [Emil Design Engineering](https://github.com/emilkowalski/skills/tree/main/skills/emil-design-eng) |
| 浏览器原生控件与兼容性 | [Modern Web Guidance](https://github.com/GoogleChrome/modern-web-guidance) |
| 项目已使用 shadcn/ui | [shadcn 官方技能](https://github.com/shadcn-ui/ui/tree/main/skills/shadcn) |
| 交付前的界面代码审查 | [Web Design Guidelines](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) |

以上是可选参考。遇到具体缺口时再查对应来源。保持项目现有约束，核对实际安装版本，避免把多个风格指南的要求叠加。技能无法保证模型的实际 token 开销或输出正确性。

## 维护

新增技能请看 [贡献指南](CONTRIBUTING.md)。仓库级测试、文档和开发工具放在技能目录外，单独安装即可获得运行时需要的文件。
