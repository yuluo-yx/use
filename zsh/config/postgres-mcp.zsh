#!/bin/zsh

set -eu
source "${HOME}/.config/zsh/envs.zsh"

case "${1:-}" in
    qa) database_uri="${OPS_QA_ONC_POSTGRES_DSN}" ;;
    prod) database_uri="${OPS_PROD_ONC_POSTGRES_DSN}" ;;
    *) print -u2 -- 'Usage: postgres-mcp.zsh qa|prod'; exit 2 ;;
esac

# Keep connection details out of command arguments and MCP configuration.
export DATABASE_URI="${database_uri}"
exec "${HOME}/.local/bin/postgres-mcp" --access-mode restricted
