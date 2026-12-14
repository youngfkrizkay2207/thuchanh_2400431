#!/bin/bash
# Tac gia: Ha Ngoc Anh
# MSSV: 2000431
# Mo ta: Thu thap thong tin he thong Linux va xuat bao cao ra tep

if [ "$#" -lt 1 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

collect_system_info() {
    {
        echo "================ BAO CAO HE THONG SYSREPORT ================"
        echo "Thoi diem tao bao cao : $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Ten may (Hostname)   : $(hostname)"
        echo "Phien ban Kernel      : $(uname -r)"
        echo "So tien trinh dang chay: $(ps -e --no-headers | wc -l)"
        echo ""
        echo "--- Dung luong RAM (free -h) ---"
        free -h
        echo ""
        echo "--- Dung luong o dia phan vung / (df -h /) ---"
        df -h /
        echo ""
        echo "--- Top 5 tien trinh chiem nhieu bo nho nhat ---"
        ps aux --sort=-%mem | head -n 6
        echo ""
        echo "--- Danh sach nguoi dung co UID >= 1000 ---"
        awk -F: '$3 >= 1000 {print "- " $1 " (UID=" $3 ", Home=" $6 ")"}' /etc/passwd
    } > "$OUTPUT_FILE"
}

check_root_disk_usage() {
    local used_pct
    used_pct=$(df -P / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

    for mp in "/"; do
        if [ "$used_pct" -gt 80 ]; then
            echo "CẢNH BÁO: Ổ đĩa sắp đầy (${used_pct}%)"
        else
            echo "Ổ đĩa ổn định (${used_pct}%)"
        fi
    done
}

collect_system_info
check_root_disk_usage
