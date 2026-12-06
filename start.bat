@echo off
@REM 仅限于Windows系统
@REM 启动项目的脚本：按需激活 venv，然后启动 zensical serve（一直阻塞，Ctrl+C 退出）

REM 切换到脚本所在目录，保证相对路径正确
cd /d "%~dp0"

echo "--------------↓↓↓starting↓↓↓--------------"

REM 若已处于虚拟环境则跳过激活；否则必须用 call，否则不会返回执行后续命令
if defined VIRTUAL_ENV (
    echo "已检测到激活的虚拟环境，跳过激活"
) else (
    call ".\venv\Scripts\activate.bat"
)

REM 启动本地开发服务器，服务运行期间会一直阻塞在这里，直到按 Ctrl+C
zensical serve

echo "--------------↓↓↓runing↓↓↓--------------"
pause
