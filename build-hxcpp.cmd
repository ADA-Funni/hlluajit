haxelib run hxcpp Build.xml clean=1 HXCPP_M64=1

echo "Copying hdll to HashLink directory..."
@echo off
copy output/luajit.hdll %HASHLINK%
cd %HASHLINK%
if exist hlluajit.hdll del hlluajit.hdll
ren luajit.hdll hlluajit.hdll
@echo on