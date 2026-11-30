# 欧陆风云4 Mod：殖民领域外领土接管（Colonial Overlord Takeover）

在**宗主国与殖民领的外交界面**里新增一个外交行动：**接管域外领土 / Seize Extra-Regional Land**。
点击后，把该殖民领**所有不在其首都所在殖民地区内的省份**移交给宗主国：

- 宗主国获得这些省份的所有权，并获得其核心；
- 殖民领失去这些省份及相应核心；
- 殖民领的**首都**、以及它位于“首都所在殖民地区”内的省份**不受影响**；
- 如果该殖民领没有这类省份，按钮会显示为不可用（灰色）。

> 本 Mod 只新增文件，不覆盖任何原版文件，因此可以放在任意 Mod 组合里一起用（详见下面“兼容性”）。

---

## 一、文件说明

```
README.md                                  ← 本说明
install_to_EU4_mod_folder.bat              ← 一键复制到 EU4 模组目录（可选，Windows）
zz_colonial_overlord_takeover.mod          ← 启动器识别文件
zz_colonial_overlord_takeover/             ← Mod 本体文件夹
├─ descriptor.mod
├─ common/new_diplomatic_actions/zz_colonial_overlord_takeover.txt   ← 外交行动本体
├─ localisation/zz_colonial_overlord_takeover_l_english.yml          ← 英文界面文字
├─ localisation/zz_colonial_overlord_takeover_l_simp_chinese.yml     ← 中文界面文字（l_simp_chinese）
└─ optional_localisation/
   ├─ UTF8_unicode_patch/zz_colonial_overlord_takeover_l_english.yml ← 中文文字（UTF-8 / Unicode 补丁用）
   └─ GBK_double_byte_patch/zz_colonial_overlord_takeover_l_english.yml ← 中文文字（GBK / 双字节补丁用）
```

---

## 二、安装（Windows）

