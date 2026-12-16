/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ammomods\ammo_mod.gsc
********************************************/

#using script_124cc8e9fbd972b9;
#using script_169d47bdecd29782;
#using script_4f69ac46e7de953a;
#using scripts\common\status_effects\effect_accumulate.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace ammo_mod;

function function_d511871d4bc28a3c() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  utility::flag_init("ammo_mods_ready");
  level.ammo_mods = [];
  level.var_828dc68963e6f824 = [];
  level.var_79df1e78af004c4f = [];
  level.ammo_mods["none"] = spawnStruct();
  level.ammo_mods["none"].name = "none";
  level callback::add(#"player_connect", &function_4ad3ce12e2cff7ca);
  level callback::add(#"player_spawned", &function_8dd917c7764df0aa);
  level callback::add(#"player_weapon_change", &function_19c65878a0db112b);
  utility::registersharedfunc(#"zombie", #"ammo_mod_cooldown_init", &function_65da2869fb7c8e08);
  utility::registersharedfunc(#"zombie", #"has_ammo_mod", &function_8f59fe6e051356ce);
  utility::registersharedfunc(#"zombie", #"get_ammo_mod_name", &get_ammo_mod_name);
  utility::registersharedfunc(#"ammo_mod", #"hash_368a775b4df85c8", &function_dee158d90e1f0ba3);
  utility::registersharedfunc(#"ammo_mod", #"can_get_ammo_mod", &function_7bbc1db07694f31d);
  utility::registersharedfunc(#"ammo_mod", #"hash_cf1012c4d313de70", &function_7ec17b1b91c4db2b);
  utility::registersharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", &add_ammo_mod_to_weapon);
  utility::registersharedfunc(#"ammo_mod", #"hash_ddbe3f904027bd04", &function_a0eaff256065cb6d);
  utility::registersharedfunc(#"ammo_mod", #"hash_95a3e80b6315a631", &function_38b63fd4e8f3a71c);
  utility::registersharedfunc(#"ammo_mod", #"hash_dd0e24457cb788c3", &function_ba9b2ecd18bdbdd8);
  utility::registersharedfunc(#"ammo_mod", #"hash_88a73fb490c01c96", &function_eafaed136ccbb423);
  utility::flag_set("ammo_mods_ready");

  level thread function_339984fb1ad70ebd();

  var_e824f255fb47c9b9 = level.gametypebundle.var_e4668fcadd033dd0 ?? level.gamemodebundle.var_e4668fcadd033dd0;
  assert(isDefined(var_e824f255fb47c9b9), "<dev string:x24>");
  level.var_b7d9d7926154819d = getscriptbundle(var_e824f255fb47c9b9);
  level.var_a1068b18c80486d8 = [];

  if(isDefined(level.var_b7d9d7926154819d.var_b475cb87645c871a)) {
    foreach(entry in level.var_b7d9d7926154819d.var_b475cb87645c871a) {
      if(entry.weapon) {
        w = makeweapon(entry.weapon);
        level.var_a1068b18c80486d8[w.var_1616e6fbba9a722d] = 1;
      }
    }
  }

  if(isDefined(level.var_b7d9d7926154819d.ammomodbundle_list)) {
    level.var_b7d9d7926154819d.var_10a4d370d1a7eda1 = [];
    var_5c27c837e8fbbd3c = getdvarint(@ "hash_32788d7d08476733", 1);

    foreach(i, var_8c89c4f1fe97180b in level.var_b7d9d7926154819d.ammomodbundle_list) {
      if(var_8c89c4f1fe97180b.ammomodbundle) {
        ammomodbundle = getscriptbundle(var_8c89c4f1fe97180b.ammomodbundle);

        if(var_5c27c837e8fbbd3c) {
          ammomodbundle.description = undefined;
          ammomodbundle.displayname = undefined;
          ammomodbundle.unlocktype = undefined;
          ammomodbundle.rarity = undefined;
          ammomodbundle.visibilitylevel = undefined;
          ammomodbundle.availableprojects = undefined;
          ammomodbundle.unlockableprojects = undefined;
          ammomodbundle.availableoffline = undefined;
          ammomodbundle.availablegamemodes = undefined;
          ammomodbundle.var_7352c2073d1e6cec = undefined;
          ammomodbundle.var_5cfb1af2fd2e5eac = undefined;
          ammomodbundle.var_15642e668475ba1a = undefined;
          ammomodbundle.image = undefined;
          ammomodbundle.hudicon = undefined;
          ammomodbundle.model = undefined;
          ammomodbundle.var_52ec9d15cbe72a7b = undefined;
          ammomodbundle.var_4e7f78dc38b740d6 = undefined;
          ammomodbundle.var_79be7a4f24551746 = undefined;
          ammomodbundle.var_23a6bc800441f3fe = undefined;
        }

        level.var_b7d9d7926154819d.var_10a4d370d1a7eda1[ammomodbundle.ammomodname] = ammomodbundle;
        level.var_b7d9d7926154819d.var_10a4d370d1a7eda1[ammomodbundle.ammomodname].id = i + 1;
      }
    }
  }

  level thread function_344893a5c82d9b66();
}

function function_344893a5c82d9b66() {
  while(!isDefined(level.weaponmetadata)) {
    waitframe();
  }

  foreach(var_2e08e94c9cb1747c, var_fe68cd50dcda7fdc in level.weaponmetadata) {
    if(var_fe68cd50dcda7fdc.var_9bbc1db92f200a6a) {
      function_a79c33384b443709(var_2e08e94c9cb1747c);
    }
  }
}

function function_63e201d6895d439(ammomodname, var_511d306b51d343a2, var_b00b8e70b465b64e, var_866744e27c70eb1c, var_7f515edc435c90db, var_4b4c3d5cf3ae6bb2, var_3ff07e6eae94c01f, var_303968efeee35d49, var_da44a1b46cc4167c, var_c2360f247b85895d, var_2c24f5a4b1707e53) {
  ammomodbundle = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1[ammomodname];
  function_6375ba921e1ad6ed(ammomodname, ammomodbundle.id, ammomodbundle.procpercent, ammomodbundle.var_a3e31d9c9d0c8ca6, ammomodbundle.cooldownentity, ammomodbundle.cooldownattacker, ammomodbundle.cooldownglobal, ammomodbundle.occursondeath, var_511d306b51d343a2, ammomodbundle.var_2d38a15555828531 ?? "", ammomodbundle.var_1c73b60ea00808df ?? "", var_866744e27c70eb1c, ammomodbundle.element, var_7f515edc435c90db, var_4b4c3d5cf3ae6bb2, ammomodbundle.proctype, ammomodbundle.var_7179b5b921ed30d0, ammomodbundle.var_4ff3d1c0f1c27a9d, ammomodbundle.var_cb00fad54c079ba4, ammomodbundle.var_8df1a3050b00049c, ammomodbundle.var_cb2cf8d54c37fda4, var_3ff07e6eae94c01f, var_303968efeee35d49, var_da44a1b46cc4167c, var_c2360f247b85895d, var_2c24f5a4b1707e53, var_b00b8e70b465b64e);
}

function function_6375ba921e1ad6ed(ammomodname, var_c8efc302309d5fad, percentage, var_a408648e01b65b6, var_681d2f3717009d49, var_d8565ba5d24b8a01, var_1bef8601add71e65, var_c35add1a78e2d004, var_511d306b51d343a2, damage_feedback_icon, var_64663d2ac1cf944b, var_866744e27c70eb1c, element, var_7f515edc435c90db, var_4b4c3d5cf3ae6bb2, proctype = "percentage", var_7179b5b921ed30d0, var_4ff3d1c0f1c27a9d, var_cb00fad54c079ba4, var_8df1a3050b00049c, var_cb2cf8d54c37fda4, var_3ff07e6eae94c01f, var_303968efeee35d49, var_da44a1b46cc4167c, var_c2360f247b85895d, var_2c24f5a4b1707e53, var_b00b8e70b465b64e) {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  assert(isDefined(ammomodname), "<dev string:x7a>");
  assert("<dev string:xae>" != ammomodname, "<dev string:xb3>");
  assert(!isDefined(level.ammo_mods[ammomodname]), "<dev string:x11d>" + ammomodname + "<dev string:x147>");
  assert(isDefined(percentage), "<dev string:x165>" + ammomodname + "<dev string:x18f>");
  assert(0 <= percentage && 1 >= percentage, "<dev string:x1ad>" + ammomodname + "<dev string:x1d7>");
  assert(isDefined(var_681d2f3717009d49), "<dev string:x1ad>" + ammomodname + "<dev string:x22c>");
  assert(0 <= var_681d2f3717009d49, "<dev string:x1ad>" + ammomodname + "<dev string:x254>");
  assert(isDefined(var_681d2f3717009d49), "<dev string:x1ad>" + ammomodname + "<dev string:x297>");
  assert(0 <= var_681d2f3717009d49, "<dev string:x1ad>" + ammomodname + "<dev string:x2c1>");
  assert(isDefined(var_1bef8601add71e65), "<dev string:x1ad>" + ammomodname + "<dev string:x306>");
  assert(0 <= var_1bef8601add71e65, "<dev string:x1ad>" + ammomodname + "<dev string:x32e>");
  assert(isDefined(var_c35add1a78e2d004), "<dev string:x1ad>" + ammomodname + "<dev string:x371>");
  assert(isDefined(var_511d306b51d343a2), "<dev string:x1ad>" + ammomodname + "<dev string:x394>");
  assert(isDefined(damage_feedback_icon), "<dev string:x1ad>" + ammomodname + "<dev string:x3b3>");
  assert(isstring(damage_feedback_icon), "<dev string:x1ad>" + ammomodname + "<dev string:x3db>");
  assert(isDefined(var_64663d2ac1cf944b), "<dev string:x1ad>" + ammomodname + "<dev string:x404>");
  assert(isstring(var_64663d2ac1cf944b), "<dev string:x1ad>" + ammomodname + "<dev string:x42d>");
  level.ammo_mods[ammomodname] = spawnStruct();
  level.ammo_mods[ammomodname].name = ammomodname;
  level.ammo_mods[ammomodname].id = var_c8efc302309d5fad;

  switch (proctype) {
    case #"hash_7c7c0cdffe207815":
      level.ammo_mods[ammomodname].percentage = percentage;
      level.ammo_mods[ammomodname].var_a408648e01b65b6 = var_a408648e01b65b6;
      break;
    case #"hash_2f003e488b3d92b2":
      level.ammo_mods[ammomodname].var_7179b5b921ed30d0 = var_7179b5b921ed30d0;
      level.ammo_mods[ammomodname].var_cb00fad54c079ba4 = var_cb00fad54c079ba4;
      level.ammo_mods[ammomodname].var_8df1a3050b00049c = var_8df1a3050b00049c;
      level.ammo_mods[ammomodname].var_cb2cf8d54c37fda4 = var_cb2cf8d54c37fda4;
      level.ammo_mods[ammomodname].var_3ff07e6eae94c01f = var_3ff07e6eae94c01f;
      level.ammo_mods[ammomodname].var_303968efeee35d49 = var_303968efeee35d49;
      level.ammo_mods[ammomodname].var_da44a1b46cc4167c = var_da44a1b46cc4167c;
      level.ammo_mods[ammomodname].var_c2360f247b85895d = var_c2360f247b85895d;
      level.ammo_mods[ammomodname].var_2c24f5a4b1707e53 = var_2c24f5a4b1707e53;
      level.ammo_mods[ammomodname].var_4ff3d1c0f1c27a9d = var_4ff3d1c0f1c27a9d;
      break;
  }

  level.ammo_mods[ammomodname].var_681d2f3717009d49 = var_681d2f3717009d49;
  level.ammo_mods[ammomodname].var_d8565ba5d24b8a01 = var_d8565ba5d24b8a01;
  level.ammo_mods[ammomodname].var_1bef8601add71e65 = var_1bef8601add71e65;
  level.ammo_mods[ammomodname].var_ee095d0f4c1a917e = 0;
  level.ammo_mods[ammomodname].var_c35add1a78e2d004 = var_c35add1a78e2d004;
  level.ammo_mods[ammomodname].var_511d306b51d343a2 = var_511d306b51d343a2;
  level.ammo_mods[ammomodname].damage_feedback_icon = damage_feedback_icon;
  level.ammo_mods[ammomodname].var_64663d2ac1cf944b = var_64663d2ac1cf944b;
  level.ammo_mods[ammomodname].var_866744e27c70eb1c = var_866744e27c70eb1c;
  level.ammo_mods[ammomodname].var_b5a37532c4a162a8 = [];
  level.ammo_mods[ammomodname].var_619b827d8f50a2bf = [];
  level.ammo_mods[ammomodname].var_e57f2c412810e148 = [];
  level.ammo_mods[ammomodname].var_7f515edc435c90db = var_7f515edc435c90db;
  level.ammo_mods[ammomodname].var_4b4c3d5cf3ae6bb2 = var_4b4c3d5cf3ae6bb2;
  level.ammo_mods[ammomodname].element = element;
  level.ammo_mods[ammomodname].var_b00b8e70b465b64e = var_b00b8e70b465b64e;
}

function function_4e8b25d4e8ae4e68(weapon) {
  if(!isDefined(weapon)) {
    return false;
  }

  return istrue(level.var_a1068b18c80486d8[weapon.var_1616e6fbba9a722d]);
}

function private function_889e675e7457aae6(weapon) {
  var_7c632e879fe5e94b = undefined;
  var_c66d223021b64422 = weapon;

  if(weapon.isalternate) {
    var_c66d223021b64422 = weapon getnoaltweapon();
  }

  if(self.ammo_mod.size > 0) {
    var_ab0e50a042eacab9 = arrayrandomize(self.ammo_mod);

    foreach(var_3658750b93cede69 in var_ab0e50a042eacab9) {
      if(var_3658750b93cede69.weapon == weapon || var_3658750b93cede69.weapon == var_c66d223021b64422) {
        var_7c632e879fe5e94b = var_3658750b93cede69.ammomodname;
      }
    }
  }

  return var_7c632e879fe5e94b;
}

function function_2b3d663bec0b9154(damagestruct) {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  if(!isPlayer(damagestruct.eattacker)) {
    return;
  }

  var_5e94b7b011663cfd = damagestruct.idamage > self.health;
  var_88f31e1cf8b10209 = damagestruct.sweapon;

  if(function_4e8b25d4e8ae4e68(damagestruct.sweapon)) {
    var_88f31e1cf8b10209 = isDefined(damagestruct.einflictor.glgrenadeparent) ? damagestruct.einflictor.glgrenadeparent : damagestruct.eattacker getcurrentweapon();
  }

  ammo_mod = level.ammo_mods[damagestruct.eattacker function_889e675e7457aae6(var_88f31e1cf8b10209)];

  if(ammo_mod.percentage && isDefined(damagestruct.eattacker.var_2763b30d6d337ccf)) {
    timediff = (gettime() - damagestruct.eattacker.var_2763b30d6d337ccf) / 1000;

    if(timediff < 1 && timediff != 0) {
      return;
    }
  }

  response = function_8690b51476bd5e87(var_5e94b7b011663cfd, damagestruct.einflictor, damagestruct.eattacker, damagestruct.idamage, damagestruct.idflags, damagestruct.smeansofdeath, damagestruct.sweapon, damagestruct.vpoint, damagestruct.vdir, damagestruct.shitloc, damagestruct.timeoffset, damagestruct.modelindex, damagestruct.partname, damagestruct.objweapon);

  if(!response) {
    damagestruct.eattacker.var_2763b30d6d337ccf = gettime();
  } else {
    damagestruct.eattacker.var_2763b30d6d337ccf = undefined;
  }

  if(isDefined(ammo_mod) && var_5e94b7b011663cfd) {
    if(isDefined(ammo_mod.var_7f515edc435c90db) && var_5e94b7b011663cfd) {
      self thread[[ammo_mod.var_7f515edc435c90db]](damagestruct.idamage, damagestruct.eattacker, damagestruct.sweapon);
    }
  }
}

function function_8690b51476bd5e87(death, einflictor, eattacker, idamage, idflags, mod, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_a0fc7d899d3386fb, currentweapon, var_b8f3721c1cf18fb7, var_b121bc46582c97be, var_f9dca4132990131b) {
  if(!function_64122808a8783ed(eattacker) || !(isDefined(eattacker.ammo_mod) && isDefined(sweapon))) {
    return false;
  }

  var_bb1a55e72f9f1af = function_4e8b25d4e8ae4e68(sweapon) && (mod == "MOD_GRENADE_SPLASH" || mod == "MOD_PROJECTILE_SPLASH");

  if(mod != "MOD_PISTOL_BULLET" && mod != "MOD_RIFLE_BULLET" && mod != "MOD_GRENADE" && mod != "MOD_PROJECTILE" && mod != "MOD_EXPLOSIVE" && mod != "MOD_IMPACT" && mod != "MOD_MELEE" && mod != "MOD_EXPLOSIVE_BULLET" && !var_bb1a55e72f9f1af) {
    if(!eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_elemental_pop", #"elemental_pop_elemental_equipment")) {
      return false;
    }
  }

  if(var_bb1a55e72f9f1af && isDefined(einflictor) && istrue(einflictor.var_68edc78ded613aaf)) {
    return false;
  }

  if(isDefined(level.var_c42dd935c4b19dde) && mod == "MOD_MELEE") {
    if(![[level.var_c42dd935c4b19dde]](sweapon)) {
      return false;
    }
  }

  if(isPlayer(einflictor) && !isDefined(einflictor.ammo_mod)) {
    return false;
  }

  if(eattacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
    if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](eattacker, self)) {
      return false;
    }
  }

  var_88f31e1cf8b10209 = sweapon;

  if(function_4e8b25d4e8ae4e68(sweapon)) {
    var_88f31e1cf8b10209 = isDefined(einflictor.glgrenadeparent) ? einflictor.glgrenadeparent : eattacker getcurrentweapon();
  }

  var_7c632e879fe5e94b = var_f9dca4132990131b ?? eattacker function_889e675e7457aae6(var_88f31e1cf8b10209);

  if(!isDefined(var_7c632e879fe5e94b)) {
    return false;
  }

  if(!isDefined(level.ammo_mods[var_7c632e879fe5e94b])) {
    assertmsg("<dev string:x457>" + var_7c632e879fe5e94b + "<dev string:x46b>");
    return false;
  }

  if(var_7c632e879fe5e94b == "brainrot") {
    if(!eattacker.var_d979f5d362b549ab && isalive(eattacker.var_71a7e715ab17e632)) {
      return false;
    }
  }

  if(death && !level.ammo_mods[var_7c632e879fe5e94b].var_c35add1a78e2d004) {
    return false;
  }

  if(death && self.var_698cf8d8d4a8cbb9) {
    return false;
  }

  if(!var_b121bc46582c97be || !isPlayer(self)) {
    if(!isDefined(self.basearchetype)) {
      return false;
    }
  }

  if(self.var_eb92c31552620100) {
    return false;
  }

  if(utility::callsharedfunc(#"zombie_utils", #"hash_ed46e37d3efd53d3")) {
    return false;
  }

  if(level.ammo_mods[var_7c632e879fe5e94b].var_b5a37532c4a162a8[self.basearchetype]) {
    return false;
  }

  now = gettime() / 1000;

  if(isDefined(level.var_9626beebc6dc1871)) {
    if(self[[level.var_9626beebc6dc1871]](var_7c632e879fe5e94b, now, eattacker)) {
      return false;
    }
  } else {
    if(!isDefined(var_a0fc7d899d3386fb)) {
      var_a0fc7d899d3386fb = eattacker.var_d979f5d362b549ab ?? 0;
    }

    if(getdvarint(@ "hash_52dae5d17f82ce51", 0)) {
      var_a0fc7d899d3386fb = 1;
    }

    if(!var_a0fc7d899d3386fb && isDefined(self.var_cca0c8973424675a) && isDefined(var_7c632e879fe5e94b) && isDefined(self.var_cca0c8973424675a[var_7c632e879fe5e94b]) && isDefined(level.ammo_mods[var_7c632e879fe5e94b].var_681d2f3717009d49) && now <= (self.var_cca0c8973424675a[var_7c632e879fe5e94b] ?? 0) + (level.ammo_mods[var_7c632e879fe5e94b].var_681d2f3717009d49 ?? 0)) {
      return false;
    }

    var_151ee1feabe67fd3 = level.ammo_mods[var_7c632e879fe5e94b].var_d8565ba5d24b8a01;
    var_fc4f2f03bc3893e2 = 0;

    if(utility::issharedfuncdefined(#"zombie", #"hash_15ca371de3d570b9")) {
      var_fc4f2f03bc3893e2 = eattacker utility::callsharedfunc(#"zombie", #"hash_15ca371de3d570b9", var_7c632e879fe5e94b);
    }

    if(var_fc4f2f03bc3893e2 > 0) {
      var_151ee1feabe67fd3 = clamp(var_151ee1feabe67fd3 - var_fc4f2f03bc3893e2, 0, var_151ee1feabe67fd3);
    }

    if(utility::issharedfuncdefined(#"zombie", #"hash_da0b8e642d871723")) {
      var_151ee1feabe67fd3 = eattacker utility::callsharedfunc(#"zombie", #"hash_da0b8e642d871723", var_7c632e879fe5e94b, var_151ee1feabe67fd3);
    }

    if(utility::issharedfuncdefined(#"zombie", #"hash_67dba6baa6a33fb7")) {
      var_151ee1feabe67fd3 = eattacker utility::callsharedfunc(#"zombie", #"hash_67dba6baa6a33fb7", var_7c632e879fe5e94b, var_151ee1feabe67fd3);
      var_dda431706a607d1a = 1;
    }

    if(!var_a0fc7d899d3386fb && now <= (eattacker.var_cca0c8973424675a[var_7c632e879fe5e94b] ?? 0) + var_151ee1feabe67fd3) {
      return false;
    }

    if(!var_a0fc7d899d3386fb && !var_dda431706a607d1a && now <= (level.ammo_mods[var_7c632e879fe5e94b].var_ee095d0f4c1a917e ?? 0) + (level.ammo_mods[var_7c632e879fe5e94b].var_1bef8601add71e65 ?? 0)) {
      return false;
    }
  }

  if(isDefined(level.ammo_mods[var_7c632e879fe5e94b].var_866744e27c70eb1c)) {
    if(![[level.ammo_mods[var_7c632e879fe5e94b].var_866744e27c70eb1c]]()) {
      return false;
    }
  }

  success = 0;
  var_c902cdef88e85750 = undefined;

  if(isDefined(level.ammo_mods[var_7c632e879fe5e94b].percentage)) {
    percentage = function_a0f300c9718efc08(eattacker, var_7c632e879fe5e94b);

    if(percentage == 1 || percentage >= randomfloat(1)) {
      success = 1;
    }
  } else if(isDefined(level.ammo_mods[var_7c632e879fe5e94b].var_7179b5b921ed30d0)) {
    success = function_e8ee689563f02f4e(var_7c632e879fe5e94b, eattacker, mod, sweapon);
  }

  if(!success) {
    return false;
  }

  weapon = sweapon;

  if(isDefined(currentweapon)) {
    weapon = currentweapon;
  }

  level.ammo_mods[var_7c632e879fe5e94b].var_ee095d0f4c1a917e = now;
  eattacker.var_cca0c8973424675a[var_7c632e879fe5e94b] = now;
  self.var_cca0c8973424675a[var_7c632e879fe5e94b] = now;

  if(var_bb1a55e72f9f1af && isDefined(einflictor)) {
    einflictor.var_68edc78ded613aaf = 1;
  }

  var_496ddc075f150eb2 = {
    #var_b121bc46582c97be: var_b121bc46582c97be, #var_b8f3721c1cf18fb7: var_b8f3721c1cf18fb7, #modelindex: modelindex, #shitloc: shitloc, #vpoint: vpoint, #sweapon: weapon, #mod: mod, #attacker: eattacker, #death: death
  };
  self thread[[level.ammo_mods[var_7c632e879fe5e94b].var_511d306b51d343a2]](var_496ddc075f150eb2);

  if(getdvarint(@ "hash_e742008972155619", 0)) {
    eattacker namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0("weap_ammo_mod_triggered", weapon.basename, 4);
  }

  sparams = spawnStruct();
  sparams.ammomod_name = var_7c632e879fe5e94b;
  sparams.var_6b85a8ba774528fb = 0;
  sparams.sweapon = weapon;
  sparams.victim = self;
  sparams.zombie = self;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier == 2) {
    sparams.var_6b85a8ba774528fb = 1;
  }

  eattacker callback::callback("ammomod_proc", sparams);

  if(isPlayer(eattacker)) {
    eattacker playlocalsound("uin_ammomod_proc_to_player_2d");
  }

  return true;
}

function private function_a0f300c9718efc08(eattacker, var_7c632e879fe5e94b) {
  percentage = 0;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(self.aisettings.var_eb0346702e39f265 || self.aicategory == "hvt" || self.aicategory == "boss") {
    return percentage;
  }

  if(ai_tier == 3) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_fc017b4ab1759c43")) {
      var_da3ccdca6a3dd542 = eattacker utility::callsharedfunc(#"zombie", #"hash_fc017b4ab1759c43", var_7c632e879fe5e94b);

      if(var_da3ccdca6a3dd542 > 0) {
        var_9f36d9cb87ba50d3 = 1;
        percentage = var_da3ccdca6a3dd542;
      }
    }
  } else if(ai_tier == 2) {
    var_9f36d9cb87ba50d3 = 1;
    percentage = level.ammo_mods[var_7c632e879fe5e94b].var_a408648e01b65b6;

    if(utility::issharedfuncdefined(#"zombie", #"hash_cdf6ce9b64729ea3")) {
      var_a3e31d9c9d0c8ca6 = eattacker utility::callsharedfunc(#"zombie", #"hash_cdf6ce9b64729ea3", var_7c632e879fe5e94b);

      if(var_a3e31d9c9d0c8ca6 > 0) {
        percentage = var_a3e31d9c9d0c8ca6;
      }
    }
  } else {
    var_9f36d9cb87ba50d3 = 1;
    percentage = level.ammo_mods[var_7c632e879fe5e94b].percentage;

    if(utility::issharedfuncdefined(#"zombie", #"hash_e895853edab9ed9b")) {
      var_b1540e6cadebd70a = eattacker utility::callsharedfunc(#"zombie", #"hash_e895853edab9ed9b", var_7c632e879fe5e94b);

      if(var_b1540e6cadebd70a > 0) {
        percentage = var_b1540e6cadebd70a;
      }
    }
  }

  if(!var_9f36d9cb87ba50d3) {
    return percentage;
  }

  if(isDefined(level.var_79df1e78af004c4f[var_7c632e879fe5e94b])) {
    if(level.var_79df1e78af004c4f[var_7c632e879fe5e94b] < percentage) {
      percentage = level.var_79df1e78af004c4f[var_7c632e879fe5e94b];
    }
  }

  if(isDefined(eattacker.var_88cc283ee5d29498)) {
    percentage = eattacker.var_88cc283ee5d29498;
  }

  if(self.aicategory) {
    switch (self.aicategory) {
      case #"hash_84fcf5e68d7230b2":
        var_7cfe780352cfdb0 = eattacker.var_21b6849991ff8d5d;
        break;
      case #"hash_8c089e813083e510":
        var_7cfe780352cfdb0 = eattacker.var_1db20ec8603de2ad;
        break;
      case #"hash_7b0e2f2ed84f34":
        var_7cfe780352cfdb0 = eattacker.var_3c03e691e10ab42d;
        break;
    }

    if(isDefined(var_7cfe780352cfdb0)) {
      percentage = var_7cfe780352cfdb0;
    }
  }

  var_a81f0db7e41abe6d = getdvarfloat(@ "hash_46a29d9f01b6b83d", 0);

  if(var_a81f0db7e41abe6d > 0) {
    percentage = var_a81f0db7e41abe6d;
  }

  return percentage;
}

function private function_e8ee689563f02f4e(var_7c632e879fe5e94b, einflictor, eattacker, mod, weaponobj) {
  ammomod = level.ammo_mods[var_7c632e879fe5e94b];

  if(!namespace_b1b5190508c19386::function_f6eb20ef6c541dc7(var_7c632e879fe5e94b)) {
    namespace_b1b5190508c19386::function_cf20746494aeaca8(var_7c632e879fe5e94b, ammomod.var_7179b5b921ed30d0, ammomod.var_cb00fad54c079ba4, ammomod.var_8df1a3050b00049c, ammomod.var_cb2cf8d54c37fda4);
    namespace_b1b5190508c19386::function_40685dcb08461e57(var_7c632e879fe5e94b, ammomod.var_3ff07e6eae94c01f, ammomod.var_303968efeee35d49, ammomod.var_da44a1b46cc4167c, ammomod.var_c2360f247b85895d, ammomod.var_2c24f5a4b1707e53);
  }

  if(namespace_b1b5190508c19386::accumulate(var_7c632e879fe5e94b, ammomod.var_4ff3d1c0f1c27a9d, einflictor, eattacker, mod, weaponobj)) {
    return true;
  }

  return false;
}

function add_ammo_mod_to_weapon(weapon, var_7c632e879fe5e94b, var_f0442a592867f98a = 1, var_1e454fb3d0388f95 = 1, var_c6d21939a7ac3b54 = 1) {
  if(!level.var_63141d9a04f77f16) {
    return weapon;
  }

  assert(isDefined(weapon), "<dev string:x48d>");

  if(function_93602b4237468711(weapon)) {
    return weapon;
  }

  if(isDefined(var_7c632e879fe5e94b)) {
    assert(isDefined(level.ammo_mods[var_7c632e879fe5e94b]), "<dev string:x4c8>" + var_7c632e879fe5e94b + "<dev string:x4d3>");

    if(!function_8f59fe6e051356ce(weapon)) {
      var_3658750b93cede69 = spawnStruct();
      var_3658750b93cede69.weapon = weapon getnoaltweapon();
      var_3658750b93cede69.ammomodname = var_7c632e879fe5e94b;
      var_3658750b93cede69.var_de99e1b8565cec68 = var_1e454fb3d0388f95;

      if(!isDefined(self.ammo_mod)) {
        self.ammo_mod = [];
      }

      self.ammo_mod[self.ammo_mod.size] = var_3658750b93cede69;
    } else {
      weapon = weapon getnoaltweapon();

      foreach(i, modstruct in self.ammo_mod) {
        if(modstruct.weapon == weapon) {
          var_3658750b93cede69 = modstruct;
          callback::callback("ammo_mod_removed", {
            #var_7c632e879fe5e94b: self.ammo_mod[i].ammomodname, #weapon: weapon, #player: self
          });

          if(level.ammo_mods[self.ammo_mod[i].ammomodname].var_b00b8e70b465b64e) {
            new_weapon = var_3658750b93cede69.weapon withoutattachment(level.ammo_mods[self.ammo_mod[i].ammomodname].var_b00b8e70b465b64e);
            self takeweapon(var_3658750b93cede69.weapon);
            self giveweapon(new_weapon);

            if(var_c6d21939a7ac3b54) {
              self switchtoweaponimmediate(new_weapon);
            }

            var_3658750b93cede69.weapon = new_weapon;
          }

          self.ammo_mod[i].ammomodname = var_7c632e879fe5e94b;
        }
      }
    }

    if(level.ammo_mods[var_7c632e879fe5e94b].var_b00b8e70b465b64e) {
      new_weapon = var_3658750b93cede69.weapon withattachment(level.ammo_mods[var_7c632e879fe5e94b].var_b00b8e70b465b64e);
      self takeweapon(var_3658750b93cede69.weapon);
      self giveweapon(new_weapon);

      if(var_c6d21939a7ac3b54) {
        self switchtoweaponimmediate(new_weapon);
      }

      var_3658750b93cede69.weapon = new_weapon;
    }

    params = spawnStruct();
    params.player = self;
    params.weapon = var_3658750b93cede69.weapon;
    params.var_7c632e879fe5e94b = var_7c632e879fe5e94b;
    callback::callback("ammo_mod_equipped", params);

    if(var_f0442a592867f98a) {
      function_eafaed136ccbb423(weapon);
    }

    self notify(#"hash_24304deec1fb5989");
    return var_3658750b93cede69.weapon;
  }

  return weapon;
}

function function_e6267ae500506234(weapon, var_f0442a592867f98a = 1) {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  assert(isDefined(weapon), "<dev string:x4ea>");
  weapon = weapon getnoaltweapon();
  var_5a2a4c223665c4a5 = weapon.var_1616e6fbba9a722d;

  foreach(i, var_3658750b93cede69 in self.ammo_mod) {
    if(var_3658750b93cede69.weapon == weapon) {
      callback::callback("ammo_mod_removed", {
        #var_7c632e879fe5e94b: self.ammo_mod[i].ammomodname, #weapon: weapon, #player: self
      });

      if(level.ammo_mods[self.ammo_mod[i].ammomodname].var_b00b8e70b465b64e) {
        new_weapon = var_3658750b93cede69.weapon withoutattachment(level.ammo_mods[self.ammo_mod[i].ammomodname].var_b00b8e70b465b64e);
        self takeweapon(var_3658750b93cede69.weapon);
        self giveweapon(new_weapon);
        self switchtoweaponimmediate(new_weapon);
      }

      self.ammo_mod = arrayremove(self.ammo_mod, self.ammo_mod[i]);
    }
  }

  if(var_f0442a592867f98a) {
    self setclientomnvar("ui_pap_current_ammomod", 0);
  }
}

function private function_19c65878a0db112b(params) {
  function_eafaed136ccbb423(params.weapon);
}

function function_eafaed136ccbb423(weapon = self getcurrentweapon()) {
  var_c6e6da633b83ab = undefined;
  var_5d25cddce6a69b5f = namespace_9d055687ffe7a8f4::function_87e071d9cdce86a7(weapon.basename);
  var_93ba52859ed5d2cc = var_5d25cddce6a69b5f ? "ui_" + var_5d25cddce6a69b5f + "_weapon_ammomod_zm" : "undefined";

  if(function_8f59fe6e051356ce(weapon)) {
    var_c6e6da633b83ab = get_ammo_mod_name(weapon);
  }

  if(hasomnvar(var_93ba52859ed5d2cc)) {
    if(var_c6e6da633b83ab) {
      self setclientomnvar(var_93ba52859ed5d2cc, level.ammo_mods[var_c6e6da633b83ab].id);
    } else {
      self setclientomnvar(var_93ba52859ed5d2cc, 0);
    }
  }

  if(self function_5c766d1d0140b86(o "ui_current_weapon_supports_ammo_mod")) {
    self setclientomnvar(o "ui_current_weapon_supports_ammo_mod", function_7bbc1db07694f31d(weapon));
  }

  if(self function_5c766d1d0140b86(o "ui_pap_current_ammomod")) {
    if(isDefined(var_c6e6da633b83ab)) {
      self setclientomnvar(o "ui_pap_current_ammomod", level.ammo_mods[var_c6e6da633b83ab].id ?? 0);
      return;
    }

    self setclientomnvar(o "ui_pap_current_ammomod", 0);
  }
}

function function_4ad3ce12e2cff7ca(params) {
  self.ammo_mod = [];
  self.var_cca0c8973424675a = [];

  foreach(key, v in level.ammo_mods) {
    self.var_cca0c8973424675a[key] = 0;
  }
}

function function_8dd917c7764df0aa(params) {
  function_eafaed136ccbb423(self.spawnweaponobj);
}

function function_64122808a8783ed(entity) {
  if(isDefined(entity) && (isPlayer(entity) || entity.var_e1faf11cc92f7c44)) {
    return true;
  }

  return false;
}

function function_93602b4237468711(weapon) {
  var_5a2a4c223665c4a5 = weapon.var_1616e6fbba9a722d;

  if(!level.var_63141d9a04f77f16) {
    return false;
  }

  return istrue(level.var_828dc68963e6f824[var_5a2a4c223665c4a5]);
}

function function_7bbc1db07694f31d(weapon) {
  if(function_93602b4237468711(weapon)) {
    return 0;
  }

  if(weapon::iskillstreakweapon(weapon)) {
    return 0;
  }

  if(weapon.ismelee && isDefined(level.var_c42dd935c4b19dde)) {
    return [[level.var_c42dd935c4b19dde]](weapon);
  }

  if(weapon::iswonderweapon(weapon)) {
    return 0;
  }

  return 1;
}

function function_65da2869fb7c8e08() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  self.var_cca0c8973424675a = [];

  foreach(key, v in level.ammo_mods) {
    self.var_cca0c8973424675a[key] = 0;
  }
}

function function_6975f9d247792a0e(var_7c632e879fe5e94b, archetype, var_b5a37532c4a162a8, var_619b827d8f50a2bf, var_e57f2c412810e148) {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  assert(isDefined(var_7c632e879fe5e94b), "<dev string:x52a>");
  assert(isDefined(archetype), "<dev string:x55e>");
  assert(isDefined(var_b5a37532c4a162a8), "<dev string:x597>");
  assert(isDefined(var_619b827d8f50a2bf), "<dev string:x5d5>");
  assert(isDefined(var_e57f2c412810e148), "<dev string:x619>");

  if(!isDefined(level.ammo_mods[var_7c632e879fe5e94b].var_b5a37532c4a162a8)) {
    level.ammo_mods[var_7c632e879fe5e94b].var_b5a37532c4a162a8 = [];
  }

  if(!isDefined(level.ammo_mods[var_7c632e879fe5e94b].var_619b827d8f50a2bf)) {
    level.ammo_mods[var_7c632e879fe5e94b].var_619b827d8f50a2bf = [];
  }

  if(!isDefined(level.ammo_mods[var_7c632e879fe5e94b].var_e57f2c412810e148)) {
    level.ammo_mods[var_7c632e879fe5e94b].var_e57f2c412810e148 = [];
  }

  level.ammo_mods[var_7c632e879fe5e94b].var_b5a37532c4a162a8[archetype] = var_b5a37532c4a162a8;
  level.ammo_mods[var_7c632e879fe5e94b].var_619b827d8f50a2bf[archetype] = var_619b827d8f50a2bf;
  level.ammo_mods[var_7c632e879fe5e94b].var_e57f2c412810e148[archetype] = var_e57f2c412810e148;
}

function function_a79c33384b443709(var_1e6451e203b5ece3) {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  level.var_828dc68963e6f824[var_1e6451e203b5ece3] = 1;
}

function function_8f59fe6e051356ce(w_current, inflictor = undefined) {
  if(!level.var_63141d9a04f77f16) {
    return false;
  }

  if(isPlayer(self) && function_4e8b25d4e8ae4e68(w_current)) {
    w_current = isDefined(inflictor.glgrenadeparent) ? inflictor.glgrenadeparent : self getcurrentweapon();
  }

  if(isPlayer(self) && isDefined(self.ammo_mod) && isDefined(w_current)) {
    var_c66d223021b64422 = w_current;

    if(w_current.isalternate) {
      var_c66d223021b64422 = w_current getnoaltweapon();
    }

    if(isarray(self.ammo_mod)) {
      foreach(var_3658750b93cede69 in self.ammo_mod) {
        if(var_3658750b93cede69.weapon == w_current || var_3658750b93cede69.weapon == var_c66d223021b64422) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_ba9b2ecd18bdbdd8(w_current, var_7c632e879fe5e94b) {
  if(!level.var_63141d9a04f77f16) {
    return false;
  }

  var_c66d223021b64422 = w_current;

  if(w_current.isalternate) {
    var_c66d223021b64422 = w_current getnoaltweapon();
  }

  foreach(var_3658750b93cede69 in self.ammo_mod) {
    if((var_3658750b93cede69.weapon == w_current || var_3658750b93cede69.weapon == var_c66d223021b64422) && var_3658750b93cede69.ammomodname == var_7c632e879fe5e94b) {
      return true;
    }
  }

  return false;
}

function function_7bc491013529196a(w_current, inflictor = undefined) {
  if(!level.var_63141d9a04f77f16) {
    return int(0);
  }

  if(function_4e8b25d4e8ae4e68(w_current)) {
    w_current = isDefined(inflictor.glgrenadeparent) ? inflictor.glgrenadeparent : self getcurrentweapon();
  }

  var_c66d223021b64422 = w_current;

  if(w_current.isalternate) {
    var_c66d223021b64422 = w_current getnoaltweapon();
  }

  if(self.ammo_mod.size > 0) {
    var_ab0e50a042eacab9 = arrayrandomize(self.ammo_mod);

    foreach(var_3658750b93cede69 in var_ab0e50a042eacab9) {
      if(var_3658750b93cede69.weapon == w_current || var_3658750b93cede69.weapon == var_c66d223021b64422) {
        ammomodname = var_3658750b93cede69.ammomodname;
        return level.ammo_mods[ammomodname].id;
      }
    }
  }

  return int(0);
}

function function_b174a7af5fbbf917(ammomod_name) {
  return level.var_b7d9d7926154819d.var_10a4d370d1a7eda1[ammomod_name].lootid;
}

function get_ammo_mod_name(w_current, inflictor = undefined) {
  if(!level.var_63141d9a04f77f16) {
    return "";
  }

  if(function_4e8b25d4e8ae4e68(w_current)) {
    w_current = isDefined(inflictor.glgrenadeparent) ? inflictor.glgrenadeparent : self getcurrentweapon();
  }

  var_c66d223021b64422 = w_current;

  if(w_current.isalternate) {
    var_c66d223021b64422 = w_current getnoaltweapon();
  }

  if(self.ammo_mod.size > 0) {
    var_ab0e50a042eacab9 = arrayrandomize(self.ammo_mod);

    foreach(var_3658750b93cede69 in var_ab0e50a042eacab9) {
      if(var_3658750b93cede69.weapon == w_current || var_3658750b93cede69.weapon == var_c66d223021b64422) {
        return var_3658750b93cede69.ammomodname;
      }
    }
  }

  return "";
}

function function_7fe70894ab337d3f(id) {
  if(!level.var_63141d9a04f77f16) {
    return "";
  }

  if(!isDefined(id) || id == 0) {
    return "";
  }

  foreach(var_7c632e879fe5e94b, ammo_mod in level.ammo_mods) {
    if(ammo_mod.id == id) {
      return var_7c632e879fe5e94b;
    }
  }

  return "";
}

function function_a0eaff256065cb6d(name) {
  if(!level.var_63141d9a04f77f16) {
    return 0;
  }

  if(!isDefined(name) || name == "") {
    return 0;
  }

  foreach(var_7c632e879fe5e94b, ammo_mod in level.ammo_mods) {
    if(name == var_7c632e879fe5e94b) {
      return ammo_mod.id;
    }
  }

  return 0;
}

function function_dee158d90e1f0ba3(weapon, itembundle, item) {
  if(function_7bbc1db07694f31d(weapon) && !function_ba9b2ecd18bdbdd8(weapon, itembundle.ammomodname)) {
    add_ammo_mod_to_weapon(weapon, itembundle.ammomodname);

    if(function_8f59fe6e051356ce(weapon)) {
      return (item.count - 1);
    }
  }

  return item.count;
}

function function_7ec17b1b91c4db2b(weapon, var_7bb0b04ebf0e3bd8 = 1) {
  if(function_8f59fe6e051356ce(weapon)) {
    if(level utility::flag("disable_ammo_mod_on_item_drop_copy")) {
      return;
    }

    if(var_7bb0b04ebf0e3bd8 && !function_c26130aeb3af0111(weapon)) {
      return;
    }

    oldammomod = get_ammo_mod_name(weapon);
    function_e6267ae500506234(weapon);
    return oldammomod;
  }
}

function function_c26130aeb3af0111(w_current) {
  if(!level.var_63141d9a04f77f16) {
    return 1;
  }

  var_c66d223021b64422 = w_current;

  if(w_current.isalternate) {
    var_c66d223021b64422 = w_current getnoaltweapon();
  }

  foreach(var_3658750b93cede69 in self.ammo_mod) {
    if(var_3658750b93cede69.weapon == w_current || var_3658750b93cede69.weapon == var_c66d223021b64422) {
      if(!isDefined(var_3658750b93cede69.var_de99e1b8565cec68)) {
        return 1;
      }

      return var_3658750b93cede69.var_de99e1b8565cec68;
    }
  }

  return 1;
}

function function_38b63fd4e8f3a71c() {
  assert(isDefined(level.var_b7d9d7926154819d), "<dev string:x65f>");
  var_9366bffa899d8c27 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1;
  assert(isDefined(var_9366bffa899d8c27), "<dev string:x68a>");
  assert(var_9366bffa899d8c27.size > 0, "<dev string:x6c4>");
  var_bd83a46ab9c8bfcd = utility::array_random(var_9366bffa899d8c27);
  return var_bd83a46ab9c8bfcd.ammomodname;
}

function function_34ce52ae51828b83() {
  if(getdvarfloat(@ "hash_46a29d9f01b6b83d", 0) > 0) {
    setDvar(@ "hash_46a29d9f01b6b83d", 0);
  } else {
    setDvar(@ "hash_46a29d9f01b6b83d", 0.99);
  }

  iprintlnbold("<dev string:x6f5>" + getdvarfloat(@ "hash_46a29d9f01b6b83d", 0));
}

function function_33bf9c5c7e04ccf5() {
  if(getdvarint(@ "hash_52dae5d17f82ce51", 0)) {
    setDvar(@ "hash_52dae5d17f82ce51", 0);
  } else {
    setDvar(@ "hash_52dae5d17f82ce51", 1);
  }

  iprintlnbold("<dev string:x718>" + getdvarint(@ "hash_52dae5d17f82ce51", 0));
}

function function_ee6b91383190e26() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player function_e6267ae500506234(currentweapon, 1);
  }
}

function function_339984fb1ad70ebd() {
  devgui::function_9082edeb5db93280("<dev string:x736>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x747>", "<dev string:x764>", &function_34ce52ae51828b83, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x779>", "<dev string:x793>", &function_33bf9c5c7e04ccf5, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7a2>", "<dev string:x7b2>", &function_ee6b91383190e26, 0);
  devgui::function_77df7fe7dd273e10();
}

# /