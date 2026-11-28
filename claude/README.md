# Claude Code 配置

此目录只保存配置，不包含安装或恢复流程、本机认证信息、数据库连接值和插件缓存。

- `settings.json`：中文回复、思考模式、提交和 PR 署名、更新策略、插件及 HUD 入口。
- `CLAUDE.md`：用户级行为约定。
- `references/agents-engineering-templates.md`：按需读取的工程模板，包含统一的 API 文档格式。
- `plugins/claude-hud/`：HUD 启动入口和显示配置。
- `mcp.json`：Playwright 配置与只读 PostgreSQL MCP 占位示例；连接串中的 `<username>`、`<password>`、`<host>` 和 `<database>` 均为待替换的占位值，不对应实际数据库。

`agents/`、`commands/`、`hooks/`、`rules/` 和 `skills/` 中的既有文件保留供参考，存在文件不代表当前已启用；`settings.json` 未配置 hooks。
