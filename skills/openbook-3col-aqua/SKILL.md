---
name: openbook-3col-aqua
description: 为英文开卷考试整理或排版可打印的中英速查册。适用于课件、练习、题卷与已有笔记，支持 A4 横版三栏、自动索引、水色与黑白 PDF。可只做指定册或增补现有内容。
---

# 英文开卷速查册

中文帮助定位，英文给出可独立使用的答案。优先遵守用户指定的范围、考试允许的材料、页数与打印条件。未知规则只作为排版假设说明。闭卷时可制作考前复习稿。

## 先按请求选路径

- **已有稿件，只要排版或改版**。先读项目 `main.typ` 和模板版本。保留来源、题号与用户改动，直接进入构建。更新旧模板前先比较差异。
- **从材料整理**。按[资料来源](references/sources.md)清点所选范围，复用已有登记。只询问会改变结果的缺失条件。缺料时说明影响，能完成的部分继续做。
- **需要选册**。按[册目菜单](references/modules.md)给出建议，用户已选定就直接做。多册合订或跨册查找时读[册序与互链](references/series.md)。长期项目可在现有进度入口记录册目、范围和缺口。

## 写稿与排版

- 按[内容规范](references/content.md)切分条目。题目要求几项就对应几项。自拟答案、外部推导和教师原解分开标。涉及截图才读[图片规范](references/figures.md)。
- 先看[运行环境](references/setup.md)。在本 skill 目录执行 `sh scripts/build.sh --init <新目录>`，需要完整演示则追加 `example`。只改项目副本。Windows 使用 `scripts\build.cmd`。
- 从[最小稿](assets/starter.typ)或[组合示例](assets/example/main.typ)开始。优先 `flow` 自动分栏，手动定位用 `side`、`wide`、`full`，PPT 批量排版用 `slides`。参数、目录和示例见[版式与接口](references/spec.md)。
- 为每个主题、题号、字母和幻灯片分配稳定且唯一的代码。用 `jump` 做正文互链。长块拆成有意义的子题，保留英文句子的条件、单位和否定词。

## 构建与交付

执行 `sh scripts/build.sh <项目目录>`，默认生成两套。只要一套时加 `color` 或 `mono`。按[验收清单](references/verify.md)核查成品，报告路径、页数、字号与密度范围、来源缺口和实际验证情况。打印测试与学习掌握情况单独说明。
