package;

import luajit.LuaJIT;

class Main {
    static function main() {
        var l = LuaJIT.newstate();
        LuaJIT.openlibs(l);

        LuaJIT.dostring(l, 'print("hello world")');

        final stack:Int = LuaJIT.lua_gettop(l);
		trace('stack: $stack');
		final num:Int = LuaJIT.lua_tointeger(l, 1);
		trace('num: $num');

        LuaJIT.close(l);
        trace(LuaJIT.VERSION());
    }
}