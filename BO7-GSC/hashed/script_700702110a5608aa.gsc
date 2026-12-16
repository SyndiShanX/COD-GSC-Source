/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_700702110a5608aa.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_e20a68fcadba93ef;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"reinforced_armor", &init);
}

function init() {
  utility::registersharedfunc(#"reinforced_armor", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"reinforced_armor", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_887fc1593f08bb, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_6dc1f2154bb5c8a6, "<dev string:x4b>");
  assert(!callback::exists(#"hash_652eb614ba902b3d", &on_player_damaged, undefined, 1));
  callback::add(#"hash_652eb614ba902b3d", &on_player_damaged, var_337abaf6a67108d0);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  assert(callback::exists(#"hash_652eb614ba902b3d", &on_player_damaged, undefined, 1));
  callback::remove(#"hash_652eb614ba902b3d", &on_player_damaged);
}

function private on_player_damaged(params, bundle) {
  armor_health = armor::function_7cab715322b410f3();
  var_41cb1913a2f100c = armor::function_88bd3cd8729867e4(armor_health);

  if(!var_41cb1913a2f100c) {
    return;
  }

  reduction = var_41cb1913a2f100c * bundle.var_887fc1593f08bb;

  if(bundle.var_af3a0cf3e960f2c0 && function_550fe0b7b2306af6(var_41cb1913a2f100c)) {
    reduction += bundle.var_af3a0cf3e960f2c0;
  }

  reduction = min(reduction, bundle.var_6dc1f2154bb5c8a6);
  var_7d64e9294f8b0a98 = int(ceil(params.idamage * reduction));

  if(getdvarint(@ "hash_1829bb9e41aaa11c", 0)) {
    self iprintlnbold("<dev string:x6d>" + var_41cb1913a2f100c + "<dev string:x87>" + int(reduction * 100) + "<dev string:x93>" + params.idamage + "<dev string:x9a>" + var_7d64e9294f8b0a98);
  }

  params.idamage -= var_7d64e9294f8b0a98;
}

function private function_550fe0b7b2306af6(var_41cb1913a2f100c) {
  var_d1c4ef00b4493359 = armor::function_88bd3cd8729867e4(self.maxarmorhealth);
  return var_41cb1913a2f100c == var_d1c4ef00b4493359;
}