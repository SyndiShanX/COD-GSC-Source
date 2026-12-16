/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4807fa09430c799f.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\common\equipment\mini_sentry.gsc;
#using script_4f9ce8d249a99f4a;
#using script_50fb9476adfdc82b;
#using script_5560f3066718e34c;
#using script_636bd827a012af12;
#using script_6549c4611bbb9960;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using script_cea808c219d9690;
#using scripts\anim\dialogue;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\hints;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\hud_util;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;
#using scripts\mp\mp_agent_damage;

#namespace OB_VIRGO_CARRIER_INTRO;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_d34509016fd605f5", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_CARRIER_INTRO";
  activity_common::registeractivitytype("OB_VIRGO_CARRIER_INTRO", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_CARRIER_INTRO", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_699a48419fad060c();
  }

  var_e04c0425c57a325 = utility::getStruct("scene_harper_boss", "targetname");
  var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  level thread function_4214cab27b5e5573();

  activity_instance function_7f138b3a724a905d();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  level notify(#"hash_44942599bc2c6056");
}

function function_7b253d2a921e4cbd() {}

function function_699a48419fad060c() {}

function function_7f138b3a724a905d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level.var_b46eb55b7c43aac9 = self;
  level thread namespace_61df759ff4848e08::function_4d8d0c30eb33cc73();
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_weapon_carrier", undefined, 1, undefined, undefined, undefined, undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_equip_carrier", undefined, 1, undefined, undefined, undefined, undefined, 1);
  level thread namespace_a445344683b95f2d::function_62378c0819bf51db();
  level thread function_f3df2664d7d1b2c2();
  thread function_487a6cc252362b1();
  level thread namespace_61df759ff4848e08::function_2cf4aa180095060f("carrier_airdrop_2", "flag_virgo_harper_boss_1");
  namespace_61df759ff4848e08::function_92a18d0f692a346b("OB_VIRGO_CARRIER_INTRO");
  level utility::flag_wait("flag_virgo_carrier_intro_done");
  activity_instance_common::endactivity(self, 1);
}

function function_f249fb23439c6410(pos) {
  var_55fb688e1d94c6a7 = utility::getStruct("struct_boss_palm_strike_right", "targetname");
  var_55fb698e1d94c8da = utility::getStruct("carrier_airdrop_2", "targetname");
  return vectorNormalize(var_55fb688e1d94c6a7.origin - var_55fb698e1d94c8da.origin);
}

function function_f3df2664d7d1b2c2() {
  level.bubble = getEnt("harper_attack_orb", "targetname");

  if(isDefined(level.bubble)) {
    level.var_38fffcf8c9c12b4 = level.bubble.origin;
  }

  level.var_c232b5b056184d71 = getEnt("harper_attack_orb_2", "targetname");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  base_health = 150000;

  if(getdvarint(@ "hash_13a7aef9bf0d7d4c", 0)) {
    base_health = getdvarint(@ "hash_13a7aef9bf0d7d4c");
  }

  switch (level.players.size) {
    case 1:
      var_147e7301976db302 = base_health;
      break;
    case 2:
      var_147e7301976db302 = base_health * 2;
      break;
    case 3:
      var_147e7301976db302 = base_health * 3;
      break;
    case 4:
      var_147e7301976db302 = base_health * 4;
      break;
    default:
      var_147e7301976db302 = base_health;
      break;
  }

  level.var_59eff6329b71da12 = var_147e7301976db302 / 30;
  level.var_d084144714e08adc = {};
  level.var_d084144714e08adc.health = var_147e7301976db302;
  level.var_d084144714e08adc.maxhealth = var_147e7301976db302;
  level thread function_d9ba5bc2905773d2();
  var_f7e3c6f1b4b470ac = ["palm_slam_left", "attack_yell", "palm_slam_right", "attack_yell", "double_slam", "attack_yell"];
  scene_struct = utility::getStruct("scene_harper_boss", "targetname");
  intro_scene = utility::getStruct("struct_scene_boss_intro", "targetname");
  intro_scene = utility::getStruct("struct_scene_boss_intro", "targetname");
  scene_struct thread function_778465ebc6028c3e();
  scene_struct scene::play(undefined, "intro_roar");
  level utility::flag_set("flag_start_boss_fight");
  scene_struct scene::function_26e9262444e640fb(level, "slam_right", "Types_Prop", 1);
  scene_struct scene::function_26e9262444e640fb(level, "slam_left", "Types_Prop", 1);
  scene_struct scene::function_26e9262444e640fb(level, "deck_shake", "Types_Prop", 1);
  scene_struct scene::function_26e9262444e640fb(level, "deck_shake_long", "Types_Prop", 1);
  level.var_bf2e669910db962c = "flag_virgo_harper_boss_1";
  level.var_1b427daee5caa57c = level.var_d084144714e08adc.maxhealth * 0.666667;
  scene_struct thread function_57dded51455ae5ae("flag_virgo_harper_boss_1", var_f7e3c6f1b4b470ac);
  level thread function_430bfb34f5c4fc82(level.var_1b427daee5caa57c, "flag_virgo_harper_boss_1");
  level utility::flag_wait("flag_virgo_harper_boss_1");
  level utility::flag_set("flag_spawn_encounter_1");
  scene_struct scene::play(undefined, "exit_agitated");
  level utility::flag_wait("flag_stop_encounter_1");
  level utility::flag_set("flag_virgo_carrier_intro_done");
}

