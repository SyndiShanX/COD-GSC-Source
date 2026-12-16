/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ef03d0412163ab5.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\mp\augments\speed_cola_augments.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_d822d6c11ab2c658;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"ammo_regen", &init);
}

function private init() {
  utility::registersharedfunc(#"ammo_regen", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"ammo_regen", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"on_ai_killed", &function_22cac0feee63cea0);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"ammo_regen"][rarity];
  self.var_5a240a128f577c89 = var_337abaf6a67108d0.var_7c79879c99b973e7;

  if(isDefined(var_337abaf6a67108d0.var_d854d8558ea2da8d) && isDefined(var_337abaf6a67108d0.var_dbf3a595107b74ce)) {
    thread function_49180ecbce080aac(var_337abaf6a67108d0.var_d854d8558ea2da8d, var_337abaf6a67108d0.var_dbf3a595107b74ce);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_4043aef654969064");
}

function function_49180ecbce080aac(reloadtime, var_72a3a898934945d4) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_4043aef654969064");
  childthread namespace_6f10280b43b03d84::function_b9fc48cc6db17de6(reloadtime, var_72a3a898934945d4);
}

function function_22cac0feee63cea0(params) {
  player = params.eattacker;

  if(!player) {
    return;
  }

  if(isPlayer(player) && player.var_5a240a128f577c89) {
    if(self.aicategory && (self.aicategory == "elite" || self.aicategory == "hvt" || self.aicategory == "boss")) {
      while(player attackButtonPressed()) {
        waitframe();
      }

      player namespace_6f10280b43b03d84::function_c5426f3a36bbfd25(player.var_5a240a128f577c89);
    }
  }
}