/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7db2bc64ba97debb.gsc
**********************************************/

#using script_25f7d83c36862807;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\supers;

#namespace namespace_6651a71669f7cdb4;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  namespace_e6b8ff332c074970::register("super_grappling_hook", &function_4e71ecace8426526, &unset_super, &begin_use, &function_42b8ffb39222aa83, undefined, undefined, undefined);
}

function private function_4e71ecace8426526() {
  assert(supers_mp::function_d46fc482bb0d0edd("<dev string:x24>") == #"tactical", "<dev string:x39>");
  namespace_e6b8ff332c074970::function_251d165b4a7c89fd("super_grappling_hook");
}

function private unset_super() {
  namespace_e6b8ff332c074970::function_3eefe88676c66a("super_grappling_hook");
}

function private function_198ca32d460c6f1a(callbackparams) {
  namespace_e6b8ff332c074970::function_8b5c1e5efaeccd48("super_grappling_hook", callbackparams, &function_e17dc08128380813, &function_44acf016f264110c, &function_f5003f9cde4967d5);
}

function private begin_use() {
  return namespace_e6b8ff332c074970::beginuse("super_grappling_hook", &function_e17dc08128380813, &function_44acf016f264110c, &function_f5003f9cde4967d5, &cancel, &function_198ca32d460c6f1a);
}

function private function_42b8ffb39222aa83(fromdeath, attacker) {
  return namespace_e6b8ff332c074970::function_44fb742853607576("super_grappling_hook");
}

function private cancel(params) {
  namespace_e6b8ff332c074970::function_4c805b1719fe0f8f("super_grappling_hook");
}

function private function_e17dc08128380813() {
  namespace_e6b8ff332c074970::function_e17dc08128380813("super_grappling_hook");
}

function private function_44acf016f264110c() {
  namespace_e6b8ff332c074970::function_44acf016f264110c("super_grappling_hook");
  var_2381886e8f4b7940 = utility::callsharedfunc("super_grappling_hook", #"hash_14c5c7f6eecd5b36");
  var_9bc82e62b9f5162e = 0 == utility::callsharedfunc("super_grappling_hook", #"hash_ae0f197de9d113e2");

  if(var_2381886e8f4b7940) {
    supers_mp::refundsuper(#"tactical");
    thread function_403b142263042172(var_9bc82e62b9f5162e);
  }
}

function private function_f5003f9cde4967d5() {
  namespace_e6b8ff332c074970::function_f5003f9cde4967d5("super_grappling_hook");
}

function private function_403b142263042172(var_b85fd808ff9066d4) {
  self notify(#"hash_4fca486c97a46448");
  self endon(#"hash_4fca486c97a46448");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_9253361a20eeeecb");

  while(true) {
    var_6daa921e4ef1e86c = !self.grapple.var_45a50c491a0aab33 && self isonground();
    var_5e854b0cbbd22214 = var_b85fd808ff9066d4 && self iswingsuitdeployed();

    if(var_6daa921e4ef1e86c || var_5e854b0cbbd22214) {
      ref = equipment_mp::getcurrentequipment("secondary");
      maxammo = equipment_mp::getequipmentmaxammo(ref);
      ammo = equipment_mp::getequipmentammo(ref);
      equipment_mp::decrementequipmentslotammo("secondary", 1);

      if(ammo == maxammo) {
        supers_mp::setsuperbasepoints(0, 1, #"tactical");
      }

      break;
    }

    wait 0.1;
  }
}