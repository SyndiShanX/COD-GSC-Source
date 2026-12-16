/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41bf656103df6290.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_9154afce9aa785d8;

function function_9000ad877bedab7e(instance, part, state, player, bautouse, usestring) {
  if(instance) {
    instance.entity pack_a_punch::function_8ff137553260336f(player);
  }
}

function private function_6965a67190e085ef(var_9f9d02833d988898) {
  isvehicle = vehicle::is_vehicle();

  if(!isvehicle) {
    return;
  }

  b_success = utility::function_7c10ea82c1e305b8("pap_fxanim", "pap_activate_" + var_9f9d02833d988898);

  if(!b_success) {
    utility::function_7c10ea82c1e305b8("pap_fxanim", "pap_activate");
  }
}

function function_fe3cf3e8a93a2d13() {
  vehicle = self;
  vehicle utility::function_7c10ea82c1e305b8("pap_fxanim", "pap_idle");
  vehicle utility::function_7c10ea82c1e305b8("pap_usable", "pap_on");
  vehicle thread function_dfe58334a81769d2();
}

function function_1c1ac2d157fe5c4e() {
  vehicle = self;
  vehicle utility::function_7c10ea82c1e305b8("pap_fxanim", "pap_static");
  vehicle utility::function_7c10ea82c1e305b8("pap_usable", "pap_off");
  vehicle utility::function_32b24db3127bff40("boost_fx", "off");
}

function function_d05d285928ed6ea() {
  vehicle = self;
  vehicle.var_370acb837a3a86c3 = vehicle;
  scriptable = vehicle getlinkedscriptableinstance();
  scriptable interaction::function_316e9b54139e4683(&pack_a_punch::function_12c315c07c36db97);
  function_1c1ac2d157fe5c4e();
  vehicle.s_pap = vehicle;
  vehicle.var_2b2422344b2c733d = pack_a_punch::function_870d519a9b809a9c(vehicle.origin);
  vehicle thread pack_a_punch::function_d9ce48cca2ff225b();
  vehicle utility::callsharedfunc(#"zombie", #"hash_896b88a46f6a4c15", "pap");
}

function function_e6841f5e49f1eb39(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "veh_sat_firefly_pluto_pap_part_invisible") {
    return;
  }

  if(isPlayer(eattacker)) {
    if(smeansofdeath == "MOD_MELEE" && !eattacker.var_2bbc37a986db6306) {
      if(!eattacker.var_d909f15e3a11bfc6) {
        eattacker.var_d909f15e3a11bfc6 = 1;
      } else {
        eattacker.var_d909f15e3a11bfc6 = 0;
      }

      eattacker thread pack_a_punch::function_522079656ebee100();
      instance thread function_f778f84265349129();
    }
  }
}

function private function_f778f84265349129() {
  self endon(#"death");
  self.linkedparent utility::function_7c10ea82c1e305b8("pap_fxanim", "pap_idle");
  wait 0.5;
  self.linkedparent utility::function_7c10ea82c1e305b8("pap_fxanim", "pap_activate");
}

function private function_dfe58334a81769d2() {
  self notify(#"hash_8fe3e4e8811dec46");
  self endon(#"hash_8fe3e4e8811dec46");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(self isboosting()) {
      utility::function_32b24db3127bff40("pap_fxanim", "pap_boost");
    } else if(self getscriptablepartstate("pap_fxanim") == "pap_boost") {
      utility::function_32b24db3127bff40("pap_fxanim", "pap_idle");
    }

    waitframe();
  }
}