/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\riotshield\shieldsoldier_metabones.gsc
****************************************************************************/

#using scripts\asm\asm;
#using scripts\common\metabone;
#using scripts\mp\damagefeedback;

#namespace shieldsoldier_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "riotshield_soldier";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
  metabone::function_7b57cab1f2311c7b(var_fb56e56d94279338, &on_metabone_damaged_not_destroyed);
  level.var_76b3c0b7aff5a045 = 1;
}

function private on_metabone_destroyed(params) {
  function_6f9f3a371b224bac(params);
}

function private on_metabone_damaged_not_destroyed(params) {
  function_870a9206c77ac1aa(params);
}

function private function_6f9f3a371b224bac(params) {
  if(getdvarint(@ "hash_5aff7a09e9c738ce", 0) == 1) {
    return;
  }

  metabone_name = params.metabone_name;
  self.dropweapon = 0;
  self.var_6357802f7e466fae = 1;
  self.bhasthermitestucktoshield = 1;
  self.thermitestuckpains = 5;
  self setscriptablepartstate("riotshield", "destroyed");
  self aisetriotshieldweapon(nullweapon());
  asm::function_7256f5ba459c840b("exposed_weaponswitch");

  if(isDefined(self.var_8b1707c26477c02b)) {
    playsoundatpos(self.origin, self.var_8b1707c26477c02b);
  }

  damager = params.eattacker.owner ?? params.eattacker;

  if(isPlayer(damager)) {
    self playsoundtoplayer("hit_marker_3d_zombie_armor_break", damager, self);
    targetentnum = self getentitynumber();
    damager damagefeedback::updatedamagefeedback("hitarmorlightbreak", 0, 0, "temperedarmor", 0, undefined, targetentnum, 1, undefined ?? {}, undefined, 1);
  }

  if(params.einflictor.weapon_object.classname == "throwingknife") {
    if(isDefined(params.einflictor.var_57f1223343e5e9dd)) {
      params.einflictor[[params.einflictor.var_57f1223343e5e9dd]]();
    }
  }

  foreach(var_2e2202daddab56d2 in self.var_e45e4b29480e5368) {
    if(isDefined(var_2e2202daddab56d2.var_57f1223343e5e9dd)) {
      var_2e2202daddab56d2[[var_2e2202daddab56d2.var_57f1223343e5e9dd]]();
    }
  }

  self.var_e45e4b29480e5368 = [];
  self enableexecutionvictim();
}

function private function_870a9206c77ac1aa(params) {
  self.var_bf5f63a2a00f59ce = 20;

  if(isPlayer(params.eattacker)) {
    armor_data = metabone::function_ae1fbe819833ff94(params.metabone_name, "Types_Damageable");
    var_35069c22d08b1f24 = params.health / armor_data.health;

    if(var_35069c22d08b1f24 <= 0.25) {
      self setscriptablepartstate("riotshield", "damage03");
    } else if(var_35069c22d08b1f24 <= 0.5) {
      self setscriptablepartstate("riotshield", "damage02");
    } else if(var_35069c22d08b1f24 <= 0.75) {
      self setscriptablepartstate("riotshield", "damage01");
    }

    if(isDefined(self.var_1eb1caa107700d0c)) {
      self playsoundtoplayer(self.var_1eb1caa107700d0c, params.eattacker, self);
    }

    targetentnum = self getentitynumber();
    params.eattacker damagefeedback::updatedamagefeedback("hitarmorlight", 0, 0, "temperedarmor", 0, undefined, targetentnum, 1, undefined ?? {}, undefined, 1);
  }

  if(params.einflictor.weapon_object.classname == "throwingknife") {
    if(!isDefined(self.var_e45e4b29480e5368)) {
      self.var_e45e4b29480e5368 = [];
    }

    self.var_e45e4b29480e5368[self.var_e45e4b29480e5368.size] = params.einflictor;
  }
}