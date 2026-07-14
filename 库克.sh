#!/bin/sh

# ============================================
# 库克公益安卓版 - 模拟设置脚本 (极简稳定版)
# ============================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m'

# 设置变量（整数倍率）
AIM=0
WALL=0
HEAD=0
SPEED=1
JUMP=1
BAN=0
CONFIG="$HOME/.kuke_config"

# 加载配置
if [ -f "$CONFIG" ]; then
    . "$CONFIG"
fi

# 保存配置
save() {
    echo "AIM=$AIM" > "$CONFIG"
    echo "WALL=$WALL" >> "$CONFIG"
    echo "HEAD=$HEAD" >> "$CONFIG"
    echo "SPEED=$SPEED" >> "$CONFIG"
    echo "JUMP=$JUMP" >> "$CONFIG"
    echo "BAN=$BAN" >> "$CONFIG"
}

# 显示状态
show() {
    printf "%b\n" "${CYAN}当前设置状态:${NC}"
    if [ $AIM -eq 1 ]; then printf "%b\n" "  自瞄: ${GREEN}开启${NC}"; else printf "%b\n" "  自瞄: ${RED}关闭${NC}"; fi
    if [ $WALL -eq 1 ]; then printf "%b\n" "  透视: ${GREEN}开启${NC}"; else printf "%b\n" "  透视: ${RED}关闭${NC}"; fi
    if [ $HEAD -eq 1 ]; then printf "%b\n" "  锁头: ${GREEN}开启${NC}"; else printf "%b\n" "  锁头: ${RED}关闭${NC}"; fi
    printf "%b\n" "  移动速度: ${YELLOW}${SPEED}x${NC}"
    printf "%b\n" "  跳跃力:   ${YELLOW}${JUMP}x${NC}"
    if [ $BAN -eq 1 ]; then printf "%b\n" "  防封: ${GREEN}开启${NC}"; else printf "%b\n" "  防封: ${RED}关闭${NC}"; fi
    echo ""
}

# 开关切换
toggle() {
    eval "val=\$$1"
    if [ $val -eq 0 ]; then
        eval "$1=1"
        printf "%b\n" "${GREEN}$2 已开启${NC}"
    else
        eval "$1=0"
        printf "%b\n" "${RED}$2 已关闭${NC}"
    fi
    save
    sleep 1
}

# 数值输入校验
input_num() {
    printf "请输入 $1 (1~10): "
    read num
    case "$num" in
        [1-9]|10) eval "$2=$num"; printf "%b\n" "${GREEN}已设置为 ${num}x${NC}"; save; sleep 1;;
        *) printf "%b\n" "${RED}请输入 1~10 的整数${NC}"; sleep 1;;
    esac
}

# ---------- 各设置菜单 ----------
set_aimbot() {
    while true; do
        clear
        printf "%b\n" "${PURPLE}====== 自瞄设置 ======${NC}"
        if [ $AIM -eq 1 ]; then printf "%b\n" "当前状态: ${GREEN}已开启${NC}"; else printf "%b\n" "当前状态: ${RED}已关闭${NC}"; fi
        echo "1) 切换开关"
        echo "2) 返回"
        printf "请选择: "
        read c
        case "$c" in
            1) toggle AIM "自瞄";;
            2) break;;
            *) printf "%b\n" "${RED}无效选项${NC}"; sleep 1;;
        esac
    done
}

set_wallhack() {
    while true; do
        clear
        printf "%b\n" "${PURPLE}====== 透视设置 ======${NC}"
        if [ $WALL -eq 1 ]; then printf "%b\n" "当前状态: ${GREEN}已开启${NC}"; else printf "%b\n" "当前状态: ${RED}已关闭${NC}"; fi
        echo "1) 切换开关"
        echo "2) 返回"
        printf "请选择: "
        read c
        case "$c" in
            1) toggle WALL "透视";;
            2) break;;
            *) printf "%b\n" "${RED}无效选项${NC}"; sleep 1;;
        esac
    done
}

set_lockhead() {
    while true; do
        clear
        printf "%b\n" "${PURPLE}====== 锁头设置 ======${NC}"
        if [ $HEAD -eq 1 ]; then printf "%b\n" "当前状态: ${GREEN}已开启${NC}"; else printf "%b\n" "当前状态: ${RED}已关闭${NC}"; fi
        echo "1) 切换开关"
        echo "2) 返回"
        printf "请选择: "
        read c
        case "$c" in
            1) toggle HEAD "锁头";;
            2) break;;
            *) printf "%b\n" "${RED}无效选项${NC}"; sleep 1;;
        esac
    done
}

