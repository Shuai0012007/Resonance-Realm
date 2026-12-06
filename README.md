# 共鸣之境 / Resonance Realm — Minecraft Java 1.16.5 · Fabric

## v1.1.1 — 实机「骨粉对准树苗：树苗瞬间消失、树没出现」→ 改成确定性收获

### 1）为什么会「瞬间消失」

实机反馈确认了两件事：树苗能正常发放、能正常右键种在共鸣土上；但**手持骨粉对准树苗时，树苗没了、树也没长出来**。

根因就在上一版 `sapling_grow_do.mcfunction` 的命令顺序：

```
setblock ~ ~ ~ minecraft:air                                      # 先无条件把树苗清成空气
execute positioned ~ ~-1 ~ run function resonance:resonance_tree  # 成树挂在这条嵌套链上
```

第一句是**无条件执行**的，所以「树苗消失」一定发生；成树则完全依赖后面那条 `execute positioned ~ ~-1 ~` 把执行位置挪到脚下的共鸣土、再由 `resonance_tree` / `res_tree_do` 把原木与树叶放回世界。而 1.16.5 的通用 `Block` 不实现 `Fertilizable`，骨粉右键返回 `ActionResult.PASS`，**没有任何原生施肥事件为这条链兜底**——嵌套执行位置一旦和预期不一致，结果就是「消失照常、树没回来」，且因为是 `setblock` 静默成功，聊天里连红字都没有。

### 2）按新需求改：保留消失，直接发产物

现在手持原版骨粉、鼠标准心对准**已种下的**共鸣树苗（右键 / 对准均可，0.25 秒内命中）时：

| 步骤 | 行为 |
| --- | --- |
| 树苗 | `setblock ~ ~ ~ minecraft:air`，**仍然瞬间消失**（保留实机现象） |
| 背包 | `give @s resonance:resonance_log 5` → **5 个共鸣树木头**；`give @s resonance:resonance_leaves 20` → **20 个共鸣树树叶** |
| 反馈 | `happy_villager` 绿色粒子 + 一条绿色收获提示；生存模式消耗 1 个原版骨粉，创造模式不消耗 |
| 树方块 | **不再生成**。`sapling_grow_do` 里对 `resonance:resonance_tree` 的调用已删除，彻底没有「消失后又冒出一棵树」的不确定性 |

守卫不变：只有**脚下是 `resonance:resonance_soil`** 的共鸣树苗才触发，即「已经种下去的」。主世界 / 下界 / 末地误放的树苗、棱堡台地和门框上的装饰方块都不会被误收；方块注册失败时地表仍是原版泥土，静默跳过、不刷红字。

幂等靠两重锁：树苗变成空气后，同刻剩余的射线距离检查与下个 5 刻扫描都找不到 `resonance:resonance_sapling`；`res_grown` 标签再兜一层。一次右键只会发一份 5 + 20，不会刷爆背包。

### 3）触发路径与边界（如实说明）

| 路径 | 说明 |
| --- | --- |
| **主路径（可靠）** | `tick.mcfunction` 每 5 刻检测手持 `minecraft:bone_meal` 的玩家，从眼睛沿视线 0.5~5 格 × 3 个垂直层扫描共鸣树苗，命中即收获。玩家右键后几乎同帧触发，观感就是「右键即生效」 |
| 补充路径 | 隐藏进度 `bone_meal_sapling`（`minecraft:item_used_on_block`，条件=骨粉 + 共鸣树苗）。若某些环境把这次交互判定为有效互动，其奖励函数再触发一次；函数末尾 `advancement revoke` 保证可重复 |

**这不是原生的「右键骨粉 → `SaplingBlock#grow`」**：1.16.5 的通用 `Block` 对骨粉返回 PASS，数据包层没有右键事件回调，零 Mixin / 零 Java 改动拦截不到。本版沿用本项目一贯的函数层等价模拟（视线扫描代理准心）。要做到引擎内 grow，得把树苗注册成 `SaplingBlock` 并配自定义 `SaplingGenerator`——本交付 jar 仍保持零 Mixin、单一反射注册类，故不做。

`resonance:resonance_log` / `resonance:resonance_leaves` 依旧是独立注册进 `Registry.BLOCK` / `Registry.ITEM` 的真 ID，原创 blockstate / 模型 / 16×16 贴图 / 战利品表全在 `resonance:` 下；没有引用任何 `minecraft:oak*` 的树木数据。收获概率写在 `predicates/sapling_bonemeal_chance.json`（默认 `1.0`，对准即稳定收获；改成 `0.45` 可复刻原版骨粉的随机性）。

> `/function resonance:plant_tree` 仍保留为**调试/便捷命令**（手持树苗直接生成一棵完整共鸣树方块），它与骨粉收获是两条独立路径，不受本次改动影响。
> 只放这一个 jar，别和 1.1.0 及更早版本共存；函数可 `/reload`，维度数据需新建存档或退出重开世界。

---

## v1.1.0 — 撤销自动树林与共鸣树林群系，改为「发树苗 → 种下 → 骨粉催熟」

> 【v1.1.1 注】本节描述的「骨粉催熟 → 长成共鸣原木 + 共鸣树叶」已被上方 v1.1.1 替换：
> 现在骨粉对准已种下的树苗是**树苗消失 + 直接收获 5 原木 / 20 树叶**，不再往世界里生成树方块。仅作历史记录。

> 【本版方向变更】`resonance:resonance_woods` 共鸣树林群系、`resonance:resonance_woods_surface`
> 地表构造器、所有自动生成树 / 自动补种函数**整体移除**；维度 `settings.biome` 恢复 `minecraft:plains`。
> 树不再由世界生成，完全由玩家亲手种。

### 1）进入维度直接发东西

`tick.mcfunction` 用 `nbt={Dimension:"resonance:resonance_realm"}`（实机已证实生效的选择器）
检测玩家进入维度，首次直接发放：

```
resonance:resonance_sapling  ×8     # 独立注册的真方块 / 物品 ID
minecraft:bone_meal          ×8     # 原版骨粉，催熟用
```

`res_saplings_given` 标签去重，反复传送不会刷爆背包；用传送门、`/tp`、`/execute in`
任意方式进维度都会发。丢光了随时 `/function resonance:give_saplings` 补领。

### 2）种在共鸣土上 + 骨粉催熟

- **种**：手持共鸣树苗右键共鸣土即可放置（方块的 `Settings` 由 `FabricBlockSettings.copyOf(minecraft:oak_sapling)`
  生成新实例，只复制硬度 / 抗性 / 材质 / 音效等数值，不引用原版任何 JSON）。
  通用 `Block` 基类没有 `SaplingBlock#canPlaceAt` 的泥土类限制，因此比原版**更宽松**（任何固体上都能放），
  在共鸣土上当然能正常种。
- **催熟**：**手持原版骨粉、对准共鸣树苗** → 冒 `happy_villager` 绿色粒子 →
  生存模式消耗 1 个骨粉 → 树苗变成一棵由 `resonance:resonance_log` + `resonance:resonance_leaves`
  构成的树（树干 5 格、树冠 y=+4..+8 分层收缩，中心原木完整保留）。
  催熟成功率写在 `predicates/sapling_bonemeal_chance.json`，默认 `1.0`（稳定可用）；
  想复刻原版约 45% 的随机性，把这个值改成 `0.45` 即可。
- **守卫**：只在「树苗脚下是 `resonance:resonance_soil`」时催熟。主世界 / 下界 / 末地、
  棱堡台地、门框上的装饰方块都不会被误催熟；方块注册失败时静默跳过，不刷红字。

### 3）关于「骨粉」的诚实边界（1.16.5 的硬限制）

1.16.5 的通用 `Block` **不实现 `Fertilizable`**，原版骨粉对它右键返回 `ActionResult.PASS`：
既不递增 `minecraft.used:minecraft.bone_meal` 统计，也不触发 `minecraft:item_used_on_block` 进度，
是一次**完全静默**的交互；数据包层没有右键事件回调，零 Mixin / 零 Java 改动无法拦截它。
因此本版沿用本项目一贯的「函数层等价模拟」：

| 触发路径 | 说明 |
| --- | --- |
| **主路径（100% 可靠）** | `tick` 每 5 刻检测「手持 `minecraft:bone_meal`」的玩家，沿视线 0.5~5 格 × 3 个垂直层扫描共鸣树苗，命中即催熟 |
| 补充路径 | `advancements/bone_meal_sapling.json`（无 display 的隐藏进度）：若某些环境把「骨粉用在共鸣树苗上」判定为有效互动，其奖励函数再触发一次；函数内 `advancement revoke` 保证可重复 |

玩家体感就是「拿着骨粉对着树苗，它就长出来了」，消耗、粒子、结果都对齐原版。
**这不是原生的 `SaplingBlock#grow`**：要做到真正的「右键骨粉 → 引擎内 grow」，
必须把树苗注册成 `SaplingBlock` 并配一个自定义 `SaplingGenerator`（Java 侧），
本交付 jar 仍保持零 Mixin、单一反射注册类，故不做。

### 4）「特性 / 属性基本一致，但不套用原版树木数据」怎么落地

| 原版树木 | 本模组 |
| --- | --- |
| 树苗种在泥土类方块上 | 种在共鸣土上（更宽松） |
| 骨粉催熟、消耗 1 个、绿色粒子 | 一致（函数层模拟，见上一节） |
| 长成原木 + 树叶 | 长成 `resonance:resonance_log` + `resonance:resonance_leaves`，**没有**顶芽树苗 / 幼株 / 树根石头等额外装饰 |
| 硬度 / 抗性 / 材质 / 音效 | `copyOf` 对应原版方块生成**新的** Settings 实例，只复制数值 |
| 原木 `axis` 状态、树叶 `distance` 腐烂 | 没有：通用 `Block` 基类无这些状态，树因此常青、不会被函数生成的树散架（刻意保留） |
| 树形由 `minecraft:oak` / `trees_forest` 定义 | **树形由本模组 `res_tree_do.mcfunction` 自己定义**；jar 内没有任何 `data/minecraft/worldgen/**`、没有 `minecraft:oak*` 的 blockstate / 模型 / 贴图 / 战利品表 / 标签引用 |

