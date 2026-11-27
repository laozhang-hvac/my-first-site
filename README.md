# 老张网站源码存档仓库

本仓库是沈阳明川冷暖设备有限公司（老张）两个对外/对内网站的**源码存档**，2026-11-27 由 AI 助理"阿墨"建立。

## 站点对应关系

| 目录 | 站点 | 线上地址 | 源码原位（工作目录） |
|---|---|---|---|
| `mingchuan-website/` | 明川官网（对外接活门面） | https://mingchuan-hvac.app.workbuddy.host/?sharecode=ZOWDT4UAEN | `C:\Users\Administrator\WorkBuddy\2026-11-16-14-31-12\mingchuan-website\` |
| `laozhang-hvac-home/` | 老张空调之家（个人学习工具站） | https://laozhang-hvac.app.workbuddy.host/?sharecode=KYMMROMMU7 | `C:\Users\Administrator\Desktop\我的编程学习\网站发布\` |

"我的编程教室"是编程学习站，与暖通业务无关，不纳入本仓库。

## 工作方式

源码的**工作目录仍是上表原位路径**（发布流程依赖它们，不要直接改本仓库里的副本）。
每次网站更新后，运行 `bash sync-from-source.sh` 把原位源码同步进本仓库并提交。

每周一 08:30 的自动化任务「每周网站必更」负责：搜前沿技术 → 入知识库 → 改原位源码 → 发布 → 同步本仓库 → push。

## 铁律

- 客户名、报价、合同金额、涉密单位信息一律不上网；案例客户一律写"某供电分公司""某会展中心"。
- 只写通用技术能力，不编造没做过的案例。
- 覆盖发布站点前须老张明确说"发/发布/上线"（自动化任务亦遵守）。
- 发布前先备份到临时目录，交付目录不留 `_bak`。

## 远端

GitHub：`laozhang-hvac/my-first-site`（账号邮箱 dapeng768@163.com）。
本机 GitHub HTTPS 通道不稳定，push 走 SSH（`git@github.com`）。