function function_778465ebc6028c3e() {
  level notify(#"setup_harper");
  level endon(#"setup_harper");
  level utility::registersharedfunc(#"hellstorm_missile", #"directionoverride", &function_f249fb23439c6410, 1);
  wait 1;

  if(!isDefined(level.HARPER)) {
    level.HARPER = scene::get_entity("harper_boss");
    level.HARPER thread function_4357b8666345cc48();
    level thread function_ae9e386f3ea32a67("vol_hand_right", "flag_slam_on_right");
    level thread function_ae9e386f3ea32a67("vol_hand_left", "flag_slam_on_left");
    level thread function_ae9e386f3ea32a67("vol_hand_yell", "flag_yell_on_hand");
  }

  level thread function_4d7962ce9070299a();
}

function function_4d7962ce9070299a() {
  level.var_b46eb55b7c43aac9 endon(#"activity_ended");
  level.var_b46eb55b7c43aac9 endon(#"instance_destroyed");

  while(true) {
    msg = level utility::waittill_any_return("deck_shake", "slam_right", "slam_left", "deck_shake_long");

    switch (msg) {
      case #"hash_671d42da5e151609":
      case #"hash_84a9418d3814303c":
        level thread function_edbe67d03b87a10a("heavy_3s", 1);
        break;
      case #"hash_8f3a188329fa9365":
        level thread function_edbe67d03b87a10a("heavy_1s", 0);
        break;
      case #"hash_d53e191467c7b608":
        level thread function_edbe67d03b87a10a("heavy_3s", 0);
        break;
      default:
        break;
    }
  }
}

function function_487a6cc252362b1() {
  level utility::flag_wait("flag_spawn_encounter_1");
  level thread namespace_2e934bd8682aa640::function_fccab8fa354ccc3c();
  wait 6;
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79();
  thread function_39bad07f36de7efd(undefined, "zone_1_encounter", "flag_stop_encounter_1");
  level utility::flag_wait_or_timeout("flag_carrier_combat_1_done", 90);
  level utility::flag_set("flag_stop_encounter_1");
}

function function_39bad07f36de7efd(var_41122ce3a1689bde, encounter_name, var_5ef721c0a6115cda) {
  if(isDefined(var_41122ce3a1689bde)) {
    level utility::flag_wait(var_41122ce3a1689bde);
  }

  level.var_9c2d07acc976ea65 = [];
  var_bd3dc139b2001bb2 = encounter_name;
  request_id = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(request_id, 1);
  ai_spawn_director::function_71b3c575c1426546(request_id, &function_98fb3cc9551ec3b5, var_5ef721c0a6115cda);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(request_id, &function_936abb667490e720, self);
  level utility::flag_wait("flag_carrier_1_spawned");
  struct = utility::getStruct("struct_boss_palm_strike_left", "targetname");
  level.var_b46eb55b7c43aac9 namespace_61df759ff4848e08::function_3fbaca3bceae7dfb("OB_VIRGO_CARRIER_ATTACK");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("carrier_combat_1_tracker", level.var_9c2d07acc976ea65, &function_986201c16cc61cac);
}

function function_936abb667490e720(requestid, activity_instance, agent) {
  level utility::flag_set("flag_carrier_1_spawned");
}

function function_986201c16cc61cac(requestid, activity_instance, agent) {
  level.var_9c2d07acc976ea65 = utility::array_removedead_or_dying(level.var_9c2d07acc976ea65);

  if(level.var_9c2d07acc976ea65.size < 2) {
    level utility::flag_set("flag_carrier_combat_1_done");
  }

  if(level.var_9c2d07acc976ea65.size < 4) {
    level utility::flag_set("flag_carrier_wave_2_retreat");
  }
}

function function_98fb3cc9551ec3b5(requestid, userdata, agent, data) {
  agent endon(#"death");
  agent.battlechatterallowed = 0;
  agent.var_80bfd8beda20e707 = 0;
  level.var_9c2d07acc976ea65[level.var_9c2d07acc976ea65.size] = agent;
  agent setModel("body_c_sat_usa_pl_black_horde_sp");

  if(isDefined(agent.headmodel)) {
    agent detach(agent.headmodel);
  }

  agent attach("head_c_sat_usa_pl_black_base_cradle");
  agent.headmodel = "head_c_sat_usa_pl_black_base_cradle";
  agent thread function_9ee1b9a6e0f6776c();
  agent thread function_e9cb16e9014ef4fb("flag_carrier_wave_1_retreat");
  level utility::flag_wait(userdata);
  wait randomfloatrange(0, 0.25);
  playFX(level._effect["enemy_vanish"], agent.origin);
  agent kill();
}

function function_9ee1b9a6e0f6776c() {
  agent = self;
  agent endon(#"death");
  var_9fd703e8e079c458 = 3;
  var_9ffa19e8e0a03c72 = 25;
  lines = [];
  lines[lines.size] = "dx_wc_irgo_vcar_harp_whichofyouisit";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_youwontbetrayme";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_stayawayfromme";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_whosthetraitor";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_whoturnedonme";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_wontgettrickedagain";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_wontshootmeintheback";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_notgettinkilledtoday";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_illfuckinkillyou";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_dietraitor";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_iwantanswers";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_tellme";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_battlecry";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_battlecry_01";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_battlecry_02";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_ragescream";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_ragescream_01";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_ragescream_02";
  lines[lines.size] = "dx_wc_irgo_vcar_harp_aggressivegrowl";

  while(true) {
    wait randomfloatrange(var_9fd703e8e079c458, var_9ffa19e8e0a03c72);
    agent dialogue::say(utility::array_random(lines));
    wait randomfloatrange(var_9fd703e8e079c458, var_9ffa19e8e0a03c72);
  }
}

function function_98fb39c9551ebd1c(requestid, userdata, agent, data) {
  agent endon(#"death");
  level.var_9c2d07acc976ea65[level.var_9c2d07acc976ea65.size] = agent;
  agent setModel("body_c_sat_usa_pl_black_horde_sp");

  if(isDefined(agent.headmodel)) {
    agent detach(agent.headmodel);
  }

  agent attach("head_c_sat_usa_pl_black_base_cradle");
  agent.headmodel = "head_c_sat_usa_pl_black_base_cradle";
  agent thread function_9ee1b9a6e0f6776c();
  agent thread function_e9cb16e9014ef4fb("flag_carrier_wave_2_retreat");
  level utility::flag_wait(userdata);
  wait randomfloatrange(0, 0.25);
  playFX(level._effect["enemy_vanish"], agent.origin);
  agent kill();
}

function function_e9cb16e9014ef4fb(flag_name) {
  self endon(#"death");
  level utility::flag_wait(flag_name);
  vols = getnoentvolumearray("vol_harper_wave_last", "targetname");

  if(isDefined(vols)) {
    self setgoalvolumeauto(vols[0]);
  }
}

function function_39bacd7f36de7864(var_41122ce3a1689bde, encounter_name, var_5ef721c0a6115cda) {
  if(isDefined(var_41122ce3a1689bde)) {
    level utility::flag_wait(var_41122ce3a1689bde);
  }

  level.var_9c2d07acc976ea65 = [];
  var_bd3dc139b2001bb2 = encounter_name;
  request_id = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 1);
  function_ef57f478f96b050c(request_id, 1);
  ai_spawn_director::function_71b3c575c1426546(request_id, &function_98fb39c9551ebd1c, var_5ef721c0a6115cda);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(request_id, &function_91ea1434eaba86b1, self);
  level utility::flag_wait("flag_carrier_2_spawned");
  struct = utility::getStruct("struct_boss_palm_strike_left", "targetname");
  level.var_b46eb55b7c43aac9 namespace_61df759ff4848e08::function_3fbaca3bceae7dfb("OB_VIRGO_CARRIER_ATTACK");
  namespace_45ef22ffd1bf8e55::function_82d854bb84c20512("carrier_combat_2_tracker", level.var_9c2d07acc976ea65, &function_986204c16cc62345);
}

function function_91ea1434eaba86b1(requestid, activity_instance, agent) {
  level utility::flag_set("flag_carrier_2_spawned");
}

function function_986204c16cc62345(requestid, activity_instance, agent) {
  level.var_9c2d07acc976ea65 = utility::array_removedead_or_dying(level.var_9c2d07acc976ea65);

  if(level.var_9c2d07acc976ea65.size < 2) {
    level utility::flag_set("flag_carrier_combat_2_done");
  }

  if(level.var_9c2d07acc976ea65.size < 4) {
    level utility::flag_set("flag_carrier_wave_2_retreat");
  }
}

function function_57dded51455ae5ae(stop_flag, var_ff7624b9bf5037a8, var_b53142ef2a7a99cd) {
  scene_struct = self;
  var_a7ae08291a3ce46d = 0;
  count = 0;

  while(!level utility::flag(stop_flag)) {
    if(level utility::flag("flag_stun_harper")) {
      while(level utility::flag("flag_stun_harper")) {
        waitframe();
      }
    }

    if(level utility::flag(stop_flag)) {
      break;
    }

    shot = var_ff7624b9bf5037a8[count % var_ff7624b9bf5037a8.size];
    count++;

    if(getdvarint(@ "hash_eb1b99197a53aa8b", 0)) {
      switch (getdvarint(@ "hash_eb1b99197a53aa8b", 0)) {
        case 1:
          shot = "palm_slam_left";
          break;
        case 2:
          shot = "palm_slam_right";
          break;
        case 3:
          shot = "attack_yell";
          break;
        case 4:
          shot = "attack_cradle";
          break;
        case 5:
          shot = "double_slam";
          break;
        case 99:
          level waittill(#"forever");
          break;
        default:
          break;
      }
    }

    switch (shot) {
      case #"hash_3a821fde5aa0e972":
        level thread function_4b4b390738c665e2();
        level.var_5e027c11421931b4 = "palm_slam_right";
        level.var_acb38de2d986ca07 = "palm_slam_right_react_a";
        struct = utility::getStruct("struct_boss_palm_strike_right", "targetname");
        level thread function_40821730ae13d0be(stop_flag, struct, "slam_right", "flag_slam_on_right");
        break;
      case #"hash_fd44069c942a9351":
        level thread function_4b4b390738c665e2();
        level.var_5e027c11421931b4 = "palm_slam_left";
        level.var_acb38de2d986ca07 = "palm_slam_left_react_a";
        struct = utility::getStruct("struct_boss_palm_strike_left", "targetname");
        level thread function_40821730ae13d0be(stop_flag, struct, "slam_left", "flag_slam_on_left");
        break;
      case #"hash_264ecbb95817adf0":
        level.var_5e027c11421931b4 = "attack_yell";
        level.var_acb38de2d986ca07 = "attack_yell_react";
        level thread function_a5e4a1b8a7bfb3a8(stop_flag);
        break;
      case #"hash_59cac06d7062d56d":
        level.var_5e027c11421931b4 = "attack_cradle";
        level.var_acb38de2d986ca07 = "attack_cradle_react_a";
        level thread function_afd5b750141246b3(stop_flag);
        break;
      case #"hash_dbe3b110971c0664":
        level thread function_4b4b390738c665e2();
        level.var_5e027c11421931b4 = "double_slam";
        level.var_acb38de2d986ca07 = "palm_slam_left_react_a";
        var_d8b0051cd758080d = utility::getStruct("struct_boss_palm_strike_left", "targetname");
        var_ae9bbbc9f9ae8c90 = utility::getStruct("struct_boss_palm_strike_right", "targetname");
        level thread function_40821730ae13d0be(stop_flag, var_ae9bbbc9f9ae8c90, "slam_right", "flag_slam_on_right");
        level thread function_40821730ae13d0be(stop_flag, var_d8b0051cd758080d, "slam_left", "flag_slam_on_left");
        break;
      default:
        break;
    }

    scene_struct scene::play(undefined, shot);
  }
}

function function_4b4b390738c665e2() {
  foreach(player in level.players) {
    player thread utility::player_prestream_assets("virgo_carrier_intro", "model", ["vfx_sat_wc_vgo_boss_hand_aoe_ring"], [2000], 10);
  }
}

function function_afd5b750141246b3(stop_flag, var_5299dd025d087b63) {
  var_62560b71d5467aa0 = 3;
  var_e48a04791aaa0280 = 1;
  var_17c2a64220da5ee9 = 7;
  level thread function_8df1bef1d4f39534(var_e48a04791aaa0280 + var_17c2a64220da5ee9);
  level utility::flag_set("flag_relay_hand_damage");
  level thread function_7549ebac8acf8bed(stop_flag, "right_hand", var_e48a04791aaa0280, undefined, 1);
  delay = var_e48a04791aaa0280 + var_17c2a64220da5ee9;
  wait delay;
  level notify(#"hash_c4980a0ee83ab554");
  level utility::flag_clear("flag_relay_hand_damage");

  if(level utility::flag("flag_virgo_harper_boss_3")) {
    return;
  }

  if(!level utility::flag(stop_flag) && !level utility::flag("flag_stun_harper")) {
    level thread namespace_61df759ff4848e08::function_e68ea7f6b97ccd83(stop_flag);
    level thread namespace_a445344683b95f2d::function_ae0ea9b1fbab45d2();
  }
}

function function_a5e4a1b8a7bfb3a8(stop_flag) {
  var_e48a04791aaa0280 = 2;
  var_77102bba239c9c39 = 3;
  level thread function_7549ebac8acf8bed(stop_flag, "mouth", var_e48a04791aaa0280);
  level thread function_1e614ac341444bf9("flag_yell_on_hand", stop_flag, 5, 3);
  wait var_e48a04791aaa0280 + var_77102bba239c9c39;
  level notify(#"hash_c4980a0ee83ab554");

  if(level utility::flag("flag_stun_harper")) {
    return;
  }

  if(!level utility::flag(stop_flag) && !level utility::flag("flag_stun_harper")) {
    level thread namespace_a445344683b95f2d::function_41c202a0e44c503();
  }

  var_9691453ce940a966 = utility::getStructArray("struct_harper_yell_end", "targetname");
  var_6351a09671c113a9 = [];
  var_addcc8283f2bab75 = 10;
  var_b77ad3dd49f83839 = -192;
  var_37841bc157d2b180 = 192;
  struct = utility::getStruct("struct_fake_agent", "targetname");

  if(!isDefined(level.Wizard)) {
    level.Wizard = namespace_61df759ff4848e08::function_2987bea0e44c9a52(struct);
  }

  for(i = 0; i < level.players.size; i++) {
    for(j = 0; j < var_addcc8283f2bab75; j++) {
      struct = spawnStruct();

      if(isDefined(level.players[i]) && isDefined(level.players[i].origin)) {
        struct.origin = level.players[i].origin + (randomfloatrange(var_b77ad3dd49f83839, var_37841bc157d2b180), randomfloatrange(var_b77ad3dd49f83839, var_37841bc157d2b180), 0);
        var_6351a09671c113a9[var_6351a09671c113a9.size] = struct;
      }
    }
  }

  if(var_6351a09671c113a9.size) {
    var_9691453ce940a966 = var_6351a09671c113a9;
  }

  shot_length = 2.1;
  wait_time = shot_length / var_9691453ce940a966.size;
  num_shots = var_9691453ce940a966.size;
  var_9691453ce940a966 = arrayrandomize(var_9691453ce940a966);

  for(i = 0; i < var_9691453ce940a966.size; i++) {
    if(!level utility::flag(stop_flag) && !level utility::flag("flag_stun_harper")) {
      start = level.HARPER gettagorigin("tag_fx_mouth");
      owner = level.Wizard;

      if(!isDefined(owner)) {
        owner = level.players[0];
      }

      missile = magicbullet("sat_la_ztron_fireball_virgo", start, var_9691453ce940a966[i].origin, owner);
      missile thread namespace_2e934bd8682aa640::function_658f02408d1a0c7c();
      wait wait_time;
    }
  }
}

function function_4357b8666345cc48() {
  HARPER = self;
  level.var_501ade91cd412744 = getdvarint(@ "hash_38ecac846c8aebd1", 250);
  var_c9b9e8e42c138e26 = 1.01;
  var_7dca529b2a442437 = 0.7;
  var_99c8b95a5539686a = 0.6;
  var_392485dba94150ab = 0.4;
  var_9b8acfd3a4d1b176 = getEnt("harper_clip_chest", "targetname");
  var_9b8acfd3a4d1b176 linkTo(HARPER, "j_spine4", (0, 0, 0), (0, 0, 0));
  var_9b8acfd3a4d1b176 thread function_62b28be10ddce775(var_7dca529b2a442437);
  var_2c706551a81d3ce3 = getEnt("harper_clip_head", "targetname");
  var_2c706551a81d3ce3 linkTo(HARPER, "j_head", (300, 0, 0), (0, 0, 0));
  var_2c706551a81d3ce3 thread function_62b28be10ddce775(var_c9b9e8e42c138e26);
  var_75af3246c86b9143 = getEnt("harper_clip_bicep_l", "targetname");
  var_75af3246c86b9143 linkTo(HARPER, "j_shoulder_le", (500, 0, 0), (0, 0, 0));
  var_75af3246c86b9143 thread function_62b28be10ddce775(var_99c8b95a5539686a);
  var_75af3046c86b8cdd = getEnt("harper_clip_bicep_r", "targetname");
  var_75af3046c86b8cdd linkTo(HARPER, "j_shoulder_ri", (500, 0, 0), (0, 0, 0));
  var_75af3046c86b8cdd thread function_62b28be10ddce775(var_99c8b95a5539686a);
  var_47bf54962c0f5d64 = getEnt("harper_clip_forearm_l", "targetname");
  var_47bf54962c0f5d64 linkTo(HARPER, "j_elbow_le", (500, 0, 0), (0, 0, 0));
  var_47bf54962c0f5d64 thread function_62b28be10ddce775(var_99c8b95a5539686a);
  var_47bf5a962c0f6a96 = getEnt("harper_clip_forearm_r", "targetname");
  var_47bf5a962c0f6a96 linkTo(HARPER, "j_elbow_ri", (500, 0, 0), (0, 0, 0));
  var_47bf5a962c0f6a96 thread function_62b28be10ddce775(var_99c8b95a5539686a);
  var_35893189d4624773 = getEnt("harper_clip_hand_l", "targetname");
  var_35893189d4624773 linkTo(HARPER, "j_wrist_le", (300, 0, 0), (0, 0, 0));
  var_35893189d4624773 thread function_62b28be10ddce775(var_392485dba94150ab, 1, "left");
  var_35894f89d462896d = getEnt("harper_clip_hand_r", "targetname");
  var_35894f89d462896d linkTo(HARPER, "j_wrist_ri", (300, 0, 0), (0, 0, 0));
  var_35894f89d462896d thread function_62b28be10ddce775(var_392485dba94150ab, 1, "right");
  var_81ee36206e1c7c3e = getEnt("harper_clip_hips", "targetname");

  if(isDefined(var_81ee36206e1c7c3e)) {
    var_81ee36206e1c7c3e linkTo(HARPER, "j_mainroot", (0, 0, 0), (0, 0, 0));
    var_81ee36206e1c7c3e thread function_62b28be10ddce775(var_7dca529b2a442437);
  }

  level.var_2f2a3451282d43b0 = utility::spawn_tag_origin(HARPER gettagorigin("j_head"), (0, 0, 0));
  level.var_2f2a3451282d43b0 linkTo(HARPER, "j_head", (0, 0, 0), (0, 0, 0));
}

function function_62b28be10ddce775(multiplier = 1, var_11610ec34aaae26a = 0, side = undefined) {
  self setCanDamage(1);

  while(true) {
    self waittill(#"damage", damage, attacker, direction, point, type, model, tag, part, idflags, objweapon);
    var_e13c8a94617d160e = 0;

    if(isPlayer(attacker)) {
      if(level utility::flag("flag_allow_harper_damage")) {
        damage *= 7;

        if(isDefined(objweapon) && function_ad3f7e0f31991cb8(objweapon)) {
          damage *= function_ad3f7e0f31991cb8(objweapon);
        }

        damage = multiplier * damage;
        damage = clamp(damage, 75, 2000);

        if(var_11610ec34aaae26a && level utility::flag("flag_relay_hand_damage")) {
          critical = 1;

          if(side == "right") {
            level.bubble notify(#"damage", damage, attacker, direction, point, type, model, tag, part, idflags, objweapon);
          } else {
            level.var_c232b5b056184d71 notify(#"damage", damage, attacker, direction, point, type, model, tag, part, idflags, objweapon);
          }
        }

        level notify(#"hash_a951280c14b49de7", damage);
        level thread function_aa50cba132bf03f("harper_impact", point, direction, damage, level.var_d084144714e08adc.health, level.var_1b427daee5caa57c);
        attacker damagefeedback::updatehitmarker(1, 0, var_e13c8a94617d160e, 0, undefined, undefined, undefined, undefined, 1);
        attacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", 0, self);
        continue;
      }

      attacker damagefeedback::updatedamagefeedback("hitimmune", 0, 0);
      now = gettime();

      if(!isDefined(self.var_2df28f22fff95c50) || now > self.var_2df28f22fff95c50) {
        self.var_2df28f22fff95c50 = now + level.var_501ade91cd412744;
        mp_agent_damage::function_eb8ba16055d6da7c(attacker, self, "none", undefined, undefined, 0, undefined, 1, undefined, undefined, undefined, undefined);
      }
    }
  }
}

function function_ad3f7e0f31991cb8(objweapon) {
  if(issubstr(getweaponbasename(objweapon), "polis")) {
    return 5;
  }

  if(issubstr(getweaponbasename(objweapon), "fang")) {
    return 5;
  }

  if(issubstr(getweaponbasename(objweapon), "killstreak")) {
    return 8;
  }

  return 0;
}

function function_d0d79de0e7f88c0a(delay_time, var_4ca2c72b0312e36 = 5, stop_flag) {
  var_e48a04791aaa0280 = 1.5;
  level thread function_7549ebac8acf8bed(stop_flag, "left_hand", var_e48a04791aaa0280, 50);
  var_17c2a64220da5ee9 = 6;
  level thread function_8df1bef1d4f39534(var_e48a04791aaa0280 + var_17c2a64220da5ee9);
  points = utility::getStructArray("struct_harper_yell_end", "targetname");
  var_f1bbe9fc5799e3b3 = utility::array_random(points);
  total_time = delay_time + var_e48a04791aaa0280;

  if(isDefined(delay_time)) {
    wait total_time;
  }

  level notify(#"hash_c4980a0ee83ab554");

  if(level utility::flag(stop_flag)) {
    return;
  }

  if(level utility::flag("flag_stun_harper")) {
    return;
  }

  level thread function_cf31e5d1b85a132b(var_4ca2c72b0312e36, var_f1bbe9fc5799e3b3.origin, stop_flag);
}

function function_cf31e5d1b85a132b(var_4ca2c72b0312e36, location, stop_flag) {
  level thread namespace_a445344683b95f2d::function_e0b9e67ee5cf3eb6();
  var_209d98dbafca80c = spawnStruct();
  var_209d98dbafca80c.origin = location;
  var_209d98dbafca80c.angles = (0, 0, 0);
  var_e4e6e459c5ccf7a2 = 10;
  hold_time = 1;
  level.var_b46eb55b7c43aac9 thread namespace_61df759ff4848e08::function_374a43deed4cfbf4(location, var_e4e6e459c5ccf7a2, hold_time, stop_flag, 1024);
}

function function_40821730ae13d0be(stop_flag, struct, side, var_78889a6ae509f82a) {
  level waittill(side);
  level thread namespace_a445344683b95f2d::function_24bf2574be98a7dc();
  level thread function_1e614ac341444bf9(var_78889a6ae509f82a, stop_flag);

  if(!level utility::flag(stop_flag)) {
    level thread function_1f89f29043f859c9(struct.origin);
  }
}

function function_8bcd9ea77ba8b7ef() {
  level thread function_4b4b390738c665e2();
  wait 0.4;
  struct = utility::getStruct("harper_point", "targetname");
  level thread function_1f89f29043f859c9(struct.origin);
}

function function_1e614ac341444bf9(flag_name, stop_flag, time = 3, delay = undefined) {
  if(isDefined(delay)) {
    wait delay;
  }

  if(!level utility::flag(stop_flag)) {
    level utility::flag_set(flag_name);
    level utility::flag_wait_or_timeout(stop_flag, time);
    level utility::flag_clear(flag_name);
  }
}

function function_ae9e386f3ea32a67(var_cc7ce90ddd28aa63, flag_name) {
  vol = getEnt(var_cc7ce90ddd28aa63, "targetname");

  if(!isDefined(vol)) {
    return;
  }

  while(true) {
    waitframe();

    if(level utility::flag(flag_name)) {
      foreach(player in level.players) {
        if(player istouching(vol) && player::isaliveandnotinlaststand(player)) {
          level thread function_94a7638be51399da(player);
        }
      }
    }
  }
}

function function_94a7638be51399da(player) {
  stun_duration = 4;
  playFX(level._effect["enemy_vanish"], player.origin);
  player dodamage(100000, player.origin, player);
  player thread shellshock_utility_cpmp::_shellshock(%"sat_ob_virgo_harper_crush", #"flash", stun_duration, 1, 1500);
}

function function_1f89f29043f859c9(originpoint) {
  var_d3fb25b30951cc1e = 0;
  thread namespace_2e934bd8682aa640::function_930721c6d3c319f9();
  earthquake(0.7, 0.3, originpoint, 6000);
  playFX(level._effect["harper_slam"], originpoint);
  thread namespace_2e934bd8682aa640::function_619612726bb47e08(originpoint, 6000, 1800);
  level thread function_d187490115083a94(originpoint);

  while(true) {
    max_radius = 6000;

    max_radius = getdvarfloat(@ "hash_eb0728328b9612a0", 6000);

    var_ccf9a72ba0ac0132 = 1800;

    var_ccf9a72ba0ac0132 = getdvarfloat(@ "hash_9ae12f01fd46d8a0", 1800);

    var_909f114c0f95c78a = var_d3fb25b30951cc1e;
    var_d3fb25b30951cc1e += var_ccf9a72ba0ac0132 * level.framedurationseconds;

    if(getdvarint(@ "hash_82adc06924887d53", 0)) {
      cylinder(originpoint, originpoint + (0, 0, 10), var_d3fb25b30951cc1e, (1, 1, 0), 1, 1);
    }

    player_radius = 16;

    player_radius = getdvarfloat(@ "hash_bb65ec1ec6eb3ceb", 16);

    radius_max = var_d3fb25b30951cc1e;
    radius_min = var_909f114c0f95c78a;

    foreach(player in level.players) {
      if(player::isreallyalive(player) && player.sessionstate == "playing") {
        if(!player function_dd48b56c28acb2e3(player_radius, originpoint, var_909f114c0f95c78a, var_d3fb25b30951cc1e)) {
          continue;
        }

        if(player.isstunned) {
          continue;
        }

        if(player function_140ff2f94c205438(originpoint)) {
          continue;
        }

        if(player isonground()) {
          if(getdvarint(@ "hash_82adc06924887d53", 0)) {
            cylinder(player.origin, player.origin + (0, 0, 2), player_radius, (1, 0, 0), 0, 400);
            var_ac26e3818b7168a8 = vectornormalize2(player.origin - originpoint);
            var_d791d1e26b912fad = (originpoint[0], originpoint[1], player.origin[2]);
            var_4d5d4e179e2ae0ad = var_d791d1e26b912fad + var_ac26e3818b7168a8 * var_909f114c0f95c78a;
            var_3055b5bbc6767dbe = var_d791d1e26b912fad + var_ac26e3818b7168a8 * var_d3fb25b30951cc1e;
            line(var_4d5d4e179e2ae0ad, var_3055b5bbc6767dbe, (1, 0, 0), 1, 0, 400);
          }

          player thread function_ce258bccf32cf64b(originpoint);
        }
      }
    }

    if(var_d3fb25b30951cc1e > max_radius) {
      break;
    }

    waitframe();
  }
}

function function_d187490115083a94(originpoint) {
  var_563c84cd7c4fb595 = getEntArray("veh_sat_mini_sentry", "targetname");

  foreach(turret in var_563c84cd7c4fb595) {
    if(turret utility::ent_flag("mini_sentry_deployed")) {
      turret thread function_93221f8e48fc3c75(originpoint);
    }
  }
}

function function_93221f8e48fc3c75(originpoint) {
  self endon(#"death");
  dist = distance(self.origin, originpoint);
  var_3d7bf33cc2cc22d2 = 3 * dist / 6000;
  wait var_3d7bf33cc2cc22d2;
  thread mini_sentry::function_ec8447ff35a8ead4(undefined);
}

function private function_ce258bccf32cf64b(originpoint) {
  player = self;
  stun_duration = 2;
  player utility::setplayerstunned();

  iprintlnbold("<dev string:x24>");

  if(!ob::nightmare()) {
    player dodamage(30, originpoint, player);
  } else {
    player dodamage(50, originpoint, player);
    armor_damage = player.maxarmorhealth ?? 200;
    player armor::damagearmor(armor_damage);
  }

  player thread weapon_utility::cleanupconcussionstun(stun_duration);
  player thread shellshock_utility_cpmp::_shellshock(%"sat_ob_virgo_harper_slam", #"stun", stun_duration, 1, 1500);
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79("medium", 1, player);
  player playRumbleOnEntity("damage_heavy");
}

function private function_140ff2f94c205438(originpoint) {
  player = self;

  if(!isDefined(originpoint)) {
    return false;
  }

  if(!isDefined(player.origin)) {
    return false;
  }

  z_dist = player.origin[2] - originpoint[2];

  if(z_dist > 32) {
    return true;
  }

  return false;
}

function private function_dd48b56c28acb2e3(var_aab082f582e79636, var_f643e5e392270751, var_ea37701f14081978, var_aa226a6b39c78a6a) {
  ent = self;
  var_b3f50ca949e18afc = distance2d(ent.origin, var_f643e5e392270751);
  var_54af80c7a7204cff = var_b3f50ca949e18afc - var_aab082f582e79636;
  var_548c8ec7a6fa2411 = var_b3f50ca949e18afc + var_aab082f582e79636;
  return !(var_aa226a6b39c78a6a < var_54af80c7a7204cff || var_ea37701f14081978 > var_548c8ec7a6fa2411);
}

function private stun_ai() {
  guy = self;
  guy endon(#"death");

  if(guy.maxarmorhealth > 0) {
    if(getdvarint(@ "hash_82adc06924887d53", 0)) {
      var_3a5ee50628122b9e = gettime() + 3000;

      while(gettime() < var_3a5ee50628122b9e) {
        sphere(guy getcentroid(), 3, (1, 0, 0), 0, 1);
        waitframe();
      }
    }

    return;
  }

  stun_duration = randomfloatrange(3.5, 5);
  guy notify(#"flashbang", guy.origin, 1, undefined, undefined, undefined, stun_duration);
  playFX(level._effect["enemy_vanish"], guy.origin);

  if(getdvarint(@ "hash_82adc06924887d53", 0)) {
    var_3a5ee50628122b9e = gettime() + stun_duration * 1000;

    while(gettime() < var_3a5ee50628122b9e) {
      sphere(guy getcentroid(), 3, (0, 1, 0), 0, 1);
      waitframe();
    }
  }

}

function function_4214cab27b5e5573() {
  level endon(#"hash_44942599bc2c6056");
  utility::flag_wait("<dev string:x2f>");
  setdevdvarifuninitialized(@ "hash_82adc06924887d53", 0);
  setdevdvarifuninitialized(@ "hash_eb0728328b9612a0", 6000);
  setdevdvarifuninitialized(@ "hash_9ae12f01fd46d8a0", 1800);
  setdevdvarifuninitialized(@ "hash_bb65ec1ec6eb3ceb", 16);
  var_8e273f14a460a396 = [];
  var_597facb1ef1aead2 = -1;

  while(true) {
    if(getdvarint(@ "hash_82adc06924887d53", 0) != var_597facb1ef1aead2) {
      var_597facb1ef1aead2 = getdvarint(@ "hash_82adc06924887d53", 0);

      if(var_597facb1ef1aead2) {
        var_ac78ee849045df49 = 3;
        var_56f12e2de58cf332 = -200;
        var_1d511f31b190707e = -200;
        var_184728f01d9d23a8 = 15;

        for(i = 0; i < var_ac78ee849045df49; i++) {
          var_8309b3f741652044 = hud_util::createhudelem(undefined, undefined, "<dev string:x4d>", undefined, var_56f12e2de58cf332, var_1d511f31b190707e + var_184728f01d9d23a8 * i, (0.8, 0.8, 0.2), undefined, 1.5, undefined);
          var_8309b3f741652044.alpha = 1;
          var_8e273f14a460a396[var_8e273f14a460a396.size] = var_8309b3f741652044;
        }
      } else {
        foreach(hud_elem in var_8e273f14a460a396) {
          hud_elem hud_util::destroyelem();
        }

        var_8e273f14a460a396 = [];
      }
    }

    if(var_597facb1ef1aead2) {
      var_bad534700269671b = var_8e273f14a460a396[0];
      var_bad534700269671b setdevtext("<dev string:x54>", getdvarfloat(@ "hash_eb0728328b9612a0", 6000));
      var_be081db137308e23 = var_8e273f14a460a396[1];
      var_be081db137308e23 setdevtext("<dev string:x6d>", getdvarfloat(@ "hash_9ae12f01fd46d8a0", 1800));
      var_296567948b7d8280 = var_8e273f14a460a396[2];
      var_296567948b7d8280 setdevtext("<dev string:x81>", getdvarfloat(@ "hash_bb65ec1ec6eb3ceb", 16));
    }

    wait 1;
  }
}

function function_430bfb34f5c4fc82(threshold, var_522717c720226792, delay = undefined) {
  if(isDefined(delay)) {
    wait delay;
  }

  level utility::flag_set("flag_allow_harper_damage");
  level utility::flag_clear("flag_remove_harper_objective");
  level utility::flag_clear("flag_stun_harper");

  foreach(player in level.players) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_harper", level.var_d084144714e08adc);
  }

  while(level.var_d084144714e08adc.health > threshold) {
    waitframe();
  }

  foreach(player in level.players) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }

  level utility::flag_clear("flag_allow_harper_damage");

  if(isDefined(var_522717c720226792)) {
    level utility::flag_set(var_522717c720226792);
  }
}

function function_d9ba5bc2905773d2() {
  level notify(#"hash_11f7ecde5454a29");
  level endon(#"hash_11f7ecde5454a29");
  var_8390ec86f06f7f1c = 100;

  while(true) {
    level waittill(#"hash_a951280c14b49de7", amount);

    if(isDefined(amount)) {
      var_8390ec86f06f7f1c = amount;
    }

    iprintln(var_8390ec86f06f7f1c);

    if(level utility::flag("flag_allow_harper_damage")) {
      level.var_d084144714e08adc.health -= var_8390ec86f06f7f1c;
      level callback::callback("on_boss_progress_updated", level.var_d084144714e08adc);
    }
  }
}

function function_366fad12e84f7977(threshold, var_522717c720226792, var_772501ce9a0c24da = 9) {
  scene_struct = utility::getStruct("scene_harper_boss", "targetname");
  shot = level.var_acb38de2d986ca07;
  level thread namespace_61df759ff4848e08::function_fdd5b4c27ba17b79();
  level thread function_edbe67d03b87a10a();
  level.var_d084144714e08adc.health -= level.var_59eff6329b71da12;
  level callback::callback("on_boss_progress_updated", level.var_d084144714e08adc);

  if(!isDefined(shot)) {
    shot = "hurt_hit_01";
  }

  scene_struct thread function_9d936b5b0f7e006e(var_522717c720226792, shot);
  var_e9044649c161984d = function_24ce3e590bdaa921(threshold, var_772501ce9a0c24da);
  level.HARPER setscriptablepartstate("attack", "default");

  if(var_e9044649c161984d) {
    level utility::flag_set(var_522717c720226792);
  }
}

function function_edbe67d03b87a10a(rumble = "heavy_3s", var_f654f87966fa635 = 1) {
  foreach(player in level.players) {
    player playRumbleOnEntity(rumble);
  }

  if(var_f654f87966fa635) {
    earthquakeadvanced(0.3, 0.2, 0.04, 1, level.HARPER.origin, 2000, 4000, 8000);
  }
}

function function_9d936b5b0f7e006e(var_522717c720226792, var_12736d283df53a23) {
  level thread function_8bcd9ea77ba8b7ef();
  scene::play(undefined, var_12736d283df53a23);
  level utility::flag_clear("flag_stun_harper");
}

function function_24ce3e590bdaa921(threshold, var_772501ce9a0c24da) {
  timerms = var_772501ce9a0c24da * 1000;
  start_time = gettime();

  while(level.var_d084144714e08adc.health > threshold) {
    curr_time = gettime();

    if(curr_time >= start_time + timerms) {
      break;
    }

    waitframe();
  }

  if(level.var_d084144714e08adc.health <= threshold) {
    return true;
  }

  return false;
}

function function_7549ebac8acf8bed(stop_flag, part, delay, base_health = 1500, var_ece04f6b166dd905 = 0) {
  if(var_ece04f6b166dd905) {
    level thread function_382a62f771d9c79a(base_health, part, delay);
  }

  function_4416399af57c195b(base_health, part, delay);
  level.HARPER setscriptablepartstate("attack", "default");
  level.bubble unlink();
  level.bubble.origin = level.var_38fffcf8c9c12b4;

  if(var_ece04f6b166dd905) {
    if(isDefined(level.var_c232b5b056184d71)) {
      level.var_c232b5b056184d71 unlink();
      level.var_c232b5b056184d71.origin = level.var_38fffcf8c9c12b4;
    }
  }

  if(level utility::flag("flag_stun_harper")) {
    function_366fad12e84f7977(level.var_1b427daee5caa57c, stop_flag);
    level utility::flag_clear("flag_stun_harper");
  }
}

function function_4416399af57c195b(base_health = 500, part, delay) {
  level endon(#"hash_c4980a0ee83ab554");
  var_41f26042f7f9a6ae = undefined;
  scriptable_part = undefined;
  scriptable_state = undefined;

  if(!isDefined(level.var_f0187b105d9e490e)) {
    level.var_f0187b105d9e490e = 0;
  }

  if(!isDefined(level.var_2efd05be56ec2a2c)) {
    level.var_2efd05be56ec2a2c = 0;
  }

  count = 0;

  switch (part) {
    case #"hash_e7c68238652540bc":
      tag = "tag_fx_mouth";
      offset = (0, 0, 0);
      var_41f26042f7f9a6ae = &"sat_ob_story_missions/virgo_hint_harper_mouth";
      scriptable_part = "attack";
      scriptable_state = "mouth";
      count = level.var_f0187b105d9e490e;
      level.var_f0187b105d9e490e++;
      var_d06de5bae8c0d266 = "flag_popped_mouth_attack";
      break;
    case #"hash_da2f35145aa58933":
      tag = "j_ring_ri_1";
      offset = (0, 0, 0);
      var_41f26042f7f9a6ae = &"sat_ob_story_missions/virgo_hint_harper_hand";
      scriptable_part = "attack";
      scriptable_state = "killstreak";
      count = level.var_2efd05be56ec2a2c;
      level.var_2efd05be56ec2a2c++;
      var_d06de5bae8c0d266 = "flag_popped_killstreak_attack";
      break;
    default:
      tag = "tag_fx_mouth";
      offset = (0, 0, 0);
      var_41f26042f7f9a6ae = &"sat_ob_story_missions/virgo_hint_harper_mouth";
      scriptable_part = "attack";
      scriptable_state = "mouth";
      break;
  }

  if(isDefined(delay)) {
    wait delay;
  }

  if(isDefined(var_41f26042f7f9a6ae) && function_b3536364361b680e(var_d06de5bae8c0d266, count)) {
    foreach(player in level.players) {
      player thread hints::function_877f39954b831832("harper_weak_point", var_41f26042f7f9a6ae, 4, &function_8e164960be122813);
    }
  }

  if(isDefined(scriptable_part)) {
    level.HARPER setscriptablepartstate(scriptable_part, scriptable_state);
  }

  level.bubble setCanDamage(1);
  level.bubble.origin = level.HARPER gettagorigin(tag);
  level.bubble linkTo(level.HARPER, tag, offset, (0, 0, 0));
  var_7be55e4e54c536da = 0;
  var_4c174510ce4ca4fb = level.players.size * 500;
  var_3af905cd185d7d6d = base_health;
  var_d022ec6b94b7833c = var_3af905cd185d7d6d + var_4c174510ce4ca4fb;

  while(true) {
    level.bubble waittill(#"damage", damage, attacker, direction, point, type, model, tag, part, idflags, objweapon);

    if(isPlayer(attacker)) {
      damage *= 7;

      if(isDefined(objweapon) && function_ad3f7e0f31991cb8(objweapon)) {
        damage *= function_ad3f7e0f31991cb8(objweapon);
      }

      damage = clamp(damage, 100, 5000);

      iprintln("<dev string:x9d>" + damage);

      attacker damagefeedback::updatehitmarker(1, 0, 1, 0, undefined, undefined, undefined, undefined, 1);
      attacker utility::callsharedfunc(#"hud", #"hash_eb86447382b1de03", 0, self);
      level thread function_aa50cba132bf03f("harper_bubble_impact", point, direction, damage, var_d022ec6b94b7833c, 0);
      var_d022ec6b94b7833c -= damage;

      if(var_d022ec6b94b7833c < 0) {
        level utility::flag_set("flag_stun_harper");
        level utility::flag_set(var_d06de5bae8c0d266);
        level notify(#"hash_c4980a0ee83ab554");
        break;
      }

      attacker playsoundtoplayer("evt_giant_harper_weak_spot_bullet_imp", attacker);
    }
  }
}

function function_b3536364361b680e(var_d06de5bae8c0d266, count) {
  if(level utility::flag(var_d06de5bae8c0d266)) {
    return false;
  }

  if(count < 2) {
    return false;
  }

  return true;
}

function function_bfdd00ad736bde06() {
  foreach(player in level.players) {
    player thread hints::function_877f39954b831832("harper_gas_ring", &"sat_ob_story_missions/virgo_hint_harper_ring", 5);
  }
}

function function_382a62f771d9c79a(base_health = 500, part, delay) {
  level endon(#"hash_c4980a0ee83ab554");
  tag = "j_ring_le_1";
  offset = (0, 0, 0);

  if(isDefined(delay)) {
    wait delay;
  }

  if(!isDefined(level.var_c232b5b056184d71)) {
    return;
  }

  level.var_c232b5b056184d71 setCanDamage(1);
  level.var_c232b5b056184d71.origin = level.HARPER gettagorigin(tag);
  level.var_c232b5b056184d71 linkTo(level.HARPER, tag, offset, (0, 0, 0));
  var_7be55e4e54c536da = 0;
  var_4c174510ce4ca4fb = level.players.size * 500;
  var_3af905cd185d7d6d = base_health;
  var_d022ec6b94b7833c = var_3af905cd185d7d6d + var_4c174510ce4ca4fb;

  while(true) {
    level.var_c232b5b056184d71 waittill(#"damage", damage, attacker, direction, point, type, model, tag, part, idflags, objweapon);

    if(isPlayer(attacker)) {
      damage *= 7;

      if(isDefined(objweapon) && function_ad3f7e0f31991cb8(objweapon)) {
        damage *= function_ad3f7e0f31991cb8(objweapon);
      }

      damage = clamp(damage, 100, 5000);

      iprintln("<dev string:x9d>" + damage);

      attacker damagefeedback::updatehitmarker(1, 0, 1, 0, undefined, undefined, undefined, undefined, 1);
      attacker utility::callsharedfunc(#"hud", #"hash_eb86447382b1de03", 0, self);
      level thread function_aa50cba132bf03f("harper_bubble_impact", point, direction, damage, var_d022ec6b94b7833c, 0);
      var_d022ec6b94b7833c -= damage;

      if(var_d022ec6b94b7833c < 0) {
        level utility::flag_set("flag_stun_harper");
        level utility::flag_set("flag_popped_killstreak_attack");
        level notify(#"hash_c4980a0ee83ab554");
        break;
      }

      attacker playsoundtoplayer("evt_giant_harper_weak_spot_bullet_imp", attacker);
    }
  }
}

function function_8e164960be122813() {
  if(level utility::flag("flag_stun_harper")) {
    return true;
  }

  if(level utility::flag(level.var_bf2e669910db962c)) {
    return true;
  }

  return false;
}

function function_8df1bef1d4f39534(delay) {
  level endon(#"hash_c4980a0ee83ab554");
  wait delay;
  level notify(#"hash_c4980a0ee83ab554");
}

function function_aa50cba132bf03f(var_e1ad3e0bebf392c5, point, direction = (0, 0, 1), damage, health, var_a6bda67fa3bfc568) {
  if(isDefined(damage)) {
    threshold = health - damage;

    if(threshold < var_a6bda67fa3bfc568) {
      var_e1ad3e0bebf392c5 = "harper_fatal_impact";
    }
  }

  if(isDefined(point)) {
    playFX(level._effect[var_e1ad3e0bebf392c5], point, anglesToForward(direction), anglestoup(direction));
  }
}