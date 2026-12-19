package luajit;

typedef LuaJITState = hl.Abstract<"lua_State">;

/**
 * A bunch of HashLink prim definitions for LuaJIT.
 * How it was made: I created the base and set up the linker, and then AI wrote down the whole Lua codebase in here for me.
 * Basically, this is vibecoded to around 99% of the codebase, so if you have reservations about high AI usage, go make your own library for this.
 */
class LuaJIT {
	@:hlNative('hlluajit', 'version')
	private static function _VERSION():hl.Bytes {
		return null;
	}

	public static function VERSION():String {
		return @:privateAccess String.fromUTF8(_VERSION());
	}

	@:hlNative('hlluajit', 'release')
	private static function _RELEASE():hl.Bytes {
		return null;
	}

	public static function RELEASE():String {
		return @:privateAccess String.fromUTF8(_RELEASE());
	}

	@:hlNative('hlluajit', 'version')
	private static function _version():hl.Bytes {
		return null;
	}

	public static function version():hl.Bytes {
		return _version();
	}

	@:hlNative('hlluajit', 'release')
	private static function _release():hl.Bytes {
		return null;
	}

	public static function release():hl.Bytes {
		return _release();
	}

	@:hlNative('hlluajit', 'lua_newstate')
	private static function _lua_newstate(f:hl.Bytes, ud:hl.Bytes):LuaJITState {
		return null;
	}

	public static function lua_newstate(f:hl.Bytes, ud:hl.Bytes):LuaJITState {
		return _lua_newstate(f, ud);
	}

	@:hlNative('hlluajit', 'lua_close')
	private static function _lua_close(state:LuaJITState):Void {}

	public static function lua_close(state:LuaJITState):Void {
		_lua_close(state);
	}

	@:hlNative('hlluajit', 'lua_newthread')
	private static function _lua_newthread(state:LuaJITState):LuaJITState {
		return null;
	}

	public static function lua_newthread(state:LuaJITState):LuaJITState {
		return _lua_newthread(state);
	}

	@:hlNative('hlluajit', 'lua_atpanic')
	private static function _lua_atpanic(state:LuaJITState, panicf:hl.Bytes):hl.Bytes {
		return null;
	}

	public static function lua_atpanic(state:LuaJITState, panicf:hl.Bytes):hl.Bytes {
		return _lua_atpanic(state, panicf);
	}

	@:hlNative('hlluajit', 'lua_gettop')
	private static function _lua_gettop(state:LuaJITState):Int {
		return 0;
	}

	public static function lua_gettop(state:LuaJITState):Int {
		return _lua_gettop(state);
	}

	@:hlNative('hlluajit', 'lua_settop')
	private static function _lua_settop(state:LuaJITState, idx:Int):Void {}

	public static function lua_settop(state:LuaJITState, idx:Int):Void {
		_lua_settop(state, idx);
	}

	@:hlNative('hlluajit', 'lua_pushvalue')
	private static function _lua_pushvalue(state:LuaJITState, idx:Int):Void {}

	public static function lua_pushvalue(state:LuaJITState, idx:Int):Void {
		_lua_pushvalue(state, idx);
	}

	@:hlNative('hlluajit', 'lua_remove')
	private static function _lua_remove(state:LuaJITState, idx:Int):Void {}

	public static function lua_remove(state:LuaJITState, idx:Int):Void {
		_lua_remove(state, idx);
	}

	@:hlNative('hlluajit', 'lua_insert')
	private static function _lua_insert(state:LuaJITState, idx:Int):Void {}

	public static function lua_insert(state:LuaJITState, idx:Int):Void {
		_lua_insert(state, idx);
	}

	@:hlNative('hlluajit', 'lua_replace')
	private static function _lua_replace(state:LuaJITState, idx:Int):Void {}

	public static function lua_replace(state:LuaJITState, idx:Int):Void {
		_lua_replace(state, idx);
	}

	@:hlNative('hlluajit', 'lua_checkstack')
	private static function _lua_checkstack(state:LuaJITState, sz:Int):Int {
		return 0;
	}

	public static function lua_checkstack(state:LuaJITState, sz:Int):Int {
		return _lua_checkstack(state, sz);
	}

	@:hlNative('hlluajit', 'lua_xmove')
	private static function _lua_xmove(from:LuaJITState, to:LuaJITState, n:Int):Void {}

	public static function lua_xmove(from:LuaJITState, to:LuaJITState, n:Int):Void {
		_lua_xmove(from, to, n);
	}

	@:hlNative('hlluajit', 'lua_isnumber')
	private static function _lua_isnumber(state:LuaJITState, idx:Int):Int {
		return 0;
	}

	public static function lua_isnumber(state:LuaJITState, idx:Int):Int {
		return _lua_isnumber(state, idx);
	}

	@:hlNative('hlluajit', 'lua_isstring')
	private static function _lua_isstring(state:LuaJITState, idx:Int):Int {
		return 0;
	}

	public static function lua_isstring(state:LuaJITState, idx:Int):Int {
		return _lua_isstring(state, idx);
	}

	@:hlNative('hlluajit', 'lua_iscfunction')
	private static function _lua_iscfunction(state:LuaJITState, idx:Int):Int {
		return 0;
	}

	public static function lua_iscfunction(state:LuaJITState, idx:Int):Int {
		return _lua_iscfunction(state, idx);
	}

	@:hlNative('hlluajit', 'lua_isuserdata')
	private static function _lua_isuserdata(state:LuaJITState, idx:Int):Int {
		return 0;
	}

	public static function lua_isuserdata(state:LuaJITState, idx:Int):Int {
		return _lua_isuserdata(state, idx);
	}

	@:hlNative('hlluajit', 'lua_type')
	private static function _lua_type(state:LuaJITState, idx:Int):Int {
		return 0;
	}

	public static function lua_type(state:LuaJITState, idx:Int):Int {
		return _lua_type(state, idx);
	}

