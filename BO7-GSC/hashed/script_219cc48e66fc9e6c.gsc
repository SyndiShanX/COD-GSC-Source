/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_219cc48e66fc9e6c.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5825a3960e2002fb;

function private autoexec __init__system__() {
  system::register(#"hash_da4c7ec0070e7000", undefined, undefined, &function_16e21b9e4987388d);
}

function function_16e21b9e4987388d() {
  utility::registersharedfunc(#"autotest", #"setup", &setup);
  utility::registersharedfunc(#"autotest", #"cleanup", &cleanup);
}

function private setup(params) {
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  level.autotests.var_2d8db9854390eecd.bundle = bundle;
  autotests_utility::function_ecdb840c49382ae5(bundle);
}

function private cleanup() {}