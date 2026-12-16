/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b10011ac07f7291.gsc
**********************************************/

#using script_2399696a9d953451;
#using scripts\mp\agents\agent_utils.gsc;
#using script_50689c1d9e3ef00a;
#using script_58e3e625f502a4f;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\hints;
#using scripts\common\scripted_widgets;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\ai_sentry_turret;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hostmigration;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\weapons;

#namespace namespace_49f5e05301c3fe38;

function function_6d64ceb4ab52eb6f(origin, angles, var_1362003ddc47a9db, var_50c0b58ee3d7d81c, var_804df1bc86f29ab2) {
  if(ob::nightmare()) {
    mech = dospawnaitype("sat_libra_mech", origin, angles, 1, 0, 1, 0, "team_two_hundred");
    mech function_9f8568ea6dff3b31(var_1362003ddc47a9db, var_50c0b58ee3d7d81c, var_804df1bc86f29ab2);
    mech val::set("mech_vals", "ignoreme", 1);
    mech.var_1b42fde5e2f63855 = 1;
  } else {
    mech = dospawnaitype("sat_libra_mech", origin, angles, 1, 0, 1, 0, "team_hundred_ninety_four");
    mech function_9f8568ea6dff3b31(var_1362003ddc47a9db, var_50c0b58ee3d7d81c, var_804df1bc86f29ab2);
    mech val::set("mech_vals", "ignoreme", 1);
  }

  return mech;
}

function function_9f8568ea6dff3b31(var_1362003ddc47a9db, var_50c0b58ee3d7d81c, var_804df1bc86f29ab2) {
  mech = self;
  function_ebd52091e8fbdc72();
  weapons::function_ef0cb557b1a93af9(self);
  mech.var_46f7fffc626f2e7b = 1;
  mech.var_d1b3f29a9c852576 = (0, 0, 120);
  mech.var_59354e9a25240953 = 0;
  mech.ignoreall = 1;
  mech.fixednode = 1;
  mech.goalradius = 256;
  mech.health = 15000;

  if(level.players.size >= 3) {
    mech.health *= 2;
  }

  if(ob::nightmare()) {
    if(level.players.size) {
      mech.health = 1800000 * level.players.size;
    } else {
      mech.health = 1800000;
    }
  }

  mech.maxhealth = mech.health;
  mech.var_2ffc71aa3aa17005 = 3000;
  mech.var_c04a82c41bae91dd = 0;
  mech.var_b73c033f1d73bd80 = 1;
  mech.var_c3c4d711e69d5ab9 = 1;
  origin = mech gettagorigin("tag_turret_attach");
  angles = mech gettagangles("tag_turret_attach");

  if(!ob::nightmare()) {
    self.var_e404556cbd0d36fd = &function_6582602a0f68fd95;
  } else {
    self.var_e404556cbd0d36fd = &function_786772134de85587;
  }

  var_f82fc21a9f5a3bd8 = self getentitynumber();
  var_44bb5e2d2f5251d7 = spawnStruct();
  var_44bb5e2d2f5251d7.origin = self.origin;
  var_44bb5e2d2f5251d7.angles = self.angles;
  self.aicategory = "boss";

  if(var_50c0b58ee3d7d81c === "rocket") {
    var_44bb5e2d2f5251d7.weaponinfo = "sat_mech_turret_rocket";
    var_cc68585d473df8c2 = turret_spawn(var_44bb5e2d2f5251d7, var_f82fc21a9f5a3bd8);
    var_cc68585d473df8c2.rocket = 1;
  } else if(var_50c0b58ee3d7d81c === "laser") {
    var_44bb5e2d2f5251d7.weaponinfo = "sat_mech_turret_laser";
    var_cc68585d473df8c2 = turret_spawn(var_44bb5e2d2f5251d7, var_f82fc21a9f5a3bd8);
    var_cc68585d473df8c2.laser = 1;
  } else {
    var_44bb5e2d2f5251d7.weaponinfo = "sat_mech_turret";
    var_cc68585d473df8c2 = turret_spawn(var_44bb5e2d2f5251d7, var_f82fc21a9f5a3bd8);
  }

  var_cc68585d473df8c2 linkTo(self, "tag_gunner2_flash", (0, 3, 0), (0, 0, 0));
  var_cc68585d473df8c2 function_cded708d34500200(mech);

  if(var_1362003ddc47a9db === "rocket") {
    var_44bb5e2d2f5251d7.weaponinfo = "sat_mech_turret_rocket";
    var_769b5f956f24d26b = turret_spawn(var_44bb5e2d2f5251d7, var_f82fc21a9f5a3bd8);
    var_769b5f956f24d26b.rocket = 1;
  } else if(var_1362003ddc47a9db === "laser") {
    var_44bb5e2d2f5251d7.weaponinfo = "sat_mech_turret_laser";
    var_769b5f956f24d26b = turret_spawn(var_44bb5e2d2f5251d7, var_f82fc21a9f5a3bd8);
    var_769b5f956f24d26b.laser = 1;
  } else {
    var_44bb5e2d2f5251d7.weaponinfo = "sat_mech_turret";
    var_769b5f956f24d26b = turret_spawn(var_44bb5e2d2f5251d7, var_f82fc21a9f5a3bd8);
  }

  var_769b5f956f24d26b linkTo(self, "tag_gunner1_flash1", (0, 3, 0), (0, 0, 0));
  var_769b5f956f24d26b function_cded708d34500200(mech);
  mech.var_cc68585d473df8c2 = var_cc68585d473df8c2;
  mech.var_769b5f956f24d26b = var_769b5f956f24d26b;
  mech thread function_226c4842238e2a93();
  mech thread function_8c62ee3a032b4b7();
  mech.var_69744639c4ce9f0 = istrue(var_804df1bc86f29ab2);
  toma_strike::function_3d12a331ff768e38(1);
  mech.grenades = [];
  mech.var_3d318b0c0212de69 = 0;
  mech.var_86ae674f9ec97d64 = [];
  level.var_e04c0425c57a325 = {};

  if(!ob::nightmare()) {
    level.var_e04c0425c57a325.health = mech.health;
    level.var_e04c0425c57a325.maxhealth = mech.maxhealth;
    mech namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
    mech namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  } else if(isDefined(level.var_e04c0425c57a325.health)) {} else {
    level.var_e04c0425c57a325.health = mech.health;
    level.var_e04c0425c57a325.maxhealth = mech.maxhealth;
    level.var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
    level.var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  }

  mech namespace_2bfee0fa87a9007a::function_e5f99734eba5a893();
  return mech;
}

