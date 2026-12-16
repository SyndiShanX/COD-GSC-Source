/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fb1666801a8934d.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_734dce84c468439b;
#using scripts\common\ai;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\weapons;

#namespace sat_sl_crossbow;

function private autoexec __init__system__() {
  system::register(#"sat_sl_crossbow", undefined, undefined, &post_main);
}

function private post_main() {
  var_89863370a98fcb8b = utility::function_d0cb6b33aff40a94(#"crossbow");

  if(!isDefined(var_89863370a98fcb8b)) {
    return;
  }

  rootname = weapon::getweaponrootname(var_89863370a98fcb8b);
  weapons::function_e143510ea2d98f60(rootname, &function_4a958642efda09e);
  weapons::function_622fd25a029f07c9(getxhashasset(var_89863370a98fcb8b));

  if(utility::issharedfuncdefined(#"zombie_damage", #"hash_5c15fd29ca6d7906")) {
    utility::callsharedfunc(#"zombie_damage", #"hash_5c15fd29ca6d7906", "sat_sl_crossbow_explosive_bolt", rootname);
  }
}

function function_4a958642efda09e(missile, objweapon) {
  self endon(#"disconnect");
  missile endon(#"death");

  if(!objweapon hasattachment("sat_ammo_crossbow_bolt_explode")) {
    missile.var_3b4d937c732cb3c9 = 1;
    missile thread function_6023516fceee51dd();
    thread function_219afb71a1098712(missile, objweapon);
    return;
  }

  stuckdata = spawnStruct();
  childthread function_d164551305416c10(missile, stuckdata);
  missile waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);
  waittillframeend();
  self notify(#"hash_c5f349a613d28cf");
  missile hide();
  stuckposition = position + normal;
  grenade = "sat_sl_crossbow_explosive_bolt_mp";

  if(objweapon hasattachment("sat_zm_sl_crossbow_pack")) {
    grenade = "sat_sl_crossbow_explosive_bolt_pap";
  } else if(objweapon hasattachment("sat_zm_sl_crossbow_pack4")) {
    grenade = "sat_sl_crossbow_explosive_bolt_pap4";
  }

  var_fd924e81eafb5cbd = weapon::_launchgrenade(weapon::buildweapon(grenade, undefined, undefined, undefined, objweapon.variantid ?? 0), stuckposition, velocity);
  weapons::grenadeinitialize(var_fd924e81eafb5cbd, weapon::buildweapon(grenade, undefined, undefined, undefined, objweapon.variantid ?? 0));
  var_fd924e81eafb5cbd.angles = missile.angles;
  var_fd924e81eafb5cbd.glgrenadeparent = objweapon;
  var_fd924e81eafb5cbd.stuckdata = stuckdata;

  if(isDefined(stuckto)) {
    if(isPlayer(stuckto) || isagent(stuckto)) {
      if(stuckto player::isreallyalive()) {
        if(isPlayer(stuckto)) {
          weapons::grenadestuckto(var_fd924e81eafb5cbd, stuckto, 1);

          if(hasomnvar(o "ui_grenade_stuck_notify")) {
            stuckto setclientomnvar(o "ui_grenade_stuck_notify", gettime());
          }
        }

        if(isDefined(stuckpart) && stuckto tagexists(stuckpart)) {
          var_fd924e81eafb5cbd linkTo(stuckto, stuckpart);
        } else {
          var_fd924e81eafb5cbd linkTo(stuckto, "j_spine4");
        }

        stuckto playlocalsound(#"eqp_semtex_sat_warning");
      }

      if(isDefined(level.battlechatter) && isagent(stuckto)) {
        addbattlechatternotify(stuckto, undefined, "semtex_stuck");
      }

      if(isagent(stuckto) && stuckto.health > 0 && !stuckto.var_2f7b28254901f8d6) {
        if(!isDefined(stuckto.var_f424a6135c1dd01f)) {
          stuckto.var_f424a6135c1dd01f = [];
        } else {
          stuckto.var_f424a6135c1dd01f = function_46f9072493651dc9(stuckto.var_f424a6135c1dd01f);
        }

        stuckto.var_f424a6135c1dd01f[stuckto.var_f424a6135c1dd01f.size] = var_fd924e81eafb5cbd;
        ai::function_9b5d55d642edff87(var_fd924e81eafb5cbd, stuckto);
      }
    }

    var_fd924e81eafb5cbd.stuckdata.stuckto = stuckto;
    var_fd924e81eafb5cbd thread function_299398447facbe9a(stuckto);
  }

  var_fd924e81eafb5cbd thread function_ce90360a1ed974ba();

  if(var_fd924e81eafb5cbd isscriptable() && var_fd924e81eafb5cbd getscriptableparthasstate("state", "warning")) {
    var_fd924e81eafb5cbd setscriptablepartstate("state", "warning");
  }

  utility::function_969f9f5596dba07a(var_fd924e81eafb5cbd, &function_9103a94f2840a06);
  missile delete();
}

function private function_9103a94f2840a06() {
  self delete();
}

function private function_d164551305416c10(missile, stuckdata) {
  self endon(#"hash_c5f349a613d28cf");
  missile waittill(#"hash_c167e145cfc24a47", var_e36555dded012686);
  stuckdata.var_4ca36b89aa230d40 = var_e36555dded012686;
}

function private function_ce90360a1ed974ba() {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");
  self waittill(#"hash_3d838154ca19d458");

  if(self islinked()) {
    self unlink();
  }
}

function private function_299398447facbe9a(stuckto) {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");

  while(isDefined(stuckto)) {
    waitframe();
  }

  self notify(#"hash_3d838154ca19d458");
}

function private function_b03adef181897f38() {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");

  if(isDefined(self.stuckdata) && isDefined(self.stuckdata.var_4ca36b89aa230d40) && self.stuckdata.var_4ca36b89aa230d40 scriptableisdoor()) {
    var_5e216732175e8f7d = self.stuckdata.var_4ca36b89aa230d40 scriptabledoorangle();

    while(true) {
      wait 0.1;

      if(!isDefined(self.stuckdata.var_4ca36b89aa230d40)) {
        break;
      }

      doordegrees = self.stuckdata.var_4ca36b89aa230d40 scriptabledoorangle();

      if(doordegrees != var_5e216732175e8f7d) {
        break;
      }
    }

    self notify(#"hash_3d838154ca19d458");
  }
}

function function_6023516fceee51dd() {
  self endon(#"death");
  utility::function_969f9f5596dba07a(self, &function_9103a94f2840a06);
  wait 8;
  self delete();
}

function private function_219afb71a1098712(missile, objweapon) {
  self endon(#"disconnect");
  missile endon(#"death");
  missile waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);
  waittillframeend();

  if(stuckto && stuckto isscriptable() && !isPlayer(stuckto) && !isagent(stuckto) && position) {
    self radiusdamage(position, 2, 5, 5, self, "MOD_IMPACT", objweapon, 1);
    missile delete();
  }
}