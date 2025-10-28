# R语言绘制柱状图示例

# 创建示例数据
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# 绘制柱状图
barplot(values, 
        names.arg = categories,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue",
        border = "black")

# 可以添加数值标签
text(x = barplot(values, names.arg = categories, plot = FALSE) - 0.1, 
     y = values + 1, 
     labels = values, 
     pos = 3, 
     cex = 0.8)

# 如果需要保存图片，可以使用以下命令
# png("barplot.png", width = 800, height = 600)
# barplot(values, 
#         names.arg = categories,
#         main = "示例柱状图",
#         xlab = "类别",
#         ylab = "数值",
#         col = "lightblue",
#         border = "black")
# dev.off()