function showhealthbar() {
  if(!ob::nightmare()) {
    foreach(player in level.players) {
      player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_libra_mech", level.var_e04c0425c57a325);
    }
  } else {
    foreach(player in level.players) {
      player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_nm_mech", level.var_e04c0425c57a325);
    }
  }

  utility::ent_flag_set("boss_bar_initialized");
}

function function_dcdb69dc09717b57(var_62e8c2676f7835ce) {
  self.var_dcdb69dc09717b57 = var_62e8c2676f7835ce;
}

function function_7fab323d73cd9077(var_5bb4914ea227874, notify_str) {
  self.var_1c6c290483197f94 = var_5bb4914ea227874;
  self.var_48a1ce658bbc7378 = notify_str;
}

function private function_cded708d34500200(mech) {
  if(self.laser) {
    thread function_c3fe9ad5bac4fcc0(mech);
    return;
  }

  if(self.rocket) {
    thread function_84a0e20fc14ca43d(mech);
    return;
  }

  thread function_53e9476032d6834b(mech);
}

function private function_6582602a0f68fd95(einflictor, attacker, idamage, idflags, damagetype, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  damage = 0;

  if(!self.invulnerable && self.health > 1) {
    if(isPlayer(attacker)) {
      explosivedamage = damagetype == "MOD_EXPLOSIVE" || damagetype == "MOD_PROJECTILE" || damagetype == "MOD_PROJECTILE_SPLASH" || damagetype == "MOD_GRENADE_SPLASH" || damagetype == "MOD_IMPACT" || damagetype == "MOD_GRENADE" || damagetype == "MOD_SPECIAL_KILL";
      damage = idamage;

      if(isDefined(self.var_dcdb69dc09717b57)) {
        if(!explosivedamage) {
          damage = self.var_dcdb69dc09717b57;
          attacker thread function_c752a8feda203741();
        } else {
          damage = function_86b186b259920cfb(idamage, damagetype, sweapon.basename);
        }
      }
    }
  }

  var_1776479b2b5a7f2c = 1;

  if(isDefined(self.var_1c6c290483197f94)) {
    var_1776479b2b5a7f2c = int(self.maxhealth * self.var_1c6c290483197f94);
  }

  if(self.health - damage < var_1776479b2b5a7f2c) {
    damage = self.health - var_1776479b2b5a7f2c;
  }

  if(damage > 0 && mp_agent_damage::function_e257c518b45c4dbb()) {
    var_d40e25796067f9fe = self.origin + (0, 0, 180);
    mp_agent_damage::function_eb8ba16055d6da7c(attacker, self, shitloc, damagetype, sweapon, damage, var_d40e25796067f9fe, 0, undefined, 0, 0);
  }

  if(damage >= 0.05 * self.maxhealth) {
    function_ffbefdae81dce3e7(attacker);
    thread function_97ac63bbb364f618(attacker);
  }

  function_7b034e113ba9db30(self.health - damage);
  return damage;
}

