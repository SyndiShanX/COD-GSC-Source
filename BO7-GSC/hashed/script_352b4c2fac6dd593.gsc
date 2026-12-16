/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_352b4c2fac6dd593.gsc
**********************************************/

#using scripts\common\system;
#using scripts\common\utility;

#namespace ww_raygun;

function private autoexec __init__system__() {
  system::register(#"ww_raygun", undefined, &pre_main, undefined);
}

function private pre_main() {
  utility::registersharedfunc(#"ww_raygun", #"init", &init);
}

function private init() {}