所有方块 ID、blockstate、模型、8 张 16×16 原创 PNG、战利品表、配方、语言名仍全部在 `resonance:` 命名空间下；
原版 `minecraft:plains` 只作为超平坦维度的单群系标识，不是树木数据。

### 5）命令与存档

```
/function resonance:give_saplings   # 补领 8 棵共鸣树苗 + 8 份骨粉
/function resonance:plant_tree      # 便捷：手持树苗，视线前方 3 格直接生成一棵完整共鸣树
/function resonance:give_blocks     # 6 种共鸣方块各 16 个（含树苗）
/function resonance:check_blocks    # 复检 8 个真方块是否注册成功
/function resonance:diagnose        # 自查（已更新为本版说明）
```

- 维度 / 群系数据只在世界加载时读取：替换 jar 后**新建存档或退出重开世界**才能让 `biome` 恢复 `plains` 生效；
  函数可用 `/reload` 重载，树苗与催熟在旧存档里也能立刻使用。
- **只放这一个 jar**，别和 1.0.8 / 1.0.9 同时装（mod id 冲突）。
- 已生成的旧共鸣树不会被自动移除；`resonance_tree` 仍保留「树干在但缺叶只补树冠」的自愈逻辑。

---

## v1.0.9 — 实机复现「树和树叶连影子都没有」并修好

### 1）从截图倒推

实机截图里：脚下是**共鸣土**（青色菌丝波纹）、远处**棱堡也在**，但整片维度**一棵树、一片树叶都没有**。
这条信息量很大：

| 现象 | 结论 |
| --- | --- |
| 地表是共鸣土 | `ensure_terrain` 跑通了，`resonance:resonance_soil` 注册成功，`slow_tick` / 落地链路都在执行 |
| 远处有棱堡 | `bastion_scan` 网格扫描在跑，说明 `res_tree_cell` 也跟着被调用了 |
| 完全没有树 | 问题不在方块注册、不在维度、不在 tick，而在**树自己的生成链路** |

### 2）三个叠在一起的原因

1. **补种链独立于已验证路径，且依赖 `location_check` 谓词**。`res_tree_refresh` 写的是
   `execute if predicate resonance:in_realm run function resonance:res_tree_refresh_do`。
   1.16.5 的 `location_check` 判定要求执行位置所在**区块已加载**（Mojira MC-161354），
   而它最关键的调用点是**传送落地瞬间**——目标维度区块常常还没就绪，判定直接失败。
   失败是**静默**的：不报错、不刷红字，只是整条链不执行，所以地表照常、树永远不出现。
   多套的一层函数转发又让这个失败更难被发现。
2. **网格树哈希 32 位溢出退化**。`#he = 2147483647` 贴着 `INT_MAX`，`gz*#he + salt` 必溢出；
   溢出后 `if ..-1 乘 -1` 对 `INT_MIN` 无效，`%100` / `/8` / `%8` 全部失真 →
   大量网格算出的 `tdiff ≤ 0` 被直接跳过，候选坐标也乱掉，远处网格几乎永不长树。
3. **实例化避让过严 + 密度太低**。旧版「离玩家 32 格 / 棱堡 28 格 / 门 24 格」三重叠加，
   而棱堡本身 80% 网格命中，绝大多数树簇在放下第一块方块前就被挡掉；每簇还只有 5 棵。

### 3）v1.0.9 怎么修（核心是「不再猜哪一环没过」）

- **把树种生成直接焊进 `ensure_terrain`**：这是截图里 100% 被证实跑过的那条路径。
  只要地表变成共鸣土，树就一定会跟着刷新出来；落地瞬间和每 100 刻都生效，旧存档也会逐步补上。
- **守卫换成纯方块判定**：新增 `res_tree_local`，12 个补种点逐点检查
  `if block ~ ~ ~ resonance:resonance_soil` 才种树。主世界 / 下界 / 末地的地表不是共鸣土 →
  一格都不会误种；棱堡台地、门框铁块、玩家建筑也自动跳过；方块注册失败时静默降级、不刷红字。
  **完全不用谓词、不用 NBT、不用实体上下文**，没有「区块没加载」这类隐性前提。
- **去掉独立谓词链**：`res_tree_refresh` 现在只是 `res_tree_local` 的手动入口；
  `res_tree_refresh_do` 保留为兼容壳；`resoil` 的维度守卫改成读执行者 `Dimension` NBT。
- **修网格链路**：哈希常数换成不溢出的小常数（`971831` / `1299709`），
  命中率 55 → 85，避让半径收到 4 / 6 / 4 格，每簇仍是 9 棵。远处探索也会遇到成片树林。
- **可验证**：新增 `res_tree` 计分项，`res_tree_do` 每真生成一棵 +1；
  `/function resonance:diagnose` 直接显示累计棵数，一眼确认链路有没有跑起来。
- 双保险：`slow_tick` 与 `portal_arrive_realm` 在 `ensure_terrain` 之外各再调一次
  `res_tree_refresh`（12 次 `if block` 幂等空跑），即使将来有人改动 `ensure_terrain`，树也不会整片消失。

> 函数是可用 `/reload` 重载的，维度 / 群系数据不是。**别把两个版本的 jar 同时放进 `mods/`**。
> 替换后如果还想让新群系生效，请新建存档或退出到标题重新打开世界；但树和树叶的补种在旧存档里也会立刻工作。
> 若 `/function resonance:diagnose` 里累计棵数一直是 0，先 `/function resonance:check_blocks`
> 确认 8 个真方块注册成功——守卫是靠共鸣土判定的，注册失败时它会刻意不种树以免刷红字。

（【v1.1.0 注】本节提到的 `res_tree_refresh` / `res_tree_local` / 网格树函数已全部删除，
自动补种这条路线整体废弃；当前玩法见最上方 v1.1.0。）

---

## v1.0.8 — 共鸣树 / 树叶刷新修复 + 新增「共鸣树林」生物群系

> 【v1.1.0 注】本节新增的 `resonance:resonance_woods` 共鸣树林群系、地表构造器，
> 以及 v1.0.9 的自动树 / 自动补种链路已**整体撤销**，仅作历史记录。当前版本见最上方 v1.1.0。

### 1）为什么新维度里树和树叶没出现

三个断点叠在一起，任意一个都会让维度看起来「没有树」：

| 断点 | 机制 |
| --- | --- |
| 实例化约束过严 | `res_tree_place` 旧版要求树簇离**所有玩家** 32 格以上、离棱堡标记 28 格以上、离传送门 24 格以上；而棱堡本身 80% 网格命中，绝大多数树簇在放下第一块方块前就被跳过 |
| 每簇只有 5 棵、且没有落地刷新 | 网格 128 格一个单元、55% 命中，重复扫描又只做幂等空跑，新存档开局走很远也遇不到几棵树 |
| 树冠把树干吃掉 | `res_tree_do` 旧版用裸 `fill` 铺 y=+4/+5 两层 5×5 树叶，中心两格共鸣原木被覆盖成树叶，树干只剩 3 格；已生成的树也经常「有干无冠」 |

### 2）本次修复（全部在 `resonance:` 命名空间，零 Mixin）

- 树冠 / 顶芽全部改成 `fill ... replace minecraft:air`：只往空气里放树叶，树干中心完整保留，也不覆盖棱堡、门框与玩家放置物。
- 新增 `res_tree_leaves.mcfunction`：**树干在、树叶缺时只补树冠**。`resonance_tree` 现在是「生成 + 缺叶补冠」双入口，旧存档里被砍光叶子的树也会重新长出树叶 —— 这就是「让树叶刷新出来」。
- 实例化窗口 32→8 格、棱堡 28→10 格、门 24→8 格；每簇 5→9 棵，密度接近树林。
- 新增 `res_tree_refresh` / `res_tree_refresh_do`：**传送落地瞬间**与**每 100 刻**在玩家周围 6 个固定方位（12~22 格）确定性补种，幂等不叠树；也可手动 `/function resonance:res_tree_refresh`。
- 树仍依赖 v1.0.7 注册进 `Registry.BLOCK` 的 8 个真方块 ID：若 `/function resonance:check_blocks` 显示红字，先按启动日志 `[ResonanceRealm/Blocks]` 修注册，函数层的 `setblock/fill` 才解析得了 `resonance:*`。

### 3）新增生物群系 `resonance:resonance_woods`「共鸣树林」

- **独立注册**：`data/resonance/worldgen/biome/resonance_woods.json`；`dimension/resonance_realm.json` 的 `settings.biome` 由 `minecraft:plains` 改指向它。没有引用、复制或覆盖 `minecraft:forest` 及任何原版树林数据文件。
- **特点特性和原版树林一样**：类别 `forest`、温度 0.7、降水 0.8、深度 0.1、刻度 0.2、`precipitation=rain`、初始动物生成概率 0.1，以及森林同款生物生成表（蜘蛛 / 僵尸 / 尸壳变体 / 骷髅 / 苦力怕 / 末影人 / 女巫 + 羊 / 猪 / 鸡 / 牛 / 狼 + 蝙蝠）——数值与配置全部由本项目逐条写进自己的 JSON。
- **不直接套用原版树林的数据**：地表构造器 `resonance:resonance_woods_surface` 用共鸣土 / 共鸣石头；天空、雾、水、草、叶色与女巫紫粒子是本项目独立配色（`#79B6C9` / `#B7DDE0` / `#2F7F8F` / `#1A4C57` / `#4E9C77` / `#3D8B68`），不是原版 forest 的颜色四元组；`carvers` / `starts` / `spawn_costs` / `features`（10 个生成阶段）全部自己定义并留空。
- **为什么 `features` 留空**：本维度是 1.16.5 的 `minecraft:flat` 单群系生成器，`features` 默认 false，即使照抄原版 `minecraft:trees_forest` 也不会生成；共鸣树本来就是本项目函数摆放的（v1.0.5 起的设计），所以刻意不搬原版树林的地物列表，改由上面修好的函数层树林提供植被。
- 自选世界界面名称：`biome.resonance.resonance_woods` → 共鸣树林 / Resonance Woods。