set_speed() {
    while true; do
        clear
        printf "%b\n" "${PURPLE}====== 移动速度 ======${NC}"
        printf "%b\n" "当前: ${YELLOW}${SPEED}x${NC}"
        echo "1) 1x   2) 2x   3) 3x"
        echo "4) 5x   5) 10x"
        echo "6) 自定义输入"
        echo "7) 返回"
        printf "请选择: "
        read c
        case "$c" in
            1) SPEED=1; printf "%b\n" "${GREEN}已设为 1x${NC}"; save; sleep 1;;
            2) SPEED=2; printf "%b\n" "${GREEN}已设为 2x${NC}"; save; sleep 1;;
            3) SPEED=3; printf "%b\n" "${GREEN}已设为 3x${NC}"; save; sleep 1;;
            4) SPEED=5; printf "%b\n" "${GREEN}已设为 5x${NC}"; save; sleep 1;;
            5) SPEED=10; printf "%b\n" "${GREEN}已设为 10x${NC}"; save; sleep 1;;
            6) input_num "移动速度倍率" SPEED;;
            7) break;;
            *) printf "%b\n" "${RED}无效选项${NC}"; sleep 1;;
        esac
    done
}

set_jump() {
    while true; do
        clear
        printf "%b\n" "${PURPLE}====== 跳跃力 ======${NC}"
        printf "%b\n" "当前: ${YELLOW}${JUMP}x${NC}"
        echo "1) 1x   2) 2x   3) 3x"
        echo "4) 5x   5) 10x"
        echo "6) 自定义输入"
        echo "7) 返回"
        printf "请选择: "
        read c
        case "$c" in
            1) JUMP=1; printf "%b\n" "${GREEN}已设为 1x${NC}"; save; sleep 1;;
            2) JUMP=2; printf "%b\n" "${GREEN}已设为 2x${NC}"; save; sleep 1;;
            3) JUMP=3; printf "%b\n" "${GREEN}已设为 3x${NC}"; save; sleep 1;;
            4) JUMP=5; printf "%b\n" "${GREEN}已设为 5x${NC}"; save; sleep 1;;
            5) JUMP=10; printf "%b\n" "${GREEN}已设为 10x${NC}"; save; sleep 1;;
            6) input_num "跳跃力倍率" JUMP;;
            7) break;;
            *) printf "%b\n" "${RED}无效选项${NC}"; sleep 1;;
        esac
    done
}

set_antiban() {
    while true; do
        clear
        printf "%b\n" "${PURPLE}====== 防封设置 ======${NC}"
        if [ $BAN -eq 1 ]; then printf "%b\n" "当前状态: ${GREEN}已开启${NC}"; else printf "%b\n" "当前状态: ${RED}已关闭${NC}"; fi
        echo "1) 切换开关"
        echo "2) 返回"
        printf "请选择: "
        read c
        case "$c" in
            1) toggle BAN "防封";;
            2) break;;
            *) printf "%b\n" "${RED}无效选项${NC}"; sleep 1;;
        esac
    done
}

# 主菜单
main_menu() {
    while true; do
        clear
        printf "%b\n" "${GREEN}======================================${NC}"
        printf "%b\n" "${GREEN}       库克安卓版 设置中心${NC}"
        printf "%b\n" "${GREEN}======================================${NC}"
        show
        printf "%b\n" "${YELLOW}1) 自瞄设置${NC}"
        printf "%b\n" "${BLUE}2) 透视设置${NC}"
        printf "%b\n" "${PURPLE}3) 锁头设置${NC}"
        printf "%b\n" "${CYAN}4) 移动速度${NC}"
        printf "%b\n" "${CYAN}5) 跳跃力${NC}"
        printf "%b\n" "${RED}6) 防封${NC}"
        printf "%b\n" "${WHITE}7) 退出程序${NC}"
        echo ""
        printf "请输入序号: "
        read opt
        case "$opt" in
            1) set_aimbot;;
            2) set_wallhack;;
            3) set_lockhead;;
            4) set_speed;;
            5) set_jump;;
            6) set_antiban;;
            7) printf "%b\n" "${GREEN}感谢使用，再见！${NC}"; exit 0;;
            *) printf "%b\n" "${RED}无效序号${NC}"; sleep 1;;
        esac
    done
}

# 卡密验证
clear
printf "%b\n" "${GREEN}======================================${NC}"
printf "%b\n" "${GREEN}       欢迎使用库克安卓版${NC}"
printf "%b\n" "${GREEN}======================================${NC}"
echo ""
while true; do
    printf "请输入卡密: "
    read key
    if [ "$key" = "nb66" ]; then
        printf "%b\n" "${GREEN}卡密正确，加载中...${NC}"
        sleep 1
        main_menu
    else
        printf "%b\n" "${RED}卡密错误，请重新输入！${NC}"
    fi
done
