# 🐰 月兔遗迹 · Moonlit Ruins

蓝夜像素风平台动作游戏 —— 纯 HTML5 Canvas 单文件实现，**零依赖、免构建、克隆即玩**。

你是从月辉中醒来的一只小兔子：沿遗迹收集月光碎片与胡萝卜，唤醒三座月之封印，击败守门的月之王，点亮回家的传送门。

![游戏画面](screenshot.png)

## ✨ 特性

- 🎮 **平台手感**：土狼时间 / 跳跃缓冲 / 二段跳 / 冲刺 / 藤蔓摆荡 / 披风滑翔
- ⚔️ **4 把武器**：胡萝卜短剑 / 月光法杖 / 星辉匕首 / 月痕长刀，远程武器支持 **自动索敌**（优先锁定 Boss 与飞行敌人）
- 🛒 **胡萝卜经济**：杂货铺购买药水与武器、可再生胡萝卜田、敌人按强度分层掉落
- 🛡 **护罩技能**：10 秒绝对免疫，多层光泡特效 + 充能预警
- 👑 **Boss 战·月之王**：三阶段（环扫弹幕 → 召唤卫士 → 狂暴俯冲）
- 💾 **自动存档**：localStorage 持久化，开场可「继续旅程」
- 🏆 **12 枚成就** + ⚙️ **设置菜单**（音量 / 震动 / 特效 / 辅助模式：变速·无敌·减伤）
- 🎨 **全套 AI 生图素材**：主角奔跑序列（内嵌）、立绘、杂货铺、宝箱两态、三种小怪、月之王 Boss、采集物/藤蔓锚点/平台贴图
- 🌙 **梦核 UI**：全屏包裹式边框（雾层 / 颗粒噪点 / 柔光内晕 / 暗角），HUD 保持极简，无额外卡片与动效
- 📦 **极简架构**：全部游戏逻辑约 1700 行，一个 HTML 文件搞定

## 🎮 操作

| 按键 | 功能 |
|---|---|
| `A` / `D` | 移动 |
| `SPACE` | 跳跃 / 二段跳（持披风按住可滑翔） |
| `W` | 攻击（远程武器自动锁定 Boss / 飞行敌人 / 最近目标） |
| `TAB` | 切换武器 |
| `ESC` | 主菜单（旅程 / 日志 / 背包·装备 / 设置） |
| `SHIFT` | 冲刺 |
| `Q` | 藤蔓束缚（摆荡中再按松手） |
| `E` | 交互 / 开宝箱 / 逛商店 |
| `F` | 护罩（3 🥕 / 10 秒免疫） |
| `H` | 喝生命药水 |

## 🎨 美术素材（assets/）

角色与场景精灵由 **LibTV · Seedream 5.5 / Qwen image 3.0** 生成，经抠底/切帧/裁边/缩放后接入游戏：

| 文件 | 用途 |
|---|---|
| `index.html` 内嵌 | 小兔 4 帧奔跑序列图（data URI，双击 file:// 也可用） |
| `assets/rabbit-stand-small.png` | 小兔立绘（开场标题界面） |
| `assets/shop-stall-small.png` | 月痕杂货铺摊位 |
| `assets/asset-chest-flat-closed.png / asset-chest-flat-open.png` | 月宝箱：纯平面前视两态（底边贴平台，开启后渐隐 2 秒） |
| `assets/asset-turret-idle.png / asset-turret-charge.png` | 石卫炮塔：待机 / 充能预警 |
| `assets/asset-turret-bullet.png` | 石卫弹幕（粉色能量弹，朝飞行方向旋转） |
| `assets/asset-seal-off.png / asset-seal-on.png` | 月之封印：沉睡 / 点亮 |
| `assets/asset-enemy-slime.png` / `enemy-moth.png` | 史莱姆 / 飞蛾（石头地刺为场景程序绘制，靠近冒头） |
| `assets/boss-moon-king-small.png` | 月之王 Boss（悬浮起伏 + 阶段变色光环） |
| `assets/asset-orb-moonlight.png / asset-orb-boss.png` | 月光法球 / 月之王法球 |
| `assets/asset-item-*.png` | 商品与背包图标（药水 / 武器 / 袋子 / 靴子 / 护符 / 披风） |
| `assets/platform-stone.png / platform-glass.png / platform-vine.png` | 遗迹石台 / 玻璃桥 / 藤蔓台贴图 |
| `assets/asset-pickup-shard.png / asset-pickup-carrot.png / asset-pickup-gem.png` | 月光碎片 / 胡萝卜 / 星辉宝石 |
| `assets/asset-anchor-vine.png` | 藤蔓锚点（Q 束缚目标） |

> 素材引用带 `?v=` 版本参数，替换图片后无需清缓存即可生效。

## 📁 目录结构

```
index.html               全部游戏代码（单文件，无依赖）
assets/bg.webp           蓝夜遗迹背景（WebP，121KB，PNG 原图本地保留）
assets/                  生图素材（精灵图，见上表）
```

## 📜 License

[MIT](LICENSE) —— 自由游玩、魔改与分享 🥕
