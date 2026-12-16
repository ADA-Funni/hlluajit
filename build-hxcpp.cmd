haxelib run hxcpp Build.xml clean=1 HXCPP_M64=1

echo "Copying hdll to HashLink directory..."
cp output/luajit.hdll %HASHLINK%/hlluajit.hdll