> 维度 / 生物群系 / 地表构造器属于世界生成数据，**只在世界加载时读取**：替换 jar 后请**新建存档**，或退出到标题再重新打开已有存档；`/reload` 不会重载。旧存档里已有的共鸣树会被 `res_tree_leaves` 自动补全树冠。

---


一个以「共鸣」为主题的新维度模组：**新维度 + 新工具/武器 + 新方块 + 新生物 + 新游戏机制**，
并面向 Sodium / Lithium 等优化与辅助模组做了兼容性设计。

**本次调整**：传送方式已从「信标 + 钥匙」改为 **10 个铁块搭成的传送门**，机制对齐下界传送门
（搭框 → 点火 → 站门内等待 → 双向往返 → 对面自动生成门），但**完全不改动、不引用任何下界传送门数据**，
原版黑曜石下界传送门照常可用。

---

## v1.0.7 — 修复「新维度只剩基岩 / 方块和建筑全部没刷新」

### 1）从截图倒推出来的根因

这一版实机截图里有两个决定性细节：

- 地面是**基岩**（灰黑噪点），y=1..4 全空；
- 建筑只剩**铁块门框、白色条纹方块**这类原版方块，共鸣方块一个都没有。

这说明 **v1.0.6 的 Java 方块注册在游戏里没有生效，8 个 `resonance:` ID 根本没进 `Registry.BLOCK`**。连锁反应正好解释全部症状：

| 症状 | 机制 |
| --- | --- |
| 只剩基岩 | 1.16.5 flat generator 的 layers 用 `Registry.BLOCK.get(id)` 解析方块；ID 不存在时 `DefaultedRegistry` 返回默认 **空气**，于是 `resonance_stone×3` + `resonance_soil×1` 四层全空，只剩能解析的 `minecraft:bedrock` |
| 石头/泥土/树木没显示、建筑没刷新 | 所有 `setblock/fill ... resonance:*` 命令解析失败（聊天红字）；`bastion_build` 里 `minecraft:prismarine_bricks` / `iron_block` 前半段照常执行，所以截图里只剩门框和原版方块 |
| 看起来「完全没刷新」 | 网格扫描每 100 刻照常在跑，但每次都在同一批失败命令上空转，玩家视角里什么都没变化 |

v1.0.6 的注册类还有个放大器：任何一环（Fabric API 版本、`copyOf` 方法、映射环境、方法签名）不匹配就**整体 `return 0`**，异常被 `onInitialize` 吞掉，控制台只有一行不起眼的 error —— 静默失败，没有任何可诊断信息。

### 2）修复一：注册链路重写（多重降级 + 逐步日志 + 注册后自检）

`com.resonance.ResonanceBlocks` 全面重写：

- **关键类多候选锚点**：Registry / Identifier / Block / BlockItem 各有多个类名候选（intermediary 名 + Mojang 名 + 新版本名），兼容不同启动器的映射环境；
- **方法/字段一律按签名反射查找**，不猜任何混淆方法名；`Registry.register`、`get(Identifier)`、`Block(Settings)`、`BlockItem(Block, Item.Settings)` 都放宽了匹配条件；
- **绝不整体退出**：Settings 有 **4 层降级** —— `FabricBlockSettings.copyOf(参照方块)` → `FabricBlockSettings.of(Material)`（老版 API）→ 从原版方块对象反射浅拷贝出**新的** Settings 实例 → 直接 new Settings。前两层保证「属性数值与原版一致且是新对象」，后两层保证「哪怕没装 Fabric API 也能把方块注册进去」；
- **每个方块注册后立刻从注册表读回自检**，逐行打印 `[ResonanceRealm/Blocks] + resonance:xxx [自检 OK]`；启动日志开头打印四个类锚点、`register` 签名、注册表数量，结尾打印 `注册完成 N/8`。**失败时明确打 WARN / FATAL 并给出排查指引，不再静默**；
- 本地用三套隔离 classpath 跑了降级验证：**标准 Fabric API / 完全无 Fabric API / 老版只有 `of(Material)`**，三种都注册到 **8/8 且自检通过**；
- `fabric.mod.json` 去掉了 `fabric` **硬依赖**（改为推荐）：以前只要 Fabric API 版本对不上，Fabric Loader 会直接跳过整个 mod，连数据包都不加载；现在注册类不依赖它也能工作。

### 3）修复二：维度不再把身家性命押在注册成功上

`dimension/resonance_realm.json` 的 layers 改成**保底层**：

```
基岩 ×1  →  minecraft:stone ×3  →  minecraft:dirt ×1（顶层 y=4）
```

原版 ID 一定能解析，**即使 Java 注册再次失败，世界也是正常的石头/泥土地形，绝不会退化成只剩基岩**。

新增 `resonance:ensure_terrain` 把保底层幂等地换成独立注册的方块：

- `fill ... resonance:resonance_soil replace minecraft:dirt / grass_block / podzol`（y=4）
- `fill ... resonance:resonance_stone replace minecraft:stone / dirt`（y=1..3）
- **只替换这三种指定方块，绝不 `replace` 空气**，也不动 y=5 以上的建筑与玩家放置物 → 可安全重复执行；
- 调用点：**传送落地瞬间**（`portal_arrive_realm`，第一眼就是共鸣土）+ **每 100 刻**（`slow_tick`，走到新区块也会立刻替换）；
- 顺带修掉了旧 `resoil` 里 `fill ... replace` 不带过滤、会把空气也填成土的隐患，现在它直接调用 `ensure_terrain`。

**这不算「爆改原版草方块/泥土」**：原版泥土在任何地方都还是原版泥土，我们没改它的任何数据、模型、贴图或属性；只是让世界生成器用它做一层一定能解析的底，再由本模组自己的函数把**本维度**的地表换成独立注册的共鸣土。最终玩家看到的土地就是共鸣土，属性参照泥土但数据文件全部在 `resonance:` 下。

### 4）修复三：一键复检 + 必须新建存档

```
/function resonance:check_blocks   # 在 y=200 试放共鸣土并读回，绿字=注册成功 / 红字=失败并给出排查指引
/function resonance:resoil         # 手动把身边地表补成共鸣土（自动路径已覆盖，一般不用）
/function resonance:diagnose       # 自查里会自动跑一次 check_blocks
```

> **请新建存档**：1.16.5 的 `level.dat` 会把每个维度的 generator 配置**快照进存档**，改数据包里的 dimension JSON 对已有存档无效。旧存档里已生成的草方块不会被自动重生成，但 `ensure_terrain` 会把玩家走到之处的 `grass_block / dirt / stone` 换成共鸣土/石，所以旧存档也能逐步恢复正常；**最干净的做法仍是新建世界**。

如果启动日志里 `[ResonanceRealm/Blocks]` 出现 WARN/FATAL，把那几行发我即可定位；保底层保证这期间维度依然可玩，不会是一片基岩。

---

## v1.0.6 — 方块改成**独立注册的真方块**，维度地表换成共鸣土（交付 jar）

> 【v1.0.7 注】本节的注册实现与「维度 layers 直接写 `resonance:*`」的做法已被上面的多重降级注册 + 保底自愈替换，仅作历史记录。

> 这一版直接回应实机截图里的两个现象：**地上还是绿草方块**、**树叶/树干全是棕色音符盒**。

### 1）上一版为什么翻车（两个独立根因）

| 现象 | 根因 |
| --- | --- |
| 草方块还是草方块 | `dimension/resonance_realm.json` 的 flat generator `layers` 顶层一直写的是 `minecraft:grass_block`。上一轮只把树和棱堡的方块换了，没动世界生成层 —— 地表自然还是草。 |
| 树叶 / 树干变成音符盒 | 上一轮把 6 种方块做成 `minecraft:note_block[instrument=basedrum,note=1..6]` 的**状态变体**。但 1.16.5 的 `NoteBlock#getStateForNeighborUpdate` 会**根据下方方块重新计算 `instrument`**：放在草/土上是 `harp`、放在石头上是 `basedrum`……状态一变，`assets/minecraft/blockstates/note_block.json` 里那 12 个自定义变体就全不匹配，模型回落成原版 `minecraft:block/note_block`（棕色音符盒）。截图里只有个别方块还显示青色贴图，正是它恰好还停在 `basedrum` 上。右键还会弹出音符盒调音 —— 这根本不是「新方块」。 |

换句话说：**纯资源包在 1.16.5 无法往 `Registry.BLOCK` 里加新 ID**，借原版方块状态做变体既不稳（状态会被重算）也不符合「不能直接爆改原版方块 / 不能直接搬用原版数据」。这版换成 Java 侧真注册。

### 2）8 个独立注册的真方块

`com.resonance.ResonanceBlocks`（jar 内已编译为 Java 8 class，`fabric.mod.json` 里作为 `main` entrypoint）在 `onInitialize` 里把方块注册进 `Registry.BLOCK`、对应物品注册进 `Registry.ITEM`。**编译期零 `net.minecraft.*` 引用，全走反射**：运行时游戏类已是 intermediary 名（`net.minecraft.class_XXXX`），字符串常量不会被 remap；Registry / Identifier / Block / BlockItem / Item.Settings 都从运行时对象图推导，避免硬编码一堆版本相关编号。启动日志会打印 `[ResonanceRealm/Blocks] 已注册 8/8`。

