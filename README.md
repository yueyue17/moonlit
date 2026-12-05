# 🐰 月兔遗迹 · Moonlit Ruins

蓝夜像素风平台动作游戏 —— 纯 HTML5 Canvas 单文件实现，**零依赖、免构建、克隆即玩**。

你是从月辉中醒来的一只小兔子：沿遗迹收集月光碎片与胡萝卜，唤醒三座月之封印，击败守门的月之王，点亮回家的传送门。

![游戏画面](screenshot.png)

## ✨ 特性

- 🎮 **平台手感**：土狼时间 / 跳跃缓冲 / 二段跳 / 冲刺 / 藤蔓摆荡 / 披风滑翔
- ⚔️ **4 把武器**：胡萝卜短剑 / 月光法杖 / 星辉匕首 / 月痕长刀，远程武器支持 **↑↓ 多向瞄准**
- 🛒 **胡萝卜经济**：杂货铺购买药水与武器、可再生胡萝卜田、敌人按强度分层掉落
- 🛡 **护罩技能**：10 秒绝对免疫，多层光泡特效 + 充能预警
- 👑 **Boss 战·月之王**：三阶段（环扫弹幕 → 召唤卫士 → 狂暴俯冲）
- 💾 **自动存档**：localStorage 持久化，开场可「继续旅程」
- 🏆 **12 枚成就** + ⚙️ **设置菜单**（音量 / 震动 / 特效 / 辅助模式：变速·无敌·减伤）
- 📦 **极简架构**：全部游戏逻辑约 1700 行，一个 HTML 文件搞定

## 🎮 操作

| 按键 | 功能 |
|---|---|
| `A` / `D` | 移动 |
| `SPACE` | 跳跃 / 二段跳（持披风按住可滑翔） |
| `J` | 攻击（远程武器可用 `↑`/`↓` + 方向键瞄准） |
| `K` | 切换武器 |
| `SHIFT` | 冲刺 |
| `Q` | 藤蔓束缚（摆荡中再按松手） |
| `E` | 交互 / 开宝箱 / 逛商店 |
| `F` | 护罩（3 🥕 / 10 秒免疫） |
| `H` | 喝生命药水 |
| `TAB` | 背包·装备 / 设置 |

## 🚀 上传 GitHub 并在线游玩

### 方式 A：网页拖拽（零命令行）
1. 打开 [github.com/new](https://github.com/new) 新建仓库（例如 `moonlit-ruins`）
2. 点击 **"uploading an existing file"**，把本文件夹里的所有文件拖进去
3. 提交后进入仓库 **Settings → Pages → Build and deployment → Source 选 `GitHub Actions`**
4. 完成后再 push 一次（或手动 Run workflow），游戏即可在
   `https://<你的用户名>.github.io/moonlit-ruins/` 在线游玩

### 方式 B：一键脚本（Windows）
安装 [Git](https://git-scm.com/downloads) 后双击 `upload-to-github.bat`，按提示输入仓库地址即可。

### 方式 C：命令行
```bash
git init -b main
git add -A
git commit -m "Moonlit Ruins: first release"
git remote add origin https://github.com/<你的用户名>/moonlit-ruins.git
git push -u origin main
```

> 仓库内置 `.github/workflows/deploy.yml`：每次 push 到 `main` 会自动构建并发布到 GitHub Pages。

## 💻 本地运行

直接双击 `index.html` 即可游玩；或起一个静态服务器：

```bash
npx serve .
```

## 🎨 美术素材（assets/）

角色与场景精灵由 **LibTV · Seedream 5.5** 生成（透明底），经切帧/裁边/缩放后接入游戏：

| 文件 | 用途 |
|---|---|
| `index.html` 内嵌 | 小兔 4 帧奔跑序列图（data URI 内嵌，双击 file:// 打开也能生效） |
| `assets/rabbit-stand-small.png` | 小兔立绘（开场标题界面，与新奔跑序列同风格） |
| `assets/shop-stall-small.png` | 月痕杂货铺摊位（地图内商店外观） |
| `assets/chest-closed.png` / `assets/chest-open.png` | 月宝箱关闭/打开两态（底边自动吸附平台顶，开启后打开立绘渐显 2 秒） |
| `assets/enemy-slime.png` / `enemy-moth.png` / `enemy-shroom.png` | 史莱姆 / 飞蛾 / 蘑菇怪（石卫炮台仍为程序绘制） |
| `assets/boss-moon-king-small.png` | 月之王 Boss（悬浮起伏 + 阶段变色光环 + 顶部血条） |

> 素材引用带 `?v=` 版本参数，替换图片后无需清缓存即可生效。

## 📁 目录结构

```
index.html               全部游戏代码（单文件，无依赖）
bg.png                   蓝夜遗迹背景（AI 生成）
assets/                  生图素材（精灵图，见上表）
screenshot.png           游戏截图
upload-to-github.bat     Windows 一键推送脚本
.github/workflows/       GitHub Pages 自动部署工作流
```

## 📜 License

[MIT](LICENSE) —— 自由游玩、魔改与分享 🥕