	@:hlNative('hlluajit', 'lua_typename')
	private static function _lua_typename(state:LuaJITState, tp:Int):hl.Bytes {
		return null;
	}

	public static function lua_typename(state:LuaJITState, tp:Int):hl.Bytes {
		return _lua_typename(state, tp);
	}

	@:hlNative('hlluajit', 'lua_equal')
	private static function _lua_equal(state:LuaJITState, idx1:Int, idx2:Int):Int {
		return 0;
	}

	public static function lua_equal(state:LuaJITState, idx1:Int, idx2:Int):Int {
		return _lua_equal(state, idx1, idx2);
	}

	@:hlNative('hlluajit', 'lua_rawequal')
	private static function _lua_rawequal(state:LuaJITState, idx1:Int, idx2:Int):Int {
		return 0;
	}

	public static function lua_rawequal(state:LuaJITState, idx1:Int, idx2:Int):Int {
		return _lua_rawequal(state, idx1, idx2);
	}

	@:hlNative('hlluajit', 'lua_lessthan')
	private static function _lua_lessthan(state:LuaJITState, idx1:Int, idx2:Int):Int {
		return 0;
	}

	public static function lua_lessthan(state:LuaJITState, idx1:Int, idx2:Int):Int {
		return _lua_lessthan(state, idx1, idx2);
	}

	@:hlNative('hlluajit', 'lua_tonumber')
	private static function _lua_tonumber(state:LuaJITState, idx:Int):Float {
		return 0;
	}

	public static function lua_tonumber(state:LuaJITState, idx:Int):Float {
		return _lua_tonumber(state, idx);
	}

	@:hlNative('hlluajit', 'lua_tointeger')
	private static function _lua_tointeger(state:LuaJITState, idx:Int):hl.I64 {
		return 0;
	}

	public static function lua_tointeger(state:LuaJITState, idx:Int):Int {
		return _lua_tointeger(state, idx).toInt();
	}

	@:hlNative('hlluajit', 'lua_toboolean')
	private static function _lua_toboolean(state:LuaJITState, idx:Int):Int {
		return 0;
	}

	public static function lua_toboolean(state:LuaJITState, idx:Int):Int {
		return _lua_toboolean(state, idx);
	}

	@:hlNative('hlluajit', 'lua_tolstring')
	private static function _lua_tolstring(state:LuaJITState, idx:Int):hl.Bytes {
		return null;
	}

	public static function lua_tolstring(state:LuaJITState, idx:Int):hl.Bytes {
		return _lua_tolstring(state, idx);
	}

	@:hlNative('hlluajit', 'lua_objlen')
	private static function _lua_objlen(state:LuaJITState, idx:Int):hl.I64 {
		return 0;
	}

	public static function lua_objlen(state:LuaJITState, idx:Int):hl.I64 {
		return _lua_objlen(state, idx);
	}

	@:hlNative('hlluajit', 'lua_tocfunction')
	private static function _lua_tocfunction(state:LuaJITState, idx:Int):hl.Bytes {
		return null;
	}

	public static function lua_tocfunction(state:LuaJITState, idx:Int):hl.Bytes {
		return _lua_tocfunction(state, idx);
	}

	@:hlNative('hlluajit', 'lua_touserdata')
	private static function _lua_touserdata(state:LuaJITState, idx:Int):hl.Bytes {
		return null;
	}

	public static function lua_touserdata(state:LuaJITState, idx:Int):hl.Bytes {
		return _lua_touserdata(state, idx);
	}

	@:hlNative('hlluajit', 'lua_tothread')
	private static function _lua_tothread(state:LuaJITState, idx:Int):LuaJITState {
		return null;
	}

	public static function lua_tothread(state:LuaJITState, idx:Int):LuaJITState {
		return _lua_tothread(state, idx);
	}

	@:hlNative('hlluajit', 'lua_topointer')
	private static function _lua_topointer(state:LuaJITState, idx:Int):hl.Bytes {
		return null;
	}

	public static function lua_topointer(state:LuaJITState, idx:Int):hl.Bytes {
		return _lua_topointer(state, idx);
	}

	@:hlNative('hlluajit', 'lua_pushnil')
	private static function _lua_pushnil(state:LuaJITState):Void {}

	public static function lua_pushnil(state:LuaJITState):Void {
		_lua_pushnil(state);
	}

	@:hlNative('hlluajit', 'lua_pushnumber')
	private static function _lua_pushnumber(state:LuaJITState, n:Float):Void {}

	public static function lua_pushnumber(state:LuaJITState, n:Float):Void {
		_lua_pushnumber(state, n);
	}

	@:hlNative('hlluajit', 'lua_pushinteger')
	private static function _lua_pushinteger(state:LuaJITState, n:hl.I64):Void {}

	public static function lua_pushinteger(state:LuaJITState, n:hl.I64):Void {
		_lua_pushinteger(state, n);
	}

	@:hlNative('hlluajit', 'lua_pushlstring')
	private static function _lua_pushlstring(state:LuaJITState, s:hl.Bytes, l:hl.I64):Void {}

	public static function lua_pushlstring(state:LuaJITState, s:hl.Bytes, l:hl.I64):Void {
		_lua_pushlstring(state, s, l);
	}

	@:hlNative('hlluajit', 'lua_pushstring')
	private static function _lua_pushstring(state:LuaJITState, s:hl.Bytes):Void {}

	public static function lua_pushstring(state:LuaJITState, s:hl.Bytes):Void {
		_lua_pushstring(state, s);
	}

	@:hlNative('hlluajit', 'lua_pushvfstring')
	private static function _lua_pushvfstring(state:LuaJITState, fmt:hl.Bytes):hl.Bytes {
		return null;
	}

	public static function lua_pushvfstring(state:LuaJITState, fmt:hl.Bytes):hl.Bytes {
		return _lua_pushvfstring(state, fmt);
	}