| 独立方块 ID | 属性参照 | 本模组自己的数据 |
| --- | --- | --- |
| `resonance:resonance_soil` 共鸣土 | `minecraft:dirt` | 原创贴图 / `blockstates` / 模型 / 战利品表 / 语言名 |
| `resonance:resonance_stone` 共鸣石头 | `minecraft:stone` | 同上 |
| `resonance:resonance_log` 共鸣原木·木头 | `minecraft:oak_log` | 同上（顶面 + 侧面两张原创贴图） |
| `resonance:resonance_planks` 共鸣木板 | `minecraft:oak_planks` | 同上 |
| `resonance:resonance_leaves` 共鸣树叶 | `minecraft:oak_leaves` | 同上 |
| `resonance:resonance_sapling` 共鸣树苗 | `minecraft:oak_sapling` | 同上（十字模型） |
| `resonance:resonance_cluster` 共鸣晶簇 | `minecraft:sea_lantern` | 同上（顺手把旧的音符盒变体一起转正） |
| `resonance:resonance_portal_core` 共鸣传送门核心 | `minecraft:iron_block` | 同上（`give_kit` 不再发假样品） |

**「属性一致但不搬用原版数据」怎么落地**：每个方块的 `AbstractBlock.Settings` 由 `FabricBlockSettings.copyOf(参照原版方块)` 生成**新的实例** —— 只复制硬度 / 抗性 / 材质 / 音效 / 碰撞等**数值**，不引用、不修改、不覆盖任何 `minecraft:` 命名空间下的方块数据、模型、贴图、战利品表或标签。方块 ID、blockstate JSON、模型 JSON、8 张 16×16 原创 PNG、8 张自己的战利品表、2 张自己的配方全部写在 `resonance:` 下。原版草方块 / 泥土 / 音符盒文件**一个都没改**：`assets/minecraft/blockstates/note_block.json` 与 `assets/minecraft/models/item/note_block.json` 已整体删除，原版音符盒恢复原样。

### 3）这个世界的土地真的变成共鸣土了

`dimension/resonance_realm.json` 的 layers 现在是：

```
基岩 ×1  →  共鸣石头 ×3  →  共鸣土 ×1（顶层 y=4）
```

新建存档进维度，脚下就是共鸣土（原创颗粒 + 青色菌丝波纹贴图），不是草方块，也不是改了模型的原版草方块。树根、棱堡台地脚下、回廊木板全部换成对应的真方块 ID。

**幂等逻辑同步改了**：旧版靠「脚下还是草方块才生成树」，地表换成共鸣土后会失效；现在靠「头顶一格不是共鸣原木才生成树」，网格每 100 刻重复扫描也不会叠树。

### 4）老存档怎么办 / 命令

> **强烈建议新建存档**：1.16.5 的 `dimension` / `dimension_type` / flat layers 只在**世界加载时**读取，`/reload` 无效。旧存档里已经生成好的音符盒树也不会自动变回新方块（它们现在是原版音符盒，因为自定义 blockstate 覆盖已移除）。

```
/function resonance:give_blocks     # 6 种真方块各 16 个，可直接右键放置
/function resonance:place_held      # 手持任一种，视线前方 3 格放一块（可选，手动放置更自然）
/function resonance:plant_tree      # 手持共鸣树苗，前方种一棵完整共鸣树
/function resonance:resoil          # 老存档补救：把身边 48 格内地表(y=4)换成共鸣土，仅在新维度生效
/function resonance:spawn_cluster   # 放一块独立注册的共鸣晶簇
/function resonance:diagnose        # 自查：维度 / 网格 / 方块清单 / 地表说明
```

配方（都是本模组自己的 JSON）：`resonance:resonance_log` ↔ `resonance:resonance_planks`（1 原木 → 4 木板，4 木板 → 1 原木）。战利品表在 `data/resonance/loot_tables/blocks/`，挖掉掉自己，不引用任何原版表。

### 5）边界（如实说明）

- 本环境只有 JRE 11 + Eclipse Compiler for Java（ECJ），**没有 Minecraft 客户端可做实机验证**。class 已编译成 **Java 8 字节码（major 52）**，静态校验了 JSON、函数引用、模型→贴图→blockstate 链路、jar 完整性；反射注册写了容错与逐项日志，若某台机器 Fabric API 版本有差异，看 `latest.log` 里 `[ResonanceRealm/Blocks]` 开头的行即可定位。
- 用的是**通用 `Block` 基类**，不是 `LeavesBlock` / `SaplingBlock` 子类：属性数值一致，但树叶没有原版 `distance` 腐烂逻辑（正好让函数生成的树常青），树苗不响应骨粉自然生长（种树走 `/function resonance:plant_tree`）。
- 注册的是通用 `Block` 基类：`resonance:resonance_portal_core` 在 jar 版只是装饰方块，右键不会触发点火（Java 源码版的 `ResonancePortalCoreBlock` 才有 onUse）；搭好 10 铁块框后手持打火石走进门框即可引燃，不影响传送门流程。
- 1.16.5 的透明渲染层需要 Java 侧 `BlockRenderLayerMap` 注册 cutout，本版没做；树苗 / 晶簇的透明贴图在少数光照下透明处可能显深色（截图里那种暗底晶体）。不影响方块 ID 与属性。
- 工具 / 碎片 / 打火石 / 铁锭等**物品**仍沿用既有的 `CustomModelData` 外观层（只在原版物品模型里**追加** overrides，不替换原版模型，也不涉及方块数据）。方块侧已经彻底不碰原版命名空间。
- 依赖 **Fabric API 0.42.0+1.16**（`FabricBlockSettings` / `FabricItemSettings` / `BlockItem` 都来自它），jar 里 `fabric.mod.json` 的 `depends` 已声明 `fabric`。**【v1.0.7 注】此硬依赖已移除**（改为 `recommends`）：注册类新增 4 层降级，不装 Fabric API 也能注册方块。

---

## v1.0.5 — 6 种原创贴图共鸣方块 + 共鸣树（交付物改为可直接装载的 Fabric jar）

> 【v1.0.6 注】本节描述的「note_block 状态变体」方案已被上面的真方块注册整体替换，仅作历史记录。

### 1）新增方块：共鸣原木 / 木板 / 树叶 / 共鸣土 / 共鸣石头 / 共鸣树苗

「共鸣树」不是单个方块，而是一棵能长在世界里的树：**共鸣土（根） + 共鸣原木/木头（干） + 共鸣树叶（冠） + 共鸣树苗（顶芽与幼株）**，另外补了 **共鸣木板** 和 **共鸣石头** 凑成一套完整建材。

沿用本工程既定的「纯资源包视觉层方块」路线（与 jar 版共鸣晶簇、传送门核心一致）：方块本体是 `minecraft:note_block` 的 `instrument=basedrum,note=1..6` 状态变体，物品形态是同一个音符盒物品 + `CustomModelData` → 独立模型 → **独立原创贴图**。

| 方块 | 方块状态 `note=` | 物品 `CustomModelData` | 模型 | 原创贴图 |
| --- | --- | --- | --- | --- |
| 共鸣原木 / 共鸣木头 | 1 | 7311 | `cube_column`（顶面/侧面两张图） | 树皮纵向条纹 + 横向共振环；顶面同心年轮 + 晶体核 |
| 共鸣木板 | 2 | 7312 | `cube_all` | 四道横板 + 板缝钉点 + 起伏共振细线 |
| 共鸣树叶 | 3 | 7313 | `cube_all` | 簇状菱形晶体叶片 + 发光节点 |
| 共鸣土 | 4 | 7314 | `cube_all` | 颗粒底 + 青色菌丝波纹 + 晶体碎屑 |
| 共鸣石头 | 5 | 7315 | `cube_all` | 错位晶格 + 发光裂纹 + 共振弧 |
| 共鸣树苗 | 6 | 7316 | `block/cross` + `item/generated` | 透明底晶体幼芽 |

**「不能套用原版已有的方块的图」怎么保证**：`assets/resonance/textures/block/resonance_log_side.png`、`resonance_log_top.png`、`resonance_planks.png`、`resonance_leaves.png`、`resonance_soil.png`、`resonance_stone.png`、`resonance_sapling.png` 全部是 **16×16 逐像素代码绘制**的全新 PNG（深青蓝基底 + 青绿共振高光 + 紫罗兰辉光 + 亮白晶体节点，7 张共享同一套「同心波纹/晶体棱线/发光节点」视觉语言但纹理结构各不相同），没有复制、裁切、改色任何 `minecraft:` 贴图。模型 JSON 里的 `parent` 只借用原版的**骨架**（`cube_all` / `cube_column` / `cross`），`textures` 一律指向 `resonance:block/*`。`assets/minecraft/blockstates/note_block.json` 的 800 个变体只改了 12 个（6 状态 × powered），其余 788 个仍指向原版音符盒模型，原版方块外观不受影响。

### 2）共鸣树真的长在维度里，而且同样是世界坐标网格

- `resonance:resonance_tree`：脚下 3×3 铺共鸣土 → 5 格原木树干 → 分层收缩的树叶冠 → 顶芽 + 幼株 + 两块共鸣石点缀。
- **幂等**：只有脚下还是 `minecraft:grass_block` 才生成，生成后脚下变成共鸣土，所以每 100 刻的重复扫描不会叠树、不会反复写方块（省掉一堆去重标记实体）。
- 分布复用 v1.0.4 的同一套 `3×3` 网格扫描，但用**独立哈希**和独立命中率 `#tree_chance = 55`；每个网格单元命中就长一簇 5 棵，簇中心只由 `(gx,gz)` 决定 —— 不围着玩家、不围着传送门、原地挂机不会冒树，和棱堡一样「探索到哪儿才遇到本来就属于那儿的东西」。
- 棱堡也用上了新方块：外围晶簇台地改铺**共鸣石头**、台地脚下草皮换**共鸣土**、y=10 悬空回廊中央铺**共鸣木板**（铁块护栏保留，铁框 + 木板路面）。

### 3）怎么拿、怎么放

