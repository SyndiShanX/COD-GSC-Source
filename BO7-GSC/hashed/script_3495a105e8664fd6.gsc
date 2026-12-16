/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3495a105e8664fd6.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_9041bd74b4ce6aee;

function autoexec main() {
  level callback::add(#"missile_fire", &function_85a13dae44241367);
}

function private function_85a13dae44241367(var_1257ca33be4bdda3) {
  missile = var_1257ca33be4bdda3.missile;

  if(missile.weapon_object.frontpiece != #"sat_bar_spear_ar_falcon") {
    return;
  }

  owner = missile.owner;

  if(!isDefined(owner.var_29944b4dfaa4a29)) {
    owner.var_29944b4dfaa4a29 = [];
  }

  owner.var_29944b4dfaa4a29 = function_5713d46873b29625(owner.var_29944b4dfaa4a29);
  owner.var_29944b4dfaa4a29[owner.var_29944b4dfaa4a29.size] = missile;

  if(owner.var_29944b4dfaa4a29.size > 4) {
    owner.var_29944b4dfaa4a29[0] function_59fce2d6f9e30f09();
    owner.var_29944b4dfaa4a29[0] = undefined;
    function_cdc669dbc8ea2101(owner.var_29944b4dfaa4a29);
  }

  missile thread function_87c35f06a1d64169();
  owner thread function_7969e7cd68600ef8();
}

function private function_7969e7cd68600ef8() {
  self notify("15533c04167b183d");
  self endon("15533c04167b183d");
  level utility::waittill_any_ents(self, "disconnect", level, "game_ended");

  if(self.var_29944b4dfaa4a29) {
    foreach(var_50c9d297dbfe5b43 in self.var_29944b4dfaa4a29) {
      var_50c9d297dbfe5b43 function_59fce2d6f9e30f09();
    }
  }

  if(self) {
    self.var_29944b4dfaa4a29 = undefined;
  }
}

function private function_87c35f06a1d64169() {
  self endon(#"death");
  wait 10;
  function_59fce2d6f9e30f09();
}

function private function_59fce2d6f9e30f09() {
  if(self) {
    self delete();
  }
}