	@:hlNative('hlluajit', 'lua_pushfstring')
	private static function _lua_pushfstring(state:LuaJITState, fmt:hl.Bytes):hl.Bytes {
		return null;
	}

	public static function lua_pushfstring(state:LuaJITState, fmt:hl.Bytes):hl.Bytes {
		return _lua_pushfstring(state, fmt);
	}

	@:hlNative('hlluajit', 'lua_pushcclosure')
	private static function _lua_pushcclosure(state:LuaJITState, fn:hl.Bytes, n:Int):Void {}

	public static function lua_pushcclosure(state:LuaJITState, fn:hl.Bytes, n:Int):Void {
		_lua_pushcclosure(state, fn, n);
	}

	@:hlNative('hlluajit', 'lua_pushboolean')
	private static function _lua_pushboolean(state:LuaJITState, b:Int):Void {}

	public static function lua_pushboolean(state:LuaJITState, b:Int):Void {
		_lua_pushboolean(state, b);
	}

	@:hlNative('hlluajit', 'lua_pushlightuserdata')
	private static function _lua_pushlightuserdata(state:LuaJITState, p:hl.Bytes):Void {}

	public static function lua_pushlightuserdata(state:LuaJITState, p:hl.Bytes):Void {
		_lua_pushlightuserdata(state, p);
	}

	@:hlNative('hlluajit', 'lua_pushthread')
	private static function _lua_pushthread(state:LuaJITState):Int {
		return 0;
	}

	public static function lua_pushthread(state:LuaJITState):Int {
		return _lua_pushthread(state);
	}

	@:hlNative('hlluajit', 'lua_gettable')
	private static function _lua_gettable(state:LuaJITState, idx:Int):Void {}

	public static function lua_gettable(state:LuaJITState, idx:Int):Void {
		_lua_gettable(state, idx);
	}

	@:hlNative('hlluajit', 'lua_getfield')
	private static function _lua_getfield(state:LuaJITState, idx:Int, k:hl.Bytes):Void {}

	public static function lua_getfield(state:LuaJITState, idx:Int, k:hl.Bytes):Void {
		_lua_getfield(state, idx, k);
	}

	@:hlNative('hlluajit', 'lua_rawget')
	private static function _lua_rawget(state:LuaJITState, idx:Int):Void {}

	public static function lua_rawget(state:LuaJITState, idx:Int):Void {
		_lua_rawget(state, idx);
	}

	@:hlNative('hlluajit', 'lua_rawgeti')
	private static function _lua_rawgeti(state:LuaJITState, idx:Int, n:Int):Void {}

	public static function lua_rawgeti(state:LuaJITState, idx:Int, n:Int):Void {
		_lua_rawgeti(state, idx, n);
	}

	@:hlNative('hlluajit', 'lua_createtable')
	private static function _lua_createtable(state:LuaJITState, narr:Int, nrec:Int):Void {}

	public static function lua_createtable(state:LuaJITState, narr:Int, nrec:Int):Void {
		_lua_createtable(state, narr, nrec);
	}

	@:hlNative('hlluajit', 'lua_newuserdata')
	private static function _lua_newuserdata(state:LuaJITState, sz:hl.I64):hl.Bytes {
		return null;
	}

	public static function lua_newuserdata(state:LuaJITState, sz:hl.I64):hl.Bytes {
		return _lua_newuserdata(state, sz);
	}

	@:hlNative('hlluajit', 'lua_getmetatable')
	private static function _lua_getmetatable(state:LuaJITState, objindex:Int):Int {
		return 0;
	}

	public static function lua_getmetatable(state:LuaJITState, objindex:Int):Int {
		return _lua_getmetatable(state, objindex);
	}

	@:hlNative('hlluajit', 'lua_getfenv')
	private static function _lua_getfenv(state:LuaJITState, idx:Int):Void {}

	public static function lua_getfenv(state:LuaJITState, idx:Int):Void {
		_lua_getfenv(state, idx);
	}

	@:hlNative('hlluajit', 'lua_settable')
	private static function _lua_settable(state:LuaJITState, idx:Int):Void {}

	public static function lua_settable(state:LuaJITState, idx:Int):Void {
		_lua_settable(state, idx);
	}

	@:hlNative('hlluajit', 'lua_setfield')
	private static function _lua_setfield(state:LuaJITState, idx:Int, k:hl.Bytes):Void {}

	public static function lua_setfield(state:LuaJITState, idx:Int, k:hl.Bytes):Void {
		_lua_setfield(state, idx, k);
	}

	@:hlNative('hlluajit', 'lua_rawset')
	private static function _lua_rawset(state:LuaJITState, idx:Int):Void {}

	public static function lua_rawset(state:LuaJITState, idx:Int):Void {
		_lua_rawset(state, idx);
	}

	@:hlNative('hlluajit', 'lua_rawseti')
	private static function _lua_rawseti(state:LuaJITState, idx:Int, n:Int):Void {}

	public static function lua_rawseti(state:LuaJITState, idx:Int, n:Int):Void {
		_lua_rawseti(state, idx, n);
	}

	@:hlNative('hlluajit', 'lua_setmetatable')
	private static function _lua_setmetatable(state:LuaJITState, objindex:Int):Int {
		return 0;
	}

	public static function lua_setmetatable(state:LuaJITState, objindex:Int):Int {
		return _lua_setmetatable(state, objindex);
	}

	@:hlNative('hlluajit', 'lua_setfenv')
	private static function _lua_setfenv(state:LuaJITState, idx:Int):Int {
		return 0;
	}

	public static function lua_setfenv(state:LuaJITState, idx:Int):Int {
		return _lua_setfenv(state, idx);
	}

	@:hlNative('hlluajit', 'lua_call')
	private static function _lua_call(state:LuaJITState, nargs:Int, nresults:Int):Void {}

	public static function lua_call(state:LuaJITState, nargs:Int, nresults:Int):Void {
		_lua_call(state, nargs, nresults);
	}

