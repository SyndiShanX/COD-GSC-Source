/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_60d5a4154363677a.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_762e73cd6088bff;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\equipment;

#namespace frag_grenade;

function autoexec main() {
  level frag_grenade_init();
}

function private frag_grenade_init() {
  utility::flag_wait("equipment_initialized");
  equipment_mp::registercallback("equip_frag", "onGive", &function_4d78a19fbe5b0383);
  equipment_mp::registercallback("equip_frag", "onTake", &frag_grenade_on_take);
}

function function_4d78a19fbe5b0383(equipmentref, equipmentslot, variantid, attachments) {
  bundle = weapon::getequipmenttableinfo(equipmentref).bundle;
  var_6820384ee51d5bd9 = (bundle.var_3fdaa3811ce847ec ?? #"hash_d492b60b69b5cc8a") == #"hash_d492b60b69b5cc8a";

  if(var_6820384ee51d5bd9 && !bundle.var_e36b84555e7df1d3) {
    return;
  }

  foreach(attachment in attachments) {
    if(var_6820384ee51d5bd9 && getxhashasset(attachment) == bundle.var_e36b84555e7df1d3) {
      self.var_2e4d194d7a5f9d61 = bundle.var_41b002e948524c2f ?? 1.2;
      thread function_8ce7d26f6d9cd28c();
      break;
    }
  }
}

function frag_grenade_on_take(equipmentref, slot) {
  self notify(#"frag_grenade_on_take");
  self.var_2e4d194d7a5f9d61 = undefined;
}

function private function_8ce7d26f6d9cd28c() {
  self notify(#"hash_2cd78e334d7a2386");
  self endon(#"hash_2cd78e334d7a2386");
  self endon(#"disconnect", #"frag_grenade_on_take");
  level endon(#"game_ended");
  bundle = weapon::getequipmenttableinfo("equip_frag").bundle;
  var_6820384ee51d5bd9 = (bundle.var_3fdaa3811ce847ec ?? #"hash_d492b60b69b5cc8a") == #"hash_d492b60b69b5cc8a";

  while(true) {
    if(player::isreallyalive(self)) {
      currentweapon = weapon::getgrenadeinpullback();

      if(currentweapon.var_25b0062cbe4d9c99 == #"frag_grenade") {
        if(var_6820384ee51d5bd9 && currentweapon hasattachmenthash(bundle.var_e36b84555e7df1d3) && !isDefined(self.perks["specialty_grenade_expert"])) {
          perk::giveperk("specialty_grenade_expert");

          if(self.var_2e4d194d7a5f9d61) {
            self setgrenadethrowscale(self.var_2e4d194d7a5f9d61);
          }
        }
      } else if(isDefined(self.perks["specialty_grenade_expert"])) {
        perk::removeperk("specialty_grenade_expert");
      }
    }

    waitframe();
  }
}