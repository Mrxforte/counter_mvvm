@echo off
REM Simple script to stage all changes and commit with a message prompt

echo Enter commit message:
set /p msg=
git add .
git commit -m "%msg%"
echo Commit done!