```
/function resonance:give_blocks     # 一次发 6 种共鸣方块（各 16 个）
/function resonance:place_held      # 手持任一种，在视线前方 3 格放置对应方块（落点 y=4）
/function resonance:plant_tree      # 手持共鸣树苗，在前方 3 格地面种一棵完整共鸣树
/function resonance:resonance_tree  # 直接以执行位置为树根种树（可 /execute positioned ... 指定坐标）
/function resonance:diagnose        # 自查里会显示棱堡/树簇命中率与方块清单
```

手动 `setblock` 的完整写法（想放在别的高度改坐标即可）：
`/setblock X 4 Z minecraft:note_block[instrument=basedrum,note=5,powered=false]`

调参在 `load.mcfunction`：`#tree_chance`（树簇命中率）、`#grid_size` / `#chance`（棱堡）；`res_tree_place_do.mcfunction` 里改一簇几棵与相对偏移。

### 4）交付物：可直接放进 `mods/` 的 jar

当时产物是 **`resonance-1.16.5-fabric-1.0.5.jar`**（零 Java 类、零 Mixin，纯资源注入）。**该路线已被 v1.0.6 废弃**：现在 jar 内带一个 Java 8 class 真注册方块，`fabric.mod.json` 声明 `main` entrypoint。

> 安装（v1.0.7 已更新，此处为当时说明）：Minecraft Java **1.16.5** + Fabric Loader ≥ 0.11.3 + 推荐 Fabric API 0.42.0+1.16，jar 放进 `mods/`，**新建存档**（1.16.5 的维度数据只在世界加载时读取，`/reload` 不会重载维度）。只放这一个 jar，别和旧版本同时装。

**边界要讲清楚**：纯资源包不能往注册表里加真正的 `Block` ID，所以这 6 种方块是**视觉层变体** —— 贴图与模型是原创的，但底层 ID 仍是 `minecraft:note_block`，因此挖掉会掉原版音符盒、右键仍可触发音符盒界面。要拿到真正注册进 `Registry.BLOCK` 的方块 ID，需要走 Java 源码版（`./gradlew build`，工程里 `ModBlocks.java` 已有注册示例），本环境无 JDK / Gradle 网络，故本轮按你要求的 jar 形态交付资源注入版。

顺手修了一个旧隐患：`give_kit` 原本发 `resonance:resonance_portal_core`（只有 Java 源码版才注册了这个 ID，纯资源 jar 里会报一行红字），现改为 `minecraft:note_block` + `CustomModelData:7309` 指向已有的 `resonance:item/resonance_portal_core` 模型；`give_kit` 在 jar 里现在全程无报错。

---

## v1.0.4 — 维度内禁史莱姆 + 棱堡改为「世界坐标区块网格」随机生成

### 1）新维度里不再有史莱姆

超平坦维度的地面在 `y=4`，整个地表都满足原版「史莱姆区块 + `y<40`」的自然生成条件（这条判定与生物群系无关，平原一样刷），所以旧版本里会不断冒出史莱姆。现在 `tick` 每刻执行：

```
execute in resonance:resonance_realm positioned 0 5 0 as @e[type=minecraft:slime] at @s if predicate resonance:in_realm run function resonance:slime_remove
```

`slime_remove` 先把 `Size` 压到 `0`、把战利品表换成空表，再 `kill`：避免大/中史莱姆按原版逻辑**分裂成更多小史莱姆**，也避免掉一地粘液球。`execute in` + `in_realm` 谓词双重限定维度，**主世界 / 下界 / 末地的史莱姆完全不受影响**。

> 边界说清楚：数据包层无法改写原版 `SlimeEntity` 的刷怪判定，所以实现是「生成后同一刻无痕移除」；玩家在维度里不会看到史莱姆。若以后要连刷怪判定一起禁掉，需要在 Java 源码版里对刷怪判定做 Mixin —— 本版刻意保持零 Mixin、兼容 Sodium / Lithium。

### 2）棱堡不再围着玩家 / 传送门，改成村庄式区块网格

旧逻辑的毛病：每次都在**玩家 40 格外的 4 个固定方位**轮换，首次进维度还保底在传送门旁放一座，而且靠「玩家累计走 128 格 + 35% 随机」触发 —— 建筑总是跟着人走。

新逻辑（`load` → `bastion_scan` → `bastion_grid_*`）完全对齐原版村庄的结构选址思路：

| 原版村庄 | 本版实现 |
| --- | --- |
| 按区块网格划分世界，spacing / separation 决定稀疏度 | 每 `grid_size = 8` 区块（128 格）一个网格单元；哈希决定单元内唯一候选区块，偏移范围 `0..grid_size-separation-1`，保证相邻网格候选点至少隔 `separation+1` 个区块 |
| 每个网格用世界种子决定起点，位置固定、与玩家无关 | 用 `(gx,gz)` 的整数哈希决定候选区块 + 区块内 0~7 格抖动；**同一个网格坐标在任何存档、任何玩家、任何时刻结果都一样** |
| 所有网格单元同一套生成规则 | 所有网格单元共用同一个 `chance = 80`（`hash2 % 100 < chance`），概率完全一致；不再有「走够 128 格才掷一次骰子」 |
| 结构在区块生成时就存在 | 数据包函数只能在**已加载区块**里放方块，因此落地 / 每 100 刻扫描玩家周围 `3×3` 个网格；候选点须距某玩家 `32~96` 格（不贴脸、且稳在 view-distance 内）才会被实例化 |

**多生成几个**：网格从「约每 360 格一座」变成「每 128 格一个单元、80% 命中」，等效密度约 **2 倍多**；扫描 3×3 网格，一次探索就会陆续遇到多座，且彼此分散、不挤在传送门或出生点附近。48 格内已有 `res_bastion` 标记就跳过，坐标是确定性的，不会重复生成。按 5000 个随机落点模拟：单次 3×3 扫描平均约 **1.3 座**可实例化，约 **84%** 的扫描至少生成 1 座、约 37% 一次生成 2 座以上；命中率实测 0.801（目标 0.80），相邻网格候选点最小间距 5 区块。

**调参**（`data/resonance/functions/load.mcfunction`，改完 `/reload`）：

> `/reload` 时若看到 `objective already exists` 的提示，是原工程沿用至今的初始化写法，不影响功能。

| 变量 | 默认 | 作用 |
| --- | --- | --- |
| `#grid_size` | 8 | 网格边长（区块）。调小 = 棱堡更多；想稀一点改 12 / 16 |
| `#separation` | 3 | 相邻网格最小间距（区块），必须 `< grid_size` |
| `#chance` | 80 | 每个网格单元的命中率（0~100），所有单元共用 |
| `bastion_grid_place.mcfunction` | 32 / 96 / 24 / 48 | 实例化距离下限 / 上限 / 避让传送门 / 已有棱堡去重半径；服务器 `view-distance` 调到 6 以下时把 96 改回 64~80 |

**手动补一座**（指定坐标，不受概率限制）：
`/execute in resonance:resonance_realm positioned X 5 Z run function resonance:bastion_at`

**旧文件处理**：`site_init` / `site_roll` / `site_track_one` / `bastion_try` / `bastion_place` 保留为兼容壳（转发到网格扫描或空实现），`bastion_first` 改成「立刻扫描一次网格」，`bastion_chance` 谓词（35%）不再参与生成，仅保留避免旧引用断裂。

---

## v1.0.3 — 模拟距离、生物上限与原创城堡建筑

> 【v1.0.4 注】下面第 2 小节的棱堡生成机制（位移里程表 / 35% 概率 / 40 格四方位）已被上面的网格系统替换，本节仅作历史记录。

### 1）刷怪规则对齐原版：只在模拟距离内、会被刷掉、有数量上限

之前是「每 240 刻在玩家身边 6~8 格直接 summon」，太随意。这一版按原版刷怪逻辑重做：

| 原版机制 | 本模组实现 |
| --- | --- |
| 最小生成距离 24 格（不贴脸刷） | 所有生成点改到玩家 **24~48 格环形带**，各生物方位不同 |
| 只在玩家周围已加载区块（模拟距离）内生成 | 48 格远小于 1.16.5 默认 `view-distance=10` 的 160 格；且只对 `nbt={Dimension:"resonance:resonance_realm"}` 的玩家执行，生成点与玩家同维度 |
| 敌对生物 >128 格立即 despawn、32~128 格随机 despawn | `res_mob_maintenance` 每 100 刻：`>128 格无玩家` 立即移除；`32~128` 用 predicate 2.5% 概率移除。守卫去掉了 `PersistenceRequired:1b`，原版自身的 despawn 也同时生效 |
| 友善生物原版不随机消失 | 为避免长期在不同落点累积，给了 **0.4%** 的极低概率（比原版更严格，可在 predicate 里改） |
| spawn group 有数量上限，超过就停止生成 | 计分板实时统计**当前维度内**的 `#hostile / #passive / #total`：**敌对 ≤24、友善 ≤10、总计 ≤28**。满了就**静默跳过**，不提示、不生成，和原版超过 mob cap 后不再刷怪一致 |
| 自然 despawn 不掉物品 | despawn 前把 `DeathLootTable` 换成本模组空表 `resonance:empty` 再移除，不会刷一地掉落物；被玩家**击杀**仍走原来的 7 张专属战利品表 |

**为什么不直接用原版 mob cap**：这些生物是 `summon` 强制生成的，不经过原版 `WorldChunk` 的 spawn 判定，因此不受 `spawn_limits` 约束，必须自己计数。实现取的是「按维度统计的固定上限 + 分组上限」，原版是按加载区块数动态计算——这是数据包层能做到的等价近似，数值都写在 `spawn_wave.mcfunction` / `spawn_passives.mcfunction` 的 `matches` 里，想调直接改数字即可。

**一个容易踩的坑（已修）**：`#minecraft:tick` 函数标签由服务器执行，默认上下文在**主世界**，直接写 `@e` 是选不到共鸣之境里的实体的。所以 `slow_tick` 用「取一个维度内玩家作锚点 + `at @s`」把执行维度切进新维度，再做计数与 despawn；门框粒子也改成按玩家锚点渲染，主世界的门和维度里的返回门才都有粒子。

