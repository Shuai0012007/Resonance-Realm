# 【v1.0.8】共鸣树 / Resonance Tree —— 生成 + 刷新入口
# 执行位置 = 树根所在的地表方块（本维度 y=4 已是共鸣土）。全部相对坐标，与调用维度/高度无关。
# 1) 树干不存在 → 生成完整共鸣树（幂等：生成后 ~ ~1 ~ 是共鸣原木，重复扫描不会叠树）
execute unless block ~ ~1 ~ resonance:resonance_log run function resonance:res_tree_do
# 2) 树干存在但树冠缺叶 → 只补树叶（旧存档 / 叶子被砍 / 旧版树冠 BUG 都能刷新出树叶）
#    检查点是 5×5 树冠的角格 ~2 ~4 ~2：旧版树冠中心被原木占据，不能拿中心格当判据。
execute if block ~ ~1 ~ resonance:resonance_log unless block ~2 ~4 ~2 resonance:resonance_leaves run function resonance:res_tree_leaves