	@:hlNative('hlluajit', 'lua_pcall')
	private static function _lua_pcall(state:LuaJITState, nargs:Int, nresults:Int, errfunc:Int):Int {
		return 0;
	}

	public static function lua_pcall(state:LuaJITState, nargs:Int, nresults:Int, errfunc:Int):Int {
		return _lua_pcall(state, nargs, nresults, errfunc);
	}

	@:hlNative('hlluajit', 'lua_cpcall')
	private static function _lua_cpcall(state:LuaJITState, func:hl.Bytes, ud:hl.Bytes):Int {
		return 0;
	}

	public static function lua_cpcall(state:LuaJITState, func:hl.Bytes, ud:hl.Bytes):Int {
		return _lua_cpcall(state, func, ud);
	}

	@:hlNative('hlluajit', 'lua_load')
	private static function _lua_load(state:LuaJITState, reader:hl.Bytes, dt:hl.Bytes, chunkname:hl.Bytes):Int {
		return 0;
	}

	public static function lua_load(state:LuaJITState, reader:hl.Bytes, dt:hl.Bytes, chunkname:hl.Bytes):Int {
		return _lua_load(state, reader, dt, chunkname);
	}

	@:hlNative('hlluajit', 'lua_dump')
	private static function _lua_dump(state:LuaJITState, writer:hl.Bytes, data:hl.Bytes):Int {
		return 0;
	}

	public static function lua_dump(state:LuaJITState, writer:hl.Bytes, data:hl.Bytes):Int {
		return _lua_dump(state, writer, data);
	}

	@:hlNative('hlluajit', 'lua_yield')
	private static function _lua_yield(state:LuaJITState, nresults:Int):Int {
		return 0;
	}

	public static function lua_yield(state:LuaJITState, nresults:Int):Int {
		return _lua_yield(state, nresults);
	}

	@:hlNative('hlluajit', 'lua_resume')
	private static function _lua_resume(state:LuaJITState, narg:Int):Int {
		return 0;
	}

	public static function lua_resume(state:LuaJITState, narg:Int):Int {
		return _lua_resume(state, narg);
	}

	@:hlNative('hlluajit', 'lua_status')
	private static function _lua_status(state:LuaJITState):Int {
		return 0;
	}

	public static function lua_status(state:LuaJITState):Int {
		return _lua_status(state);
	}

	@:hlNative('hlluajit', 'lua_gc')
	private static function _lua_gc(state:LuaJITState, what:Int, data:Int):Int {
		return 0;
	}

	public static function lua_gc(state:LuaJITState, what:Int, data:Int):Int {
		return _lua_gc(state, what, data);
	}

	@:hlNative('hlluajit', 'lua_error')
	private static function _lua_error(state:LuaJITState):Int {
		return 0;
	}

	public static function lua_error(state:LuaJITState):Int {
		return _lua_error(state);
	}

	@:hlNative('hlluajit', 'lua_next')
	private static function _lua_next(state:LuaJITState, idx:Int):Int {
		return 0;
	}

	public static function lua_next(state:LuaJITState, idx:Int):Int {
		return _lua_next(state, idx);
	}

	@:hlNative('hlluajit', 'lua_concat')
	private static function _lua_concat(state:LuaJITState, n:Int):Void {}

	public static function lua_concat(state:LuaJITState, n:Int):Void {
		_lua_concat(state, n);
	}

	@:hlNative('hlluajit', 'lua_getallocf')
	private static function _lua_getallocf(state:LuaJITState):hl.Bytes {
		return null;
	}

	public static function lua_getallocf(state:LuaJITState):hl.Bytes {
		return _lua_getallocf(state);
	}

	@:hlNative('hlluajit', 'lua_setallocf')
	private static function _lua_setallocf(state:LuaJITState, f:hl.Bytes, ud:hl.Bytes):Void {}

	public static function lua_setallocf(state:LuaJITState, f:hl.Bytes, ud:hl.Bytes):Void {
		_lua_setallocf(state, f, ud);
	}

	

	@:hlNative('hlluajit', 'lua_getstack')
	private static function _lua_getstack(state:LuaJITState, level:Int, ar:hl.Bytes):Int {
		return 0;
	}

	public static function lua_getstack(state:LuaJITState, level:Int, ar:hl.Bytes):Int {
		return _lua_getstack(state, level, ar);
	}

	@:hlNative('hlluajit', 'lua_getinfo')
	private static function _lua_getinfo(state:LuaJITState, what:hl.Bytes, ar:hl.Bytes):Int {
		return 0;
	}

	public static function lua_getinfo(state:LuaJITState, what:hl.Bytes, ar:hl.Bytes):Int {
		return _lua_getinfo(state, what, ar);
	}

	@:hlNative('hlluajit', 'lua_getlocal')
	private static function _lua_getlocal(state:LuaJITState, ar:hl.Bytes, n:Int):hl.Bytes {
		return null;
	}

	public static function lua_getlocal(state:LuaJITState, ar:hl.Bytes, n:Int):hl.Bytes {
		return _lua_getlocal(state, ar, n);
	}

	@:hlNative('hlluajit', 'lua_setlocal')
	private static function _lua_setlocal(state:LuaJITState, ar:hl.Bytes, n:Int):hl.Bytes {
		return null;
	}

	public static function lua_setlocal(state:LuaJITState, ar:hl.Bytes, n:Int):hl.Bytes {
		return _lua_setlocal(state, ar, n);
	}

	@:hlNative('hlluajit', 'lua_getupvalue')
	private static function _lua_getupvalue(state:LuaJITState, funcindex:Int, n:Int):hl.Bytes {
		return null;
	}

	public static function lua_getupvalue(state:LuaJITState, funcindex:Int, n:Int):hl.Bytes {
		return _lua_getupvalue(state, funcindex, n);
	}

