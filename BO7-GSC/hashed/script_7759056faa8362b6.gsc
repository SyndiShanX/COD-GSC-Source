/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7759056faa8362b6.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_5560f3066718e34c;
#using scripts\mp\health_overcharge.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\damage;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_5bd6b153ee68d4f9;

function private autoexec __init__system__() {
  system::register(#"hash_5a8be5e38d5ceb54", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_3beae08fc4af41ac();
}

function function_3beae08fc4af41ac() {
  utility::flag_wait("remote_robot_initialized");
  weaponname = utility::function_d0cb6b33aff40a94(#"remote_robot");

  if(!isDefined(weaponname)) {
    return;
  }

  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("remote_robot", weaponname, #"medium");
  utility::registersharedfunc(#"remote_robot", #"hash_aa8665ab99423597", &function_658e4b2c57f8127e);
  utility::registersharedfunc(#"remote_robot", #"hash_dc4fcbad159518e1", &function_fa29c99da99e3dbc);
  utility::registersharedfunc(#"remote_robot", #"hash_2e29256d840c1a5f", &function_3a8413c48dbf0c97);
  utility::registersharedfunc(#"remote_robot", #"hash_e955882301181a5a", &function_93e7a1d78da63745);
  utility::registersharedfunc(#"remote_robot", #"hash_faa2ffebcab9bda2", &function_5bdb5d4a11e9ea76);
  level._effect["portal_spawn"] = loadfxasset("vfx_t10_gameplay_zm_trials_machine_spawn");
  level.var_d91f744c9d0dc394 = level.killstreaksetups["remote_robot"].triggeredfunc;
  level.killstreaksetups["remote_robot"].triggeredfunc = &function_e10e96465b49057b;
  level.var_2794781b61e20ff4 = getnoentvolumearray("disallow_rr_area", #targetname);
}

function function_658e4b2c57f8127e(remote_robot, start_pos) {
  remote_robot endon(#"remote_robot_ended");
  level endon(#"game_ended");
  namespace_3b8461e49e1c492b::function_1050a266d4743956(1);
  var_94fabe6677ad003 = spawnscriptable("sat_zm_spawn_portal", start_pos + (0, 0, 50));
  var_94fabe6677ad003 setscriptablepartstate("portal", "on");
  remote_robot playerhide();
  wait 0.75;
  playFX(level._effect["portal_spawn"], start_pos);
  remote_robot playershow();
  wait 2;
  var_94fabe6677ad003 setscriptablepartstate("portal", "off");
  wait 4;
  var_94fabe6677ad003 freescriptable();
}

function function_fa29c99da99e3dbc() {
  self.var_b8a3eb3d2a1c3998 = 1;
  namespace_3b8461e49e1c492b::function_1050a266d4743956(0);
  val::set("remote_robot_ignore_me", "ignoreme", 1);

  if(isDefined(self.var_7fe167ac52a87d1f)) {
    thread function_95c3dc971c26c56b();
  }

  thread function_e386548b0ab21fb9(3, "remote_robot_ignore_me");
}

function function_3a8413c48dbf0c97(explosiondata) {
  damage = explosiondata.damagemax;
  damage_radius = explosiondata.radius;
  weapon = explosiondata.objweapon;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_cb64decee9ea8d1a = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty) ?? 100;
  var_518c65e5c8dc07b6 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", 1) ?? 100;
  var_8d2325a3c1b80415 = damage / var_518c65e5c8dc07b6;
  damage = int(var_cb64decee9ea8d1a * var_8d2325a3c1b80415);
  potentialtargets = getaiarrayinradius(self.origin, damage_radius) ?? [];

  foreach(target in potentialtargets) {
    if(!isai(target)) {
      continue;
    }

    if(!isalive(target)) {
      continue;
    }

    if(target zombie_utils::function_bf1464d09f4e4b40()) {
      continue;
    }

    if(target utility::ent_flag("scene_ent_playing_anim")) {
      continue;
    }

    target dodamage(damage, self.origin, self, self, "MOD_EXPLOSIVE", weapon, undefined, undefined, 1073741824);

    if(isalive(target)) {
      target zombie_stun::stun_ai(3);
    }
  }

  return true;
}

function private function_8f9f9a1061809b7a(params) {
  if(self.health > 0) {
    damage = params.idamage >= self.health ? self.health - 1 : params.idamage;
    var_ca02bfdd611a56f4 = self.health;
    damage::preplayerdamaged(params.einflictor, params.eattacker, self, damage, params.idflags, params.smeansofdeath, params.objweapon, params.vpoint, params.vdir, params.shitloc, 0, 0, #"none");
    damage::finishplayerdamagewrapper(params.einflictor, params.eattacker, damage, params.idflags, params.smeansofdeath, 0, params.objweapon, params.vpoint, params.vdir, params.shitloc, 0, 0, #"none", 1);
    damage::postplayerdamaged(params.einflictor, params.eattacker, self, damage, params.idflags, params.smeansofdeath, params.objweapon, params.vpoint, params.vdir, params.shitloc, 0, 0, #"none", 0, 0, var_ca02bfdd611a56f4);
    self.health = max(self.health, 1);
  }
}

function function_93e7a1d78da63745(attacker, damage, smeansofdeath, objweapon, inflictor) {
  if(attacker != self && isPlayer(attacker) && !player_utility::isenemy(attacker)) {
    return damage;
  }

  if(isDefined(attacker.aicategory) && !isagent(attacker)) {
    return damage;
  }

  if(attacker.subclass == "zombie_diana") {
    damage = damage > 50 ? 50 : damage;
  }

  if(val::get("ignoreme")) {
    damage = 0;
  }

  return damage;
}

function private function_e386548b0ab21fb9(time, str_id) {
  level endon(#"game_ended");
  wait time;

  if(isDefined(self)) {
    val::reset_all(str_id);
  }
}

function private function_e48e2a16bc05706d(var_e6eaf06d3a46fe9a) {
  if(!isDefined(var_e6eaf06d3a46fe9a.var_6828becb300b1c44)) {
    return;
  }

  primaryweaponindex = item_weapon::function_1464d1c9177c4934(var_e6eaf06d3a46fe9a.weaponobj);

  if(!isDefined(primaryweaponindex) || primaryweaponindex < 0 || primaryweaponindex >= self.primaryinventory.size) {
    return;
  }

  self.var_1a87a9e7cf39ff69[primaryweaponindex] = structcopy(var_e6eaf06d3a46fe9a.var_6828becb300b1c44, 1);
}

function private function_5bdb5d4a11e9ea76(respawnitems) {
  if(!isDefined(respawnitems)) {
    return;
  }

  thread function_81c65067d1e846e3("specialty_juggernog");
  thread function_81c65067d1e846e3("specialty_m_mod");
  thread function_81c65067d1e846e3("specialty_phd_flopper");

  if(!isDefined(self.a_saved_weapons)) {
    zm_utility::function_d47920bb0d5fa327("zmremoterobot");
    self.var_4cd620888eb0737d = 1;
  }

  weapon_utility::saveweaponstates();
  var_af4bf4e58bccb39 = {};
  var_af4bf4e58bccb39.lastweaponobj = self getcurrentweapon();
  var_af4bf4e58bccb39.var_1dada9372a229a6b = [];
  meleeoverrideweapon = self getweaponmeleeslot();
  weaplist = self getweaponslistprimaries();

  foreach(weap in weaplist) {
    if(weap.isalternate) {
      continue;
    }

    var_e6eaf06d3a46fe9a = {};
    var_e6eaf06d3a46fe9a.weaponobj = weap;
    var_e6eaf06d3a46fe9a.clipammo = self getweaponammoclip(weap);
    var_e6eaf06d3a46fe9a.stockammo = self getweaponammostock(weap);
    var_e6eaf06d3a46fe9a.var_31b84291bf81176d = self function_8eb1b5d840aac85d(weap);
    var_e6eaf06d3a46fe9a.ismeleeoverrideweapon = !isnullweapon(meleeoverrideweapon) && weap == meleeoverrideweapon;
    var_e6eaf06d3a46fe9a.var_6828becb300b1c44 = structcopy(item_weapon::function_92b8514cdacab7f9(weap), 1);
    altweapon = weap getaltweapon();

    if(!isnullweapon(altweapon)) {
      var_e6eaf06d3a46fe9a.altclipammo = self getweaponammoclip(altweapon);
      var_e6eaf06d3a46fe9a.altstockammo = self getweaponammostock(altweapon);
    }

    var_af4bf4e58bccb39.var_1dada9372a229a6b[var_af4bf4e58bccb39.var_1dada9372a229a6b.size] = var_e6eaf06d3a46fe9a;
  }

  if(var_af4bf4e58bccb39.lastweaponobj.isalternate) {
    var_af4bf4e58bccb39.lastweaponobj = var_af4bf4e58bccb39.lastweaponobj getnoaltweapon();
  }

  self.var_7fe167ac52a87d1f = var_af4bf4e58bccb39;
  currentweaponobj = self getcurrentweapon();

  if(currentweaponobj.isalternate) {
    currentweaponobj = currentweaponobj getnoaltweapon();
  }

  cacweapons = [];
  var_61ab6f371a1722fd = self.primaryweapons;

  foreach(weaponobj in var_61ab6f371a1722fd) {
    if(weaponobj.isalternate) {
      continue;
    }

    if(isDefined(self.var_cc1262e66dbb1c79) && issameweapon(weaponobj, self.var_cc1262e66dbb1c79, 1)) {
      continue;
    }

    if(weapon::iscacprimaryorsecondary(weaponobj) && !weapon::function_707f7162a89aa0e0(weaponobj) && !weapon::isbackuppistol(weaponobj)) {
      cacweapons[cacweapons.size] = weaponobj;
    }
  }

  primaryweaponobj = undefined;

  if(isDefined(self.lastcacweaponobj) && self hasweapon(self.lastcacweaponobj) && (!isDefined(self.var_cc1262e66dbb1c79) || self.lastcacweaponobj != self.var_cc1262e66dbb1c79)) {
    primaryweaponobj = self.lastcacweaponobj;
  } else if(weapon::iscacprimaryorsecondary(currentweaponobj) && (!isDefined(self.var_cc1262e66dbb1c79) || currentweaponobj != self.var_cc1262e66dbb1c79)) {
    primaryweaponobj = currentweaponobj;
  } else if(cacweapons.size > 0) {
    primaryweaponobj = cacweapons[0];
  }

  if(isundefinedweapon(primaryweaponobj)) {
    primaryweaponobj = level.defaultfist;
  }

  class::respawnitems_saveweapon(primaryweaponobj, "primary", respawnitems);
  secondaryweaponobj = undefined;

  foreach(weaponobj in cacweapons) {
    if(!issameweapon(weaponobj, primaryweaponobj, 1)) {
      secondaryweaponobj = weaponobj;
      break;
    }
  }

  if(isDefined(secondaryweaponobj)) {
    class::respawnitems_saveweapon(secondaryweaponobj, "secondary", respawnitems);
  }
}

function private function_60d90625d8d66bc2() {
  if(self.var_4cd620888eb0737d) {
    self.a_saved_weapons = undefined;
    self.var_4cd620888eb0737d = undefined;
  }
}

function private function_95c3dc971c26c56b() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"juggernaut_removed");
  waitframe();

  if(!isalive(self) || self.inlaststand || !isDefined(self.var_7fe167ac52a87d1f)) {
    self.var_7fe167ac52a87d1f = undefined;
    function_60d90625d8d66bc2();
    return;
  }

  var_af4bf4e58bccb39 = self.var_7fe167ac52a87d1f;

  foreach(var_e6eaf06d3a46fe9a in var_af4bf4e58bccb39.var_1dada9372a229a6b) {
    hasweapon = self hasweapon(var_e6eaf06d3a46fe9a.weaponobj);

    if(!hasweapon) {
      inventory_utility::_giveweapon(var_e6eaf06d3a46fe9a.weaponobj, undefined, undefined, 1, var_e6eaf06d3a46fe9a.var_31b84291bf81176d);
    }

    self setweaponammoclip(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.clipammo);
    self setweaponammostock(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.stockammo);
    altweapon = var_e6eaf06d3a46fe9a.weaponobj getaltweapon();

    if(!isnullweapon(altweapon)) {
      self setweaponammoclip(altweapon, var_e6eaf06d3a46fe9a.altclipammo);
      self setweaponammostock(altweapon, var_e6eaf06d3a46fe9a.altstockammo);
    }

    if(var_e6eaf06d3a46fe9a.ismeleeoverrideweapon) {
      self assignweaponmeleeslot(var_e6eaf06d3a46fe9a.weaponobj);
    }

    weapon::fixupplayerweapons(self, var_e6eaf06d3a46fe9a.weaponobj);
    function_e48e2a16bc05706d(var_e6eaf06d3a46fe9a);
  }

  if(isDefined(var_af4bf4e58bccb39.lastweaponobj) && self hasweapon(var_af4bf4e58bccb39.lastweaponobj)) {
    lastweaponobj = weapon_utility::restoreweaponstates(var_af4bf4e58bccb39.lastweaponobj);
    inventory_utility::_switchtoweaponimmediate(lastweaponobj);
  }

  item_weapon::function_f9f12ddfa1766b72();
  self.var_7fe167ac52a87d1f = undefined;
  function_60d90625d8d66bc2();
}

function function_e10e96465b49057b(streakinfo) {
  val::set("remote_robot_ignore_me", "ignoreme", 1);
  self.var_a84311e2c57646de = &function_8f9f9a1061809b7a;
  self.takedamage = 0;
  thread function_f766f124a7d80ab8();

  if(self.var_adc43141e2117c18 || self.var_e6e285922d86ab7f) {
    val::reset_all("remote_robot_ignore_me");
    return self[[level.var_d91f744c9d0dc394]](streakinfo);
  }

  start_pos = self.origin + (0, 0, 10);
  end_pos = start_pos + (0, 0, 800);
  trace_pos = physicstrace(start_pos, end_pos);

  if(distancesquared(trace_pos, end_pos) > 1) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"hash_2e0b77a71f30bcc");
    }

    val::reset_all("remote_robot_ignore_me");
    self.var_a84311e2c57646de = undefined;
    self.takedamage = 1;
    return 0;
  }

  if(isDefined(level.var_2794781b61e20ff4)) {
    foreach(trigger in level.var_2794781b61e20ff4) {
      if(self istouching(trigger)) {
        if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
          self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/cannot_be_used");
        }

        val::reset_all("remote_robot_ignore_me");
        self.var_a84311e2c57646de = undefined;
        self.takedamage = 1;
        return 0;
      }
    }
  }

  result = self[[level.var_d91f744c9d0dc394]](streakinfo);
  val::reset_all("remote_robot_ignore_me");

  if(!result) {
    self.var_a84311e2c57646de = undefined;
    self.takedamage = 1;
  }

  return result;
}

function private function_f766f124a7d80ab8() {
  self endon(#"hash_e79c65ea7a9cee2a");
  self endon(#"remote_robot_ended");
  self waittill(#"death_or_disconnect");
  self notify(#"remote_robot_ended");
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94(#"remote_robot");

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "remote_robot", sweapon);
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "remote_robot", victim);
  }
}

function function_81c65067d1e846e3(str_perk) {
  self endon(#"death_or_disconnect");

  if(!str_perk) {
    return;
  }

  if(!zombie_perks::has_perk(str_perk)) {
    return;
  }

  var_554891e1d9670449 = undefined;

  for(i = 0; i < self.perks_active.size; i++) {
    if(self.perks_active[i] == str_perk) {
      var_554891e1d9670449 = i;
      break;
    }
  }

  if(!isDefined(var_554891e1d9670449)) {
    return;
  }

  var_984ebb42c4a9a697 = isDefined(self.var_435e0d69c85c6949) && arraycontains(self.var_435e0d69c85c6949, str_perk);
  zombie_perks::take_perk(str_perk, 1);
  var_737a50c9a105dbd3 = isDefined(self.var_435e0d69c85c6949) && arraycontains(self.var_435e0d69c85c6949, str_perk);
  var_7b297e17d8615058 = var_984ebb42c4a9a697 && !var_737a50c9a105dbd3;
  self waittill(#"remote_robot_ended");
  zombie_perks::give_perk(str_perk, 0, 0, var_554891e1d9670449, var_7b297e17d8615058);

  if(var_554891e1d9670449 == 0 && self.perks_active[0] != str_perk) {
    var_a402ae1eb0bf0f34 = [str_perk];

    foreach(perk in self.perks_active) {
      if(perk != str_perk) {
        var_a402ae1eb0bf0f34[var_a402ae1eb0bf0f34.size] = perk;
      }
    }

    self.perks_active = var_a402ae1eb0bf0f34;
    zombie_perks::function_c11ba4bb3d0a676b();
  }
}