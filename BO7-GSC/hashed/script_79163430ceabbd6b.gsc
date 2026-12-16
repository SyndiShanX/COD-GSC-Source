/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79163430ceabbd6b.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_812218d41af72145;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"overcharge_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"overcharge_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"overcharge_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_overcharge", #"hash_5414cd4daff8eb00", &function_cdb3b96701b9927f);
  utility::registersharedfunc(#"super_overcharge", #"hash_93a2a2cba40b1c22", &function_4ac07585d03c0c8);
  utility::registersharedfunc(#"super_overcharge", #"hash_429fa6953cdb7c8e", &function_5e5b55c51d94bf37);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_379c420991640594 = {
    #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_373164a1a9ad6e) {
    assert(!callback::exists(#"hash_5485b2bf37f267f9", &function_f122a14fd79c6182));
    callback::add(#"hash_5485b2bf37f267f9", &function_f122a14fd79c6182);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_373164a1a9ad6e) {
    assert(callback::exists(#"hash_5485b2bf37f267f9", &function_f122a14fd79c6182));
    callback::remove(#"hash_5485b2bf37f267f9", &function_f122a14fd79c6182);
  }

  self.var_379c420991640594 = undefined;
}

function private function_cdb3b96701b9927f() {
  return self.var_379c420991640594.bundle.var_6cbe537c293b1ee9;
}

function private function_f122a14fd79c6182(params) {
  assert(params.platecount);
  assert(params.var_5a73c937b2d7ac77);

  if(params.source != #"super_overcharge") {
    return;
  }

  params.var_5a73c937b2d7ac77 armor::function_d6afc5a95480993d(params.platecount, o "hash_e5a918eaa558727a");
}

function private function_4ac07585d03c0c8(var_dd36d7f10213a92) {
  var_da55798eb12048a0 = self.var_379c420991640594;

  if(!var_da55798eb12048a0) {
    return 0;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(self == var_dd36d7f10213a92) {
    return bundle.var_6c9cbc0629e9865c;
  } else if(self.sessionsquadid == var_dd36d7f10213a92.sessionsquadid) {
    return bundle.var_17a0949edd2b782d;
  }

  return bundle.var_81a1be755e81388;
}

function private function_5e5b55c51d94bf37(params) {
  return self.var_379c420991640594.bundle.var_81a1be755e81388;
}