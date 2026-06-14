#!/usr/bin/env bash
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_info()    { echo -e "${BLUE}(i)  $1${NC}"; }
print_success() { echo -e "${GREEN}[OK] $1${NC}"; }
print_warning() { echo -e "${YELLOW}(!)  $1${NC}"; }
print_error()   { echo -e "${RED}[X] $1${NC}"; }
print_header()  { echo ""; echo "========================================"; echo "$1"; echo "========================================"; echo ""; }

TARGET="auto"
SKILL_NAME="zhouyi-research-skill"

parse_args() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --target)
                TARGET="${2:-}"
                shift 2
                ;;
            --target=*)
                TARGET="${1#*=}"
                shift
                ;;
            *)
                print_error "未知参数: $1"
                echo "用法: bash install_as_skill.sh [--target auto|claude|codex|openclaw]"
                exit 1
                ;;
        esac
    done
}

resolve_install_target() {
    case "$TARGET" in
        auto)
            if [ -n "${CODEX_HOME:-}" ] || [ -d "$HOME/.codex" ]; then
                echo "codex"
            elif [ -d "$HOME/.claude" ]; then
                echo "claude"
            else
                echo "codex"
            fi
            ;;
        claude|codex|openclaw)
            echo "$TARGET"
            ;;
        *)
            print_error "不支持的 target: $TARGET"
            echo "可选值: auto | claude | codex | openclaw"
            exit 1
            ;;
    esac
}

resolve_skill_dir() {
    case "$1" in
        claude)
            echo "$HOME/.claude/skills/$SKILL_NAME"
            ;;
        codex)
            echo "${CODEX_HOME:-$HOME/.codex}/skills/$SKILL_NAME"
            ;;
        openclaw)
            echo "$HOME/skills/$SKILL_NAME"
            ;;
    esac
}

resolve_agent_label() {
    case "$1" in
        claude)
            echo "Claude Code"
            ;;
        codex)
            echo "Codex"
            ;;
        openclaw)
            echo "OpenClaw"
            ;;
    esac
}

main() {
    parse_args "$@"

    print_header "$SKILL_NAME -- 安装"

    INSTALL_TARGET="$(resolve_install_target)"
    SKILL_DIR="$(resolve_skill_dir "$INSTALL_TARGET")"
    AGENT_LABEL="$(resolve_agent_label "$INSTALL_TARGET")"
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    print_info "目标 agent: $AGENT_LABEL"
    print_info "目标目录: $SKILL_DIR"

    if [ -d "$SKILL_DIR" ]; then
        print_warning "Skill 目录已存在: $SKILL_DIR"
        read -r -p "是否覆盖？(y/N) " REPLY
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            print_info "取消"
            exit 0
        fi
        rm -rf "$SKILL_DIR"
    fi

    mkdir -p "$SKILL_DIR"

    rsync -a \
        --exclude='.git' \
        --exclude='.gitignore' \
        --exclude='README.md' \
        --exclude='install_as_skill.sh' \
        --exclude='validate.sh' \
        --exclude='__pycache__' \
        --exclude='.pytest_cache' \
        "$SCRIPT_DIR/" "$SKILL_DIR/"

    print_header "安装完成"
    print_success "已装到 $SKILL_DIR"
    print_info "重启 $AGENT_LABEL 让 skill 生效"
}

trap 'print_error "安装过程出错"; exit 1' ERR

main "$@"