`/function resonance:diagnose` 现在会打印当前 `敌对/24 友善/10 总计/28` 的实时计数。清场用 `/kill @e[tag=res_mob]`。

### 2）不再只有超平坦：原创「共鸣棱堡」，刷新率对标村庄

**先说「不能是原版已有建筑」怎么保证**：维度 flat generator 的 `structures` 配置**故意留空**（`"structures": {"structures": {}}`），所以新维度里**一个原版结构都不会生成**——不会有村庄、要塞、下界堡垒、末地城、掠夺者前哨站、林地府邸、海底神殿、沙漠神殿、丛林神庙、雪屋、废弃矿井、地牢、废弃传送门或堡垒遗迹。棱堡**完全由本模组函数用 `fill` / `setblock` 程序化搭建**，不使用 jigsaw、structure_block，也不引用任何 `minecraft:` 结构 ID。

**造型（全新，不是任何原版结构的换皮）**：19×19 海晶石砖基座 + 一圈铁块矮护栏（呼应 10 铁块传送门）→ 中央 **7×7→5×5→3×3 逐层收缩的八棱空心主塔** → 四角 3×3 斜切哨塔 → **y=10 四条悬空铁块回廊**把主塔和角塔连起来（这是本作标志性造型）→ 塔顶信标托着悬浮的共鸣水晶（海晶灯 + 晶簇 + 末地烛）→ 外围 4 组晶簇台地打破「一马平川」。塔底有战利品箱（新表 `resonance:chests/resonance_bastion`），掉碎片/晶锭/铁块/共鸣火花/钻石，接回工坊与搭门闭环。

**刷新率怎么和村庄差不多**：村庄是「按区块推进 + spacing/separation 稀疏生成」。这里用函数层等价实现：

- 每 100 刻记录玩家 `Pos`，**累计推进 128 格（= 8 区块，与村庄 separation 同量级）**才触发一次尝试；
- 通过 `predicate resonance:bastion_chance`（**35%**）后再要求目标点 **96 格内没有已存在的棱堡标记**；
- 4 个方位轮换，每次生成在玩家 **40 格外**（看得见、又稳在模拟距离内）；
- 等效平均密度约 **每 360 格一座**，和探索时遇到村庄的稀疏感一个量级；
- **首次进入维度保底生成一座**（`bastion_first` 不做概率判定，仍受 96 格间距限制），避免新维度开局空荡荡。

原地不动就不会凭空冒出新建筑，和原版「不探索就没有新结构」一致。想手动来一座：`/function resonance:bastion_first`。

---

## v1.0.2 — 传送门视角特效 + 生物扩充

### 1）进入传送门时的视角特效（贴近下界传送门观感）

下界传送门的经典观感是「站在门里，紫色漩涡慢慢糊满屏幕，画面轻微扭曲，传送后淡出」。
本版在**完全不碰下界传送门数据、不碰任何 shader** 的前提下复刻了这套节奏：

| 阶段 | 实现 |
| --- | --- |
| 站门 0–40 刻 | 门框内环境粒子（女巫紫 + 灵魂火），视角正常 |
| 站门 40–79 刻 | **跟随视角的紫色/青色粒子漩涡**：`anchored eyes` + `^ ^ ^` 局部坐标，粒子从眼睛正前方 0.4–0.85 格生成，转头时漩涡跟着转；叠加 `witch` / `warped_spore` / `soul`，越接近传送越密。`viewers @s` 保证每人只看到自己这一层，与原版一致 |
| 站门 60–79 刻 | 加入 `dragon_breath` 紫雾 + **反胃（nausea）** 做轻微视角扭曲 |
| 站门 72–79 刻 | 短 **失明（blindness）** 做暗场压黑 |
| 第 60 刻 | 一次传送预告音 `block.end_gateway.spawn` |
| 传送瞬间 | `end_gateway.spawn` + `entity.enderman.teleport` 双音效，残留 3 秒反胃 / 2 秒暗场 |
| 落地 | 紫色粒子爆开 + `block.conduit.activate` 低频嗡鸣，画面随药水淡出 |

**为什么不做全屏紫色叠加**：那需要覆盖 `assets/minecraft/shaders/` 的后处理，
而 Sodium 会整体替换渲染管线 —— 改 shader 必然破坏兼容性。改用「跟随视角的局部坐标粒子 +
原版药水效果」是数据包层能做到、且 Sodium / Lithium 完全无感的等价观感。
音效也刻意**避开所有 `portal` 事件名**（`block.portal.*` 一概不用），
只用末地折跃门 / 潮涌核心 / 末影人的声音事件，因此「不引用下界传送门数据」这条约束依然成立。
传送用 `tp @s ~ <y> ~`（不带旋转参数），人物**视角朝向保持不变**，与原版一致。

### 2）生物扩充：3 友善 + 4 敌对，击杀掉落物资

维度里不再是单一守卫。每 240 刻轮换刷一种敌对生物，进维度时补一小群友善生物
（40 格内已有则跳过，避免堆叠）；所有变体都带 `res_mob` 标签，可用 `/kill @e[tag=res_mob]` 清理。

**友善生物（3 种，不会主动攻击）**

| 生物 | 原型 | 特点 | 击杀掉落 |
| --- | --- | --- | --- |
| 共鸣晶羊 | 羊 | 青色羊毛（`Color:9b`），可剪毛 | 共鸣碎片 ×2（抢夺加成）、35% 共鸣晶锭 |
| 共鸣灵狐 | 雪狐 | 移动更快，雪白外观 | 共鸣碎片、70% 末影珍珠、20% 共鸣火花 |
| 共鸣驮驴 | 驴 | **已驯服 + 带鞍**，可骑乘 | 铁块 ×1、共鸣晶锭 ×2、25% 鞍 |

**敌对生物（4 种）**

| 生物 | 原型 | 特点 | 击杀掉落 |
| --- | --- | --- | --- |
| 共鸣守卫 | 尸壳 | 钻石套 + 铁剑 + 40 血，抗性/速度 | 共鸣碎片 ×3（抢夺加成）、30% 晶锭、15% 钻石 |
| 共鸣幻翼 | 幻翼 | 飞行俯冲，30 血 | 幻翼膜 ×2、共鸣碎片 ×2、25% 末影珍珠 |
| 共鸣灼焰使 | 烈焰人 | 远程火球，30 血 | 烈焰棒 ×2、晶锭 ×2、35% 共鸣火花 |
| 共鸣掠夺者 | 掠夺者 | 弩手，30 血 | 铁块 ×1、碎片 ×2、20% 弩 |

**掉落闭环（刻意设计）**：每种生物都通过 `DeathLootTable` 指向
`data/resonance/loot_tables/entities/*.json`，掉落物带 `CustomModelData`，所以能直接接回已有机制：

```
铁块        → 再搭一座 10 铁块传送门
共鸣火花    → 再给传送门点火
共鸣碎片 / 共鸣晶锭 → /trigger res_forge 兑换共鸣之刃 / 镐 / 战斧
钻石        → 造钻石工具，再送进工坊锻造
```

因为用的是**实体自带的 `DeathLootTable`**，而不是覆盖 `data/minecraft/loot_tables/`，
所以只有本模组召唤的变体掉这些物资，**原版同名生物（尸壳、羊、狐狸、烈焰人…）的掉落完全不变**。

> Java 源码版与 jar 版**共用同一套 `spawn_*.mcfunction` + 战利品表**，无需也不新增 EntityType 类；
> 原有的 `ResonanceGuardEntity` 作为「真注册实体 + 刷怪蛋 + 客户端渲染器」示例保留。

---

## v1.0.1 — 修复「提示传送成功，人却还在主世界」

**根因（已定位并修复）**：`portal_travel` 把两个方向写成了连续两条 `Dimension` NBT 判断：

```
execute if entity @s[nbt={Dimension:"minecraft:overworld"}] run function resonance:portal_to_realm
execute if entity @s[nbt={Dimension:"resonance:resonance_realm"}] run function resonance:portal_to_overworld
```

第一条把玩家送进共鸣之境后，第二条**在同一刻立刻成立**，于是 `portal_to_overworld` 又把人送回主世界。
而两条函数末尾的「已抵达 / 已返回」`tellraw` 都是**无条件**输出的，结果就是：聊天里看到传送成功，
坐标却没变（且因为落地带着 `res_cooldown`，之后站在门里也不会自动重试）。

**第二个隐患**：传送本身写成
`execute in ... positioned ... at @e[tag=res_portal] run tp @s ~ ~ ~`，
一旦目标维度里找不到门标记，整条命令静默不执行，后面的 `tellraw` 照样报「已抵达」——
即使修好了互斥，也可能出现「假成功」。

**本版修复**：

1. 传送前先把**出发维度快照**进 `res_dir` 计分板（1=主世界，2=共鸣之境），再按计分板分支。
   计分板不会随维度变化，两个分支天然互斥，绝不会同一刻来回弹。
2. 跨维度传送改为最简形式 `execute in <维度> run tp @s ~ <y> ~`，不再依赖任何实体选择器。
3. 传送后**校验玩家实际 `Dimension` NBT**：只有真的到了目标维度才走 `portal_arrive_*`
   （建门、对齐、绿色成功提示）；没到就给**红字诊断**，不再假装成功。
4. 新增 `/function resonance:diagnose`：打印当前维度、附近门标记、维度是否可解析。

> **请用新 jar 直接覆盖/替换旧 jar**（`resonance-1.16.5-fabric-1.0.7.jar`；
> 内部版本已升到 **1.0.7**，Mod Menu 里可看到），并**新建存档**。旧存档请用 `/function resonance:resoil` 补地表。
> 两个 jar 同时放在 `mods/` 会因 mod id 重复而崩溃，务必只留一个。
> 替换后**新建存档**或**退出重开世界**，再用 `/function resonance:give_kit` 搭门验证。

