#!/bin/bash

# 导弹车发射动画脚本
# 使用ASCII字符创建动态效果

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# 清屏函数
clear_screen() {
    clear
}

# 移动光标到指定位置
move_cursor() {
    printf "\033[${1};${2}H"
}

# 隐藏光标
hide_cursor() {
    printf "\033[?25l"
}

# 显示光标
show_cursor() {
    printf "\033[?25h"
}

# 绘制导弹车（静止状态）
draw_missile_truck() {
    local row=$1
    local col=$2
    
    move_cursor $row $col
    echo -e "${GREEN}        /======\\${NC}"
    move_cursor $((row+1)) $col
    echo -e "${GREEN}       |${RED}  ||||  ${GREEN}|${NC}"
    move_cursor $((row+2)) $col
    echo -e "${GREEN}       |${RED}  ||||  ${GREEN}|${NC}"
    move_cursor $((row+3)) $col
    echo -e "${GREEN}  _____|${RED}__||||__${GREEN}|_____${NC}"
    move_cursor $((row+4)) $col
    echo -e "${GREEN} |     ${BLUE}[====]     ${GREEN}|${NC}"
    move_cursor $((row+5)) $col
    echo -e "${GREEN} |_____________________|${NC}"
    move_cursor $((row+6)) $col
    echo -e "${GREEN} (O)              (O)${NC}"
}

# 绘制导弹车（准备发射）
draw_missile_truck_ready() {
    local row=$1
    local col=$2
    
    move_cursor $row $col
    echo -e "${GREEN}        /======\\${NC}"
    move_cursor $((row+1)) $col
    echo -e "${GREEN}       |${YELLOW}  ||||  ${GREEN}|${NC}"
    move_cursor $((row+2)) $col
    echo -e "${GREEN}       |${YELLOW}  ||||  ${GREEN}|${NC}"
    move_cursor $((row+3)) $col
    echo -e "${GREEN}  _____|${YELLOW}__||||__${GREEN}|_____${NC}"
    move_cursor $((row+4)) $col
    echo -e "${GREEN} |     ${BLUE}[====]     ${GREEN}|${NC}"
    move_cursor $((row+5)) $col
    echo -e "${GREEN} |_____________________|${NC}"
    move_cursor $((row+6)) $col
    echo -e "${GREEN} (O)              (O)${NC}"
}

# 绘制导弹发射中
draw_missile_launch() {
    local row=$1
    local col=$2
    local missile_row=$3
    
    # 绘制发射台
    move_cursor $((row+3)) $col
    echo -e "${GREEN}  _____|${WHITE}__    __${GREEN}|_____${NC}"
    move_cursor $((row+4)) $col
    echo -e "${GREEN} |     ${BLUE}[====]     ${GREEN}|${NC}"
    move_cursor $((row+5)) $col
    echo -e "${GREEN} |_____________________|${NC}"
    move_cursor $((row+6)) $col
    echo -e "${GREEN} (O)              (O)${NC}"
    
    # 绘制导弹
    if [ $missile_row -ge 0 ]; then
        move_cursor $missile_row $((col+10))
        echo -e "${RED}  ||||${NC}"
        move_cursor $((missile_row+1)) $((col+10))
        echo -e "${RED}  ||||${NC}"
    fi
}

# 绘制导弹飞行
draw_missile_flight() {
    local missile_row=$1
    local missile_col=$2
    
    if [ $missile_row -ge 0 ]; then
        move_cursor $missile_row $missile_col
        echo -e "${RED}  /\\${NC}"
        move_cursor $((missile_row+1)) $missile_col
        echo -e "${RED} ||||${NC}"
        move_cursor $((missile_row+2)) $missile_col
        echo -e "${YELLOW}~~~~${NC}"
    fi
}

# 绘制爆炸效果
draw_explosion() {
    local row=$1
    local col=$2
    local frame=$3
    
    case $frame in
        1)
            move_cursor $row $col
            echo -e "${YELLOW}  *${NC}"
            ;;
        2)
            move_cursor $((row-1)) $((col-1))
            echo -e "${YELLOW} \\*//${NC}"
            move_cursor $row $((col-1))
            echo -e "${RED}*${YELLOW}()()${RED}*${NC}"
            move_cursor $((row+1)) $((col-1))
            echo -e "${YELLOW} //*\\${NC}"
            ;;
        3)
            move_cursor $((row-2)) $((col-2))
            echo -e "${RED}  \\**/${NC}"
            move_cursor $((row-1)) $((col-2))
            echo -e "${YELLOW}**${RED}()()${YELLOW}**${NC}"
            move_cursor $row $((col-2))
            echo -e "${RED}()${YELLOW}BOOM${RED}()${NC}"
            move_cursor $((row+1)) $((col-2))
            echo -e "${YELLOW}**${RED}()()${YELLOW}**${NC}"
            move_cursor $((row+2)) $((col-2))
            echo -e "${RED}  /**\\${NC}"
            ;;
        4)
            move_cursor $((row-2)) $((col-3))
            echo -e "${YELLOW} \\***//${NC}"
            move_cursor $((row-1)) $((col-3))
            echo -e "${RED}***${YELLOW}()${RED}***${NC}"
            move_cursor $row $((col-3))
            echo -e "${YELLOW}()${RED}BOOM${YELLOW}()${NC}"
            move_cursor $((row+1)) $((col-3))
            echo -e "${RED}***${YELLOW}()${RED}***${NC}"
            move_cursor $((row+2)) $((col-3))
            echo -e "${YELLOW} //***\\${NC}"
            ;;
    esac
}

