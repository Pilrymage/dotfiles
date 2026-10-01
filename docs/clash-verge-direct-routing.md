# Clash Verge 本地直连规则（Windows）

## 纳入 chezmoi 的目标

`~/AppData/Roaming/io.github.clash-verge-rev.clash-verge-rev/profiles/r468XzcGio7p.yaml`

源文件：`home/AppData/Roaming/io.github.clash-verge-rev.clash-verge-rev/profiles/r468XzcGio7p.yaml`。
现有 `.chezmoiignore.tmpl` 会在非 Windows 系统忽略 AppData。

## 为什么正常订阅更新不覆盖规则

当前 `profiles.yaml` 的订阅 UID 为 `RzIhg3FI7Ny8`，原始订阅文件为
`profiles/RzIhg3FI7Ny8.yaml`。其 `option.rules: r468XzcGio7p` 绑定独立的
本地 rules 类型配置。规则文件包含 `prepend`、`append`、`delete`。

Clash Verge 更新远程订阅时替换原始订阅内容，并在生成运行配置时再次组合本地增强设置。
`prepend` 插入在订阅规则之前；Mihomo 规则模式按顺序匹配，先匹配者生效。
因此直连覆盖不需要直接编辑远程订阅或保存整个生成配置。

当前 prepend 包括三个站点及其子域、qBittorrent 进程和校园域名。
原有 animebytes.tv 精确域名规则保留在 append，可能被订阅中的更早规则抢先匹配；
本次不改变它的行为。

## 恢复与更新

在本机使用 `chezmoi apply` 恢复文件后，需在 Clash Verge 中重新应用当前订阅配置，
才会重新生成配置并加载到核心。chezmoi 只同步文件，不自动热加载 Clash。
修改应用内规则后，用 `chezmoi re-add` 同步到源仓库，再 git 提交。

在新机器或重新添加订阅后，UID 可能改变：这个 rules 文件本身不会自动绑定新订阅。
在 Clash Verge 当前订阅的规则编辑入口恢复相同规则，或明确把它绑定到这个 rules 配置。
本仓库刻意不跟踪 `profiles.yaml`，所以不承诺仅靠 chezmoi apply 即可恢复订阅关联。

## 安全边界与验证

不跟踪订阅原始文件、`profiles.yaml`、生成的 `clash-verge.yaml` 或备份文件：
这些文件可能含订阅凭据、节点密码或动态状态。

本次已热加载并通过 Mihomo `/rules` 读回确认：前三条为
`DomainSuffix` / `myanonamouse.net`、`redacted.sh`、`orpheus.network` / `DIRECT`；
第四条为 `ProcessName` / `qbittorrent.exe` / `DIRECT`。运行模式为 `rule`。
没有为验证而访问这些私人站点，也没有实际触发远程订阅更新；更新持久性依据当前订阅关联机制。

全局代理模式可能绕过 rules；删除本地规则、重新导入/重建订阅或解除关联也会改变行为。
DIRECT 表示不经代理节点，不代表网络流量不可见或免于审计。
