/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_46248f6fb516ddb.gsc
*********************************************/

#using script_5a394a0da1540be7;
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
  var_179fa7c84554e668 = utility::callsharedfunc("super_grappling_hook", #"hash_ae0f197de9d113e2");

  if(var_2381886e8f4b7940 || var_179fa7c84554e668) {
    thread function_403b142263042172();
  }

  if(!self.var_af7ec54ab8a63d53 && var_2381886e8f4b7940) {
    if(!self.var_bcc7e12da01cc694 || var_179fa7c84554e668) {
      supers_mp::refundsuper(#"tactical");
    }
  }

  self.var_73a0c480d4f5e333 = 1;
}

function private function_f5003f9cde4967d5() {
  namespace_e6b8ff332c074970::function_f5003f9cde4967d5("super_grappling_hook");
}

function private function_403b142263042172() {
  self notify("df3c72d1c9a70ac7");
  self endon("df3c72d1c9a70ac7");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_9253361a20eeeecb");
  self.var_af7ec54ab8a63d53 = 0;
  self.var_bcc7e12da01cc694 = 0;

  while(true) {
    if(self.var_73a0c480d4f5e333) {
      var_2381886e8f4b7940 = utility::callsharedfunc("super_grappling_hook", #"hash_14c5c7f6eecd5b36");
      var_179fa7c84554e668 = utility::callsharedfunc("super_grappling_hook", #"hash_ae0f197de9d113e2");

      if(self isonground() && var_2381886e8f4b7940) {
        self.var_af7ec54ab8a63d53 = 1;
        var_5ebf808ec13c98fd = 1;
        self.var_73a0c480d4f5e333 = 0;
        self.var_af7ec54ab8a63d53 = 0;
      } else if(self.var_45374f02cc2c5877 && !var_179fa7c84554e668) {
        self.var_bcc7e12da01cc694 = 1;
        var_5ebf808ec13c98fd = 1;
        self.var_bcc7e12da01cc694 = 0;
      }

      if(var_5ebf808ec13c98fd) {
        ref = equipment_mp::getcurrentequipment("secondary");
        maxammo = equipment_mp::getequipmentmaxammo(ref);
        ammo = equipment_mp::getequipmentammo(ref);
        equipment_mp::decrementequipmentslotammo("secondary", 1);

        if(ammo == maxammo) {
          supers_mp::setsuperbasepoints(0, 1, #"tactical");
        }
      }
    }

    waitframe();
  }
}