/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4707d25b1c80f2fa.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_3f08909c7e37efda;

function private autoexec __init__system__() {
  system::register(#"hash_ddf12d196730598b", undefined, &init, undefined);
}

function private init() {
  var_c808fc09a25c980a = utility::function_d0cb6b33aff40a94(#"raygun");
  level.var_e5d8208c391cf200 = var_c808fc09a25c980a;
  assert(isDefined(var_c808fc09a25c980a));

  if(!isDefined(level.var_44cdf5fee6853ac5)) {
    level.var_44cdf5fee6853ac5 = [];
  }

  level.var_44cdf5fee6853ac5[level.var_44cdf5fee6853ac5.size] = var_c808fc09a25c980a;

  if(!isDefined(level.var_35e19e0af705d62e)) {
    level.var_35e19e0af705d62e = [];
  }

  level.var_35e19e0af705d62e[level.var_35e19e0af705d62e.size] = var_c808fc09a25c980a;

  if(!isDefined(level.var_ef6fc50ff40f47a8)) {
    level.var_ef6fc50ff40f47a8 = [];
  }

  level.var_ef6fc50ff40f47a8[level.var_ef6fc50ff40f47a8.size] = var_c808fc09a25c980a;

  if(!isDefined(level.var_20949167f659852f)) {
    level.var_20949167f659852f = [];
  }

  level.var_20949167f659852f[var_c808fc09a25c980a] = &function_95c07e7203ddaa26;

  if(!isDefined(level.var_f7d8c385fccc43b4)) {
    level.var_f7d8c385fccc43b4 = [];
  }

  level.var_f7d8c385fccc43b4[var_c808fc09a25c980a] = &function_23de2810dc858a9c;

  if(!isDefined(level.var_86f911ce75014794)) {
    level.var_86f911ce75014794 = [];
  }

  level.var_86f911ce75014794[level.var_e5d8208c391cf200] = 1;
  level.var_666ec6850e612e3d = [];
  level.var_666ec6850e612e3d[0] = spawnStruct();
  level.var_666ec6850e612e3d[0].var_114709d5b68798 = 1000;
  level.var_666ec6850e612e3d[0].var_ffe87f493fe7fbe1 = 300;
  level.var_666ec6850e612e3d[0].var_903d9e86d08ad988 = 1500;
  level.var_666ec6850e612e3d[0].var_e6e97b53d5607d59 = 1200;
  level.var_666ec6850e612e3d[0].damage_scalar = 1;
  level.var_666ec6850e612e3d[1] = spawnStruct();
  level.var_666ec6850e612e3d[1].var_114709d5b68798 = 1500;
  level.var_666ec6850e612e3d[1].var_ffe87f493fe7fbe1 = 600;
  level.var_666ec6850e612e3d[1].var_903d9e86d08ad988 = 2000;
  level.var_666ec6850e612e3d[1].var_e6e97b53d5607d59 = 1400;
  level.var_666ec6850e612e3d[1].damage_scalar = 1.5;
  level.var_666ec6850e612e3d[2] = spawnStruct();
  level.var_666ec6850e612e3d[2].var_114709d5b68798 = 3000;
  level.var_666ec6850e612e3d[2].var_ffe87f493fe7fbe1 = 1200;
  level.var_666ec6850e612e3d[2].var_903d9e86d08ad988 = 3000;
  level.var_666ec6850e612e3d[2].var_e6e97b53d5607d59 = 1800;
  level.var_666ec6850e612e3d[2].damage_scalar = 3;
  level.var_666ec6850e612e3d[3] = spawnStruct();
  level.var_666ec6850e612e3d[3].var_114709d5b68798 = 5000;
  level.var_666ec6850e612e3d[3].var_ffe87f493fe7fbe1 = 2400;
  level.var_666ec6850e612e3d[3].var_903d9e86d08ad988 = 5000;
  level.var_666ec6850e612e3d[3].var_e6e97b53d5607d59 = 2600;
  level.var_666ec6850e612e3d[3].damage_scalar = 5;
  level.var_666ec6850e612e3d[4] = spawnStruct();
  level.var_666ec6850e612e3d[4].var_114709d5b68798 = 7000;
  level.var_666ec6850e612e3d[4].var_ffe87f493fe7fbe1 = 3200;
  level.var_666ec6850e612e3d[4].var_903d9e86d08ad988 = 7000;
  level.var_666ec6850e612e3d[4].var_e6e97b53d5607d59 = 3800;
  level.var_666ec6850e612e3d[4].damage_scalar = 7;
}

function function_95c07e7203ddaa26(einflictor, eattacker, victim, idamage, idflags, smeansofdeath, objweapon) {
  if((smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH") && victim == eattacker) {
    return 15;
  }

  return idamage;
}

function function_23de2810dc858a9c(dmg_struct) {
  if(dmg_struct.smeansofdeath == "MOD_MELEE") {
    return dmg_struct.idamage;
  }

  if(self.aicategory == "boss") {
    dmg_struct.idamage *= 0.1;
    return dmg_struct.idamage;
  }

  var_951c89546ec50477 = undefined;

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level")) {
    if(isDefined(dmg_struct.eattacker)) {
      var_951c89546ec50477 = dmg_struct.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(dmg_struct.objweapon);
    }
  }

  if(!isDefined(var_951c89546ec50477) || var_951c89546ec50477 == 0) {
    return dmg_struct.idamage;
  }

  assert(isDefined(level.var_666ec6850e612e3d[var_951c89546ec50477]), "<dev string:x24>" + var_951c89546ec50477 + "<dev string:x39>");

  if(dmg_struct.smeansofdeath == "MOD_PROJECTILE") {
    var_2506b2baa00de6c3 = dmg_struct.idamage - level.var_666ec6850e612e3d[var_951c89546ec50477].var_114709d5b68798;
    var_a2a66a5c8e2847c3 = (var_2506b2baa00de6c3 / level.var_666ec6850e612e3d[var_951c89546ec50477].damage_scalar - level.var_666ec6850e612e3d[0].var_ffe87f493fe7fbe1) / level.var_666ec6850e612e3d[0].var_e6e97b53d5607d59 * level.var_666ec6850e612e3d[var_951c89546ec50477].var_e6e97b53d5607d59 + level.var_666ec6850e612e3d[var_951c89546ec50477].var_ffe87f493fe7fbe1;
    return (var_a2a66a5c8e2847c3 + level.var_666ec6850e612e3d[var_951c89546ec50477].var_114709d5b68798);
  } else if(dmg_struct.smeansofdeath == "MOD_PROJECTILE_SPLASH") {
    var_a2a66a5c8e2847c3 = (dmg_struct.idamage / level.var_666ec6850e612e3d[var_951c89546ec50477].damage_scalar - level.var_666ec6850e612e3d[0].var_ffe87f493fe7fbe1) / level.var_666ec6850e612e3d[0].var_e6e97b53d5607d59 * level.var_666ec6850e612e3d[var_951c89546ec50477].var_e6e97b53d5607d59 + level.var_666ec6850e612e3d[var_951c89546ec50477].var_ffe87f493fe7fbe1;
    return var_a2a66a5c8e2847c3;
  }

  return dmg_struct.idamage;
}