function private function_7b034e113ba9db30(newhealth) {
  mech = self;

  if(isDefined(mech.var_1c6c290483197f94) && isDefined(mech.var_48a1ce658bbc7378)) {
    var_c87d1d0c83eabe76 = int(mech.maxhealth * mech.var_1c6c290483197f94);

    if(newhealth <= var_c87d1d0c83eabe76) {
      mech notify(mech.var_48a1ce658bbc7378);
    }
  }

  if(newhealth > 1) {
    var_35069c22d08b1f24 = newhealth / mech.maxhealth;
    mech notify(#"health_pct", var_35069c22d08b1f24);
  } else if(!mech.disabled) {
    mech thread function_44f88a399bba3744();
  }

  mech function_68eb2f3b0a8d487b(newhealth);
}

function private function_68eb2f3b0a8d487b(newhealth) {
  level.var_e04c0425c57a325.health = newhealth;
  level.var_e04c0425c57a325.maxhealth = self.maxhealth;
  level callback::callback("on_boss_progress_updated", level.var_e04c0425c57a325);
}

function function_ffbefdae81dce3e7(target) {
  if(function_59fb39487166f319(target)) {
    self.focustarget = target;
    self notify(#"hash_90d0f73e9ebc8f82");
    thread function_f1a498f50248fd3a(target);
  }
}

function private function_1f3bcbad330ca671() {
  self.focustarget = undefined;
}

function private function_f1a498f50248fd3a(target) {
  self notify(#"hash_91501c7bdfee0a4");
  self endon(#"hash_91501c7bdfee0a4");
  self endon(#"death");
  self endon(#"disabled");
  endtime = gettime() + utility::function_4b74c15943231980(3);

  while(endtime > gettime() && function_59fb39487166f319(target)) {
    wait 0.5;
  }

  if(self.focustarget === target) {
    function_1f3bcbad330ca671();
  }
}

function immune_feedback_complete(player) {
  if(player) {
    player.var_a57f51cb009999c = 0;
  }
}

function function_c752a8feda203741() {
  if(!self.var_a57f51cb009999c) {
    self.var_a57f51cb009999c = 1;
    hints::function_877f39954b831832("bullets_cant_damage", &"sat_wc/mech_damage_immune", 2);
    thread utility::delaythreadendon(5, ["death_or_disconnect", "immune_feedback_complete"], &immune_feedback_complete, self);
  }
}

function function_44f88a399bba3744() {
  mech = self;
  mech.var_69744639c4ce9f0 = 0;
  mech.var_769b5f956f24d26b notify(#"stop");
  mech.var_cc68585d473df8c2 notify(#"stop");
  mech notify(#"hash_5588a9fdca62f361");
  weapons::function_d5eafafe8f6a97bf(self);
  mech.var_769b5f956f24d26b stopbarrelspin();
  mech function_51103bbed4297d06(0);
  mech function_b61001a6d1d4412b(1);
  mech.disabled = 1;
  mech utility::ent_flag_set("disabled");
  mech notify(#"disabled");

  if(!mech.disabledstate) {
    mech.disabledstate = 1;
  }

  mech asmsetstate("libra_mech", "disabled_0" + mech.disabledstate);

  if(!ob::nightmare()) {
    foreach(player in level.players) {
      player ob_story_mission_utils::function_5a707116af438c92();
    }
  }

  playFXOnTag(utility::getfx("vfx_sat_wc_libra_mech_stunned_upper"), mech, "tag_turret_attach");
}

function function_ccda665fb3bc2582() {
  self notify(#"death");
  self.var_cc68585d473df8c2 delete();
  self.var_769b5f956f24d26b delete();
  agent_utils::despawnagent();
}

function function_c5e63fdb63bf7f14() {
  self notify(#"death");

  if(self.var_cc68585d473df8c2) {
    self.var_cc68585d473df8c2 delete();
  }

  if(self.var_769b5f956f24d26b) {
    self.var_769b5f956f24d26b delete();
  }

  agent_utils::despawnagent();
}

function function_66ae5e7a54c95b37() {
  self.var_769b5f956f24d26b turretfiredisable();
  self.var_769b5f956f24d26b.disabled = 1;
}

function function_679bfd7407402152() {
  self.var_769b5f956f24d26b turretfireenable();
  self.var_769b5f956f24d26b.disabled = undefined;
}

function function_2c974c80f565eb6a() {
  self.var_cc68585d473df8c2 turretfiredisable();
  self.var_cc68585d473df8c2.disabled = 1;
}

function function_7ffb938bb92ed685() {
  self.var_cc68585d473df8c2 turretfireenable();
  self.var_cc68585d473df8c2.disabled = undefined;
}

function function_d55b8791c0914326() {
  self.var_69744639c4ce9f0 = undefined;
}

function function_9f8a59a3fc229213() {
  self.var_69744639c4ce9f0 = 1;
}

function private function_97ac63bbb364f618(target) {
  self endon(#"death");
  var_b7e636e1a1044527 = [(14, -44, 60), (14, 44, 60)];
  index = 0;
  targetpos = target.origin;

  if(distance2dsquared(targetpos, self.origin) < 44100) {
    targetpos = self.origin + vectorNormalize(targetpos - self.origin) * 210;
  }

  wait 0.3;
  marker = marker(targetpos);
  angle = randomfloat(360);

  for(i = 0; i < 3; i++) {
    var_e3d7c56f21e0093a = self gettagorigin("tag_turret_attach");
    var_84a7b34ab3afa838 = (0, self.var_59354e9a25240953 + 90, 0);
    var_9f8f66c22e8e887c = coordtransform(var_b7e636e1a1044527[index], var_e3d7c56f21e0093a, var_84a7b34ab3afa838);
    index = (index + 1) % 2;
    playFX(level._effect["mech_mortar_launch"], var_9f8f66c22e8e887c);
    thread function_c9f1d064e27aa048(targetpos, angle, marker);
    angle += 120;

    if(getdvarint(@ "hash_16ff13e5e454f2b0", 0)) {
      sphere(var_9f8f66c22e8e887c, 30, (0, 1, 0), 0, int(20000 / getframeduration()));
    }

    wait 0.5;
  }
}

function private function_c9f1d064e27aa048(targetpos, angle, marker) {
  self endon(#"death");
  var_7dae7f8ea43ba5c8 = (0, 0, -1 * getdvarfloat(@ "bg_gravity"));
  var_a6614410e9346630 = cos(angle);
  var_a6614510e9346863 = sin(angle);
  var_39ea0250a47bf6c9 = vectornormalize2((var_a6614410e9346630, var_a6614510e9346863, 0)) * 100;
  var_8cc686012ff8bdd9 = targetpos + var_39ea0250a47bf6c9;

  if(getdvarint(@ "hash_16ff13e5e454f2b0", 0)) {
    sphere(var_8cc686012ff8bdd9, 150, (0, 0, 1), 0, int(20000 / getframeduration()));
  }

  delay = getdvarint(@ "hash_dee97f78643918b5", 2);
  wait delay;
  grenade = self function_b3c3716e2fedee4b(var_8cc686012ff8bdd9 + (0, 0, 3000), var_8cc686012ff8bdd9, 500, 0);
  grenade.angles = (-90, 0, 0);
  self.var_3d318b0c0212de69++;
  self.grenades[self.grenades.size] = grenade;
  self notify(#"mortar_launch");
  self playSound("evt_mech_boss_mortar_launch");
  grenade waittill(#"missile_stuck", stuckto);
  marker notify(#"mortar_landed");
  grenade function_9abb93dbeaa381f1(grenade.origin, grenade.angles, self);

  if(isDefined(self.var_3d318b0c0212de69)) {
    self.var_3d318b0c0212de69--;
  }
}

function private function_9abb93dbeaa381f1(groundexplodepos, var_1e4591e5c045a586, owner) {
  level endon(#"game_ended");
  var_1ab7db68120283ff = spawn("script_model", groundexplodepos);
  var_1ab7db68120283ff.angles = var_1e4591e5c045a586;
  var_1ab7db68120283ff.owner = owner;
  var_1ab7db68120283ff.starttime = 0;
  var_1ab7db68120283ff setModel("ks_toma_strike_cluster_sat_ob_mech");
  explodepart = "explode_large";
  var_1ab7db68120283ff setscriptablepartstate(explodepart, "active", 1);

  if(isDefined(self.explodeent)) {
    self.explodeent delete();
  }

  if(isDefined(owner.grenades)) {
    owner.grenades = arrayremove(owner.grenades, self);
  }

  self notify(#"exploded");
  self delete();
  hostmigration::function_e4966571d4968fe9(3);
  var_1ab7db68120283ff delete();
}

function private marker(markerorigin) {
  owner = self;
  marker = spawn("script_model", markerorigin);
  marker setModel("sat_ob_machete_attack_marker");
  marker.objidnum = 0;

  if(utility::issharedfuncdefined(#"game", #"requestobjectiveid")) {
    marker.objidnum = [[utility::getsharedfunc(#"game", #"requestobjectiveid")]](99);
  }

  objidpoolmanager::function_e4d6a71507372662(marker.objidnum, 0);
  marker.icon = "hud_icon_killstreak_tomastrike";
  marker setotherent(owner);

  if(getdvarint(@ "hash_16ff13e5e454f2b0", 0)) {
    cylinder(markerorigin + (0, 0, -12), markerorigin + (0, 0, 24), 256, (1, 0, 0), 0, int(20000 / getframeduration()));
  }

  owner.var_e8196b1de7e7b7dd = markerorigin;
  self notify(#"marker_placed");
  marker thread function_ed4e46b6e22a994b();
  return marker;
}

function private function_ed4e46b6e22a994b() {
  self endon(#"death");
  self setscriptablepartstate("target", "on", 0);
  utility::waittill_any_timeout(5, "mortar_landed", "mech_landed");

  if(isDefined(self)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.objidnum);
    }

    self delete();
  }
}

function function_59fb39487166f319(target) {
  if(isalive(target) && isPlayer(target) && target.sessionstate == "playing" && !target.inlaststand) {
    if(!target utility::isusingremote()) {
      if(!target ai::get_ignoreme()) {
        return true;
      }

      if(isingodmode(target)) {
        return true;
      }
    }
  }

  return false;
}

function private function_226c4842238e2a93() {
  self endon(#"death");
  var_ff8fdb33fb45d343 = -1;
  self.var_76593250a908528e = undefined;

  while(true) {
    if(function_59fb39487166f319(self.focustarget)) {
      self.var_76593250a908528e = self.focustarget;
    } else if(!function_59fb39487166f319(self.var_76593250a908528e) || gettime() >= var_ff8fdb33fb45d343) {
      self.var_76593250a908528e = function_2105f5e71766e0c8();
      var_ff8fdb33fb45d343 = gettime() + 8000;
    }

    waitframe();
  }
}

function private function_51103bbed4297d06(yaw) {
  self.var_59354e9a25240953 = angleclamp180(yaw);
  self function_af99635258e79543(self.var_59354e9a25240953);
}

function function_8c62ee3a032b4b7() {
  self endon(#"death");
  self endon(#"disabled");
  self endon(#"hash_b93d1e95d4b48ceb");

  while(true) {
    if(function_59fb39487166f319(self.var_76593250a908528e)) {
      var_cb6de2fade2f67d5 = vectortoyaw(self.var_76593250a908528e.origin - self.origin);
      yaw = var_cb6de2fade2f67d5 - self.angles[1];
      function_51103bbed4297d06(yaw);
    }

    waitframe();
  }
}

function private function_2105f5e71766e0c8() {
  target = undefined;
  var_13b0b7d526fc8ab1 = -1;

  foreach(player in level.players) {
    if(function_59fb39487166f319(player)) {
      distsq = distance2dsquared(player.origin, self.origin);

      if(distsq < var_13b0b7d526fc8ab1 || var_13b0b7d526fc8ab1 == -1) {
        var_13b0b7d526fc8ab1 = distsq;
        target = player;
      }
    }
  }

  return target;
}

function private turret_spawn(turretstruct, var_b172bab8389c0589) {
  turret = spawnturret("misc_turret", turretstruct.origin, turretstruct.weaponinfo);
  turret.weaponinfo = turretstruct.weaponinfo;
  turret.angles = turretstruct.angles;
  turret.var_1b42fde5e2f63855 = 1;

  if(!ob::nightmare()) {
    turret.health = 15000;
    turret.maxhealth = 15000;
  } else {
    turret.health = 1800000 * level.players.size;
    turret.maxhealth = 1800000 * level.players.size;
  }

  turret.ammocount = undefined;
  turret.timeout = undefined;
  turret.momentum = 0;
  turret.heatlevel = 0;
  turret.overheated = 0;
  turret.cooldownwaittime = 0.1;
  turret.sentrytype = "ai_sentry_turret";

  if(! &ob::nightmare) {
    turret.team = "team_hundred_ninety_four";
    turret.owningteam = "team_hundred_ninety_four";
  } else {
    turret.team = "team_two_hundred";
    turret.owningteam = "team_two_hundred";
  }

  turret.var_b172bab8389c0589 = var_b172bab8389c0589;
  turret setModel("tag_turret_mech");
  turret setturretteam(turret.owningteam);
  turret setCanDamage(0);
  turret makeunusable();
  turret setnodeploy(1);
  turret setdefaultdroppitch(0);
  turret setautorotationdelay(0.5);
  turret maketurretinoperable();
  turret setleftarc(5);
  turret setrightarc(5);
  turret setbottomarc(90);
  turret settoparc(0);
  turret thread ai_sentry_turret::function_a99c369d4ea722b1();
  turret.turreton = 1;
  turret setmode("sentry");
  return turret;
}

function private function_53e9476032d6834b(mech) {
  self endon(#"death", #"stop");
  mech endon(#"death");
  minshots = 40;
  maxshots = 60;
  firetime = 0.2;
  pause = 1;

  while(true) {
    if(self.turreton && !self.disabled && ai_sentry_turret::turret_isvalidtarget(mech.var_76593250a908528e)) {
      self settargetentity(mech.var_76593250a908528e);
      self laseron();
      self startbarrelspin();
      wait 3;
      numshots = randomintrange(minshots, maxshots + 1);

      for(i = 0; i < numshots; i++) {
        self shootturret("tag_flash");
        function_cf30a4de5c104e4f(mech, "gun_muzzle_flash");
        wait firetime;
      }

      hostmigration::function_e4966571d4968fe9(pause);
      self laseroff();
      self stopbarrelspin();
      wait 2;
    }

    waitframe();
  }
}

function private function_84a0e20fc14ca43d(mech) {
  self endon(#"death", #"stop");
  mech endon(#"death");
  firedelay = 1;
  pause = 4;
  notifytime = 2;
  numshots = 4;
  widget_struct = {
    #param: "EnemyAttackIndicator"};
  fields = [];
  fields["show_distance"] = 0;
  wait firedelay;

  while(true) {
    if(self.turreton && !self.disabled) {
      foreach(player in level.players) {
        level thread utility::play_sound_in_space("mechboss_missile_locked", player.origin);
      }

      wait notifytime;
      var_c127d6dcc18f3fe5 = [];

      foreach(player in level.players) {
        if(function_59fb39487166f319(player)) {
          var_c127d6dcc18f3fe5[var_c127d6dcc18f3fe5.size] = player;
        }
      }

      if(var_c127d6dcc18f3fe5.size > 0) {
        for(i = 0; i < numshots; i++) {
          if(i < var_c127d6dcc18f3fe5.size) {
            missiletarget = var_c127d6dcc18f3fe5[i];
          } else {
            missiletarget = var_c127d6dcc18f3fe5[randomintrange(0, var_c127d6dcc18f3fe5.size)];
          }

          if(function_59fb39487166f319(missiletarget)) {
            self settargetentity(missiletarget);
            self function_6768c7394f47f84f(1);
            missile = self shootturret("tag_flash");
            function_cf30a4de5c104e4f(mech, "missile_muzzle_flash");
            missile setCanDamage(1);
            missile.health = 1;
            missiletarget scripted_widgets::anchored_add(missile, "MissileWarning", "scripted_widget_generic_in_world_marker_indicator_mp_sat_ob", "scripted_widget_anchor_in_world_marker_clamped_only_mp_sat_ob", widget_struct);
            missiletarget scripted_widgets::function_f67a7797f3301a25(missile, "MissileWarning", fields);
            wait firedelay;
          }
        }
      }

      hostmigration::function_e4966571d4968fe9(pause);
    }

    waitframe();
  }
}

function private function_c3fe9ad5bac4fcc0(mech) {
  self endon(#"death", #"stop");
  mech endon(#"death");
  minshots = 12;
  maxshots = 15;
  firetime = 0.2;
  pause = 3;

  while(true) {
    while(self.turreton && !self.disabled && ai_sentry_turret::turret_isvalidtarget(mech.var_76593250a908528e)) {
      self settargetentity(mech.var_76593250a908528e);
      wait 2;
      numshots = randomintrange(minshots, maxshots + 1);

      for(i = 0; i < numshots; i++) {
        self shootturret("tag_flash");
        function_cf30a4de5c104e4f(mech, "laser_muzzle_flash");
        wait firetime;
      }

      hostmigration::function_e4966571d4968fe9(pause);
    }

    waitframe();
  }
}

function private function_cf30a4de5c104e4f(mech, part) {
  if(self.var_32159bb7169a2eab === 1) {
    self.var_32159bb7169a2eab = 0;
    state = "fire";
  } else {
    self.var_32159bb7169a2eab = 1;
    state = "fire2";
  }

  mech setscriptablepartstate(part, state);
}

function function_3cc8731d810f2b1a(centerorigin) {
  self endon(#"death");
  mech = self;
  mech.var_cbbaa03e3d35a64c = mech.var_69744639c4ce9f0;
  mech.var_69744639c4ce9f0 = 0;
  mech.var_769b5f956f24d26b.turreton = 0;
  mech.var_cc68585d473df8c2.turreton = 0;
  mech.var_76593250a908528e = undefined;
  mech notify(#"hash_b93d1e95d4b48ceb");

  if(!ob::nightmare()) {
    mech function_b61001a6d1d4412b(1);
    mech thread function_d0221b71e077980();
  }

  mech.focustarget = undefined;
  mech.var_3cc8731d810f2b1a = 1;
  mech.var_aa3cf41f66a0769 = centerorigin;
  mech function_51103bbed4297d06(0);
  mech clearpath();
  mech pausepath(0);
  mech thread function_6a7f0a791650c958(centerorigin);
  mech waittill(#"jumpfinished");
  mech.var_3cc8731d810f2b1a = undefined;

  if(!ob::nightmare()) {
    mech function_b61001a6d1d4412b(0);
  }

  mech forceteleport(centerorigin, mech.angles);
  mech.var_69744639c4ce9f0 = mech.var_cbbaa03e3d35a64c;
}

function private function_6a7f0a791650c958(centerorigin) {
  self endon(#"death");
  wait 1;
  marker = marker(centerorigin);
  utility::waittill_any_timeout(1, "jumpfinished", "landed");
  marker notify(#"mech_landed");
}

function function_be370ee8d86e6772(targetorigin) {
  self endon(#"death");
  mech = self;
  mech notify(#"hash_5588a9fdca62f361");
  mech.var_cbbaa03e3d35a64c = mech.var_69744639c4ce9f0;
  mech.var_69744639c4ce9f0 = 0;
  mech.allowpain = 1;
  mech.var_769b5f956f24d26b stopbarrelspin();
  targetangles = vectortoangles(vectorNormalize(mech.origin - targetorigin));
  mech function_b61001a6d1d4412b(1);
  mech thread function_d0221b71e077980();
  mech.var_be370ee8d86e6772 = 1;
  mech.var_aa3cf41f66a0769 = targetorigin;
  mech.var_21cbe54bf8835bf7 = targetangles;
  mech function_51103bbed4297d06(0);
  mech clearpath();
  mech waittill(#"jumpfinished");
  mech.var_be370ee8d86e6772 = undefined;
  mech forceteleport(targetorigin, targetangles);
  mech setgoalpos(targetorigin);
  mech function_b61001a6d1d4412b(0);
  waitframe();

  if(!self.var_769b5f956f24d26b.disabled) {
    self.var_769b5f956f24d26b.turreton = 1;
  }

  if(!self.var_cc68585d473df8c2.disabled) {
    self.var_cc68585d473df8c2.turreton = 1;
  }

  mech.var_69744639c4ce9f0 = mech.var_cbbaa03e3d35a64c;
  mech.var_cbbaa03e3d35a64c = undefined;
  mech thread function_8c62ee3a032b4b7();
  wait 0.5;
  mech resumepath();
}

function private function_d0221b71e077980() {
  self endon(#"death");
  utility::waittill_any("jumpfinished", "landed");
  function_b61001a6d1d4412b(0);
}

function function_1f05f85c6d5cc5fd() {
  self endon(#"death");
  self endon(#"stop_repulsor");
  level endon(#"hash_5fa4f4757407e27a");
  thread function_dce89f8718800d74();

  while(true) {
    foreach(p in level.players) {
      dist = distance(p.origin, self.origin);
      var_d9022bf18ec54277 = (self.origin[0], self.origin[1], min(self.origin[2] - 50, p.origin[2] - 50));

      if(dist <= 300) {
        if(!p.var_d2cea803b83559dc) {
          self notify(#"hash_d2756124a932b5ed");
          var_98f2a9b4f05da5b6 = 1 / dist;
          var_76e520f1481d076f = vectorNormalize(p.origin - var_d9022bf18ec54277);
          var_76e520f1481d076f *= clamp(var_98f2a9b4f05da5b6 * 300 * 50, 0, 100);
          p.var_d2cea803b83559dc = 1;
          p pushplayervector(var_76e520f1481d076f, 1);
          p dodamage(10, self.origin, self, undefined, "MOD_ELEMENTAL_ELEC");
          level notify(#"hash_d0299a4b812a77cb");
          damage = var_98f2a9b4f05da5b6 * 50;
        }

        continue;
      }

      if(p.var_d2cea803b83559dc) {
        p.var_d2cea803b83559dc = undefined;
        p pushplayervector((0, 0, 0), 1);
      }
    }

    if(!ob::nightmare()) {
      ais = getaiarrayinradius(self.origin, 300);

      foreach(ai in ais) {
        if(ai != self && abs(ai.origin[2] - self.origin[2]) < 80) {
          ai kill();
        }
      }
    } else {
      ais = getaiarrayinradius(self.origin, 96);

      foreach(ai in ais) {
        if(ai != self && abs(ai.origin[2] - self.origin[2]) < 80) {
          playFX(level._effect["enemy_vfx"], ai.origin + (0, 0, 32));
          ai agent_utils::despawnagent();
        }
      }
    }

    waitframe();
  }
}

function private function_dce89f8718800d74() {
  self endon(#"stop_repulsor");

  while(true) {
    self waittill(#"hash_d2756124a932b5ed");
    playFX(level._effect["mech_repulsor"], self.origin + (0, 0, 50));
    wait 1;
  }
}

function function_96c39e4482dfe299() {
  self notify(#"stop_repulsor");

  foreach(player in level.players) {
    if(player.var_d2cea803b83559dc) {
      player pushplayervector((0, 0, 0));
      player.var_d2cea803b83559dc = 0;
    }
  }
}

function private function_69b8bfd6457a7eea(var_76e520f1481d076f, fade_time) {
  self endon(#"death");
  self notify(#"hash_f86654559bea2cc3");
  self endon(#"hash_f86654559bea2cc3");
  curtime = gettime();
  endtime = curtime + utility::function_4b74c15943231980(fade_time);

  while(curtime <= endtime) {
    waitframe();
    curtime = gettime();
    var_c179abc322eb74b6 = (endtime - curtime) / utility::function_4b74c15943231980(fade_time);
    self pushplayervector(var_76e520f1481d076f * var_c179abc322eb74b6);
  }

  self pushplayervector((0, 0, 0));
  self.var_d2cea803b83559dc = 0;
}

function function_d5988d1b28360f6a(var_8c7c3044e8958235 = 1, var_6a096fd77c275dc1 = undefined, var_c2b07ad93e615476 = 1) {
  mech = self;
  self endon(#"death");
  self endon(#"hash_5588a9fdca62f361");
  mech.var_c2b07ad93e615476 = var_c2b07ad93e615476;
  mech namespace_2bfee0fa87a9007a::function_722da2bb68e35dd1(var_8c7c3044e8958235);
  mech thread function_26e9802252b30d31();
  waitframe();
  self.allowpain = 0;
  var_bb168ae68fbefa8f = 0;

  while(true) {
    if(isDefined(self.focustarget)) {
      var_c5b4d78660890afe = 3 * var_8c7c3044e8958235;
      var_cb6de2fade2f67d5 = vectortoyaw(self.focustarget.origin - self.origin);
      yaw = var_cb6de2fade2f67d5 - self.angles[1];
      var_17e8fda267686871 = anglelerpquat((0, self.var_59354e9a25240953, 0), (0, yaw, 0), var_c5b4d78660890afe);
      function_51103bbed4297d06(var_17e8fda267686871[1]);
    } else if(isDefined(self.var_b9ccc2459bdce040)) {
      if(self.var_34dfdc3a2bdefe96) {
        var_c5b4d78660890afe = 0.3 * var_8c7c3044e8958235;
      } else {
        var_c5b4d78660890afe = 1 * var_8c7c3044e8958235;
      }

      var_cb6de2fade2f67d5 = vectortoyaw(self.var_b9ccc2459bdce040.origin - self.origin);
      yaw = var_cb6de2fade2f67d5 - self.angles[1];
      var_17e8fda267686871 = anglelerpquat((0, self.var_59354e9a25240953, 0), (0, yaw, 0), var_c5b4d78660890afe);
      function_51103bbed4297d06(var_17e8fda267686871[1]);
    } else {
      var_c5b4d78660890afe = 1 * var_8c7c3044e8958235;
      yaw = self.var_59354e9a25240953 + var_c5b4d78660890afe;
      mech function_51103bbed4297d06(yaw);

      if(isDefined(var_6a096fd77c275dc1)) {
        var_bb168ae68fbefa8f += var_c5b4d78660890afe;

        if(var_bb168ae68fbefa8f >= var_6a096fd77c275dc1) {
          mech notify(#"hash_7830d6de09252899");
          return;
        }
      }
    }

    waitframe();
  }
}

function private function_26e9802252b30d31() {
  self endon(#"death");
  self waittill(#"hash_5588a9fdca62f361");
  namespace_2bfee0fa87a9007a::function_5ca73646589da3d9();
}

function function_dbfeb2c8f31d58f0() {}

function private function_2fb9584005c2b0e2() {
  while(true) {
    if(isalive(self.var_76593250a908528e)) {
      print3d(self.origin + (0, 0, 196), self.var_76593250a908528e.name, (1, 0, 0), 1, 1, 20, 1);
    } else {
      print3d(self.origin + (0, 0, 196), "<dev string:x24>", (1, 0, 0), 1, 1, 20, 1);
    }

    waitframe();
  }
}

function function_86b186b259920cfb(dmg, damagetype, weaponname) {
  if(isDefined(self.var_124e2de335679c9a)) {
    target_pct = 0;
    var_2d0e2053ae512298 = self.var_124e2de335679c9a["default_exp"];

    foreach(var_bffea9d4c4df28a9, var_813ae311fb10b2e6 in self.var_124e2de335679c9a) {
      if(issubstr(weaponname, var_bffea9d4c4df28a9)) {
        if(!isarray(var_813ae311fb10b2e6[0])) {
          var_2d0e2053ae512298 = [var_813ae311fb10b2e6];
        } else {
          var_2d0e2053ae512298 = var_813ae311fb10b2e6;
        }

        break;
      }
    }

    foreach(var_7f0ce86600c3ab7b in var_2d0e2053ae512298) {
      if(!isDefined(var_7f0ce86600c3ab7b[1]) || var_7f0ce86600c3ab7b[1] == "ALL" || var_7f0ce86600c3ab7b[1] == damagetype) {
        target_pct = var_7f0ce86600c3ab7b[0];
        break;
      }
    }

    if(target_pct > 0) {
      target_pct += randomfloatrange(0, 0.03);
      target_pct /= float(level.players.size);
      dmg = self.maxhealth * target_pct;
    }
  }

  self notify(#"hash_1601f7cb97eb9dae");
  return dmg;
}

function function_b61001a6d1d4412b(on) {
  if(ob::nightmare()) {
    return;
  }

  if(on) {
    if(!self.invulnerable) {
      self.invulnerable = 1;
      utility::ent_flag_wait("boss_bar_initialized");

      foreach(player in level.players) {
        player ob_story_mission_utils::function_c3ec2281422ef667();
      }
    }

    return;
  }

  if(self.invulnerable) {
    self.invulnerable = undefined;

    foreach(player in level.players) {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    }
  }
}

function private function_ebd52091e8fbdc72() {
  if(!isDefined(level._effect["mech_repulsor"])) {
    level._effect["mech_repulsor"] = loadfxasset("vfx_sat_wc_libra_mech_repulsor_aoe");
  }

  if(!isDefined(level._effect["vfx_sat_wc_libra_mech_stunned_upper"])) {
    level._effect["vfx_sat_wc_libra_mech_stunned_upper"] = loadfxasset("vfx_sat_wc_libra_mech_stunned_upper");
  }

  if(!isDefined(level._effect["vfx_sat_wc_libra_mech_beam"])) {
    level._effect["vfx_sat_wc_libra_mech_beam"] = loadfxasset("vfx_sat_wc_libra_mech_beam");
  }

  if(!isDefined(level._effect["mech_mortar_launch"])) {
    level._effect["mech_mortar_launch"] = loadfxasset("vfx_sat_wc_libra_mech_mortar_muz");
  }

  if(!isDefined(level._effect["shock_hit_player_arms"])) {
    level._effect["shock_hit_player_arms"] = loadfxasset("vfx_t10_core_player_electrocuted_arms");
  }

  if(!isDefined(level._effect["shock_hit_player"])) {
    level._effect["shock_hit_player"] = loadfxasset("vfx_t10_core_player_electrocuted");
  }
}

function function_786772134de85587(einflictor, attacker, idamage, idflags, damagetype, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  inflictor = einflictor;
  damage = idamage;
  dmgstruct = zombie_damage::function_a587aa40426102e2(inflictor, attacker, damage, idflags, damagetype, objweapon, vpoint, vdir, undefined, undefined, undefined, undefined, objweapon);
  damage = zombie_damage::function_881dfa87252ee0ea(dmgstruct);
  var_1776479b2b5a7f2c = 1;

  if(isDefined(self.var_1c6c290483197f94)) {
    var_1776479b2b5a7f2c = int(self.maxhealth * self.var_1c6c290483197f94);
  }

  if(self.health - damage < var_1776479b2b5a7f2c) {
    damage = self.health - var_1776479b2b5a7f2c;
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1);
  } else if(isPlayer(attacker.owner)) {
    attacker.owner damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1);
  }

  if(damage < 100) {
    damage = 300;
  }

  if(damage > 0 && mp_agent_damage::function_e257c518b45c4dbb()) {
    var_d40e25796067f9fe = self.origin + (0, 0, 180);
    mp_agent_damage::function_eb8ba16055d6da7c(attacker, self, shitloc, damagetype, sweapon, damage, var_d40e25796067f9fe, 0, undefined, 0, 0);
  }

  if(damage >= 0.05 * self.maxhealth) {
    function_ffbefdae81dce3e7(attacker);
    thread function_97ac63bbb364f618(attacker);
  }

  function_f293094f8e1b1782(self.health - damage, damage);

  if(self.health - damage > 0) {} else {
    damage = 0;
  }

  return damage;
}

function function_f293094f8e1b1782(newhealth, damage) {
  mech = self;

  if(isDefined(mech.var_1c6c290483197f94) && isDefined(mech.var_48a1ce658bbc7378)) {
    var_c87d1d0c83eabe76 = int(mech.maxhealth * mech.var_1c6c290483197f94);

    if(newhealth <= var_c87d1d0c83eabe76) {
      mech notify(mech.var_48a1ce658bbc7378);
    }
  }

  if(newhealth > 1) {
    var_35069c22d08b1f24 = newhealth / mech.maxhealth;
    mech notify(#"health_pct", var_35069c22d08b1f24);

    if(ob::nightmare()) {
      var_35069c22d08b1f24 = newhealth / mech.maxhealth;
    }
  } else if(!mech.disabled) {
    mech thread function_44f88a399bba3744();

    if(ob::nightmare()) {}
  }

  level function_2bdd0c9a8d10bdd1(damage);
}

function function_2bdd0c9a8d10bdd1(damage) {
  level.var_e04c0425c57a325.health -= damage;
  level callback::callback("on_boss_progress_updated", level.var_e04c0425c57a325);
}

function function_aa49d4f9973d90f9(var_35069c22d08b1f24) {
  mech = self;
  mech endon(#"death");
  level.var_d94a8b418a9c1345 namespace_261e6593c1f614bf::function_d84701041f6f95c2(mech.var_80eb65c29de32dad, int(var_35069c22d08b1f24 * 100), 100);
}

function function_f0adce0c92372126() {
  attacker = utility::array_random(level.players);
  function_ffbefdae81dce3e7(attacker);
  thread function_97ac63bbb364f618(attacker);
}