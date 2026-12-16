# 添加技能

新技能放在 `skills/<name>/SKILL.md`，与现有技能并列。用小写字母、数字和单连字符命名。保持主入口简短，描述写清能解决的问题和触发条件。建议用英文写可移植的技能正文，仓库文档可以用中文。

```text
skills/<name>/
  SKILL.md
  agents/openai.yaml     可选的 Codex 展示信息
  references/           按问题读取的说明
  scripts/              可重复运行的辅助程序
  assets/               输出真正需要的资源
```

只创建用得到的文件。避免在示例、测试、仓库根目录添加第二份 SKILL.md。所有技能内部资源使用相对路径，单独安装时不能依赖同级技能或仓库根目录。第三方技能按需引用，在复制或改编前核实授权与署名要求。公开提交前清理个人路径、凭据、生产日志和真实设备标识。

## 验证

从仓库根目录执行。结构检查使用 Python 3.10+ 与 PyYAML，安装测试在临时目录运行固定版本的 CLI。

```sh
python3 -m venv .venv
.venv/bin/python -m pip install PyYAML
.venv/bin/python scripts/check.py
node tests/dependencies.cjs
node tests/scaffold.cjs
bash tests/install.sh
```

提供一个应该命中的请求和一个容易误触的相邻请求。审查实际结果和副作用。修改浏览器检查脚本时，用已有的 Playwright 和 Chromium 运行下列浏览器测试，或设置 PLAYWRIGHT_PATH 指向本机已有的 playwright-core。该依赖仅用于浏览器测试。

```sh
node tests/audits.cjs
node tests/controls.cjs
node tests/motion.cjs
DURATION_MS=60000 node tests/probe.cjs
```

## 行为验收示例

| 请求 | 预期 |
| --- | --- |
| 下拉菜单在深色模式下刺眼，Escape 后焦点丢失 | webapp-design 优先检查现有组件、弹层主题和焦点恢复 |
| 每两秒刷新时表格跳动，筛选后偶尔显示旧记录 | realtime-data-ui 检查稳定 ID、列宽与响应顺序 |
| 同一分段选项在两个页面的选中背景相反 | webapp-design 比对实际组件、滑块伪元素和主题覆盖 |
| 表格刷新稳定，但重要列经常截断 | realtime-data-ui 抽样测量列宽和截断比例，并检查窄屏布局 |
| 只审查，不要改代码 | 给出可观察证据和位置，保持项目不变 |
| 只优化后端 SQL 或绘制海报 | 两个技能都无需激活 |
| 无刷新样本、没有可运行的浏览器 | 明确缺少哪些证据，避免宣称动态验收通过 |