# 显示标题
show_title() {
    clear_screen
    move_cursor 2 25
    echo -e "${WHITE}================================${NC}"
    move_cursor 3 25
    echo -e "${WHITE}    导弹发射系统演示${NC}"
    move_cursor 4 25
    echo -e "${WHITE}================================${NC}"
    sleep 2
}

# 倒计时
countdown() {
    for i in {5..1}; do
        clear_screen
        move_cursor 10 35
        echo -e "${RED}倒计时: $i${NC}"
        sleep 1
    done
    clear_screen
    move_cursor 10 35
    echo -e "${GREEN}发射!${NC}"
    sleep 1
}

# 主动画函数
main_animation() {
    local truck_row=15
    local truck_col=25
    
    clear_screen
    
    # 显示导弹车
    echo -e "${CYAN}阶段1: 导弹车就位${NC}"
    draw_missile_truck $truck_row $truck_col
    sleep 2
    
    # 准备发射
    clear_screen
    echo -e "${YELLOW}阶段2: 系统准备中...${NC}"
    for i in {1..3}; do
        draw_missile_truck_ready $truck_row $truck_col
        sleep 0.5
        draw_missile_truck $truck_row $truck_col
        sleep 0.5
    done
    
    # 倒计时
    echo -e "${RED}阶段3: 发射倒计时${NC}"
    countdown
    
    # 发射过程
    clear_screen
    echo -e "${WHITE}阶段4: 导弹发射${NC}"
    
    # 导弹上升
    for missile_row in $(seq $((truck_row-1)) -1 3); do
        clear_screen
        echo -e "${WHITE}导弹发射中...${NC}"
        draw_missile_launch $truck_row $truck_col $missile_row
        sleep 0.1
    done
    
    # 导弹飞行
    clear_screen
    echo -e "${WHITE}导弹飞行中...${NC}"
    for ((row=3; row>=1; row--)); do
        for col in $(seq $((truck_col+10)) 5 70); do
            clear_screen
            echo -e "${WHITE}导弹飞行中...${NC}"
            # 重绘发射台
            move_cursor $((truck_row+3)) $truck_col
            echo -e "${GREEN}  _____|${WHITE}__    __${GREEN}|_____${NC}"
            move_cursor $((truck_row+4)) $truck_col
            echo -e "${GREEN} |     ${BLUE}[====]     ${GREEN}|${NC}"
            move_cursor $((truck_row+5)) $truck_col
            echo -e "${GREEN} |_____________________|${NC}"
            move_cursor $((truck_row+6)) $truck_col
            echo -e "${GREEN} (O)              (O)${NC}"
            
            draw_missile_flight $row $col
            sleep 0.08
        done
    done
    
    # 爆炸效果
    clear_screen
    echo -e "${RED}目标击中!${NC}"
    for frame in {1..4}; do
        clear_screen
        echo -e "${RED}目标击中!${NC}"
        # 重绘发射台
        move_cursor $((truck_row+3)) $truck_col
        echo -e "${GREEN}  _____|${WHITE}__    __${GREEN}|_____${NC}"
        move_cursor $((truck_row+4)) $truck_col
        echo -e "${GREEN} |     ${BLUE}[====]     ${GREEN}|${NC}"
        move_cursor $((truck_row+5)) $truck_col
        echo -e "${GREEN} |_____________________|${NC}"
        move_cursor $((truck_row+6)) $truck_col
        echo -e "${GREEN} (O)              (O)${NC}"
        
        draw_explosion 5 70 $frame
        sleep 0.3
    done
    
    # 结束画面
    sleep 2
    clear_screen
    move_cursor 10 30
    echo -e "${GREEN}任务完成!${NC}"
    move_cursor 12 25
    echo -e "${WHITE}感谢观看导弹发射演示${NC}"
    sleep 3
}

# 程序入口
main() {
    hide_cursor
    
    trap 'show_cursor; clear; exit' INT
    
    show_title
    main_animation
    
    show_cursor
    clear_screen
}

# 运行程序
main