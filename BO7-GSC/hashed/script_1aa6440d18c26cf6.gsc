/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1aa6440d18c26cf6.gsc
**********************************************/

#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_4d845486fd7b03e2;

function private autoexec __init__system__() {
  system::register(#"hash_490d83d433062e3f", undefined, &pre_main, &post_main);
}

function private pre_main() {}

function private post_main() {
  level callback::add(#"player_weapon_change", &function_7cc28fd9819579a6);
  level zombie_utils::function_dfae6a5bd222c586(&function_b11e158b20286a04);
  level callback::add("killed_body_cloned", &function_188e90d63e7d31bf);
  level callback::add(#"hash_c6570893b1c63e14", &function_e9436de6576b5061);
  level callback::add(#"hash_f22ab85a92e1bfd9", &function_f6f3a3b7680e70c8);
  level callback::add(#"reload_start", &function_df78424314c3a01f);
  level._effect["vfx_t10_bio_aetheric_hand_cannon_wwp_bullet_impact_cyan_lg"] = loadfxasset("vfx_t10_bio_aetheric_hand_cannon_wwp_bullet_impact_cyan_lg");
  level._effect["vfx_t10_bio_aetheric_hand_cannon_wwp_bullet_impact_green_lg"] = loadfxasset("vfx_t10_bio_aetheric_hand_cannon_wwp_bullet_impact_green_lg");
  level._effect["vfx_sat_gameplay_zm_weapons_ww_hornet_zombie_despawning"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_hornet_zombie_despawning");
  level._effect["vfx_sat_gameplay_zm_weapons_ww_hornet_zombie_despawning_pap"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_hornet_zombie_despawning_pap");
  level._effect["vfx_sat_gameplay_zm_weapons_ww_hornet_cat_despawning"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_hornet_cat_despawning");
  level._effect["vfx_sat_gameplay_zm_weapons_ww_hornet_cat_despawning_pap"] = loadfxasset("vfx_sat_gameplay_zm_weapons_ww_hornet_cat_despawning_pap");
  function_9b4624966e3115a6();

  if(isDefined(level.var_93b46b352734308.weaponbasename)) {
    level.var_f7d8c385fccc43b4[level.var_93b46b352734308.weaponbasename] = &function_d78bef54cdf54455;
  }

  initdevgui();
}

function private init(weaponname) {}

function private function_9b4624966e3115a6() {
  weaponname = utility::function_d0cb6b33aff40a94(#"Nekomancer");
  weaponobj = makeweapon(%"sat_ww_hornet_zm");
  var_aa01a87b45ac522c = weaponobj.weaponcustomsettings;
  assert(isDefined(var_aa01a87b45ac522c), "<dev string:x24>");

  if(!isDefined(level.var_93b46b352734308)) {
    level.var_93b46b352734308 = spawnStruct();
  }

  level.var_93b46b352734308.weaponbasename = weaponname;
  level.var_93b46b352734308.var_eadb663a1292c9e8 = % "sat_ww_hornet_zm";
  level.var_93b46b352734308.var_29d206d6922a3805 = var_aa01a87b45ac522c.var_d0eef22f2ee758b2 ?? 0;
  level.var_93b46b352734308.var_7d4f4c77bcd38756 = var_aa01a87b45ac522c.var_868cdad971d8b621 ?? 6;
  level.var_93b46b352734308.var_ad1ad69297c21188 = var_aa01a87b45ac522c.aftereffectradius ?? 128;
  level.var_93b46b352734308.var_9493c4a580874e2 = var_aa01a87b45ac522c.var_74d9ade605377b15 ?? 112;
  level.var_93b46b352734308.var_7ace599a217147b7 = var_aa01a87b45ac522c.var_79031960f0790d70 ?? 48;
  level.var_93b46b352734308.var_1f224090544d1ff0 = var_aa01a87b45ac522c.var_d90ed53bda642d9f ?? 0;
  level.var_93b46b352734308.var_db56cf003806a5d6 = var_aa01a87b45ac522c.var_90bbb9d8a91b4b2d ?? 0.5;
  level.var_93b46b352734308.var_c00a886513d6c607 = var_aa01a87b45ac522c.var_7e159deb24bfc95c ?? 1000;
  level.var_93b46b352734308.var_5aa50488058a84f2 = var_aa01a87b45ac522c.var_eff72a217b0b6abd ?? 25;
  level.var_93b46b352734308.var_2d74ebbaf8d8443d = var_aa01a87b45ac522c.var_2a15eea52b756e9a ?? 0.3;
  level.var_93b46b352734308.var_2d74e8baf8d83da4 = var_aa01a87b45ac522c.var_2a15eda52b756c67 ?? 0.3;
  level.var_93b46b352734308.var_2d74e9baf8d83fd7 = var_aa01a87b45ac522c.var_2a15eca52b756a34 ?? 0.3;
  level.var_93b46b352734308.var_34955ac91ed75424 = var_aa01a87b45ac522c.var_e9b98383241516af ?? 20;
  level.var_93b46b352734308.var_14bd61c8c1999709 = var_aa01a87b45ac522c.var_c70ce4419a8e93b8 ?? 0.55;
  level.var_93b46b352734308.var_439dbdddc493e498 = var_aa01a87b45ac522c.var_b29c0255c5bfd9f3 ?? 5;
  level.var_93b46b352734308.var_834fc3a911cf2c81 = var_aa01a87b45ac522c.var_ef681d12adeee5a ?? 1;
  level.var_93b46b352734308.var_93ef5f95a3832b86 = var_aa01a87b45ac522c.var_c11cd84709f06a0f ?? 10;
  level.var_93b46b352734308.var_4b886b6679b02412 = getdvarint(@ "hash_c799f4b904886667", 0);
}

function private function_b11e158b20286a04(params) {
  if(function_bcde948cfda44a38(params.objweapon)) {
    if(params.idamage >= self.health) {
      if(isPlayer(params.eattacker)) {
        player = params.eattacker;
        paplevel = player utility::callsharedfunc(#"zombie", #"get_pap_level", params.objweapon);
        var_43f1451c6ba5d1eb = function_669bc1fc06409313(paplevel, player);
      }

      if(!var_43f1451c6ba5d1eb) {
        utility::ent_flag_set("dissolve_purple_glow");
      }
    } else if(isDefined(params.smeansofdeath) && isDefined(params.eattacker) && params.smeansofdeath == "MOD_MELEE" && !utility::ent_flag("hornetww_melee_subsequent_hits_started")) {
      utility::ent_flag_set("hornetww_melee_subsequent_hits_started");
      function_8436d4132bfa9e24(params.eattacker, params.shitloc);
    }
  }

  return params.idamage;
}

function private function_188e90d63e7d31bf(params) {
  if(function_bcde948cfda44a38(params.objweapon)) {
    if(utility::ent_flag("dissolve_purple_glow")) {
      body = zombie_utils::function_4e99fb1239980783(params);

      if(isDefined(body)) {
        paplevel = params.eattacker utility::callsharedfunc(#"zombie", #"get_pap_level", params.objweapon);

        if(paplevel) {
          body utility::function_32b24db3127bff40("dissipate_purple_pap", "on");
        } else {
          body utility::function_32b24db3127bff40("dissipate_purple", "on");
        }

        body utility::function_32b24db3127bff40("reveal_death_purple_glow", "reveal_death_purple_glow");
      }
    }

    if(params.aicategory != "normal") {
      return;
    }

    body = zombie_utils::function_4e99fb1239980783(params);

    if(body) {
      body endon(#"hash_11f59b57b3cf7b4f");
      body function_dd258a3da9a2b4a1(5);
      wait 5;

      if(body) {
        body delete();
      }
    }
  }
}

function private function_7cc28fd9819579a6(params) {
  var_c6b711dce59bf0a2 = params.lastweapon.basename == level.var_93b46b352734308.var_eadb663a1292c9e8;
  var_ba861cc20af9857b = params.weapon.basename == level.var_93b46b352734308.var_eadb663a1292c9e8;

  if(!var_c6b711dce59bf0a2 && var_ba861cc20af9857b) {
    thread function_d336bed034e3319f();
    thread function_33e6a356f8b904ce();
    thread ww_shared::function_3472b693f638483a("sat_ww_hornet", "ww_hornet_ambient", "on", "off");
    thread function_683d22c5bdcc91b4();
    self.var_653219bf610c4f99 = &function_9c940b8c2e8201d3;
  } else if(var_c6b711dce59bf0a2 && !var_ba861cc20af9857b) {
    thread ww_shared::function_50a43e11790d1a15("sat_ww_hornet", "ww_hornet_ambient", "off");
    utility::ent_flag_clear("hornetww_alt_charging");
    self notify(#"hash_75d480ee82ac915");
    self notify(#"hash_9200a8b4c618cd9f");
    self notify(#"hash_d23822125de385de");

    if(!self.inlaststand) {
      self.var_653219bf610c4f99 = undefined;
    }
  }

  if(var_ba861cc20af9857b) {
    function_bcb852441042cc1d(params.weapon.basename);
  }
}

function private function_fa4af58300f69a04(params) {
  if(isDefined(self.var_653219bf610c4f99)) {
    thread function_ffba21093df64bfa();
  }
}

function private function_ffba21093df64bfa() {
  self endon(#"death_or_disconnect");
  waitframe();
  self.var_653219bf610c4f99 = &function_9c940b8c2e8201d3;
}

function private function_d60591cf7244374a(params) {}

function private function_d78bef54cdf54455(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(dmg_struct.smeansofdeath == "MOD_RIFLE_BULLET") {
    loc = function_406f1f61c1e23012(dmg_struct.partname);

    if(loc) {
      dmg_struct.shitloc = loc;
      dmg_struct.metabonename = metabone::get_metabone_name(dmg_struct.shitloc, dmg_struct.partname, dmg_struct.vpoint, dmg_struct.vdir);
      idamage = zombie_damage::function_f618f57aa5bae72a(dmg_struct);

      if(dmg_struct.biscritical) {
        idamage *= 2.85;
      }
    }
  }

  if(dmg_struct.biscritical && dmg_struct.smeansofdeath == "MOD_MELEE") {
    idamage = idamage / 1.5 * 2;
  }

  if(isPlayer(dmg_struct.eattacker) && dmg_struct.smeansofdeath == "MOD_MELEE") {
    var_951c89546ec50477 = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"get_pap_level", dmg_struct.objweapon);

    if(var_951c89546ec50477) {
      idamage *= zombie_damage::function_dcee44724d9edddd(dmg_struct.objweapon, var_951c89546ec50477);
    }
  }

  return idamage;
}

function private function_406f1f61c1e23012(partname) {
  if(!level.var_a7c0079a79e955ea) {
    map = [];
    map[#"j_head"] = "head";
    map[#"j_neck"] = "neck";
    map[#"j_neck2"] = "neck";
    map[#"hash_d7380f9cbc886f22"] = "neck";
    map[#"j_spinelower"] = "torso_lower";
    map[#"hash_5b7788c77c33498b"] = "torso_lower";
    map[#"j_spine4"] = "torso_lower";
    map[#"j_spineupper"] = "torso_upper";
    map[#"hash_20296501e353d062"] = "torso_upper";
    map[#"j_clavicle_le"] = "left_arm_upper";
    map[#"j_shoulder_le"] = "left_arm_upper";
    map[#"j_elbow_le"] = "left_arm_lower";
    map[#"j_wrist_le"] = "left_hand";
    map[#"j_clavicle_ri"] = "right_arm_upper";
    map[#"j_shoulder_ri"] = "right_arm_upper";
    map[#"j_elbow_ri"] = "right_arm_lower";
    map[#"j_wrist_ri"] = "right_hand";
    map[#"j_hip_le"] = "left_leg_upper";
    map[#"j_knee_le"] = "left_leg_lower";
    map[#"j_ankle_le"] = "left_foot";
    map[#"j_ball_le"] = "left_foot";
    map[#"j_hip_ri"] = "right_leg_upper";
    map[#"j_knee_ri"] = "right_leg_lower";
    map[#"j_ankle_ri"] = "right_foot";
    map[#"j_ball_ri"] = "right_foot";
    level.var_a7c0079a79e955ea = map;
  }

  return level.var_a7c0079a79e955ea[partname];
}

function private function_e9436de6576b5061(params) {
  if(isDefined(params.spawnoptions) && (isstruct(params.itembundle) && isDefined(params.itembundle.ref) && params.itembundle.ref == "sat_ww_hornet" || isDefined(params.spawnoptions.weapon) && function_bcde948cfda44a38(params.spawnoptions.weapon))) {
    params.spawnoptions.var_8d4f327170228364 = 1;
    params.spawnoptions.var_fd47e835523b473f = 1;
  }
}

function private function_f6f3a3b7680e70c8(params) {
  if(isDefined(params.objweapon) && isDefined(params.instance.origin) && function_bcde948cfda44a38(params.objweapon)) {
    if(isDefined(params.instance.var_951c89546ec50477) && params.instance.var_951c89546ec50477 > 0) {
      playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_ww_hornet_cat_despawning_pap"), params.instance.origin);
      return;
    }

    playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_ww_hornet_cat_despawning"), params.instance.origin);
  }
}

function private function_df78424314c3a01f(params) {
  if(isDefined(params.player) && function_bcde948cfda44a38(params.player getcurrentweapon()) && randomint(100) < 20) {
    params.player thread function_2799a4ccf6e9912();
  }
}

function private function_7185245dd62fe997(params) {
  if(utility::ent_flag("hornetww_reloadVO_playing")) {
    utility::ent_flag_clear("hornetww_reloadVO_playing");
    self notify(#"hash_dbbf941e120fd24");
  }
}

function private function_33e6a356f8b904ce() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_75d480ee82ac915");

  while(true) {
    self waittill(#"projectile_impact", objweapon, position, radius);

    if(isDefined(position) && isDefined(objweapon) && function_bcde948cfda44a38(objweapon)) {
      thread function_66db211189de8a2a(position, objweapon);
    }
  }
}

function private function_d336bed034e3319f() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_75d480ee82ac915");

  while(true) {
    self waittill(#"missile_fire", projectile, weapon);

    if(isDefined(projectile) && function_bcde948cfda44a38(weapon) && weapon.isalternate) {
      projectile thread function_7aef072f4877f2bb(self, weapon);
    }

    if(level.var_93b46b352734308.var_23366fc8363b2fd6 && !weapon.isalternate) {
      level thread[[level.var_93b46b352734308.var_23366fc8363b2fd6]](self, projectile);
    }
  }
}

function private function_7aef072f4877f2bb(attacker, weapon) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");

  if(!isDefined(attacker.team)) {
    return;
  }

  self waittill(#"projectile_impact_ai", ai);

  if(ai.team == attacker.team) {
    return;
  }

  if(isalive(ai)) {
    enemycentroid = ai getcentroid();
    ai dodamage(6000, enemycentroid, attacker, attacker, "MOD_ELEMENTAL_TOXIC", weapon, "torso_upper", undefined, 0);
  }
}

function private function_683d22c5bdcc91b4() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_75d480ee82ac915");

  while(true) {
    self waittill(#"hash_69562b0de38a064f", var_897f0094d6449e93);

    switch (var_897f0094d6449e93) {
      case 0:
      case 1:
        utility::ent_flag_set("hornetww_alt_charging");
        break;
      case 2:
        utility::ent_flag_clear("hornetww_alt_charging");
        break;
    }
  }
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}

function private function_66db211189de8a2a(var_5af6b922a5f05e03, weapon) {
  if(!isDefined(var_5af6b922a5f05e03)) {
    return;
  }

  wait level.var_93b46b352734308.var_29d206d6922a3805;
  trace = trace::ray_trace(var_5af6b922a5f05e03, var_5af6b922a5f05e03 - (0, 0, 10000));
  var_c1ec687a69da7cc = var_5af6b922a5f05e03;

  if(isDefined(trace["position"]) && isDefined(trace["normal"]) && trace["fraction"] < 0.99) {
    var_c1ec687a69da7cc = trace["position"];
  }

  var_b256fa75affad232 = spawnscriptable("zm_sat_hornet_ww_after_effect", var_c1ec687a69da7cc);

  if(var_b256fa75affad232 getscriptablehaspart("spawn")) {
    paplevel = utility::callsharedfunc(#"zombie", #"get_pap_level", weapon);

    if(paplevel && var_b256fa75affad232 getscriptableparthasstate("spawn", "spawn_vfx_pap")) {
      var_b256fa75affad232 setscriptablepartstate("spawn", "spawn_vfx_pap");
    } else if(var_b256fa75affad232 getscriptableparthasstate("spawn", "spawn_vfx")) {
      var_b256fa75affad232 setscriptablepartstate("spawn", "spawn_vfx");
    }
  }

  if(randomint(100) < 50) {
    thread function_c7334413b73ed832();
  }

  params = spawnStruct();
  params.origin = var_c1ec687a69da7cc;
  params.radius = level.var_93b46b352734308.var_ad1ad69297c21188;
  params.player = self;
  level callback::callback(#"hash_5858086109ce3b47", params);
  [var_7586eb5e9121ca6b, cylinderhalfheight] = function_177941a3f8934cee(var_c1ec687a69da7cc);
  var_b256fa75affad232 thread function_551c8162c2034901(weapon, self, var_7586eb5e9121ca6b, cylinderhalfheight);

  if(level.var_93b46b352734308.var_4b886b6679b02412) {
    debug::sphere(var_c1ec687a69da7cc, 5, (1, 1, 1), level.var_93b46b352734308.var_7d4f4c77bcd38756);
    debug::cylinder(var_7586eb5e9121ca6b + (0, 0, cylinderhalfheight * -1), var_7586eb5e9121ca6b + (0, 0, cylinderhalfheight), level.var_93b46b352734308.var_ad1ad69297c21188, (0.5, 0, 1), level.var_93b46b352734308.var_7d4f4c77bcd38756);
  }

  wait level.var_93b46b352734308.var_7d4f4c77bcd38756;
  var_b256fa75affad232 thread function_f690ee04df03d050();
}

function private function_c7334413b73ed832() {
  level endon(#"game_ended");
  wait 2;

  if(!utility::ent_flag("hornetww_alt_charging") && !level utility::flag("hornetww_VO_substitution_cooldown") && !dialogue::is_speaking()) {
    thread function_262c3547b6ecaa22();
    dialogue::say("dx_zm_nmta_ankm_nkmt_ainkmthgr", undefined, undefined, undefined, undefined, "global");
  }
}

function private function_551c8162c2034901(weapon, owningplayer, var_7586eb5e9121ca6b, cylinderhalfheight) {
  level endon(#"game_ended");

  if(level.var_93b46b352734308.var_db56cf003806a5d6 <= 0 || level.var_93b46b352734308.var_c00a886513d6c607 <= 0) {
    assertmsg("<dev string:x58>");
    return;
  }

  waitframe();
  wait level.var_93b46b352734308.var_1f224090544d1ff0;
  var_8eecb1c40b4c542b = [];

  while(isDefined(self.origin)) {
    enemies = function_51b8ce76eb43aed5(var_7586eb5e9121ca6b, level.var_93b46b352734308.var_ad1ad69297c21188, cylinderhalfheight, 1);
    currenttime = gettime();

    foreach(enemy in enemies) {
      if(!isDefined(enemy.var_52129ac9f1901e7d) || currenttime - enemy.var_52129ac9f1901e7d >= utility::function_4b74c15943231980(level.var_93b46b352734308.var_db56cf003806a5d6)) {
        enemy.var_52129ac9f1901e7d = currenttime;
        var_8eecb1c40b4c542b[var_8eecb1c40b4c542b.size] = enemy;
        continue;
      }

      enemies = arrayremove(enemies, enemy);
    }

    childthread function_29db4a3496b61d36(enemies, weapon, owningplayer);
    wait level.var_93b46b352734308.var_db56cf003806a5d6;
  }
}

function private function_29db4a3496b61d36(enemies, weapon, owningplayer) {
  var_7e159deb24bfc95c = level.var_93b46b352734308.var_c00a886513d6c607;
  var_15f4a7ac488c666e = level.var_93b46b352734308.var_db56cf003806a5d6 / 20;
  var_35738132b66457d7 = int(ceil(enemies.size / 20));
  var_33e09dc01454f2a5 = 0;

  while(var_33e09dc01454f2a5 < enemies.size) {
    for(i = 0; i < var_35738132b66457d7; i++) {
      if(var_33e09dc01454f2a5 >= enemies.size) {
        break;
      }

      enemy = enemies[var_33e09dc01454f2a5];

      if(isai(enemy) && isalive(enemy) && isDefined(enemy.origin)) {
        enemycentroid = enemy getcentroid();
        enemy dodamage(var_7e159deb24bfc95c, enemycentroid, owningplayer, owningplayer, "MOD_ELEMENTAL_TOXIC", weapon, "torso_upper", undefined, 1);
      }

      var_33e09dc01454f2a5++;
    }

    wait var_15f4a7ac488c666e;
  }
}

function private function_f690ee04df03d050() {
  level endon(#"game_ended");
  waitframe();
  self notify(#"death");

  if(self getscriptableisreserved()) {
    self freescriptable();
  }
}

function private function_1c32167b5997cf4f() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_9200a8b4c618cd9f");

  while(true) {
    self waittill(#"melee_fired", objweapon);

    if(objweapon.basenamehash == level.var_93b46b352734308.var_eadb663a1292c9e8) {
      function_8436d4132bfa9e24(self, "torso_upper");
    }
  }
}

function private function_8436d4132bfa9e24(player, hitloc) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  self endon(#"death", #"entitydeleted");
  level endon(#"hash_f5d3f78e8890bfd3");
  weapon = player getcurrentweapon();
  var_8256172abbc54d07 = player function_61655f0f57ca09ff(weapon);
  wait level.var_93b46b352734308.var_2d74ebbaf8d8443d;

  if(player) {
    fx_position = player.origin + anglesToForward(player.angles) * 64;

    if(level.var_93b46b352734308.var_4b886b6679b02412) {
      debug::sphere(fx_position, 16, (1, 0.2, 0.2), 20);
    }

    level thread function_570270775de5dea0(player, player issprinting(), weapon, var_8256172abbc54d07, hitloc);
  }

  wait level.var_93b46b352734308.var_2d74e8baf8d83da4;

  if(player) {
    fx_position = player.origin + anglesToForward(player.angles) * 84;

    if(level.var_93b46b352734308.var_4b886b6679b02412) {
      debug::sphere(fx_position, 16, (0, 1, 0), 20);
    }

    level thread function_570270775de5dea0(player, player issprinting(), weapon, var_8256172abbc54d07, hitloc);
  }

  wait level.var_93b46b352734308.var_2d74e9baf8d83fd7;

  if(player) {
    fx_position = player.origin + anglesToForward(player.angles) * 104;

    if(level.var_93b46b352734308.var_4b886b6679b02412) {
      debug::sphere(fx_position, 16, (0, 0, 1), 20);
    }

    level thread function_570270775de5dea0(player, player issprinting(), weapon, var_8256172abbc54d07, hitloc);
  }

  waitframe();
  utility::ent_flag_clear("hornetww_melee_subsequent_hits_started");
}

function private function_cd23086a9753e9f3() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"hash_d23822125de385de");

  while(true) {
    self waittill(#"hash_4e52ef1568567153");

    if(self) {
      fx_position = self.origin + anglesToForward(self.angles) * 64;

      debug::sphere(fx_position, 16, (1, 0.2, 0.2), 20);

      weapon = self getcurrentweapon();
      var_8256172abbc54d07 = self function_61655f0f57ca09ff(weapon);
      level thread function_570270775de5dea0(self, self issprinting(), weapon, var_8256172abbc54d07);
    }
  }
}

function private function_cd23076a9753e7c0() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"hash_d23822125de385de");

  while(true) {
    self waittill(#"hash_4e52ee1568566fa0");

    if(self) {
      fx_position = self.origin + anglesToForward(self.angles) * 84;

      debug::sphere(fx_position, 16, (0, 1, 0), 20);

      weapon = self getcurrentweapon();
      var_8256172abbc54d07 = self function_61655f0f57ca09ff(weapon);
      level thread function_570270775de5dea0(self, self issprinting(), weapon, var_8256172abbc54d07);
    }
  }
}

function private function_cd230a6a9753ee59() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"hash_d23822125de385de");

  while(true) {
    self waittill(#"hash_4e52f115685674b9");

    if(self) {
      fx_position = self.origin + anglesToForward(self.angles) * 104;

      debug::sphere(fx_position, 16, (0, 0, 1), 20);

      weapon = self getcurrentweapon();
      var_8256172abbc54d07 = self function_61655f0f57ca09ff(weapon);
      level thread function_570270775de5dea0(self, self issprinting(), weapon, var_8256172abbc54d07);
    }
  }
}

function function_570270775de5dea0(player, issprinting, weapon, var_8256172abbc54d07, hitloc) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  playerforward = anglesToForward(player getplayerangles());
  var_1cbb67ee01fc8fe4 = playerforward * 10 + player getEye();

  if(issprinting) {
    var_4bb11d45f96aa15d = playerforward * 0 + player getEye();
  } else {
    var_4bb11d45f96aa15d = playerforward * 48 + player getEye();
  }

  level thread function_acad3993d7ef37c9(player, weapon, var_1cbb67ee01fc8fe4, var_4bb11d45f96aa15d, undefined, hitloc);
}

function function_acad3993d7ef37c9(player, weapon, trace_position, var_4bb11d45f96aa15d, var_32120addd78eb2d8, hitloc) {
  level endon(#"game_ended");

  if(!isDefined(var_32120addd78eb2d8)) {
    var_32120addd78eb2d8 = 30;
  }

  if(!isDefined(var_4bb11d45f96aa15d)) {
    var_4bb11d45f96aa15d = trace_position;
  }

  trace = trace::sphere_trace_get_all_results(trace_position, var_4bb11d45f96aa15d, var_32120addd78eb2d8, player, undefined, undefined, 1);
  zombies = [];
  var_84308cbc0eb646f2 = [];
  var_fad35960c050269b = [];
  var_e4dd20fa757bcee4 = [];

  foreach(trace_result in trace) {
    if(isPlayer(trace_result["entity"]) && trace_result["entity"].team != player.team) {
      var_84308cbc0eb646f2[var_84308cbc0eb646f2.size] = trace_result["entity"];
      var_6677f3ffeb648b5d = 1;
      continue;
    }

    if(isai(trace_result["entity"]) && isalive(trace_result["entity"]) && !isDefined(trace_result["entity"].var_bd22ba6c600a23a3)) {
      if(trace_result["entity"] val::get("damage")) {
        zombies[zombies.size] = trace_result["entity"];
        var_6677f3ffeb648b5d = 1;
      }

      continue;
    }

    if(isent(trace_result["entity"])) {
      var_fad35960c050269b[var_fad35960c050269b.size] = trace_result["entity"];
      var_6677f3ffeb648b5d = 1;
      continue;
    }

    if(isDefined(trace_result["scriptable"])) {
      var_e4dd20fa757bcee4[var_e4dd20fa757bcee4.size] = trace_result["scriptable"];
      var_6677f3ffeb648b5d = 1;
    }
  }

  foreach(hitplayer in var_84308cbc0eb646f2) {
    if(isalive(hitplayer)) {}
  }

  foreach(entity in var_fad35960c050269b) {
    if(isent(entity)) {}
  }

  foreach(scriptable in var_e4dd20fa757bcee4) {
    if(isDefined(scriptable)) {
      scriptable scriptabledodamage(100, player, player, undefined, undefined, "MOD_MELEE", weapon);
    }
  }

  if(zombies.size <= 0) {
    return;
  }

  zombies = utility::array_removedead_or_dying(zombies);
  var_da9f3f27cd4e5ad6 = [];

  foreach(zombie in zombies) {
    if(zombie zombie_utils::function_bf1464d09f4e4b40() || zombie.team == player.team) {
      continue;
    }

    var_da9f3f27cd4e5ad6[var_da9f3f27cd4e5ad6.size] = zombie;
  }

  zombies = var_da9f3f27cd4e5ad6;

  if(isPlayer(player)) {
    zombies = utility::get_array_of_closest(player.origin, zombies, undefined, undefined, 100);
    var_f792509d72a84f58 = player function_a6b07e59fe0d8016(zombies);
  }

  level thread function_528fae578354c46a(var_f792509d72a84f58, player, trace_position, weapon, hitloc);
}

function function_a6b07e59fe0d8016(array) {
  assert(isDefined(self.origin) && isDefined(self.angles));
  closest_dot = -1;
  closest_object = undefined;

  if(isPlayer(self)) {
    forward = anglesToForward(self getplayerangles());

    foreach(object in array) {
      dir = vectorNormalize((object gettagorigin("j_spine4", 1) ?? object.origin) - self getEye());
      dot = vectordot(forward, dir);

      if(dot >= closest_dot) {
        closest_dot = dot;
        closest_object = object;
      }
    }
  }

  return closest_object;
}

function function_528fae578354c46a(zombie, player, trace_position = undefined, weapon, hitloc) {
  if(isai(zombie) && isalive(zombie) && isDefined(zombie.subclass)) {
    meleedamage = weapon function_a7bd968152df51af();
    zombie dodamage(meleedamage, trace_position, player, player, "MOD_MELEE", weapon, hitloc, undefined, 0);
  }
}

function private function_669bc1fc06409313(paplevel, player) {
  if(!function_3d17693f0cc54c68()) {
    return;
  }

  var_43f1451c6ba5d1eb = (!isDefined(level.var_7bc412eb0d83936e) || level.var_7bc412eb0d83936e.size < level.var_93b46b352734308.var_93ef5f95a3832b86) && randomint(100) < level.var_93b46b352734308.var_34955ac91ed75424;

  if(var_43f1451c6ba5d1eb) {
    self.nocorpse = 1;
    v_origin = self.origin;
    v_angles = self.angles;
    thread function_348d980bb53417b7(v_origin, v_angles, paplevel, player);
  }

  return var_43f1451c6ba5d1eb;
}

function private function_3d17693f0cc54c68() {
  return isDefined(self.basearchetype) && (self.basearchetype == "zombie_base" || self.basearchetype == "zombie_hellhound");
}

#using_animtree("zm_sat_hornet_scriptables");

function private function_348d980bb53417b7(origin, angles, paplevel, player) {
  level endon(#"game_ended");
  var_a79c68ae0ee765e9 = self gettagorigin("j_spine4");

  if(paplevel) {
    playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_ww_hornet_zombie_despawning_pap"), var_a79c68ae0ee765e9);
  } else {
    playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_ww_hornet_zombie_despawning"), var_a79c68ae0ee765e9);
  }

  wait level.var_93b46b352734308.var_14bd61c8c1999709;
  trace = trace::ray_trace(var_a79c68ae0ee765e9, var_a79c68ae0ee765e9 - (0, 0, 10000));
  var_e727dc86e73895e4 = origin;

  if(isDefined(trace["position"]) && isDefined(trace["normal"]) && trace["fraction"] < 0.99) {
    var_e727dc86e73895e4 = trace["position"];
  }

  var_4f2ffa9b66eb2434 = utility::spawn_model(%"hash_7f61b34b0eb45697", var_e727dc86e73895e4, angles);
  var_4f2ffa9b66eb2434.owner = self;
  params = spawnStruct();
  params.var_5153ea97619cb846 = var_4f2ffa9b66eb2434;
  params.player = player;
  level callback::callback("hornetww_enemy_transformed", params);

  if(!isDefined(level.var_7bc412eb0d83936e)) {
    level.var_7bc412eb0d83936e = [];
  }

  level.var_7bc412eb0d83936e[level.var_7bc412eb0d83936e.size] = var_4f2ffa9b66eb2434;
  var_4f2ffa9b66eb2434 thread function_2e9f68e848c8e907(paplevel);
  var_4f2ffa9b66eb2434 endon(#"hash_2ad46c614bd2d2fc");
  var_4f2ffa9b66eb2434 utility::function_32b24db3127bff40("animation", "spawn");
  animlength = getanimlength(%sat_fxanim_zm_hornet_transformation_drop_roar_01);

  if(isDefined(animlength)) {
    wait animlength;
  }

  var_e01bcfa01bb4f68c = randomint(3);

  if(var_e01bcfa01bb4f68c == 1 || var_e01bcfa01bb4f68c == 2) {
    var_4f2ffa9b66eb2434 utility::function_32b24db3127bff40("animation", "circle");
    animlength = getanimlength(%sat_fxanim_zm_hornet_transformation_circle_loop_02);

    if(isDefined(animlength)) {
      wait animlength;
    }
  }

  if(var_e01bcfa01bb4f68c == 2) {
    var_4f2ffa9b66eb2434 utility::function_32b24db3127bff40("animation", "circle");
    animlength = getanimlength(%sat_fxanim_zm_hornet_transformation_circle_loop_02);

    if(isDefined(animlength)) {
      wait animlength;
    }
  }

  var_4f2ffa9b66eb2434 utility::function_32b24db3127bff40("animation", "sit");
}

function private function_2e9f68e848c8e907(paplevel) {
  level endon(#"game_ended");
  self endon(#"death", #"entitydeleted");
  var_2574a7923ac9fb40 = randomfloatrange(level.var_93b46b352734308.var_834fc3a911cf2c81 * -1, level.var_93b46b352734308.var_834fc3a911cf2c81);
  var_369899dfb4307e2b = level.var_93b46b352734308.var_439dbdddc493e498 + var_2574a7923ac9fb40;
  utility::waittill_any_timeout(var_369899dfb4307e2b, "death");
  self notify(#"hash_2ad46c614bd2d2fc");
  var_a79c68ae0ee765e9 = self gettagorigin("tag_origin");

  if(paplevel) {
    playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_ww_hornet_cat_despawning_pap"), var_a79c68ae0ee765e9);
  } else {
    playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_ww_hornet_cat_despawning"), var_a79c68ae0ee765e9);
  }

  playsoundatpos(var_a79c68ae0ee765e9, #"evt_cat_transformation_spawn_out");
  level.var_7bc412eb0d83936e = arrayremove(level.var_7bc412eb0d83936e, self);
  self delete();
}

function private function_bcde948cfda44a38(weapon) {
  if(!isweapon(weapon)) {
    return false;
  }

  if(!isDefined(weapon.basename)) {
    return false;
  }

  if(weapon.basename == level.var_93b46b352734308.var_eadb663a1292c9e8) {
    return true;
  }

  return false;
}

function private function_177941a3f8934cee(var_5f8bc94d517962e4) {
  if(!isDefined(var_5f8bc94d517962e4)) {
    return 0;
  }

  var_17eb15e7da84f414 = level.var_93b46b352734308.var_9493c4a580874e2 + level.var_93b46b352734308.var_7ace599a217147b7;
  halfheight = var_17eb15e7da84f414 >> 1;
  var_d44482976ac01481 = halfheight - level.var_93b46b352734308.var_7ace599a217147b7;
  centerposition = var_5f8bc94d517962e4 + (0, 0, var_d44482976ac01481);
  return [centerposition, halfheight];
}

function private function_bcb852441042cc1d(weapon_name) {
  key = weapon_name + "_tutorial_message_has_displayed";

  if(!utility::ent_flag(key)) {
    utility::ent_flag_set(key);
    thread ww_shared::show_hud_tutorial_message(&"ZM_SAT_HORNET/WW_HORNET_TUTORIAL_MESSAGE");
  }
}

function private function_2799a4ccf6e9912() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_dbbf941e120fd24");
  wait 0.65;

  if(self isreloading() && !dialogue::is_speaking() && !level utility::flag("hornetww_VO_substitution_cooldown")) {
    utility::ent_flag_set("hornetww_reloadVO_playing");
    thread function_262c3547b6ecaa22();
    dialogue::say("dx_zm_nmta_ankm_nkmt_ainkmtrld", undefined, undefined, undefined, undefined, "global");
    utility::ent_flag_clear("hornetww_reloadVO_playing");
    self notify(#"hash_dbbf941e120fd24");
  }
}

function private function_9c940b8c2e8201d3(var_dfd3675a95b714ad, startdelay) {
  if(level utility::flag("hornetww_VO_substitution_cooldown") || dialogue::is_speaking()) {
    return false;
  }

  if(var_dfd3675a95b714ad == #"hash_2fc2f827b9e17ed4") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtppr", startdelay);
    return true;
  }

  if(!(randomint(100) < 65)) {
    return false;
  }

  if(var_dfd3675a95b714ad == #"bc_general_kill_zombie_critical_kill" || var_dfd3675a95b714ad == #"hash_5b6919511550f5a1") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmthkz", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_general_kill_zombie_melee" || var_dfd3675a95b714ad == #"hash_bdff618d7762a5b4") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtmlkz", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_status_player_last_stand") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtrvdw", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_status_player_revived" || var_dfd3675a95b714ad == #"hash_1cdbd60dd7762adb" || var_dfd3675a95b714ad == #"hash_2b10a57e243777cc" || var_dfd3675a95b714ad == #"hash_3b3d167ed9ac2273" || var_dfd3675a95b714ad == #"hash_2a2e48cb51b87ebc" || var_dfd3675a95b714ad == #"hash_5e71f3aabde8a65" || var_dfd3675a95b714ad == #"hash_2e6cac7356cd7166" || var_dfd3675a95b714ad == #"hash_5a481e1108e32daf" || var_dfd3675a95b714ad == #"hash_68b280795d1896e") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtrvrv", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_equipment_monkey_bomb_multikill") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtsembm", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_scoreevent_zm_multikill") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtsem", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_super_wiley_fox_success") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtsewfs", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_super_tesla_storm_success") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtsetss", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_super_frost_blast_success") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtsefbs", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_super_energy_mine_success") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtseems", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_super_frenzied_guard_success") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtsefgs", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_super_toxic_growth_success") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtsetgs", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"bc_super_healing_aura_success") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtsehas", startdelay);
    return true;
  }

  if(var_dfd3675a95b714ad == #"hash_157b2fd343c722f7") {
    thread function_262c3547b6ecaa22();
    function_904af5f8a88af91f("dx_zm_nmta_ankm_nkmt_ainkmtseash", startdelay);
    return true;
  }

  return false;
}

function private function_904af5f8a88af91f(voname, waittime) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(waittime)) {
    if(!isDefined(waittime)) {
      waittime = 0;
    }
  }

  waittime = utility::function_6f5d2e1f1ff70482(waittime);
  wait waittime;
  dialogue::say(voname, undefined, undefined, undefined, undefined, "global");
}

function private function_262c3547b6ecaa22() {
  level endon(#"game_ended");
  assert(!level utility::flag("<dev string:x102>"), "<dev string:x124>");

  if(false) {
    return;
  }

  level utility::flag_set("hornetww_VO_substitution_cooldown");
  wait 45;
  level utility::flag_clear("hornetww_VO_substitution_cooldown");
}

function private initdevgui() {
  level.var_c26b18c1739db0c8 = 1;
  devgui::function_9082edeb5db93280("<dev string:x16b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x181>", "<dev string:x196>", &function_4444624027aff259);
  devgui::function_77df7fe7dd273e10();
}

function private function_4444624027aff259() {}

# /