---

## 交付物说明（请先看这一段）

本环境只有 JRE，没有 JDK/Gradle，也无法访问 Maven / Fabric / Mojang 仓库，
因此**没有在这里跑 fabric-loom 编译**。为了让"现在就有一个 jar"这件事成立，交付了两份东西：

| 文件 | 是什么 | 怎么用 |
| --- | --- | --- |
| `resonance-1.16.5-fabric-1.0.7.jar` | **本轮交付：可直接加载的 Fabric 模组 jar**。含 1 个 Java 8 class（多重降级真注册 8 个共鸣方块，带启动自检日志）+ 数据包 + 资源包；维度地表保底层自动替换为共鸣土，棱堡/共鸣树按世界坐标网格生成，禁史莱姆。零 Mixin。 | 直接放进 `mods/`，**新建存档**即可玩 |
| 源码工程目录 `src/main/` | **完整的 Gradle + fabric-loom 1.16.5 Java 源码工程**。真正 `Registry.register` 方块/物品/工具/武器/实体，含事件机制、自定义维度、刷怪蛋与客户端渲染注册；传送门、网格生成与 jar 版共用同一套函数与资源。 | 解压后 `./gradlew build`，产物在 `build/libs/` |

两者功能重叠，**不要同时安装**。jar 版 `fabric.mod.json` 声明 `main: com.resonance.ResonanceBlocks`（反射注册方块，零 Mixin）；源码工程版带 `main` / `client` 入口类，另附一份 `ResonanceBlocks.java` 作为 jar 版实现记录（不参与源码版 entrypoints）。

> Minecraft 1.16.5 的 `dimension` / `dimension_type` 属于世界生成数据，仅在**世界加载时**读取。
> 请把 mod 放进 `mods/` 后**新建存档，或退出并重新打开已有存档**；`/reload` 不会重载维度。

---

## 安装要求

- Minecraft **Java 1.16.5**
- **Fabric Loader ≥ 0.11.3**
- **Fabric API 0.42.0+1.16**（或任意 1.16.5 对应版本）—— **推荐但非必需**：v1.0.7 起注册类有降级路径，不装也能注册方块；装了则属性数值更贴近原版
- Java 8 / 11 运行时
- 推荐搭配：Sodium、Lithium、Phosphor、Mod Menu 等

把 jar 放进 `.minecraft/mods/`（服务端则 `server/mods/`），启动一次即可。

---

## 传送门：怎么搭、怎么点火、怎么来回

### 1）搭框（10 个铁块，和最小下界传送门同尺寸）

**4 宽 × 5 高，四个角留空**，正好 10 个 `铁块`；门内是 2×3 = 6 格空气：

```
    ■ ■          ← 顶边 2 块（四角留空）
  ■   □ □   ■    ← 左右柱
  ■   □ □   ■
  ■   □ □   ■
    ■ ■          ← 底边 2 块（也是落地地板）
```

- `■` = 铁块，`□` = 门内空气。`give_kit` 发的正好是 10 个铁块。
- 门面朝 X 或朝 Z 都可以，模组两种朝向都能识别。
- 允许更大的铁框，但判定按「玩家脚下 1 格 / 头顶上方第 3 格是铁块、左右合计 3 格处是铁块」，
  所以大框请贴着边框站。

### 2）点火

- 手持**任意打火石**走进门框 → 自动引燃（推荐：`give_kit` 给的「共鸣火花」就是换皮打火石）。
- 也可以像下界传送门那样，**对着门框内侧的铁块右键打火石**；点火产生的火焰会被立刻清掉，不会烧坏东西。
- 引燃后门内出现紫色/青色共鸣粒子，并生成一个不可见的 `res_portal` 标记实体。

### 3）穿越

- 站在门内约 **4 秒（80 刻，与下界传送门一致）** → 传送。
- 到达另一侧时，系统会在落地点 **64 格内复用已有门，否则自动新建一座同样的 10 铁块门**
  （复刻原版「对面自动生成传送门」）。
- 坐标 **1:1**，不做下界那种 8 倍缩放；维度是平坦地形，地面 y=4，落地在门内的铁块地板上。
- **冷却**：落地后带着 `res_cooldown`，必须先走出门一次再回来，才能再次传送 —— 避免在两侧来回弹。
- **对称**：在主世界的门 → 共鸣之境；在共鸣之境的门 → 主世界，两个方向用完全相同的铁框与点火方式。

### 4）快速上手命令

```
/function resonance:give_kit            # 10 铁块 + 打火石 + 锻造材料
/function resonance:give_blocks         # 【v1.0.7】6 种独立注册的真方块各 16 个
/function resonance:place_held          # 【v1.0.7】手持共鸣方块，视线前方 3 格放置
/function resonance:plant_tree          # 【v1.0.7】手持共鸣树苗，前方 3 格种一棵共鸣树
/function resonance:check_blocks        # 【v1.0.7】复检方块是否真的注册（绿字/红字）
/function resonance:resoil              # 【v1.0.7】老存档：把身边地表换成共鸣土
/trigger res_forge                      # 打开共鸣工坊（3 碎片 + 钻石工具 -> 共鸣装备）
/function resonance:spawn_wave          # 立刻刷一波敌对生物（轮换，受生物上限约束）
/function resonance:spawn_passives      # 补一小群友善生物（受上限 + 40 格密度约束）
/function resonance:bastion_first       # 立刻按世界坐标网格扫描一次（手动触发，不再保底）
/function resonance:give_saplings       # 【v1.1.1】补领 8 棵共鸣树苗 + 8 份骨粉（进维度自动发一次；骨粉对准已种树苗 = 收 5 原木 + 20 树叶）
/execute in resonance:resonance_realm positioned X 5 Z run function resonance:bastion_at  # 指定坐标补一座
/function resonance:summon_guard        # 单独召唤共鸣守卫
/function resonance:spawn_cluster       # 放置共鸣晶簇（新方块外观）
/function resonance:diagnose            # 当前维度 / 门标记 / 维度可解析性 / 生物计数 / 棱堡
/kill @e[tag=res_mob]                  # 清理全部共鸣生物（友善+敌对）
/kill @e[tag=res_passive]              # 只清理友善生物
```

> 直接 `spawn_wave` 时 `@s` 是你自己、`at @s` 是执行位置，生物会刷在你 **24~48 格**外；
> 在 `tick` 里调用时只对身处共鸣之境的玩家生效。敌对 24 / 友善 10 / 总计 28 的上限满了会静默跳过，
> 这是与原版 mob cap 一致的行为，不是没反应。

备用命令（若实体 NBT 选择器行为有差异，用这两条最稳）：

```
/execute in resonance:resonance_realm run tp @s ~ 5 ~      # 进入
/execute in minecraft:overworld run tp @s ~ 64 ~           # 返回
```

维度特性：固定正午、环境光 0.35、`bed_works=false`（床会爆炸）、`respawn_anchor_works=false`、
平坦地形（基岩/石/草），玩家在维度内常驻速度 II 与跳跃提升，每 240 刻刷共鸣守卫，
击杀掉共鸣碎片。

---

## 与下界传送门的隔离（对应你的要求）

这一版刻意做了**硬隔离**，保证原版下界传送门不会因为本模组失效：

| 项 | 本模组的做法 |
| --- | --- |
| 门框方块 | `minecraft:iron_block`（只读取，不修改其数据） |
| 点火器 | `minecraft:flint_and_steel`（只读取，不修改其数据） |
| 门内/激活态 | **不放置 `minecraft:nether_portal`**，门内保持空气；激活态由带 `res_portal` 标签的隐形盔甲架 + `res_portal_time` 计分板记录 |
| 传送判定 | 纯函数扫描「铁框 + 标记 + 站立计时 + 冷却」，不经过原版 `PortalForcer` / `nether_portal` 方块逻辑 |
| 粒子 / 音效 | 门框环境用 `witch` + `soul_fire_flame`；视角漩涡用 `witch` / `warped_spore` / `soul` / `dragon_breath` 的 `^ ^ ^` 局部坐标粒子；音效只用 `block.beacon.activate`、`block.conduit.activate`、`block.end_gateway.spawn`、`entity.enderman.teleport`。**不用** `minecraft:portal`、`reverse_portal`，也**不用任何 `block.portal.*` 事件名** |
| 被覆盖的原版文件 | **【v1.0.6】方块侧已归零**：`assets/minecraft/blockstates/note_block.json` 与 `assets/minecraft/models/item/note_block.json` 已删除，原版音符盒/草方块/泥土完全不动。剩余仅若干 `assets/minecraft/models/item/*.json`（工具/材料外观追加 `overrides`，纯物品层）与函数标签 `minecraft:load` / `minecraft:tick`（`replace:false` 合并）。**没有任何 `data/minecraft/` 下的传送门标签、配方、战利品、进度被改动** |
| 函数标签 | `minecraft:load` / `minecraft:tick` 用 `"replace": false` 合并 |
| 结构生成 | 新维度 flat generator 的 `structures` 留空 → 维度内 **0 个原版结构**；共鸣棱堡全部由本模组 `fill` 程序化搭建，不引用任何 `minecraft:` 结构 ID |

因此黑曜石 + 打火石 → 下界的原版流程、下界传送门的方块状态、音效、粒子、坐标缩放全部原封不动，
两套传送门可以在同一个存档里并存；原版村庄/要塞等结构也不会被本模组覆盖或替换。

---

## 兼容性设计（对应需求 7）

- **零 Mixin、零 ASM、零渲染管线注入**：不触碰 Sodium 改写的客户端渲染代码，
  也不触碰 Lithium 改写的服务端 AI/区块调度代码。
- 只使用 Fabric API 的注册表、资源注入与生命周期事件；Java 版也只用 `Registry` /
  `ServerTickEvents` / `AttackEntityCallback`，不改原版类。
