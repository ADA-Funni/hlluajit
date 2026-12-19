#define HL_NAME(n) hlluajit_##n
#include <hl.h>
#include <cstring>
#include <lua.hpp>

/**
 * A bunch of HashLink prim definitions for LuaJIT.
 * How it was made: I created the base and set up the linker, and then AI wrote down the whole Lua codebase in here for me.
 * Basically, this is vibecoded to around 99% of the codebase, so if you have reservations about high AI usage, go make your own library for this.
 */
extern "C" {
    #define _LUA_STATE _ABSTRACT(lua_State)

    // Utility functions
    vbyte* make_hl_utf8(const char *utf8_str) {
        if (utf8_str == NULL) return NULL;
        int len = (int)strlen(utf8_str);
        return hl_copy_bytes((const vbyte*)utf8_str, len + 1);
    }

    vbyte* make_hl_bytes(const char *data, int len) {
        if (data == NULL) return NULL;
        vbyte* out = hl_alloc_bytes(len + 1);
        memcpy(out, data, len);
        out[len] = 0;
        return out;
    }

    // VERSION
    HL_PRIM vbyte* HL_NAME(version)() {
        return make_hl_utf8(LUA_VERSION);
    }
    DEFINE_PRIM(_BYTES, version, _NO_ARG);

    // RELEASE
    HL_PRIM vbyte* HL_NAME(release)() {
        return make_hl_utf8(LUA_RELEASE);
    }
    DEFINE_PRIM(_BYTES, release, _NO_ARG);

    // lua_newstate
    HL_PRIM lua_State* HL_NAME(lua_newstate)(vbyte* f, vbyte* ud) {
        return lua_newstate((lua_Alloc)f, (void*)ud);
    }
    DEFINE_PRIM(_LUA_STATE, lua_newstate, _BYTES _BYTES);

    // lua_close
    HL_PRIM void HL_NAME(lua_close)(lua_State* state) {
        lua_close(state);
    }
    DEFINE_PRIM(_VOID, lua_close, _LUA_STATE);

    // lua_newthread
    HL_PRIM lua_State* HL_NAME(lua_newthread)(lua_State* state) {
        return lua_newthread(state);
    }
    DEFINE_PRIM(_LUA_STATE, lua_newthread, _LUA_STATE);

    // lua_atpanic
    HL_PRIM vbyte* HL_NAME(lua_atpanic)(lua_State* state, vbyte* panicf) {
        return (vbyte*)lua_atpanic(state, (lua_CFunction)panicf);
    }
    DEFINE_PRIM(_BYTES, lua_atpanic, _LUA_STATE _BYTES);

    // lua_gettop
    HL_PRIM int HL_NAME(lua_gettop)(lua_State* state) {
        return lua_gettop(state);
    }
    DEFINE_PRIM(_I32, lua_gettop, _LUA_STATE);

    // lua_settop
    HL_PRIM void HL_NAME(lua_settop)(lua_State* state, int idx) {
        lua_settop(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_settop, _LUA_STATE _I32);

    // lua_pushvalue
    HL_PRIM void HL_NAME(lua_pushvalue)(lua_State* state, int idx) {
        lua_pushvalue(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_pushvalue, _LUA_STATE _I32);

    // lua_remove
    HL_PRIM void HL_NAME(lua_remove)(lua_State* state, int idx) {
        lua_remove(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_remove, _LUA_STATE _I32);

    // lua_insert
    HL_PRIM void HL_NAME(lua_insert)(lua_State* state, int idx) {
        lua_insert(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_insert, _LUA_STATE _I32);

    // lua_replace
    HL_PRIM void HL_NAME(lua_replace)(lua_State* state, int idx) {
        lua_replace(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_replace, _LUA_STATE _I32);

    // lua_checkstack
    HL_PRIM int HL_NAME(lua_checkstack)(lua_State* state, int sz) {
        return lua_checkstack(state, sz);
    }
    DEFINE_PRIM(_I32, lua_checkstack, _LUA_STATE _I32);

    // lua_xmove
    HL_PRIM void HL_NAME(lua_xmove)(lua_State* from, lua_State* to, int n) {
        lua_xmove(from, to, n);
    }
    DEFINE_PRIM(_VOID, lua_xmove, _LUA_STATE _LUA_STATE _I32);

    // lua_isnumber
    HL_PRIM int HL_NAME(lua_isnumber)(lua_State* state, int idx) {
        return lua_isnumber(state, idx);
    }
    DEFINE_PRIM(_I32, lua_isnumber, _LUA_STATE _I32);

    // lua_isstring
    HL_PRIM int HL_NAME(lua_isstring)(lua_State* state, int idx) {
        return lua_isstring(state, idx);
    }
    DEFINE_PRIM(_I32, lua_isstring, _LUA_STATE _I32);

    // lua_iscfunction
    HL_PRIM int HL_NAME(lua_iscfunction)(lua_State* state, int idx) {
        return lua_iscfunction(state, idx);
    }
    DEFINE_PRIM(_I32, lua_iscfunction, _LUA_STATE _I32);

    // lua_isuserdata
    HL_PRIM int HL_NAME(lua_isuserdata)(lua_State* state, int idx) {
        return lua_isuserdata(state, idx);
    }
    DEFINE_PRIM(_I32, lua_isuserdata, _LUA_STATE _I32);

    // lua_type
    HL_PRIM int HL_NAME(lua_type)(lua_State* state, int idx) {
        return lua_type(state, idx);
    }
    DEFINE_PRIM(_I32, lua_type, _LUA_STATE _I32);

    // lua_typename
    HL_PRIM vbyte* HL_NAME(lua_typename)(lua_State* state, int tp) {
        return make_hl_utf8(lua_typename(state, tp));
    }
    DEFINE_PRIM(_BYTES, lua_typename, _LUA_STATE _I32);

    // lua_equal
    HL_PRIM int HL_NAME(lua_equal)(lua_State* state, int idx1, int idx2) {
        return lua_equal(state, idx1, idx2);
    }
    DEFINE_PRIM(_I32, lua_equal, _LUA_STATE _I32 _I32);

    // lua_rawequal
    HL_PRIM int HL_NAME(lua_rawequal)(lua_State* state, int idx1, int idx2) {
        return lua_rawequal(state, idx1, idx2);
    }
    DEFINE_PRIM(_I32, lua_rawequal, _LUA_STATE _I32 _I32);

    // lua_lessthan
    HL_PRIM int HL_NAME(lua_lessthan)(lua_State* state, int idx1, int idx2) {
        return lua_lessthan(state, idx1, idx2);
    }
    DEFINE_PRIM(_I32, lua_lessthan, _LUA_STATE _I32 _I32);

    // lua_tonumber
    HL_PRIM lua_Number HL_NAME(lua_tonumber)(lua_State* state, int idx) {
        return lua_tonumber(state, idx);
    }
    DEFINE_PRIM(_F64, lua_tonumber, _LUA_STATE _I32);

    // lua_tointeger
    HL_PRIM lua_Integer HL_NAME(lua_tointeger)(lua_State* state, int idx) {
        return lua_tointeger(state, idx);
    }
    DEFINE_PRIM(_I64, lua_tointeger, _LUA_STATE _I32);

    // lua_toboolean
    HL_PRIM int HL_NAME(lua_toboolean)(lua_State* state, int idx) {
        return lua_toboolean(state, idx);
    }
    DEFINE_PRIM(_I32, lua_toboolean, _LUA_STATE _I32);

    // lua_tolstring
    HL_PRIM vbyte* HL_NAME(lua_tolstring)(lua_State* state, int idx) {
        return make_hl_utf8(lua_tolstring(state, idx, NULL));
    }
    DEFINE_PRIM(_BYTES, lua_tolstring, _LUA_STATE _I32);

    // lua_objlen
    HL_PRIM int64 HL_NAME(lua_objlen)(lua_State* state, int idx) {
        return (int64)lua_objlen(state, idx);
    }
    DEFINE_PRIM(_I64, lua_objlen, _LUA_STATE _I32);

    // lua_tocfunction
    HL_PRIM vbyte* HL_NAME(lua_tocfunction)(lua_State* state, int idx) {
        return (vbyte*)lua_tocfunction(state, idx);
    }
    DEFINE_PRIM(_BYTES, lua_tocfunction, _LUA_STATE _I32);

    // lua_touserdata
    HL_PRIM vbyte* HL_NAME(lua_touserdata)(lua_State* state, int idx) {
        return (vbyte*)lua_touserdata(state, idx);
    }
    DEFINE_PRIM(_BYTES, lua_touserdata, _LUA_STATE _I32);

    // lua_tothread
    HL_PRIM lua_State* HL_NAME(lua_tothread)(lua_State* state, int idx) {
        return lua_tothread(state, idx);
    }
    DEFINE_PRIM(_LUA_STATE, lua_tothread, _LUA_STATE _I32);

    // lua_topointer
    HL_PRIM vbyte* HL_NAME(lua_topointer)(lua_State* state, int idx) {
        return (vbyte*)lua_topointer(state, idx);
    }
    DEFINE_PRIM(_BYTES, lua_topointer, _LUA_STATE _I32);

    // lua_pushnil
    HL_PRIM void HL_NAME(lua_pushnil)(lua_State* state) {
        lua_pushnil(state);
    }
    DEFINE_PRIM(_VOID, lua_pushnil, _LUA_STATE);

    // lua_pushnumber
    HL_PRIM void HL_NAME(lua_pushnumber)(lua_State* state, lua_Number n) {
        lua_pushnumber(state, n);
    }
    DEFINE_PRIM(_VOID, lua_pushnumber, _LUA_STATE _F64);

    // lua_pushinteger
    HL_PRIM void HL_NAME(lua_pushinteger)(lua_State* state, lua_Integer n) {
        lua_pushinteger(state, n);
    }
    DEFINE_PRIM(_VOID, lua_pushinteger, _LUA_STATE _I64);

    // lua_pushlstring
    HL_PRIM void HL_NAME(lua_pushlstring)(lua_State* state, vbyte* s, int64 l) {
        lua_pushlstring(state, (const char*)s, (size_t)l);
    }
    DEFINE_PRIM(_VOID, lua_pushlstring, _LUA_STATE _BYTES _I64);

    // lua_pushstring
    HL_PRIM void HL_NAME(lua_pushstring)(lua_State* state, vbyte* s) {
        lua_pushstring(state, (const char*)s);
    }
    DEFINE_PRIM(_VOID, lua_pushstring, _LUA_STATE _BYTES);

    // lua_pushvfstring
    HL_PRIM vbyte* HL_NAME(lua_pushvfstring)(lua_State* state, vbyte* fmt) {
        return make_hl_utf8(lua_pushfstring(state, "%s", (const char*)fmt));
    }
    DEFINE_PRIM(_BYTES, lua_pushvfstring, _LUA_STATE _BYTES);

    // lua_pushfstring
    HL_PRIM vbyte* HL_NAME(lua_pushfstring)(lua_State* state, vbyte* fmt) {
        return make_hl_utf8(lua_pushfstring(state, "%s", (const char*)fmt));
    }
    DEFINE_PRIM(_BYTES, lua_pushfstring, _LUA_STATE _BYTES);

    // lua_pushcclosure
    HL_PRIM void HL_NAME(lua_pushcclosure)(lua_State* state, vbyte* fn, int n) {
        lua_pushcclosure(state, (lua_CFunction)fn, n);
    }
    DEFINE_PRIM(_VOID, lua_pushcclosure, _LUA_STATE _BYTES _I32);

    // lua_pushboolean
    HL_PRIM void HL_NAME(lua_pushboolean)(lua_State* state, int b) {
        lua_pushboolean(state, b);
    }
    DEFINE_PRIM(_VOID, lua_pushboolean, _LUA_STATE _I32);

    // lua_pushlightuserdata
    HL_PRIM void HL_NAME(lua_pushlightuserdata)(lua_State* state, vbyte* p) {
        lua_pushlightuserdata(state, (void*)p);
    }
    DEFINE_PRIM(_VOID, lua_pushlightuserdata, _LUA_STATE _BYTES);

    // lua_pushthread
    HL_PRIM int HL_NAME(lua_pushthread)(lua_State* state) {
        return lua_pushthread(state);
    }
    DEFINE_PRIM(_I32, lua_pushthread, _LUA_STATE);

    // lua_gettable
    HL_PRIM void HL_NAME(lua_gettable)(lua_State* state, int idx) {
        lua_gettable(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_gettable, _LUA_STATE _I32);

    // lua_getfield
    HL_PRIM void HL_NAME(lua_getfield)(lua_State* state, int idx, vbyte* k) {
        lua_getfield(state, idx, (const char*)k);
    }
    DEFINE_PRIM(_VOID, lua_getfield, _LUA_STATE _I32 _BYTES);

    // lua_rawget
    HL_PRIM void HL_NAME(lua_rawget)(lua_State* state, int idx) {
        lua_rawget(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_rawget, _LUA_STATE _I32);

    // lua_rawgeti
    HL_PRIM void HL_NAME(lua_rawgeti)(lua_State* state, int idx, int n) {
        lua_rawgeti(state, idx, n);
    }
    DEFINE_PRIM(_VOID, lua_rawgeti, _LUA_STATE _I32 _I32);

    // lua_createtable
    HL_PRIM void HL_NAME(lua_createtable)(lua_State* state, int narr, int nrec) {
        lua_createtable(state, narr, nrec);
    }
    DEFINE_PRIM(_VOID, lua_createtable, _LUA_STATE _I32 _I32);

    // lua_newuserdata
    HL_PRIM vbyte* HL_NAME(lua_newuserdata)(lua_State* state, int64 sz) {
        return (vbyte*)lua_newuserdata(state, (size_t)sz);
    }
    DEFINE_PRIM(_BYTES, lua_newuserdata, _LUA_STATE _I64);

    // lua_getmetatable
    HL_PRIM int HL_NAME(lua_getmetatable)(lua_State* state, int objindex) {
        return lua_getmetatable(state, objindex);
    }
    DEFINE_PRIM(_I32, lua_getmetatable, _LUA_STATE _I32);

    // lua_getfenv
    HL_PRIM void HL_NAME(lua_getfenv)(lua_State* state, int idx) {
        lua_getfenv(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_getfenv, _LUA_STATE _I32);

    // lua_settable
    HL_PRIM void HL_NAME(lua_settable)(lua_State* state, int idx) {
        lua_settable(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_settable, _LUA_STATE _I32);

    // lua_setfield
    HL_PRIM void HL_NAME(lua_setfield)(lua_State* state, int idx, vbyte* k) {
        lua_setfield(state, idx, (const char*)k);
    }
    DEFINE_PRIM(_VOID, lua_setfield, _LUA_STATE _I32 _BYTES);

    // lua_rawset
    HL_PRIM void HL_NAME(lua_rawset)(lua_State* state, int idx) {
        lua_rawset(state, idx);
    }
    DEFINE_PRIM(_VOID, lua_rawset, _LUA_STATE _I32);

    // lua_rawseti
    HL_PRIM void HL_NAME(lua_rawseti)(lua_State* state, int idx, int n) {
        lua_rawseti(state, idx, n);
    }
    DEFINE_PRIM(_VOID, lua_rawseti, _LUA_STATE _I32 _I32);

    // lua_setmetatable
    HL_PRIM int HL_NAME(lua_setmetatable)(lua_State* state, int objindex) {
        return lua_setmetatable(state, objindex);
    }
    DEFINE_PRIM(_I32, lua_setmetatable, _LUA_STATE _I32);

    // lua_setfenv
    HL_PRIM int HL_NAME(lua_setfenv)(lua_State* state, int idx) {
        return lua_setfenv(state, idx);
    }
    DEFINE_PRIM(_I32, lua_setfenv, _LUA_STATE _I32);

    // lua_call
    HL_PRIM void HL_NAME(lua_call)(lua_State* state, int nargs, int nresults) {
        lua_call(state, nargs, nresults);
    }
    DEFINE_PRIM(_VOID, lua_call, _LUA_STATE _I32 _I32);

    // lua_pcall
    HL_PRIM int HL_NAME(lua_pcall)(lua_State* state, int nargs, int nresults, int errfunc) {
        return lua_pcall(state, nargs, nresults, errfunc);
    }
    DEFINE_PRIM(_I32, lua_pcall, _LUA_STATE _I32 _I32 _I32);

    // lua_cpcall
    HL_PRIM int HL_NAME(lua_cpcall)(lua_State* state, vbyte* func, vbyte* ud) {
        return lua_cpcall(state, (lua_CFunction)func, (void*)ud);
    }
    DEFINE_PRIM(_I32, lua_cpcall, _LUA_STATE _BYTES _BYTES);

    // lua_load
    HL_PRIM int HL_NAME(lua_load)(lua_State* state, vbyte* reader, vbyte* dt, vbyte* chunkname) {
        return lua_load(state, (lua_Reader)reader, (void*)dt, (const char*)chunkname);
    }
    DEFINE_PRIM(_I32, lua_load, _LUA_STATE _BYTES _BYTES _BYTES);

    // lua_dump
    HL_PRIM int HL_NAME(lua_dump)(lua_State* state, vbyte* writer, vbyte* data) {
        return lua_dump(state, (lua_Writer)writer, (void*)data);
    }
    DEFINE_PRIM(_I32, lua_dump, _LUA_STATE _BYTES _BYTES);

    // lua_yield
    HL_PRIM int HL_NAME(lua_yield)(lua_State* state, int nresults) {
        return lua_yield(state, nresults);
    }
    DEFINE_PRIM(_I32, lua_yield, _LUA_STATE _I32);

    // lua_resume
    HL_PRIM int HL_NAME(lua_resume)(lua_State* state, int narg) {
        return lua_resume(state, narg);
    }
    DEFINE_PRIM(_I32, lua_resume, _LUA_STATE _I32);

    // lua_status
    HL_PRIM int HL_NAME(lua_status)(lua_State* state) {
        return lua_status(state);
    }
    DEFINE_PRIM(_I32, lua_status, _LUA_STATE);

    // lua_gc
    HL_PRIM int HL_NAME(lua_gc)(lua_State* state, int what, int data) {
        return lua_gc(state, what, data);
    }
    DEFINE_PRIM(_I32, lua_gc, _LUA_STATE _I32 _I32);

    // lua_error
    HL_PRIM int HL_NAME(lua_error)(lua_State* state) {
        return lua_error(state);
    }
    DEFINE_PRIM(_I32, lua_error, _LUA_STATE);

    // lua_next
    HL_PRIM int HL_NAME(lua_next)(lua_State* state, int idx) {
        return lua_next(state, idx);
    }
    DEFINE_PRIM(_I32, lua_next, _LUA_STATE _I32);

    // lua_concat
    HL_PRIM void HL_NAME(lua_concat)(lua_State* state, int n) {
        lua_concat(state, n);
    }
    DEFINE_PRIM(_VOID, lua_concat, _LUA_STATE _I32);

    // lua_getallocf
    HL_PRIM vbyte* HL_NAME(lua_getallocf)(lua_State* state) {
        return (vbyte*)lua_getallocf(state, NULL);
    }
    DEFINE_PRIM(_BYTES, lua_getallocf, _LUA_STATE);

    // lua_setallocf
    HL_PRIM void HL_NAME(lua_setallocf)(lua_State* state, vbyte* f, vbyte* ud) {
        lua_setallocf(state, (lua_Alloc)f, (void*)ud);
    }
    DEFINE_PRIM(_VOID, lua_setallocf, _LUA_STATE _BYTES _BYTES);

    // lua_getstack
    HL_PRIM int HL_NAME(lua_getstack)(lua_State* state, int level, vbyte* ar) {
        return lua_getstack(state, level, (lua_Debug*)ar);
    }
    DEFINE_PRIM(_I32, lua_getstack, _LUA_STATE _I32 _BYTES);

    // lua_getinfo
    HL_PRIM int HL_NAME(lua_getinfo)(lua_State* state, vbyte* what, vbyte* ar) {
        return lua_getinfo(state, (const char*)what, (lua_Debug*)ar);
    }
    DEFINE_PRIM(_I32, lua_getinfo, _LUA_STATE _BYTES _BYTES);

    // lua_getlocal
    HL_PRIM vbyte* HL_NAME(lua_getlocal)(lua_State* state, vbyte* ar, int n) {
        return make_hl_utf8(lua_getlocal(state, (const lua_Debug*)ar, n));
    }
    DEFINE_PRIM(_BYTES, lua_getlocal, _LUA_STATE _BYTES _I32);

    // lua_setlocal
    HL_PRIM vbyte* HL_NAME(lua_setlocal)(lua_State* state, vbyte* ar, int n) {
        return make_hl_utf8(lua_setlocal(state, (const lua_Debug*)ar, n));
    }
    DEFINE_PRIM(_BYTES, lua_setlocal, _LUA_STATE _BYTES _I32);

    // lua_getupvalue
    HL_PRIM vbyte* HL_NAME(lua_getupvalue)(lua_State* state, int funcindex, int n) {
        return make_hl_utf8(lua_getupvalue(state, funcindex, n));
    }
    DEFINE_PRIM(_BYTES, lua_getupvalue, _LUA_STATE _I32 _I32);

    // lua_setupvalue
    HL_PRIM vbyte* HL_NAME(lua_setupvalue)(lua_State* state, int funcindex, int n) {
        return make_hl_utf8(lua_setupvalue(state, funcindex, n));
    }
    DEFINE_PRIM(_BYTES, lua_setupvalue, _LUA_STATE _I32 _I32);

    // lua_sethook
    HL_PRIM int HL_NAME(lua_sethook)(lua_State* state, vbyte* func, int mask, int count) {
        return lua_sethook(state, (lua_Hook)func, mask, count);
    }
    DEFINE_PRIM(_I32, lua_sethook, _LUA_STATE _BYTES _I32 _I32);

    // lua_gethook
    HL_PRIM vbyte* HL_NAME(lua_gethook)(lua_State* state) {
        return (vbyte*)lua_gethook(state);
    }
    DEFINE_PRIM(_BYTES, lua_gethook, _LUA_STATE);

    // lua_gethookmask
    HL_PRIM int HL_NAME(lua_gethookmask)(lua_State* state) {
        return lua_gethookmask(state);
    }
    DEFINE_PRIM(_I32, lua_gethookmask, _LUA_STATE);

    // lua_gethookcount
    HL_PRIM int HL_NAME(lua_gethookcount)(lua_State* state) {
        return lua_gethookcount(state);
    }
    DEFINE_PRIM(_I32, lua_gethookcount, _LUA_STATE);

    // lua_upvalueid
    HL_PRIM vbyte* HL_NAME(lua_upvalueid)(lua_State* state, int idx, int n) {
        return (vbyte*)lua_upvalueid(state, idx, n);
    }
    DEFINE_PRIM(_BYTES, lua_upvalueid, _LUA_STATE _I32 _I32);

    // lua_upvaluejoin
    HL_PRIM void HL_NAME(lua_upvaluejoin)(lua_State* state, int idx1, int n1, int idx2, int n2) {
        lua_upvaluejoin(state, idx1, n1, idx2, n2);
    }
    DEFINE_PRIM(_VOID, lua_upvaluejoin, _LUA_STATE _I32 _I32 _I32 _I32);

    // lua_loadx
    HL_PRIM int HL_NAME(lua_loadx)(lua_State* state, vbyte* reader, vbyte* dt, vbyte* chunkname, vbyte* mode) {
        return lua_loadx(state, (lua_Reader)reader, (void*)dt, (const char*)chunkname, (const char*)mode);
    }
    DEFINE_PRIM(_I32, lua_loadx, _LUA_STATE _BYTES _BYTES _BYTES _BYTES);

    // lua_version
    HL_PRIM vbyte* HL_NAME(lua_version)(lua_State* state) {
        return (vbyte*)lua_version(state);
    }
    DEFINE_PRIM(_BYTES, lua_version, _LUA_STATE);

    // lua_copy
    HL_PRIM void HL_NAME(lua_copy)(lua_State* state, int fromidx, int toidx) {
        lua_copy(state, fromidx, toidx);
    }
    DEFINE_PRIM(_VOID, lua_copy, _LUA_STATE _I32 _I32);

    // lua_tonumberx
    HL_PRIM lua_Number HL_NAME(lua_tonumberx)(lua_State* state, int idx) {
        return lua_tonumberx(state, idx, NULL);
    }
    DEFINE_PRIM(_F64, lua_tonumberx, _LUA_STATE _I32);

    // lua_tointegerx
    HL_PRIM lua_Integer HL_NAME(lua_tointegerx)(lua_State* state, int idx) {
        return lua_tointegerx(state, idx, NULL);
    }
    DEFINE_PRIM(_I64, lua_tointegerx, _LUA_STATE _I32);

    // lua_isyieldable
    HL_PRIM int HL_NAME(lua_isyieldable)(lua_State* state) {
        return lua_isyieldable(state);
    }
    DEFINE_PRIM(_I32, lua_isyieldable, _LUA_STATE);

    // luaL_openlib
    HL_PRIM void HL_NAME(lua_l_openlib)(lua_State* state, vbyte* libname, vbyte* l, int nup) {
        luaL_openlib(state, (const char*)libname, (const luaL_Reg*)l, nup);
    }
    DEFINE_PRIM(_VOID, lua_l_openlib, _LUA_STATE _BYTES _BYTES _I32);

    // luaL_register
    HL_PRIM void HL_NAME(lua_l_register)(lua_State* state, vbyte* libname, vbyte* l) {
        luaL_register(state, (const char*)libname, (const luaL_Reg*)l);
    }
    DEFINE_PRIM(_VOID, lua_l_register, _LUA_STATE _BYTES _BYTES);

    // luaL_getmetafield
    HL_PRIM int HL_NAME(lua_l_getmetafield)(lua_State* state, int obj, vbyte* e) {
        return luaL_getmetafield(state, obj, (const char*)e);
    }
    DEFINE_PRIM(_I32, lua_l_getmetafield, _LUA_STATE _I32 _BYTES);

    // luaL_callmeta
    HL_PRIM int HL_NAME(lua_l_callmeta)(lua_State* state, int obj, vbyte* e) {
        return luaL_callmeta(state, obj, (const char*)e);
    }
    DEFINE_PRIM(_I32, lua_l_callmeta, _LUA_STATE _I32 _BYTES);

    // luaL_typerror
    HL_PRIM int HL_NAME(lua_l_typerror)(lua_State* state, int narg, vbyte* tname) {
        return luaL_typerror(state, narg, (const char*)tname);
    }
    DEFINE_PRIM(_I32, lua_l_typerror, _LUA_STATE _I32 _BYTES);

    // luaL_argerror
    HL_PRIM int HL_NAME(lua_l_argerror)(lua_State* state, int numarg, vbyte* extramsg) {
        return luaL_argerror(state, numarg, (const char*)extramsg);
    }
    DEFINE_PRIM(_I32, lua_l_argerror, _LUA_STATE _I32 _BYTES);

    // luaL_checklstring
    HL_PRIM vbyte* HL_NAME(lua_l_checklstring)(lua_State* state, int numArg) {
        return make_hl_utf8(luaL_checklstring(state, numArg, NULL));
    }
    DEFINE_PRIM(_BYTES, lua_l_checklstring, _LUA_STATE _I32);

    // luaL_optlstring
    HL_PRIM vbyte* HL_NAME(lua_l_optlstring)(lua_State* state, int numArg, vbyte* def) {
        return make_hl_utf8(luaL_optlstring(state, numArg, (const char*)def, NULL));
    }
    DEFINE_PRIM(_BYTES, lua_l_optlstring, _LUA_STATE _I32 _BYTES);

    // luaL_checknumber
    HL_PRIM lua_Number HL_NAME(lua_l_checknumber)(lua_State* state, int numArg) {
        return luaL_checknumber(state, numArg);
    }
    DEFINE_PRIM(_F64, lua_l_checknumber, _LUA_STATE _I32);

    // luaL_optnumber
    HL_PRIM lua_Number HL_NAME(lua_l_optnumber)(lua_State* state, int nArg, lua_Number def) {
        return luaL_optnumber(state, nArg, def);
    }
    DEFINE_PRIM(_F64, lua_l_optnumber, _LUA_STATE _I32 _F64);

    // luaL_checkinteger
    HL_PRIM lua_Integer HL_NAME(lua_l_checkinteger)(lua_State* state, int numArg) {
        return luaL_checkinteger(state, numArg);
    }
    DEFINE_PRIM(_I64, lua_l_checkinteger, _LUA_STATE _I32);

    // luaL_optinteger
    HL_PRIM lua_Integer HL_NAME(lua_l_optinteger)(lua_State* state, int nArg, lua_Integer def) {
        return luaL_optinteger(state, nArg, def);
    }
    DEFINE_PRIM(_I64, lua_l_optinteger, _LUA_STATE _I32 _I64);

    // luaL_checkstack
    HL_PRIM void HL_NAME(lua_l_checkstack)(lua_State* state, int sz, vbyte* msg) {
        luaL_checkstack(state, sz, (const char*)msg);
    }
    DEFINE_PRIM(_VOID, lua_l_checkstack, _LUA_STATE _I32 _BYTES);

    // luaL_checktype
    HL_PRIM void HL_NAME(lua_l_checktype)(lua_State* state, int narg, int t) {
        luaL_checktype(state, narg, t);
    }
    DEFINE_PRIM(_VOID, lua_l_checktype, _LUA_STATE _I32 _I32);

    // luaL_checkany
    HL_PRIM void HL_NAME(lua_l_checkany)(lua_State* state, int narg) {
        luaL_checkany(state, narg);
    }
    DEFINE_PRIM(_VOID, lua_l_checkany, _LUA_STATE _I32);

    // luaL_newmetatable
    HL_PRIM int HL_NAME(lua_l_newmetatable)(lua_State* state, vbyte* tname) {
        return luaL_newmetatable(state, (const char*)tname);
    }
    DEFINE_PRIM(_I32, lua_l_newmetatable, _LUA_STATE _BYTES);

    // luaL_checkudata
    HL_PRIM vbyte* HL_NAME(lua_l_checkudata)(lua_State* state, int ud, vbyte* tname) {
        return (vbyte*)luaL_checkudata(state, ud, (const char*)tname);
    }
    DEFINE_PRIM(_BYTES, lua_l_checkudata, _LUA_STATE _I32 _BYTES);

    // luaL_where
    HL_PRIM void HL_NAME(lua_l_where)(lua_State* state, int lvl) {
        luaL_where(state, lvl);
    }
    DEFINE_PRIM(_VOID, lua_l_where, _LUA_STATE _I32);

    // luaL_error
    HL_PRIM int HL_NAME(lua_l_error)(lua_State* state, vbyte* fmt) {
        return luaL_error(state, "%s", (const char*)fmt);
    }
    DEFINE_PRIM(_I32, lua_l_error, _LUA_STATE _BYTES);

    // luaL_checkoption
    HL_PRIM int HL_NAME(lua_l_checkoption)(lua_State* state, int narg, vbyte* def, vbyte* lst) {
        return luaL_checkoption(state, narg, (const char*)def, (const char* const*)lst);
    }
    DEFINE_PRIM(_I32, lua_l_checkoption, _LUA_STATE _I32 _BYTES _BYTES);

    // luaL_ref
    HL_PRIM int HL_NAME(lua_l_ref)(lua_State* state, int t) {
        return luaL_ref(state, t);
    }
    DEFINE_PRIM(_I32, lua_l_ref, _LUA_STATE _I32);

    // luaL_unref
    HL_PRIM void HL_NAME(lua_l_unref)(lua_State* state, int t, int ref) {
        luaL_unref(state, t, ref);
    }
    DEFINE_PRIM(_VOID, lua_l_unref, _LUA_STATE _I32 _I32);

    // luaL_loadfile
    HL_PRIM int HL_NAME(lua_l_loadfile)(lua_State* state, vbyte* filename) {
        return luaL_loadfile(state, (const char*)filename);
    }
    DEFINE_PRIM(_I32, lua_l_loadfile, _LUA_STATE _BYTES);

    // luaL_loadbuffer
    HL_PRIM int HL_NAME(lua_l_loadbuffer)(lua_State* state, vbyte* buff, int64 sz, vbyte* name) {
        return luaL_loadbuffer(state, (const char*)buff, (size_t)sz, (const char*)name);
    }
    DEFINE_PRIM(_I32, lua_l_loadbuffer, _LUA_STATE _BYTES _I64 _BYTES);

    // luaL_loadstring
    HL_PRIM int HL_NAME(lua_l_loadstring)(lua_State* state, vbyte* s) {
        return luaL_loadstring(state, (const char*)s);
    }
    DEFINE_PRIM(_I32, lua_l_loadstring, _LUA_STATE _BYTES);

    // luaL_newstate
    HL_PRIM lua_State* HL_NAME(lua_l_newstate)() {
        lua_State* state = luaL_newstate();
        return state;
    }
    DEFINE_PRIM(_LUA_STATE, lua_l_newstate, _NO_ARG);

    // luaL_gsub
    HL_PRIM vbyte* HL_NAME(lua_l_gsub)(lua_State* state, vbyte* s, vbyte* p, vbyte* r) {
        return make_hl_utf8(luaL_gsub(state, (const char*)s, (const char*)p, (const char*)r));
    }
    DEFINE_PRIM(_BYTES, lua_l_gsub, _LUA_STATE _BYTES _BYTES _BYTES);

    // luaL_findtable
    HL_PRIM vbyte* HL_NAME(lua_l_findtable)(lua_State* state, int idx, vbyte* fname, int szhint) {
        return make_hl_utf8(luaL_findtable(state, idx, (const char*)fname, szhint));
    }
    DEFINE_PRIM(_BYTES, lua_l_findtable, _LUA_STATE _I32 _BYTES _I32);

    // luaL_fileresult
    HL_PRIM int HL_NAME(lua_l_fileresult)(lua_State* state, int stat, vbyte* fname) {
        return luaL_fileresult(state, stat, (const char*)fname);
    }
    DEFINE_PRIM(_I32, lua_l_fileresult, _LUA_STATE _I32 _BYTES);

    // luaL_execresult
    HL_PRIM int HL_NAME(lua_l_execresult)(lua_State* state, int stat) {
        return luaL_execresult(state, stat);
    }
    DEFINE_PRIM(_I32, lua_l_execresult, _LUA_STATE _I32);

    // luaL_loadfilex
    HL_PRIM int HL_NAME(lua_l_loadfilex)(lua_State* state, vbyte* filename, vbyte* mode) {
        return luaL_loadfilex(state, (const char*)filename, (const char*)mode);
    }
    DEFINE_PRIM(_I32, lua_l_loadfilex, _LUA_STATE _BYTES _BYTES);

    // luaL_loadbufferx
    HL_PRIM int HL_NAME(lua_l_loadbufferx)(lua_State* state, vbyte* buff, int64 sz, vbyte* name, vbyte* mode) {
        return luaL_loadbufferx(state, (const char*)buff, (size_t)sz, (const char*)name, (const char*)mode);
    }
    DEFINE_PRIM(_I32, lua_l_loadbufferx, _LUA_STATE _BYTES _I64 _BYTES _BYTES);

    // luaL_traceback
    HL_PRIM void HL_NAME(lua_l_traceback)(lua_State* state, lua_State* state1, vbyte* msg, int level) {
        luaL_traceback(state, state1, (const char*)msg, level);
    }
    DEFINE_PRIM(_VOID, lua_l_traceback, _LUA_STATE _LUA_STATE _BYTES _I32);

    // luaL_setfuncs
    HL_PRIM void HL_NAME(lua_l_setfuncs)(lua_State* state, vbyte* l, int nup) {
        luaL_setfuncs(state, (const luaL_Reg*)l, nup);
    }
    DEFINE_PRIM(_VOID, lua_l_setfuncs, _LUA_STATE _BYTES _I32);

    // luaL_pushmodule
    HL_PRIM void HL_NAME(lua_l_pushmodule)(lua_State* state, vbyte* modname, int sizehint) {
        luaL_pushmodule(state, (const char*)modname, sizehint);
    }
    DEFINE_PRIM(_VOID, lua_l_pushmodule, _LUA_STATE _BYTES _I32);

    // luaL_testudata
    HL_PRIM vbyte* HL_NAME(lua_l_testudata)(lua_State* state, int ud, vbyte* tname) {
        return (vbyte*)luaL_testudata(state, ud, (const char*)tname);
    }
    DEFINE_PRIM(_BYTES, lua_l_testudata, _LUA_STATE _I32 _BYTES);

    // luaL_setmetatable
    HL_PRIM void HL_NAME(lua_l_setmetatable)(lua_State* state, vbyte* tname) {
        luaL_setmetatable(state, (const char*)tname);
    }
    DEFINE_PRIM(_VOID, lua_l_setmetatable, _LUA_STATE _BYTES);

    // luaL_buffinit
    HL_PRIM void HL_NAME(lua_l_buffinit)(lua_State* state, vbyte* buffer) {
        luaL_buffinit(state, (luaL_Buffer*)buffer);
    }
    DEFINE_PRIM(_VOID, lua_l_buffinit, _LUA_STATE _BYTES);

    // luaL_prepbuffer
    HL_PRIM vbyte* HL_NAME(lua_l_prepbuffer)(vbyte* buffer) {
        return (vbyte*)luaL_prepbuffer((luaL_Buffer*)buffer);
    }
    DEFINE_PRIM(_BYTES, lua_l_prepbuffer, _BYTES);

    // luaL_addlstring
    HL_PRIM void HL_NAME(lua_l_addlstring)(vbyte* buffer, vbyte* s, int64 l) {
        luaL_addlstring((luaL_Buffer*)buffer, (const char*)s, (size_t)l);
    }
    DEFINE_PRIM(_VOID, lua_l_addlstring, _BYTES _BYTES _I64);

    // luaL_addstring
    HL_PRIM void HL_NAME(lua_l_addstring)(vbyte* buffer, vbyte* s) {
        luaL_addstring((luaL_Buffer*)buffer, (const char*)s);
    }
    DEFINE_PRIM(_VOID, lua_l_addstring, _BYTES _BYTES);

    // luaL_addvalue
    HL_PRIM void HL_NAME(lua_l_addvalue)(vbyte* buffer) {
        luaL_addvalue((luaL_Buffer*)buffer);
    }
    DEFINE_PRIM(_VOID, lua_l_addvalue, _BYTES);

    // luaL_pushresult
    HL_PRIM void HL_NAME(lua_l_pushresult)(vbyte* buffer) {
        luaL_pushresult((luaL_Buffer*)buffer);
    }
    DEFINE_PRIM(_VOID, lua_l_pushresult, _BYTES);

    // luaL_dostring
    HL_PRIM int HL_NAME(lua_l_dostring)(lua_State* state, vbyte* string) {
        return luaL_dostring(state, (char*)string);
    }
    DEFINE_PRIM(_I32, lua_l_dostring, _LUA_STATE _BYTES);

    // luaopen_base
    HL_PRIM int HL_NAME(luaopen_base)(lua_State* state) {
        return luaopen_base(state);
    }
    DEFINE_PRIM(_I32, luaopen_base, _LUA_STATE);

    // luaopen_math
    HL_PRIM int HL_NAME(luaopen_math)(lua_State* state) {
        return luaopen_math(state);
    }
    DEFINE_PRIM(_I32, luaopen_math, _LUA_STATE);

    // luaopen_string
    HL_PRIM int HL_NAME(luaopen_string)(lua_State* state) {
        return luaopen_string(state);
    }
    DEFINE_PRIM(_I32, luaopen_string, _LUA_STATE);

    // luaopen_table
    HL_PRIM int HL_NAME(luaopen_table)(lua_State* state) {
        return luaopen_table(state);
    }
    DEFINE_PRIM(_I32, luaopen_table, _LUA_STATE);

    // luaopen_io
    HL_PRIM int HL_NAME(luaopen_io)(lua_State* state) {
        return luaopen_io(state);
    }
    DEFINE_PRIM(_I32, luaopen_io, _LUA_STATE);

    // luaopen_os
    HL_PRIM int HL_NAME(luaopen_os)(lua_State* state) {
        return luaopen_os(state);
    }
    DEFINE_PRIM(_I32, luaopen_os, _LUA_STATE);

    // luaopen_package
    HL_PRIM int HL_NAME(luaopen_package)(lua_State* state) {
        return luaopen_package(state);
    }
    DEFINE_PRIM(_I32, luaopen_package, _LUA_STATE);

    // luaopen_debug
    HL_PRIM int HL_NAME(luaopen_debug)(lua_State* state) {
        return luaopen_debug(state);
    }
    DEFINE_PRIM(_I32, luaopen_debug, _LUA_STATE);

    // luaopen_bit
    HL_PRIM int HL_NAME(luaopen_bit)(lua_State* state) {
        return luaopen_bit(state);
    }
    DEFINE_PRIM(_I32, luaopen_bit, _LUA_STATE);

    // luaopen_jit
    HL_PRIM int HL_NAME(luaopen_jit)(lua_State* state) {
        return luaopen_jit(state);
    }
    DEFINE_PRIM(_I32, luaopen_jit, _LUA_STATE);

    // luaopen_ffi
    HL_PRIM int HL_NAME(luaopen_ffi)(lua_State* state) {
        return luaopen_ffi(state);
    }
    DEFINE_PRIM(_I32, luaopen_ffi, _LUA_STATE);

    // luaopen_string_buffer
    HL_PRIM int HL_NAME(luaopen_string_buffer)(lua_State* state) {
        return luaopen_string_buffer(state);
    }
    DEFINE_PRIM(_I32, luaopen_string_buffer, _LUA_STATE);

    // luaL_openlibs
    HL_PRIM void HL_NAME(lua_l_openlibs)(lua_State* state) {
        luaL_openlibs(state);
    }
    DEFINE_PRIM(_VOID, lua_l_openlibs, _LUA_STATE);

    // luaJIT_setmode
    HL_PRIM int HL_NAME(lua_jit_setmode)(lua_State* state, int idx, int mode) {
        return luaJIT_setmode(state, idx, mode);
    }
    DEFINE_PRIM(_I32, lua_jit_setmode, _LUA_STATE _I32 _I32);

    // luaJIT_profile_start
    HL_PRIM void HL_NAME(lua_jit_profile_start)(lua_State* state, vbyte* mode, vbyte* cb, vbyte* data) {
        luaJIT_profile_start(state, (const char*)mode, (luaJIT_profile_callback)cb, (void*)data);
    }
    DEFINE_PRIM(_VOID, lua_jit_profile_start, _LUA_STATE _BYTES _BYTES _BYTES);

    // luaJIT_profile_stop
    HL_PRIM void HL_NAME(lua_jit_profile_stop)(lua_State* state) {
        luaJIT_profile_stop(state);
    }
    DEFINE_PRIM(_VOID, lua_jit_profile_stop, _LUA_STATE);

    // luaJIT_profile_dumpstack
    HL_PRIM vbyte* HL_NAME(lua_jit_profile_dumpstack)(lua_State* state, vbyte* fmt, int depth) {
        return make_hl_utf8(luaJIT_profile_dumpstack(state, (const char*)fmt, depth, NULL));
    }
    DEFINE_PRIM(_BYTES, lua_jit_profile_dumpstack, _LUA_STATE _BYTES _I32);

    // LUAJIT_VERSION_SYM
    HL_PRIM void HL_NAME(luajit_version_sym)() {
        LUAJIT_VERSION_SYM();
    }
    DEFINE_PRIM(_VOID, luajit_version_sym, _NO_ARG);
}
