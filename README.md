# 🐰 月兔遗迹 · Moonlit Ruins

蓝夜像素风平台动作游戏 —— 纯 HTML5 Canvas 单文件实现，**零依赖、免构建、克隆即玩**。

你是从月辉中醒来的一只小兔子：沿遗迹收集月光碎片与胡萝卜，唤醒三座月之封印，走进月门，在月宫竞技场击败月之王，回家。

![游戏画面](screenshot.png)

## ✨ 特性

- 🎮 **平台手感**：土狼时间 / 跳跃缓冲 / 二段跳 / 冲刺 / 藤蔓摆荡 / 披风滑翔
- ⚔️ **4 把武器**：胡萝卜短剑 / 月光法杖 / 星辉匕首 / 月痕长刀，远程武器支持 **自动索敌**（优先锁定 Boss 与飞行敌人）
- 🛒 **胡萝卜经济**：杂货铺购买药水与武器、可再生胡萝卜田、敌人按强度分层掉落
- 🛡 **护罩技能**：10 秒绝对免疫，多层光泡特效 + 充能预警
- 👑 **Boss 战·月之王**：三封印开启后走进月门 → 独立月宫竞技场；三阶段（环扫弹幕 → 密集弹幕 → 狂暴俯冲）；半血后 20 句多语言月诗字幕从右往左飘过；失败回门外可再战，胜利看通关 CG
- ✨ **菜单彩蛋**：暂停菜单 →「拥有一切」，一键月光宝石 / 胡萝卜 / 碎片无限、全部武器、全部卡牌收藏
- 💾 **自动存档**：localStorage 持久化，开场可「继续旅程」
- 🏆 **15 枚成就** + ⚙️ **设置菜单**（音量 / 震动 / 特效 / 辅助模式：变速·无敌·减伤）
- 🎨 **全套 AI 生图素材**：主角奔跑序列（内嵌）、立绘、杂货铺、月光宝匣两态、小怪与月石地刺、月之王 Boss、采集物/藤蔓锚点/平台贴图
- 🌸 **月灵花彩蛋**：花悬在 3 处藤蔓锚点上方的天空：Q 上藤摇荡，按住 S 下压蓄力、松手或蓄满向上弹起摘取；摘到弹出月宫故事卡牌（嫦娥奔月 / 玉兔捣药 / 吴刚伐桂），可在「卡牌收藏」页放大观赏，卡面悬停有 3D 律动
- 🌙 **梦核 UI**：生图像素边框（雾层 / 颗粒噪点 / 柔光内晕 / 暗角），HUD 保持极简，无额外卡片与动效
- 📦 **极简架构**：全部游戏逻辑约 3,200 行，一个 HTML 文件搞定

## 🎮 操作

| 按键 | 功能 |
|---|---|
| `A` / `D` | 移动 |
| `SPACE` | 跳跃 / 二段跳（持披风按住可滑翔） |
| `O` | 攻击（远程武器自动锁定 Boss / 飞行敌人 / 最近目标） |
| `TAB` | 切换武器 |
| `ESC` | 主菜单（旅程 / 日志 / 背包·装备 / 设置） |
| `SHIFT` | 冲刺 |
| `Q` | 藤蔓束缚（摆荡中再按松手） |
| `E` | 交互 / 开月光宝匣 / 逛杂货铺 / 走进月门 |
| `F` | 护罩（3 🥕 / 10 秒免疫） |
| `H` | 喝生命药水 |

## 🎨 美术素材（assets/）

角色与场景精灵由 **LibTV · Seedream 5.5 / Qwen image 3.0** 生成，经抠底/切帧/裁边/缩放后接入游戏：

| 文件 | 用途 |
|---|---|
| `index.html` 内嵌 | 小兔 4 帧奔跑序列图（data URI，双击 file:// 也可用） |
| `assets/rabbit-stand-small.png` | 小兔立绘（开场标题界面） |
| `assets/asset-shop-front.png` | 杂货铺：正面平视像素图（月青/象牙雨棚 + 青铜包边 + 胡萝卜与药水） |
| `assets/asset-chest-flat-closed.png / asset-chest-flat-open.png` | 月光宝匣：纯平面前视两态（底边贴平台，开启后渐隐 2 秒） |
| `assets/asset-turret-idle.png / asset-turret-charge.png` | 石卫炮塔：待机 / 充能预警 |
| `assets/asset-turret-bullet.png` | 石卫弹幕（粉色能量弹，朝飞行方向旋转） |
| `assets/asset-seal-off.png / asset-seal-on.png` | 月之封印：沉睡 / 点亮 |
| `assets/asset-enemy-slime.png / asset-moth-a.png / asset-moth-b.png / asset-spike.png` | 像素小怪：月脂史莱姆 / 月蛾双帧扇翅 / 月光石地刺（靠近冒头） |
| `assets/asset-title.png / asset-credit.png` | 边框标题「月兔遗迹」与版权字「@yueyue」（像素字生图切图） |
| `assets/asset-frame.webp` | 月下遗迹边框 v3（像素风，四边全包、四角月纹青铜镶角、霜藤月花，中心透明；顶中「月兔遗迹」与左下「@yueyue」为生图像素字叠图，HUD 全避让） |
| `assets/boss-moon-king-small.png` | 月之王 Boss（悬浮起伏 + 阶段变色光环） |
| `assets/gate-moon.png` | 月门：椭圆月镜（石框 / 铜月牙 / 霜藤月花），E 进入 Boss 场景 |
| `assets/boss-arena-bg.png` | 月门内 Boss 场景：月宫遗迹竞技场背景 |
| `assets/ending-moon-gate.png` | 通关 CG：小兔被嫦娥的手摸头，笑着 wink |
| `assets/asset-orb-moonlight.png / asset-orb-boss.png` | 月光法球 / 月之王法球 |
| `assets/asset-item-*.png` | 商品与背包图标（药水 / 武器 / 袋子 / 靴子 / 护符 / 披风） |
| `assets/platform-stone.png / platform-glass.png / platform-vine.png` | 遗迹石台 / 玻璃桥 / 藤蔓台贴图 |
| `assets/asset-pickup-shard.png / asset-pickup-carrot.png / asset-pickup-gem.png` | 月光碎片 / 胡萝卜 / 星辉宝石 |
| `assets/asset-anchor-vine.png` | 藤蔓锚点（Q 束缚目标） |
| `assets/asset-moonlaurel.png` | 月灵花彩蛋（粒子环绕的可摘取花体） |
| `assets/asset-card-*.png` | 月宫故事卡牌画：嫦娥奔月 / 玉兔捣药 / 吴刚伐桂 / 卡背（像素化 400×320） |

> 素材引用带 `?v=` 版本参数，替换图片后无需清缓存即可生效。部署 PNG 已用 `oxipng` 做无损压缩（44 个，−20.44%），逐像素校验与压缩前完全一致。

## 📁 目录结构

```
index.html               全部游戏代码（单文件，无依赖）
assets/bg.webp           蓝夜遗迹背景（WebP，121KB，PNG 原图本地保留）
assets/                  生图素材（精灵图，见上表）
```

## 📜 License

[MIT](LICENSE) —— 自由游玩、魔改与分享 🥕