	@:hlNative('hlluajit', 'lua_setupvalue')
	private static function _lua_setupvalue(state:LuaJITState, funcindex:Int, n:Int):hl.Bytes {
		return null;
	}

	public static function lua_setupvalue(state:LuaJITState, funcindex:Int, n:Int):hl.Bytes {
		return _lua_setupvalue(state, funcindex, n);
	}

	@:hlNative('hlluajit', 'lua_sethook')
	private static function _lua_sethook(state:LuaJITState, func:hl.Bytes, mask:Int, count:Int):Int {
		return 0;
	}

	public static function lua_sethook(state:LuaJITState, func:hl.Bytes, mask:Int, count:Int):Int {
		return _lua_sethook(state, func, mask, count);
	}

	@:hlNative('hlluajit', 'lua_gethook')
	private static function _lua_gethook(state:LuaJITState):hl.Bytes {
		return null;
	}

	public static function lua_gethook(state:LuaJITState):hl.Bytes {
		return _lua_gethook(state);
	}

	@:hlNative('hlluajit', 'lua_gethookmask')
	private static function _lua_gethookmask(state:LuaJITState):Int {
		return 0;
	}

	public static function lua_gethookmask(state:LuaJITState):Int {
		return _lua_gethookmask(state);
	}

	@:hlNative('hlluajit', 'lua_gethookcount')
	private static function _lua_gethookcount(state:LuaJITState):Int {
		return 0;
	}

	public static function lua_gethookcount(state:LuaJITState):Int {
		return _lua_gethookcount(state);
	}

	@:hlNative('hlluajit', 'lua_upvalueid')
	private static function _lua_upvalueid(state:LuaJITState, idx:Int, n:Int):hl.Bytes {
		return null;
	}

	public static function lua_upvalueid(state:LuaJITState, idx:Int, n:Int):hl.Bytes {
		return _lua_upvalueid(state, idx, n);
	}

	@:hlNative('hlluajit', 'lua_upvaluejoin')
	private static function _lua_upvaluejoin(state:LuaJITState, idx1:Int, n1:Int, idx2:Int, n2:Int):Void {}

	public static function lua_upvaluejoin(state:LuaJITState, idx1:Int, n1:Int, idx2:Int, n2:Int):Void {
		_lua_upvaluejoin(state, idx1, n1, idx2, n2);
	}

	@:hlNative('hlluajit', 'lua_loadx')
	private static function _lua_loadx(state:LuaJITState, reader:hl.Bytes, dt:hl.Bytes, chunkname:hl.Bytes, mode:hl.Bytes):Int {
		return 0;
	}

	public static function lua_loadx(state:LuaJITState, reader:hl.Bytes, dt:hl.Bytes, chunkname:hl.Bytes, mode:hl.Bytes):Int {
		return _lua_loadx(state, reader, dt, chunkname, mode);
	}

	@:hlNative('hlluajit', 'lua_version')
	private static function _lua_version(state:LuaJITState):hl.Bytes {
		return null;
	}

	public static function lua_version(state:LuaJITState):hl.Bytes {
		return _lua_version(state);
	}

	@:hlNative('hlluajit', 'lua_copy')
	private static function _lua_copy(state:LuaJITState, fromidx:Int, toidx:Int):Void {}

	public static function lua_copy(state:LuaJITState, fromidx:Int, toidx:Int):Void {
		_lua_copy(state, fromidx, toidx);
	}

	@:hlNative('hlluajit', 'lua_tonumberx')
	private static function _lua_tonumberx(state:LuaJITState, idx:Int):Float {
		return 0;
	}

	public static function lua_tonumberx(state:LuaJITState, idx:Int):Float {
		return _lua_tonumberx(state, idx);
	}

	@:hlNative('hlluajit', 'lua_tointegerx')
	private static function _lua_tointegerx(state:LuaJITState, idx:Int):hl.I64 {
		return 0;
	}

	public static function lua_tointegerx(state:LuaJITState, idx:Int):hl.I64 {
		return _lua_tointegerx(state, idx);
	}

	@:hlNative('hlluajit', 'lua_isyieldable')
	private static function _lua_isyieldable(state:LuaJITState):Int {
		return 0;
	}

	public static function lua_isyieldable(state:LuaJITState):Int {
		return _lua_isyieldable(state);
	}

	@:hlNative('hlluajit', 'lua_l_openlib')
	private static function _lua_l_openlib(state:LuaJITState, libname:hl.Bytes, l:hl.Bytes, nup:Int):Void {}

	public static function luaL_openlib(state:LuaJITState, libname:hl.Bytes, l:hl.Bytes, nup:Int):Void {
		_lua_l_openlib(state, libname, l, nup);
	}

	@:hlNative('hlluajit', 'lua_l_register')
	private static function _lua_l_register(state:LuaJITState, libname:hl.Bytes, l:hl.Bytes):Void {}

	public static function luaL_register(state:LuaJITState, libname:hl.Bytes, l:hl.Bytes):Void {
		_lua_l_register(state, libname, l);
	}

