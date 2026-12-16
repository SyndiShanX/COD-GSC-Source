/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13d927d1fbe8598c.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_de55c573adee23bd;

function function_e74110e76c179c50() {
  callback::add("zombie_melee", &function_c3194a5c73cfdbc);
}

function private function_c3194a5c73cfdbc(params) {
  if(isPlayer(params.var_2d2aab21299551f8)) {
    player = params.var_2d2aab21299551f8;
    var_ba32caf94c18723c = self asmgetcurrentstate(self.asmname) == "tail_whip";

    if(var_ba32caf94c18723c) {
      player utility::knockback_flat(player.origin - self.origin, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4b21328d748b4f09);
      return;
    }

    utility::function_32b24db3127bff40("melee", "melee");
    player utility::function_32b24db3127bff40("abomBiteVFX", "vfx_start");
    player utility::knockback_flat(player.origin - self.origin, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a49c21ad20f88853);
    currtime = gettime();

    if(self.var_68170d90ad1f853d != player || !isDefined(self.var_a43f5b8beade6401) || currtime - self.var_a43f5b8beade6401 > 2000) {
      self.var_6ba7c799d4828da4 = 0;
    }

    self.var_6ba7c799d4828da4++;
    self.var_a43f5b8beade6401 = currtime;
    self.var_68170d90ad1f853d = player;

    if(self.var_6ba7c799d4828da4 >= 3 || params.var_2d2aab21299551f8.health <= 0 || params.var_2d2aab21299551f8.inlaststand) {
      self.var_6ba7c799d4828da4 = 0;
      self function_786bb6aa1b76c7ee("roar_end_time", 1000);
      self function_786bb6aa1b76c7ee("multi_bite_roar_time", currtime + 3000);
    }
  }
}