#import "sheet.typ": *

// Add independent topics to the array. Each topic stays in one column.
#let notes = (
  topic("A1", [验收条件], src: [自拟示例])[
    #entry(hint: [如何验证], en: [Specify the metric, the threshold and the test conditions.])
  ],
)
#sheet(flow([01 · 知识点], [按主题查找], notes))