	@:hlNative('hlluajit', 'lua_l_getmetafield')
	private static function _lua_l_getmetafield(state:LuaJITState, obj:Int, e:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_getmetafield(state:LuaJITState, obj:Int, e:hl.Bytes):Int {
		return _lua_l_getmetafield(state, obj, e);
	}

	@:hlNative('hlluajit', 'lua_l_callmeta')
	private static function _lua_l_callmeta(state:LuaJITState, obj:Int, e:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_callmeta(state:LuaJITState, obj:Int, e:hl.Bytes):Int {
		return _lua_l_callmeta(state, obj, e);
	}

	@:hlNative('hlluajit', 'lua_l_typerror')
	private static function _lua_l_typerror(state:LuaJITState, narg:Int, tname:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_typerror(state:LuaJITState, narg:Int, tname:hl.Bytes):Int {
		return _lua_l_typerror(state, narg, tname);
	}

	@:hlNative('hlluajit', 'lua_l_argerror')
	private static function _lua_l_argerror(state:LuaJITState, numarg:Int, extramsg:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_argerror(state:LuaJITState, numarg:Int, extramsg:hl.Bytes):Int {
		return _lua_l_argerror(state, numarg, extramsg);
	}

	@:hlNative('hlluajit', 'lua_l_checklstring')
	private static function _lua_l_checklstring(state:LuaJITState, numArg:Int):hl.Bytes {
		return null;
	}

	public static function luaL_checklstring(state:LuaJITState, numArg:Int):hl.Bytes {
		return _lua_l_checklstring(state, numArg);
	}

	@:hlNative('hlluajit', 'lua_l_optlstring')
	private static function _lua_l_optlstring(state:LuaJITState, numArg:Int, def:hl.Bytes):hl.Bytes {
		return null;
	}

	public static function luaL_optlstring(state:LuaJITState, numArg:Int, def:hl.Bytes):hl.Bytes {
		return _lua_l_optlstring(state, numArg, def);
	}

	@:hlNative('hlluajit', 'lua_l_checknumber')
	private static function _lua_l_checknumber(state:LuaJITState, numArg:Int):Float {
		return 0;
	}

	public static function luaL_checknumber(state:LuaJITState, numArg:Int):Float {
		return _lua_l_checknumber(state, numArg);
	}

	@:hlNative('hlluajit', 'lua_l_optnumber')
	private static function _lua_l_optnumber(state:LuaJITState, nArg:Int, def:Float):Float {
		return 0;
	}

	public static function luaL_optnumber(state:LuaJITState, nArg:Int, def:Float):Float {
		return _lua_l_optnumber(state, nArg, def);
	}

	@:hlNative('hlluajit', 'lua_l_checkinteger')
	private static function _lua_l_checkinteger(state:LuaJITState, numArg:Int):hl.I64 {
		return 0;
	}

	public static function luaL_checkinteger(state:LuaJITState, numArg:Int):hl.I64 {
		return _lua_l_checkinteger(state, numArg);
	}

	@:hlNative('hlluajit', 'lua_l_optinteger')
	private static function _lua_l_optinteger(state:LuaJITState, nArg:Int, def:hl.I64):hl.I64 {
		return 0;
	}

	public static function luaL_optinteger(state:LuaJITState, nArg:Int, def:hl.I64):hl.I64 {
		return _lua_l_optinteger(state, nArg, def);
	}

	@:hlNative('hlluajit', 'lua_l_checkstack')
	private static function _lua_l_checkstack(state:LuaJITState, sz:Int, msg:hl.Bytes):Void {}

	public static function luaL_checkstack(state:LuaJITState, sz:Int, msg:hl.Bytes):Void {
		_lua_l_checkstack(state, sz, msg);
	}

	@:hlNative('hlluajit', 'lua_l_checktype')
	private static function _lua_l_checktype(state:LuaJITState, narg:Int, t:Int):Void {}

	public static function luaL_checktype(state:LuaJITState, narg:Int, t:Int):Void {
		_lua_l_checktype(state, narg, t);
	}

	@:hlNative('hlluajit', 'lua_l_checkany')
	private static function _lua_l_checkany(state:LuaJITState, narg:Int):Void {}

	public static function luaL_checkany(state:LuaJITState, narg:Int):Void {
		_lua_l_checkany(state, narg);
	}

	@:hlNative('hlluajit', 'lua_l_newmetatable')
	private static function _lua_l_newmetatable(state:LuaJITState, tname:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_newmetatable(state:LuaJITState, tname:hl.Bytes):Int {
		return _lua_l_newmetatable(state, tname);
	}

	@:hlNative('hlluajit', 'lua_l_checkudata')
	private static function _lua_l_checkudata(state:LuaJITState, ud:Int, tname:hl.Bytes):hl.Bytes {
		return null;
	}

	public static function luaL_checkudata(state:LuaJITState, ud:Int, tname:hl.Bytes):hl.Bytes {
		return _lua_l_checkudata(state, ud, tname);
	}

	@:hlNative('hlluajit', 'lua_l_where')
	private static function _lua_l_where(state:LuaJITState, lvl:Int):Void {}

	public static function luaL_where(state:LuaJITState, lvl:Int):Void {
		_lua_l_where(state, lvl);
	}

	@:hlNative('hlluajit', 'lua_l_error')
	private static function _lua_l_error(state:LuaJITState, fmt:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_error(state:LuaJITState, fmt:hl.Bytes):Int {
		return _lua_l_error(state, fmt);
	}

	@:hlNative('hlluajit', 'lua_l_checkoption')
	private static function _lua_l_checkoption(state:LuaJITState, narg:Int, def:hl.Bytes, lst:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_checkoption(state:LuaJITState, narg:Int, def:hl.Bytes, lst:hl.Bytes):Int {
		return _lua_l_checkoption(state, narg, def, lst);
	}

	@:hlNative('hlluajit', 'lua_l_ref')
	private static function _lua_l_ref(state:LuaJITState, t:Int):Int {
		return 0;
	}

	public static function luaL_ref(state:LuaJITState, t:Int):Int {
		return _lua_l_ref(state, t);
	}

	@:hlNative('hlluajit', 'lua_l_unref')
	private static function _lua_l_unref(state:LuaJITState, t:Int, ref:Int):Void {}

	public static function luaL_unref(state:LuaJITState, t:Int, ref:Int):Void {
		_lua_l_unref(state, t, ref);
	}

	@:hlNative('hlluajit', 'lua_l_loadfile')
	private static function _lua_l_loadfile(state:LuaJITState, filename:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_loadfile(state:LuaJITState, filename:hl.Bytes):Int {
		return _lua_l_loadfile(state, filename);
	}

	@:hlNative('hlluajit', 'lua_l_loadbuffer')
	private static function _lua_l_loadbuffer(state:LuaJITState, buff:hl.Bytes, sz:hl.I64, name:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_loadbuffer(state:LuaJITState, buff:hl.Bytes, sz:hl.I64, name:hl.Bytes):Int {
		return _lua_l_loadbuffer(state, buff, sz, name);
	}

	@:hlNative('hlluajit', 'lua_l_loadstring')
	private static function _lua_l_loadstring(state:LuaJITState, s:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_loadstring(state:LuaJITState, s:hl.Bytes):Int {
		return _lua_l_loadstring(state, s);
	}

	@:hlNative('hlluajit', 'lua_l_newstate')
	private static function _lua_l_newstate():LuaJITState {
		return null;
	}

	public static function luaL_newstate():LuaJITState {
		return _lua_l_newstate();
	}

	@:hlNative('hlluajit', 'lua_l_gsub')
	private static function _lua_l_gsub(state:LuaJITState, s:hl.Bytes, p:hl.Bytes, r:hl.Bytes):hl.Bytes {
		return null;
	}

	public static function luaL_gsub(state:LuaJITState, s:hl.Bytes, p:hl.Bytes, r:hl.Bytes):hl.Bytes {
		return _lua_l_gsub(state, s, p, r);
	}

	@:hlNative('hlluajit', 'lua_l_findtable')
	private static function _lua_l_findtable(state:LuaJITState, idx:Int, fname:hl.Bytes, szhint:Int):hl.Bytes {
		return null;
	}

	public static function luaL_findtable(state:LuaJITState, idx:Int, fname:hl.Bytes, szhint:Int):hl.Bytes {
		return _lua_l_findtable(state, idx, fname, szhint);
	}

	@:hlNative('hlluajit', 'lua_l_fileresult')
	private static function _lua_l_fileresult(state:LuaJITState, stat:Int, fname:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_fileresult(state:LuaJITState, stat:Int, fname:hl.Bytes):Int {
		return _lua_l_fileresult(state, stat, fname);
	}

	@:hlNative('hlluajit', 'lua_l_execresult')
	private static function _lua_l_execresult(state:LuaJITState, stat:Int):Int {
		return 0;
	}

	public static function luaL_execresult(state:LuaJITState, stat:Int):Int {
		return _lua_l_execresult(state, stat);
	}

	@:hlNative('hlluajit', 'lua_l_loadfilex')
	private static function _lua_l_loadfilex(state:LuaJITState, filename:hl.Bytes, mode:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_loadfilex(state:LuaJITState, filename:hl.Bytes, mode:hl.Bytes):Int {
		return _lua_l_loadfilex(state, filename, mode);
	}

	@:hlNative('hlluajit', 'lua_l_loadbufferx')
	private static function _lua_l_loadbufferx(state:LuaJITState, buff:hl.Bytes, sz:hl.I64, name:hl.Bytes, mode:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_loadbufferx(state:LuaJITState, buff:hl.Bytes, sz:hl.I64, name:hl.Bytes, mode:hl.Bytes):Int {
		return _lua_l_loadbufferx(state, buff, sz, name, mode);
	}

	@:hlNative('hlluajit', 'lua_l_traceback')
	private static function _lua_l_traceback(state:LuaJITState, state1:LuaJITState, msg:hl.Bytes, level:Int):Void {}

	public static function luaL_traceback(state:LuaJITState, state1:LuaJITState, msg:hl.Bytes, level:Int):Void {
		_lua_l_traceback(state, state1, msg, level);
	}

	@:hlNative('hlluajit', 'lua_l_setfuncs')
	private static function _lua_l_setfuncs(state:LuaJITState, l:hl.Bytes, nup:Int):Void {}

	public static function luaL_setfuncs(state:LuaJITState, l:hl.Bytes, nup:Int):Void {
		_lua_l_setfuncs(state, l, nup);
	}

	@:hlNative('hlluajit', 'lua_l_pushmodule')
	private static function _lua_l_pushmodule(state:LuaJITState, modname:hl.Bytes, sizehint:Int):Void {}

	public static function luaL_pushmodule(state:LuaJITState, modname:hl.Bytes, sizehint:Int):Void {
		_lua_l_pushmodule(state, modname, sizehint);
	}

	@:hlNative('hlluajit', 'lua_l_testudata')
	private static function _lua_l_testudata(state:LuaJITState, ud:Int, tname:hl.Bytes):hl.Bytes {
		return null;
	}

	public static function luaL_testudata(state:LuaJITState, ud:Int, tname:hl.Bytes):hl.Bytes {
		return _lua_l_testudata(state, ud, tname);
	}

	@:hlNative('hlluajit', 'lua_l_setmetatable')
	private static function _lua_l_setmetatable(state:LuaJITState, tname:hl.Bytes):Void {}

	public static function luaL_setmetatable(state:LuaJITState, tname:hl.Bytes):Void {
		_lua_l_setmetatable(state, tname);
	}

	@:hlNative('hlluajit', 'lua_l_buffinit')
	private static function _lua_l_buffinit(state:LuaJITState, buffer:hl.Bytes):Void {}

	public static function luaL_buffinit(state:LuaJITState, buffer:hl.Bytes):Void {
		_lua_l_buffinit(state, buffer);
	}

	@:hlNative('hlluajit', 'lua_l_prepbuffer')
	private static function _lua_l_prepbuffer(buffer:hl.Bytes):hl.Bytes {
		return null;
	}

	public static function luaL_prepbuffer(buffer:hl.Bytes):hl.Bytes {
		return _lua_l_prepbuffer(buffer);
	}

	@:hlNative('hlluajit', 'lua_l_addlstring')
	private static function _lua_l_addlstring(buffer:hl.Bytes, s:hl.Bytes, l:hl.I64):Void {}

	public static function luaL_addlstring(buffer:hl.Bytes, s:hl.Bytes, l:hl.I64):Void {
		_lua_l_addlstring(buffer, s, l);
	}

	@:hlNative('hlluajit', 'lua_l_addstring')
	private static function _lua_l_addstring(buffer:hl.Bytes, s:hl.Bytes):Void {}

	public static function luaL_addstring(buffer:hl.Bytes, s:hl.Bytes):Void {
		_lua_l_addstring(buffer, s);
	}

	@:hlNative('hlluajit', 'lua_l_addvalue')
	private static function _lua_l_addvalue(buffer:hl.Bytes):Void {}

	public static function luaL_addvalue(buffer:hl.Bytes):Void {
		_lua_l_addvalue(buffer);
	}

	@:hlNative('hlluajit', 'lua_l_pushresult')
	private static function _lua_l_pushresult(buffer:hl.Bytes):Void {}

	public static function luaL_pushresult(buffer:hl.Bytes):Void {
		_lua_l_pushresult(buffer);
	}

	@:hlNative('hlluajit', 'lua_l_dostring')
	private static function _lua_l_dostring(state:LuaJITState, string:hl.Bytes):Int {
		return 0;
	}

	public static function luaL_dostring(state:LuaJITState, string:hl.Bytes):Int {
		return _lua_l_dostring(state, string);
	}

	@:hlNative('hlluajit', 'luaopen_base')
	private static function _luaopen_base(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_base(state:LuaJITState):Int {
		return _luaopen_base(state);
	}

	@:hlNative('hlluajit', 'luaopen_math')
	private static function _luaopen_math(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_math(state:LuaJITState):Int {
		return _luaopen_math(state);
	}

	@:hlNative('hlluajit', 'luaopen_string')
	private static function _luaopen_string(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_string(state:LuaJITState):Int {
		return _luaopen_string(state);
	}

	@:hlNative('hlluajit', 'luaopen_table')
	private static function _luaopen_table(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_table(state:LuaJITState):Int {
		return _luaopen_table(state);
	}

	@:hlNative('hlluajit', 'luaopen_io')
	private static function _luaopen_io(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_io(state:LuaJITState):Int {
		return _luaopen_io(state);
	}

	@:hlNative('hlluajit', 'luaopen_os')
	private static function _luaopen_os(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_os(state:LuaJITState):Int {
		return _luaopen_os(state);
	}

	@:hlNative('hlluajit', 'luaopen_package')
	private static function _luaopen_package(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_package(state:LuaJITState):Int {
		return _luaopen_package(state);
	}

	@:hlNative('hlluajit', 'luaopen_debug')
	private static function _luaopen_debug(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_debug(state:LuaJITState):Int {
		return _luaopen_debug(state);
	}

	@:hlNative('hlluajit', 'luaopen_bit')
	private static function _luaopen_bit(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_bit(state:LuaJITState):Int {
		return _luaopen_bit(state);
	}

	@:hlNative('hlluajit', 'luaopen_jit')
	private static function _luaopen_jit(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_jit(state:LuaJITState):Int {
		return _luaopen_jit(state);
	}

	@:hlNative('hlluajit', 'luaopen_ffi')
	private static function _luaopen_ffi(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_ffi(state:LuaJITState):Int {
		return _luaopen_ffi(state);
	}

	@:hlNative('hlluajit', 'luaopen_string_buffer')
	private static function _luaopen_string_buffer(state:LuaJITState):Int {
		return 0;
	}

	public static function luaopen_string_buffer(state:LuaJITState):Int {
		return _luaopen_string_buffer(state);
	}

	@:hlNative('hlluajit', 'lua_l_openlibs')
	private static function _lua_l_openlibs(state:LuaJITState):Void {}

	public static function luaL_openlibs(state:LuaJITState):Void {
		_lua_l_openlibs(state);
	}

	@:hlNative('hlluajit', 'lua_jit_setmode')
	private static function _lua_jit_setmode(state:LuaJITState, idx:Int, mode:Int):Int {
		return 0;
	}

	public static function luaJIT_setmode(state:LuaJITState, idx:Int, mode:Int):Int {
		return _lua_jit_setmode(state, idx, mode);
	}

	@:hlNative('hlluajit', 'lua_jit_profile_start')
	private static function _lua_jit_profile_start(state:LuaJITState, mode:hl.Bytes, cb:hl.Bytes, data:hl.Bytes):Void {}

	public static function luaJIT_profile_start(state:LuaJITState, mode:hl.Bytes, cb:hl.Bytes, data:hl.Bytes):Void {
		_lua_jit_profile_start(state, mode, cb, data);
	}

	@:hlNative('hlluajit', 'lua_jit_profile_stop')
	private static function _lua_jit_profile_stop(state:LuaJITState):Void {}

	public static function luaJIT_profile_stop(state:LuaJITState):Void {
		_lua_jit_profile_stop(state);
	}

	@:hlNative('hlluajit', 'lua_jit_profile_dumpstack')
	private static function _lua_jit_profile_dumpstack(state:LuaJITState, fmt:hl.Bytes, depth:Int):hl.Bytes {
		return null;
	}

	public static function luaJIT_profile_dumpstack(state:LuaJITState, fmt:hl.Bytes, depth:Int):hl.Bytes {
		return _lua_jit_profile_dumpstack(state, fmt, depth);
	}

	@:hlNative('hlluajit', 'luajit_version_sym')
	private static function _luajit_version_sym():Void {}

	public static function LUAJIT_VERSION_SYM():Void {
		_luajit_version_sym();
	}

	// Convenience aliases for the original bindings.
	public static inline function newstate():LuaJITState {
		return luaL_newstate();
	}

	public static inline function openlibs(state:LuaJITState):Void {
		luaL_openlibs(state);
	}

	public static function dostring(state:LuaJITState, string:String):Int {
		return luaL_dostring(state, haxe.io.Bytes.ofString(string).getData());
	}

	public static inline function close(state:LuaJITState):Void {
		lua_close(state);
	}
}