**方法 A（一键安装，推荐）**：
1. 先把本包解压到任意位置（不要在压缩包里直接运行）。
2. 双击 `install_to_EU4_mod_folder.bat`，它会自动把 Mod 复制到
   `文档\Paradox Interactive\Europa Universalis IV\mod\`。
3. 打开游戏启动器 → **模组** → 勾选 **“Colonial Overlord Takeover”** → 启动游戏。

**方法 B（手动安装）**：
1. 打开：
   `文档\Paradox Interactive\Europa Universalis IV\mod\`
   （即 `Documents\Paradox Interactive\Europa Universalis IV\mod`）
2. 把 **`zz_colonial_overlord_takeover` 文件夹** 和 **`zz_colonial_overlord_takeover.mod` 文件** 一起复制进去。
   （也可以直接把本包的 zip 解压到 `mod` 目录，效果相同。）
3. 打开游戏启动器 → **模组** → 勾选 **“Colonial Overlord Takeover”** → 启动游戏。

4. 建议先备份存档，再进游戏验证。

**版本要求**：游戏 **1.30 或更高**（本 Mod 用到了 1.30 加入的殖民地区作用域触发器）；已按最新稳定版 **1.37.5** 编写。
如果你的游戏版本不是 1.37，请把 `zz_colonial_overlord_takeover.mod` 和 `descriptor.mod` 里的
`supported_version="1.37.*"` 改成你的版本号（例如 `"1.36.*"`），否则启动器可能不让你勾选。

---

## 三、使用

1. 在游戏里选中**你自己的殖民领**（不是一般附庸、不是别的国家的殖民领）。
2. 打开与它的**外交界面**。
3. 在右侧外交行动列表的 **“Influence actions / 影响力行动”** 分类中找到
   **“Seize Extra-Regional Land / 接管域外领土”**。
   - 按钮**灰色/不可点**：说明该殖民领目前没有“域外省份”。
   - 如果选中的根本不是你自己的殖民领，这个按钮**不会出现**。
4. 点击后**立即执行**（没有二次确认窗口），建议先手动存档。
5. 想提前知道会拿走哪些省：看殖民领的领土，凡是**不在它首都所在殖民地区**内的省份都会被移交（首都本身永远保留）。

> 说明：宗主国与殖民领的“外交界面”指外交视图（选中该殖民领后出现的界面）。
> 按下按钮后行动立即生效；AI 不会主动使用它，只有玩家会用。

---

## 四、兼容性：为什么“不管打了什么 Mod 都能用”

1. **纯新增，不覆盖原版**：只往 `common/new_diplomatic_actions/` 里加了一个新文件。这个目录是官方给 Mod 新增外交行动用的，原版自己也在用（例如“授予普罗诺伊亚 / Land a Pronoiar”）。它不会改到你原来的任何文件。
2. **不写死殖民地区名单**：判断“某省是否在殖民领首都所在殖民地区”用的是游戏运行时的
   `colonial_region_for_scope_province` 作用域，读取的是**当前游戏里的真实殖民地区数据**。
   所以：
   - 任何新增/改写殖民地区的 Mod（例如把殖民地区扩展到非洲、亚洲、大洋洲的 Mod）都能被正确判断；
   - 本 Mod 不需要、也不会过时于“殖民地区列表”的变化。
3. **不写死国家与附属类型**：判断“这是我的殖民领”用的是
   `is_subject_of = ROOT`（是否我的附属国）＋ `has_colonial_parent = ROOT`（是否以我为殖民母国），
   而不是写死国家 tag 或某种附属类型。
   因此 Mod 新增的殖民地附属类型、Mod 里由殖民领演变出来的国家，只要仍以你为殖民母国，都能识别。
4. **不依赖其他 Mod**：不修改 `defines`、不新增事件 ID、不使用 `replace_path`、不修改地图/本地化之外的任何原版内容，
   不会覆盖别人的文件。
5. **唯一的理论冲突**：另一个 Mod 恰好也定义了同名 action（`zz_seize_extra_regional_land`）或同名脚本文件。
   概率极低；真遇到时把本 Mod 里 `zz_seize_extra_regional_land` 换个名字即可（记得同步改本地化 key）。

---

## 五、关于中文界面

默认界面文字是**英文**（英文在任何汉化方案下都不会乱码）。
如果想让按钮显示中文，按你的汉化方案选择一种：

- **使用 UTF-8 / Unicode 补丁**（例如“EU4 UTF8支持补丁”“[UTF8补丁适配] 汉化”）：
  把 `optional_localisation/UTF8_unicode_patch/` 里的
  `zz_colonial_overlord_takeover_l_english.yml`
  复制到 `localisation/` 并**覆盖**同名文件。
- **使用双字节补丁**（主流 1.37 汉化 “Chinese Language Mod for 1.37” + 双字节补丁）：
  把 `optional_localisation/GBK_double_byte_patch/` 里的同名文件复制到 `localisation/` 覆盖。
- 覆盖后**重启游戏**。
- 如果中文显示成问号/乱码：说明编码方案选错了，换另一个；或者保留默认英文版。

---

## 六、想调整效果？

打开 `common/new_diplomatic_actions/zz_colonial_overlord_takeover.txt`：

| 想做的事 | 怎么改 |
| --- | --- |
| 不给核心（不推荐，会带来过度扩张/叛乱） | 删掉 `add_core = ROOT` 这一行 |
| 只给宣称而不是核心 | 把 `add_core = ROOT` 换成 `add_claim = ROOT` |
| 加代价（例如失去威望） | 在 `on_accept = { ... }` 里、`every_province` 之外加 `add_prestige = -20` |
| 让殖民领更不满 | 在 `on_accept` 里加 `FROM = { add_liberty_desire = 10 }` |
| 只允许和平时期使用 | 在 `is_allowed` 的 `FROM = { ... }` 里加 `is_at_war = no` |
| 每次只拿走一块地 | 把 `on_accept` 里的 `every_province = { ... }` 整段换成 `FROM = { random_owned_province = { limit = { ... } cede_province = ROOT remove_core = FROM add_core = ROOT } }`，`limit` 里的条件保持不变 |

改完后重启游戏即可生效。**注意：修改后旧存档里已经移交的省份不会自动回滚。**

---

## 七、故障排查

- **按钮没出现**
  1. 启动器里是否已勾选并启用本 Mod（列表里能看到 “Colonial Overlord Takeover”）；
  2. 选中的是不是**殖民领**（普通附庸不会显示）；
  3. 该殖民领是否确实有“域外省份”（没有则按钮灰色不可点）；
  4. 游戏版本是否 ≥ 1.30，`supported_version` 是否匹配。
- **怀疑脚本报错**：用启动参数 `-debug_mode` 启动游戏，查看
  `文档\Paradox Interactive\Europa Universalis IV\logs\error.log`，
  搜索 `zz_colonial_overlord_takeover` 或 `zz_seize_extra_regional_land`。
- **和其他 Mod 一起用**：本 Mod 不覆盖任何文件，理论上不会冲突。
  即使别的 Mod 用 `replace_path` 替换了 `common/new_diplomatic_actions`，本 Mod 的文件仍然会被加载。
- **卸载**：启动器取消勾选即可。已经移交给你的省份会留在存档里，无法自动还原。

---

## 八、原理（给想改代码的人）

判断某省 P 是否“在殖民领首都所在殖民地区”：

```
NOT = {
    colonial_region_for_scope_province = {   # P 所在殖民地区内的所有省份（触发器里默认 any 语义）
        is_capital = yes                     # 其中是否有“某国的首都”……
        owner = FROM                         # ……且该首都属于殖民领 → 即殖民领的首都
    }
}
```

- 若结果为真（P 的殖民地区里没有殖民领首都），说明 P 在**首都所在殖民地区之外**——包括 P 根本不在任何殖民地区的情况。
- 这个判断在 `is_allowed`（按钮是否可点）和 `on_accept`（真正执行）里各写了一次。
- 执行时用 `every_province` + `limit = { owner = FROM ... }` **单次扫描全世界省份**，而不是在 `every_owned_province` 里边遍历边改归属——
  后者的集合在遍历过程中被修改，可能导致漏省（引擎遍历问题）。这样写可以保证一次点击把该拿的省份全部拿干净。

---

## 九、English summary

EU4 mod adding a new diplomatic action, **“Seize Extra-Regional Land”**, available to an
overlord when interacting with its own colonial subject in the diplomacy view. It transfers
every province the colonial subject owns outside the colonial region containing its capital
to the overlord (ownership + core), removes the subject's cores there, and never takes the
subject's capital.

Compatibility: it only adds a file under `common/new_diplomatic_actions/` (no vanilla file is
overwritten), detects the subject via the colonial-parent relation, and detects the capital's
colonial region at runtime via `colonial_region_for_scope_province`, so modded colonial
regions and subject types are handled automatically. Requires game version 1.30+ (written for
1.37.5). Default UI text is English; Chinese localisation variants are provided in
`optional_localisation/`.