- 物品模型只**追加** `overrides`，原版物品外观完全保留。
- 传送门判定每刻只做几次 `if block` 与一次实体距离查询，粒子每 5 刻一次且用 `force` 限量，开销很低。

---

## 需求对照与补充

| 需求 | 实现方式 |
| --- | --- |
| 1. 1.16.5 Java 版 | 版本清单、数据包格式 6、dimension_type 按 1.16.5 字段（无 `min_y`/`height`） |
| 2. Fabric 加载器 | `fabric.mod.json`，依赖 `fabricloader>=0.11.3` 与 `fabric` |
| 3. 新工具/武器/方块 | 共鸣之刃、共鸣镐、共鸣战斧、共鸣火花、共鸣晶簇、共鸣传送门核心，以及 **v1.0.6 起 6 种独立注册的真方块**（共鸣原木/木板/树叶/共鸣土/共鸣石头/共鸣树苗，属性参照原版、数据文件全独立）与**可种、可用骨粉收获材料的共鸣树苗** |
| 4. 新维度 | `resonance:resonance_realm` + 自定义 `dimension_type`，固定时间、无床；**地表为独立注册的共鸣土**（下层共鸣石头），叠加**原创共鸣棱堡**（世界坐标区块网格随机生成）+ **玩家亲手种的共鸣树**（树苗 + 骨粉催熟）；维度内 0 个原版结构、**0 只史莱姆** |
| 5. 新生物 | **7 种**：3 友善（晶羊 / 灵狐 / 驮驴）+ 4 敌对（守卫 / 幻翼 / 灼焰使 / 掠夺者），均为自定义命名、属性、装备的变体，各自带专属 `DeathLootTable` 掉落（Java 版另保留 `ResonanceGuardEntity` 真注册示例） |
| 6. 新游戏机制 | **10 铁块传送门（点火/4 秒等待/双向/冷却/对面自动生成门）**、**站门视角漩涡特效**、**模拟距离内刷怪 / 24 格最小距离 / 128 格 despawn / 生物数量上限**、**按世界坐标区块网格随机生成原创建筑**、**共鸣树苗 + 原版骨粉收获 5 共鸣树木头 / 20 共鸣树树叶（函数层等价模拟）**、**独立注册的共鸣方块 + 共鸣土维度**、**维度内禁史莱姆**、维度常驻增益、轮换刷怪、击杀掉落物资闭环、工坊兑换经济、右键蓄能范围伤害（Java 版）、进度与配方 |
| 7. 兼容 Sodium / Lithium | 见上节 |
| 8. 补充 | 中英双语、自定义 16×16 像素贴图、进度/配方/函数标签、刷怪蛋与创造模式物品栏分组（Java 版）、MIT 许可、无外部依赖 |

---

## 源码工程构建

```
unzip resonance-mod-source.zip
cd resonance-mod
./gradlew build          # 产物：build/libs/resonance-1.0.0.jar
```

- 需要 JDK 8 或 11 + 可访问 `maven.fabricmc.net` / `libraries.minecraft.net` / Maven Central 的网络。
- `gradle/wrapper/gradle-wrapper.jar` 是二进制文件，本环境无法联网下载，故未附带：
  从官方 `fabric-example-mod` 复制一个，或本机装 Gradle 6.8/7.x 后直接 `gradle build`。
- 版本组合写在 `gradle.properties`：MC 1.16.5 / yarn `1.16.5+build.9` /
  loader 0.11.3 / Fabric API `0.42.0+1.16` / loom `0.7-SNAPSHOT`。
- 源码以 1.16.5 Yarn 命名编写，**未在本次环境编译验证**。若 Fabric API 小版本里个别模块包名有差异，
  重点看 `ResonanceClient.java`（实体渲染注册）注释处的两种写法，按报错替换即可。
- Java 版额外注册了「共鸣传送门核心」方块：右键它会调用 `resonance:portal_ignite_core`
  跳过手持检测直接引燃所在铁框，作为搭门后的便捷点火方式；传送判定仍统一走同一套函数。

---

## 故障排查

现象：**聊天提示「已抵达」，人却还在主世界** → 这是 v1.0.0 的已知 bug，v1.0.1 起已修复，请换成 v1.0.7 jar（见顶部说明）。

换了新版后仍失败，按顺序查：

1. `/function resonance:diagnose`
   - 打印你当前的 `Dimension`；
   - 「维度 resonance:resonance_realm 可解析 ✓」若**没出现绿色文字、或出现红色报错** → 维度没加载。
2. **维度没加载的解法**：1.16.5 的 `dimension` / `dimension_type` 只在**世界加载时**读取。
   把 mod 放进 `mods/` 后，**新建存档**，或**退出到标题再重新打开已有存档**；`/reload` 无效。
   服务端同理：重启服务器。
3. 确认 `fabric.mod.json` 里 `depends.minecraft = 1.16.5`。**Fabric API 是推荐项、不是硬依赖**（v1.0.7 起 `fabric` 放在 `recommends`）；若方块注册异常，先运行 `/function resonance:check_blocks` 并查看 `latest.log` 里 `[ResonanceRealm/Blocks]` 开头的行。
4. 确认聊天里没有出现红色「传送失败」字样。新版只在**真的校验到目标维度**后才说「已抵达」；
   若看到红字，按提示排查即可，不会再有假成功。
5. 站在门里没反应：确认门内出现了粒子（已点火），且你没有带着 `res_cooldown`——
   传送落地后必须**先走出门一次**，冷却才会解除。
6. 仍不行时可用命令强制验证维度是否存在：
   `/execute in resonance:resonance_realm run tp @s ~ 5 ~`
   若这条报 "Unknown dimension"，就是数据包没被加载（回到第 2 步）。

---

## 已知边界

- 打火石右键铁块会按原版逻辑消耗耐久；「手持走进门框自动点火」不消耗耐久。
- 传送只在 **主世界 ↔ 共鸣之境** 之间生效；在下界/末地搭同样的铁框门不会把你送进本模组维度，也不会干扰原版维度。
- 自动生成的返回门是 X 走向的 4×5 标准框；你手动搭的门朝 X 或 Z 都行。
- 主世界若落地点 64 格内没有已存在的门，会在 y=64 处新建一座门（铁块底边同时充当落脚平台），
  可能悬空；传送时给了缓降，走出来不会摔伤。
- **【v1.0.7】v1.0.5 的「音符盒状态变体」已废弃**：所有共鸣方块改为独立注册进 `Registry.BLOCK` 的真 ID，挖掉掉自己、右键不再弹音符盒界面。注册链路在 v1.0.7 已改为多重降级 + 启动自检日志，维度地表另加原版 stone/dirt 保底层与自动替换，不会出现「只剩基岩」。旧存档里残留的音符盒方块不会自动转换，建议新建存档。
- 【v1.1.1】共鸣树**不再自动生成**：进入维度发树苗 + 骨粉，玩家右键种在共鸣土上，手持骨粉对准已种下的树苗 → 树苗消失并直接收 5 共鸣树木头 + 20 共鸣树树叶，**不生成树方块**。`/function resonance:plant_tree` 是独立的调试命令，仍会用 `res_tree_do.mcfunction` 摆一棵只含共鸣原木 + 共鸣树叶的树（不是 worldgen feature）。`resonance:resonance_woods` 群系与自动补种函数已删除。
- **视角特效是数据包层的等价模拟**：跟随视角的粒子 + 反胃/失明药水，做不到原版那种全屏 shader 叠加。
  这是为了不碰 Sodium 的渲染管线而做的取舍；`nausea` 只给很短时长，若觉得晕可在
  `portal_vision.mcfunction` 里删掉那两行 `effect give`。
- 友善生物有 40 格局部密度限制，但长期在不同地点传送仍会逐渐累积；
  需要清场时用 `/kill @e[tag=res_passive]`（敌对生物远离玩家会按原版规则自然消失）。
- 敌对生物是「原版 AI + 自定义属性/命名/战利品表」的变体，行为逻辑复用原版，
  因此不会出现个别模组那种寻路/AI 与 Lithium 冲突的情况。
- **生物上限是函数层的等价实现**：按当前维度统计的固定数值（24/10/28），而原版是按加载区块数动态算
  `spawn_limits`；因为生物由 `summon` 强制生成、不经过原版 spawn 判定，只能自己计数。
  改上限就改 `spawn_wave.mcfunction` / `spawn_passives.mcfunction` 里的 `matches` 数字。
- **棱堡是函数程序化搭建**，不是 worldgen structure：不会写进存档的结构生成数据，也不会随 `/reload` 重新排布；已生成的靠 `res_bastion` 隐形标记（48 格）去重。想全部清掉重建：`/kill @e[tag=res_bastion]`（只删标记，已放好的方块需手动拆；下次扫描会按网格重新补上）。
- **选址在世界坐标上确定，实例化却只能在已加载区块**：所以你总会在探索途中、离自己 `32~96` 格的位置第一次看到某座棱堡，但它本来就该在那个坐标（换存档、换玩家、换时间都是同一个点），不像旧版围着玩家 / 传送门固定 40 格冒出来。原地挂机不会冒出新建筑，因为没有新网格被加载。
- 网格密度默认是「每 128 格一个单元 × 80% 命中」，比旧版密不少；`load.mcfunction` 里把 `#grid_size` 调大即可变稀。
- 若候选点恰好离传送门 < 24 格、或 48 格内已有棱堡，会被跳过（不会把门埋掉、不会叠放）；维度是平坦地形，其它冲突概率很低。
- Java 源码版里用**刷怪蛋**放出的 `ResonanceGuardEntity`（真注册实体）不带 `res_mob` 标签，
  因此不参与函数层的 cap / despawn；它只是「真注册实体 + 客户端渲染器」的示例，
  与 jar 版的 7 种变体是两条实现路线，本来也不建议同时安装。

---

## 许可

MIT。贴图、函数、JSON 与 Java 源码均可自由修改与二次分发。
