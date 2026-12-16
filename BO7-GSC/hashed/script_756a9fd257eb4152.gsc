/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_756a9fd257eb4152.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_3d4b3584d0660f20;
#using script_3edd59d0d3fc3262;
#using script_49e4a4c208f44b76;
#using script_50ee493a72a5e95b;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_7af4b8f37e520205;
#using script_b6e1b91bd537d5b;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\hints;
#using scripts\common\hud_util;
#using scripts\common\scene;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\objidpoolmanager;

#namespace namespace_1db368c7edbbc256;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_bd38388ec32d67fd", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LEO_JUNGLE_MANSION_DEFEND";
  activity_common::registeractivitytype("OB_LEO_JUNGLE_MANSION_DEFEND", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_MANSION_DEFEND", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_MANSION_DEFEND", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LEO_JUNGLE_MANSION_DEFEND", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_LEO_JUNGLE_MANSION_DEFEND");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_6e25173c77c2f68d();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];
  activity_instance thread function_d4451b209e692ce6();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance function_f81c0f3f181b7767();
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {
  player thread ob_story_mission_utils::function_a1cd17816bae5f6();
  player thread ob_story_mission_utils::function_f7d0042d74a8305e();
}

function function_6e25173c77c2f68d() {
  level thread namespace_4fae4dbdcfe7db94::function_46c7dd890b4e2bbb();
  level thread namespace_4fae4dbdcfe7db94::function_3c8a17513e90ef86();
}

function function_d4451b209e692ce6() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_jungle_mansion_defend_weapon", undefined, 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_mansion_defend_equipment", undefined, 1);
  utility::kill_exploder("leo_nic_rocks_falling");
  level utility::flag_set("flag_jungle_mansion_defend_start");
  thread namespace_9ecaa3f24c4e395f::function_a1ae4f6c7232a3e7();
  level utility::flag_wait("menendez_said_opening_line");
  thread function_8534dddea10f2a63();

  foreach(player in level.players) {
    player thread function_8e0c5d4551346cfd();
  }

  function_15bdedddc8a42117();
  level utility::flag_wait("flag_jungle_mansion_defend_complete");
  namespace_299913de46d0a77::mark_complete(level.players, #"leo_complete");
  namespace_b451b5202140ccde::completed(level.players);
  function_9187272fe338178f();
  thread function_1a716e982a5c8a00();
  level utility::flag_wait("jungle_escape_complete");
  coop::function_806fae511d5f0af8("sat_wc_mission1");
  utility::delaythread(3, &namespace_4fae4dbdcfe7db94::function_f20a9fe6c594f5b3, 0);

  iprintlnbold("<dev string:x24>");

  activity_instance_common::endactivity(self, 1);
}

function function_1a716e982a5c8a00() {
  foreach(player in level.players) {
    player thread hud_util::fade_out(0, "black");
  }

  level utility::flag_set("jungle_escape_complete");
}

function private function_f81c0f3f181b7767() {
  level notify(#"player_machete_cleanup");
}

function function_15bdedddc8a42117() {
  wait 1;

  if(getdvarint(@ "hash_a8875a252a5ba058") == 1) {
    return;
  }

  struct = utility::getStruct("menendez_boss_battle_start", "targetname");
  Menendez = mp_agent::spawnnewagentaitype("sat_ob_enemy_menendez_sg", struct.origin, struct.angles, "team_hundred_ninety");
  Menendez.var_24954f14e27b448d = 0;
  Menendez.maxhealth = 100000;
  Menendez.health = 100000;
  Menendez.var_e404556cbd0d36fd = &function_6582602a0f68fd95;
  Menendez.activity_instance = self;
  Menendez.fixednode = 0;
  level.Menendez = Menendez;
  playFX(level._effect["menendez_disappear"], level.Menendez.origin);
  scene_struct = utility::getStruct("menendez_boss_battle_scene");

  if(isDefined(scene_struct)) {
    scene_struct scene::play(Menendez, "spawn_air_02");
  }

  level utility::flag_set("flag_mansion_defend_menendez_spawned");

  if(!isDefined(level.var_e04c0425c57a325)) {
    level.var_e04c0425c57a325 = {};
    level.var_e04c0425c57a325.health = Menendez.health;
    level.var_e04c0425c57a325.maxhealth = Menendez.maxhealth;
    level.var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
    level.var_e04c0425c57a325 namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  }

  Menendez.var_2db3f872d9884a53 = 1;
  Menendez function_e001ffa85988a1d();
  Menendez val::set("menendez", "death", 0);
  Menendez enabletraversals(0);

  thread function_615d6701244f0601();

  foreach(player in level.players) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_leo_menendez", level.var_e04c0425c57a325);
    player.var_bd2b261ef00e20fc = 1;
  }

  vol = getnoentvolumearray("jungle_mansion_defend_vol", #targetname)[0];

  if(isDefined(vol)) {
    Menendez setgoalvolumeauto(vol);
  }

  level callback::add(#"player_item_pickup", &function_95fef2f8d4563cb8);
  function_d8234628f30a73fe(Menendez);
  level utility::flag_clear("flag_menendez_phase_1");
  level utility::flag_clear("flag_menendez_phase_2");
  level utility::flag_set("flag_jungle_mansion_defend_complete");
  ai_array = getaiarray();

  foreach(ai in ai_array) {
    if(isDefined(ai)) {
      ai ai::function_dd7b3233e5b07718(1);
    }
  }

  thread function_2b069c72b3f9b810();
  level coop::function_520fd73ba7d8bf31();
}

function function_d8234628f30a73fe(Menendez) {
  Menendez endon(#"death");
  Menendez thread function_92801fdc1e1c7aa9();
  Menendez thread function_4f28970364088329();

  while(isalive(Menendez)) {
    thread function_7200f8fd1ce9a1d1(Menendez);
    level utility::flag_waitopen("flag_menendez_phase_2");
    level utility::flag_waitopen("flag_menendez_hiding");
    thread function_7200f5fd1ce99b38(Menendez);
    level utility::flag_waitopen("flag_menendez_phase_1");
    level utility::flag_waitopen("flag_menendez_hiding");
    waitframe();
  }
}

function function_92801fdc1e1c7aa9() {
  self endon(#"death");
  Menendez = self;

  foreach(player in level.players) {
    while(true) {
      while(!player namespace_abd9cac0d6bfeb1d::function_e249014363d88413()) {
        waitframe();
      }

      vol = getnoentvolumearray("jungle_mansion_defend_machete_vol", #targetname)[0];

      if(isDefined(vol)) {
        Menendez setgoalvolumeauto(vol);
      }

      while(player namespace_abd9cac0d6bfeb1d::function_e249014363d88413()) {
        waitframe();
      }

      vol = getnoentvolumearray("jungle_mansion_defend_vol", #targetname)[0];

      if(isDefined(vol)) {
        Menendez setgoalvolumeauto(vol);
      }
    }
  }
}

function function_7200f5fd1ce99b38(Menendez) {
  Menendez endon(#"death");

  iprintlnbold("<dev string:x2e>");

  level utility::flag_set("flag_menendez_phase_1");
  thread function_2b069c72b3f9b810();
  wait 9;
  Menendez thread function_5043fe01a4f80a19();
  wait 1;
  thread namespace_9ecaa3f24c4e395f::function_bafe23e84f513772();
  var_9e3b54a70ee22a87 = 0;
  var_1216222fa6e8d9c8 = getentitylessscriptablearray("menendez_machete_attack_1", #targetname);
  var_1216222fa6e8d9c8 = arrayrandomize(var_1216222fa6e8d9c8);

  foreach(scriptable in var_1216222fa6e8d9c8) {
    scriptable.killstreak = undefined;
  }

  var_b698019543904085 = 0;
  var_434f7d320696cd30 = killstreaks::getallavailablekillstreakstructs();

  foreach(player in level.players) {
    var_a50f4ed328a50501 = player killstreaks::getkillstreakvisibleslotbyname("machete_attack");

    if(isDefined(var_a50f4ed328a50501)) {
      var_b698019543904085++;
    }
  }

  if(level.players.size > 2) {
    var_59bd668d2a7f13dc = 2;
  } else {
    var_59bd668d2a7f13dc = 1;
  }

  if(var_59bd668d2a7f13dc != 0) {
    foreach(scriptable in var_1216222fa6e8d9c8) {
      scriptable.killstreak = 1;
      var_9e3b54a70ee22a87++;

      if(var_9e3b54a70ee22a87 == var_59bd668d2a7f13dc) {
        break;
      }
    }
  }

  if(!utility::flag("first_time_seeing_machetes")) {
    utility::flag_set("first_time_seeing_machetes");
    level callback::add(#"player_item_pickup", &function_2017c8b6218dfcd8);
    thread namespace_9ecaa3f24c4e395f::function_a65dfef372c1f7be();
    thread namespace_9ecaa3f24c4e395f::function_8c2446115a20c61f();
  }

  foreach(var_43535a0cd101c76b in var_1216222fa6e8d9c8) {
    wait randomfloatrange(0.5, 1);

    if(!isDefined(self.var_e1325ac306e67d5c)) {
      self.var_e1325ac306e67d5c = 1;
      removeallcorpses();
    }

    var_77141bae8b4a69f8 = undefined;

    if(isDefined(var_43535a0cd101c76b.killstreak)) {
      var_77141bae8b4a69f8 = 1;
    }

    namespace_abd9cac0d6bfeb1d::function_bfee43bcb0dcc192(var_43535a0cd101c76b, 1, var_77141bae8b4a69f8);
  }

  utility::delaythread(5, &utility::flag_set, "all_machetes_landed");
  self.var_e1325ac306e67d5c = undefined;
  level utility::flag_clear("machete_covernode_cleanup");
  utility::delaythread(0, &namespace_9ecaa3f24c4e395f::function_810032fd4c26542c);
  Menendez function_23fd688dc9f44fa2(10);
  wait 10;
  level utility::flag_clear("flag_menendez_phase_1");
  level utility::flag_set("machete_covernode_cleanup");
}

function function_8e0c5d4551346cfd() {
  self endon(#"death_or_disconnect");
  self waittill(#"hash_8943775221cd8eed");
  hints::function_877f39954b831832("leo_scorestreak_hint", &"sat_ob_story_missions/leo_scorestreak_hint", 10);
}

function private function_2017c8b6218dfcd8(params) {
  if(params.itembundle.ref == "machete_attack") {
    level notify(#"hash_aab34fe95e899cdf");
    level notify(#"menendez_come_back_early");
  }
}

function private function_95fef2f8d4563cb8(params) {
  if(params.itembundle.ref == "machete_attack") {
    params.player notify(#"hash_8943775221cd8eed");
  }
}

function function_4f28970364088329() {
  self endon(#"death");
  childthread function_3157eb346ec5d3ad();

  while(true) {
    value = utility::waittill_any_return("player_damage", "player_close", "machete_damage");

    if(value == "player_damage") {
      thread namespace_9ecaa3f24c4e395f::function_a641d59919b24d4d();
    }

    if(value == "player_close") {
      thread namespace_9ecaa3f24c4e395f::function_a641d59919b24d4d();
    }

    var_988e579ca34b812a = 2;

    if(value == "machete_damage") {
      var_988e579ca34b812a = 10;
      self.var_630cdbbf7e79e695 = 1;
      utility::delaythread(2, &namespace_9ecaa3f24c4e395f::function_a23c5819c07794c4);
    }

    if(!ai::function_4dfef669cb588e3f(self)) {
      if(!isDefined(self.var_e1ae707d39ac7ee)) {
        vol = getnoentvolumearray("jungle_mansion_defend_vol", #targetname)[0];

        if(isDefined(vol)) {
          self setgoalvolumeauto(vol);
        }

        self clearpath();
        self cleargoalentity();
        self cleargoalvolume();
        self.var_e1ae707d39ac7ee = 1;
      }

      function_23fd688dc9f44fa2(var_988e579ca34b812a);
    }

    waitframe();
  }
}

function function_3157eb346ec5d3ad() {
  self endon(#"death");
  min_dist = squared(256);

  while(true) {
    foreach(player in level.players) {
      if(distancesquared(player.origin, self.origin) <= min_dist) {
        self notify(#"player_close");
      }
    }

    waitframe();
  }
}

function function_23fd688dc9f44fa2(var_988e579ca34b812a) {
  self endon(#"death");

  foreach(player in level.players) {
    if(player utility::ent_flag("machete_attack_active") && !self.var_630cdbbf7e79e695) {
      return;
    }
  }

  self.var_630cdbbf7e79e695 = 0;
  level utility::flag_set("flag_menendez_hiding");
  level endon(#"flag_menendez_hiding");
  self notify(#"hiding");
  wait 0.5;
  playFX(level._effect["menendez_disappear"], self.origin);
  var_ec1c31fa538615fa = utility::getStruct("menendez_hide");
  self forceteleport(var_ec1c31fa538615fa.origin, var_ec1c31fa538615fa.angles);

  if(!isDefined(var_988e579ca34b812a)) {
    var_988e579ca34b812a = 2;
  }

  utility::waittill_any_timeout(var_988e579ca34b812a, "menendez_come_back_early");
  var_2a967179b9d0ed94 = utility::getStructArray("menendez_teleport_structs", "targetname");
  teleport_struct = utility::array_random(var_2a967179b9d0ed94);
  playFX(level._effect["menendez_disappear"], teleport_struct.origin);
  self forceteleport(teleport_struct.origin, teleport_struct.angles);
  self notify(#"hash_b8fab9c011b5b71d");
  self notify(#"teleport_done");
  level utility::flag_clear("flag_menendez_hiding");
}

function function_7200f8fd1ce9a1d1(Menendez) {
  Menendez endon(#"death");

  iprintlnbold("<dev string:x36>");

  level utility::flag_set("flag_menendez_phase_2");
  wait 5;
  thread namespace_9ecaa3f24c4e395f::function_84f64aba9bceb39c();
  thread menendez_summon();
  Menendez function_5043fe01a4f80a19();
  wait 5;
  level utility::flag_clear("flag_menendez_phase_2");
}

function function_5043fe01a4f80a19() {
  Menendez = self;
  Menendez endon(#"death");
  Menendez.var_a12c1158c80b4d33 = 1;
  Menendez thread function_98e4e2eb1aebb401();
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 3, undefined, level.players, undefined, undefined, 1);
  Menendez scene::play([Menendez], "enter", "sat_ai_menendez_summon");
  Menendez thread scene::play([Menendez], "loop", "sat_ai_menendez_summon");
  level.Menendez utility::waittill_any_timeout(5, "machete_damage", "said_vo_line");
  Menendez scene::play([self], "exit", "sat_ai_menendez_summon");
  Menendez.var_a12c1158c80b4d33 = 0;
  Menendez notify(#"menendez_summoning_done");
}

function function_98e4e2eb1aebb401() {
  playFXOnTag(level._effect["menendez_summon"], self, "tag_origin");
  utility::waittill_any("menendez_summoning_done");

  if(self) {
    stopFXOnTag(level._effect["menendez_summon"], self, "tag_origin");
  }
}

function menendez_summon() {
  struct = utility::getStruct("machete_killstreak_center", "targetname");

  if(!isDefined(self.var_184cf0268d8bbdd3)) {
    var_bd3dc139b2001bb2 = "leo_jungle_mansion_defend_summons_enc";
    self.var_184cf0268d8bbdd3 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 1, 1, 0);
    ai_spawn_director::function_71b3c575c1426546(var_bd3dc139b2001bb2, &function_5eab8d07c77aaf, [self]);
    namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(self.var_184cf0268d8bbdd3, &function_7626cf8ff0ad9dba, [self]);
    namespace_76de21d55cf80789::function_d33de057e760c97b(self.var_184cf0268d8bbdd3, &function_7a7e5871130af681, [self]);
  }

  if(level.players.size > 2) {
    function_a748fd0f51127844(self.var_184cf0268d8bbdd3, 3);
    function_bbd192652d1a9e18(self.var_184cf0268d8bbdd3, 20);
  } else {
    function_a748fd0f51127844(self.var_184cf0268d8bbdd3, 3);
    function_bbd192652d1a9e18(self.var_184cf0268d8bbdd3, 10);
  }

  wait 2;

  if(level.players.size > 2) {
    function_a748fd0f51127844(self.var_184cf0268d8bbdd3, 3);
    function_bbd192652d1a9e18(self.var_184cf0268d8bbdd3, 11);
    return;
  }

  function_a748fd0f51127844(self.var_184cf0268d8bbdd3, 3);
  function_bbd192652d1a9e18(self.var_184cf0268d8bbdd3, 5);
}

function function_7626cf8ff0ad9dba(request_id, userdata) {
  if(level utility::flag("flag_menendez_phase_2")) {
    return true;
  }

  return false;
}

function function_7a7e5871130af681(request_id, userdata) {
  if(utility::flag("flag_jungle_mansion_defend_complete")) {
    return true;
  }

  return false;
}

function function_2b069c72b3f9b810() {
  var_227d885498ef24b = getlootscriptablearray("obloot_killstreak_machete_attack");

  if(var_227d885498ef24b.size > 0) {
    foreach(loot in var_227d885498ef24b) {
      if(isDefined(loot)) {
        loot thread common_item::items_scriptable_waitandcleanup(1);
      }
    }
  }
}

function function_5eab8d07c77aaf(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity_instance = userdata;
  agent.activity_instance = activity_instance;

  if(isDefined(agent.classname) && !issubstr(agent.classname, "machete")) {}
}

function function_8534dddea10f2a63() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_1b7e022b48fc6f86");

  while(!isDefined(level.Menendez)) {
    wait 0.2;
  }

  wait 1.5;
  z_offset = 80;
  obj_id = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_boss");

  if(!isDefined(self.var_b8a81212f5cac515)) {
    self.var_b8a81212f5cac515 = [];
  }

  self.var_b8a81212f5cac515[self.var_b8a81212f5cac515.size] = obj_id;
  objidpoolmanager::objective_set_play_intro(obj_id, 0);
  objidpoolmanager::objective_set_play_outro(obj_id, 0);
  objidpoolmanager::update_objective_onentity(obj_id, level.Menendez);
  objidpoolmanager::update_objective_setzoffset(obj_id, z_offset);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  self.objective_id = obj_id;
  level.Menendez thread function_7e92ce8cb1ffe614();
  level.Menendez thread function_14a93e06c206eab1();
}

function function_7e92ce8cb1ffe614() {
  activity_instance = self.activity_instance;
  self waittill(#"death");
  activity_instance ob_story_mission_utils::function_bf67716fb8dfd3d4(activity_instance.objective_id, level.players);
}

function function_14a93e06c206eab1() {
  self endon(#"death");
  activity_instance = self.activity_instance;

  while(true) {
    self waittill(#"hiding");
    activity_instance ob_story_mission_utils::function_bf67716fb8dfd3d4(activity_instance.objective_id, level.players);
    self waittill(#"hash_b8fab9c011b5b71d");
    activity_instance ob_story_mission_utils::function_d5c26a8718a339cd(activity_instance.objective_id, level.players);
  }
}

function function_e001ffa85988a1d() {
  self.var_124e2de335679c9a = [];
  self.var_124e2de335679c9a["hellstorm"] = [0, "ALL"];
  self.var_124e2de335679c9a["valkyrie"] = [0.25, "MOD_EXPLOSIVE"];
  self.var_124e2de335679c9a["machete_killstreak"] = [0.35, "MOD_EXPLOSIVE"];
  self.var_124e2de335679c9a["_la_"] = [0.25, "ALL"];
  self.var_27df02d03462da8a["warmachine"] = [0.125, "MOD_GRENADE"];
  self.var_124e2de335679c9a["c4"] = [0.15, "MOD_EXPLOSIVE"];
  self.var_124e2de335679c9a["default_exp"] = [[1, "MOD_SPECIAL_KILL"], [0.125, "MOD_EXPLOSIVE"], [0.125, "MOD_GRENADE"], [0.1, "MOD_GRENADE_SPLASH"], [0.125, "MOD_PROJECTILE"], [0.1, "MOD_PROJECTILE_SPLASH"]];
}

function function_6582602a0f68fd95(einflictor, attacker, idamage, idflags, damagetype, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  damage = 0;

  if(!self.invulnerable && self.health > 1) {
    if(isPlayer(attacker)) {
      self notify(#"player_damage");
      explosivedamage = damagetype == "MOD_EXPLOSIVE" || damagetype == "MOD_PROJECTILE" || damagetype == "MOD_PROJECTILE_SPLASH" || damagetype == "MOD_GRENADE_SPLASH" || damagetype == "MOD_IMPACT" || damagetype == "MOD_GRENADE" || damagetype == "MOD_SPECIAL_KILL";
      damage = idamage;
      damage = function_86b186b259920cfb(idamage, damagetype, sweapon.basename, einflictor);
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

  function_7b034e113ba9db30(self.health - damage);
  return damage;
}

function private function_7b034e113ba9db30(newhealth) {
  Menendez = self;

  if(isDefined(Menendez.var_1c6c290483197f94) && isDefined(Menendez.var_48a1ce658bbc7378)) {
    var_c87d1d0c83eabe76 = int(Menendez.maxhealth * Menendez.var_1c6c290483197f94);

    if(newhealth <= var_c87d1d0c83eabe76) {
      Menendez notify(Menendez.var_48a1ce658bbc7378);
    }
  }

  if(newhealth > 1) {
    var_35069c22d08b1f24 = newhealth / Menendez.maxhealth;
    Menendez notify(#"health_pct", var_35069c22d08b1f24);
  } else if(!Menendez.var_b7437a2d0279e0ac) {
    Menendez thread function_a6f4ef945631a40b();
  }

  Menendez function_68eb2f3b0a8d487b(newhealth);
}

function private function_68eb2f3b0a8d487b(newhealth) {
  level.var_e04c0425c57a325.health = newhealth;
  level.var_e04c0425c57a325.maxhealth = self.maxhealth;

  foreach(player in level.players) {
    if(!isDefined(player.var_bd2b261ef00e20fc)) {
      player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_leo_menendez", level.var_e04c0425c57a325);
      player.var_bd2b261ef00e20fc = 1;
    }
  }

  level callback::callback("on_boss_progress_updated", level.var_e04c0425c57a325);
}

function function_86b186b259920cfb(dmg, damagetype, weaponname, einflictor) {
  if(isDefined(einflictor.model) && issubstr(einflictor.model, "machete")) {
    level.Menendez notify(#"machete_damage");
    level notify(#"hash_2e8affb0a8181c9c");
    weaponname = "machete_killstreak";
    target_pct = function_a3c4c29da94f3399();
    dmg = self.maxhealth * target_pct;
  }

  return dmg;
}

function function_a3c4c29da94f3399() {
  switch (level.players.size) {
    case 1:
      target_pct = 0.34;
      break;
    case 2:
      target_pct = 0.34;
      break;
    case 3:
      target_pct = 0.2;
      break;
    default:
      target_pct = 0.2;
      break;
  }

  return target_pct;
}

function function_dcdb69dc09717b57(var_62e8c2676f7835ce) {
  self.var_dcdb69dc09717b57 = var_62e8c2676f7835ce;
}

function function_7fab323d73cd9077(var_5bb4914ea227874, notify_str) {
  self.var_1c6c290483197f94 = var_5bb4914ea227874;
  self.var_48a1ce658bbc7378 = notify_str;
}

function function_a6f4ef945631a40b() {
  self.var_b7437a2d0279e0ac = 1;

  foreach(player in level.players) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }

  level callback::callback(#"hash_4e1cf067258c61ba", {
    #Menendez: self, #players: level.players
  });
  wait 0.5;
  val::reset_all("menendez");

  if(isDefined(self)) {
    ai::function_dd7b3233e5b07718(1);
  }

  self notify(#"death");
}

function function_9187272fe338178f() {
  wait 1;
  namespace_4fae4dbdcfe7db94::function_f20a9fe6c594f5b3(1);
  wait 1;
  scene_sat_cin_leo_menendez_boss_outro = utility::getStruct("scene_sat_cin_leo_menendez_boss_outro", "targetname");

  if(isDefined(scene_sat_cin_leo_menendez_boss_outro)) {
    utility::flag_set("flag_menendez_boss_outro_play");
    scene_sat_cin_leo_menendez_boss_outro scene::play(undefined, undefined, "scene_sat_wc_s2_cin_leo_menendez_boss_outro");
  }
}

function function_615d6701244f0601() {
  if(!isDefined(level.Menendez)) {
    return;
  }

  level.Menendez endon(#"death");
  setdevdvarifuninitialized(@ "hash_aabc5b3a11030a43", "<dev string:x3e>");

  while(true) {
    if(getdvarint(@ "hash_aabc5b3a11030a43")) {
      setDvar(@ "hash_aabc5b3a11030a43", 0);

      if(isDefined(level.Menendez)) {
        level.Menendez dodamage(level.Menendez.health, level.Menendez.origin, level.player, undefined, "<dev string:x40>");
        level.Menendez dodamage(level.Menendez.health, level.Menendez.origin, level.player, undefined, "<dev string:x40>");
        level.Menendez dodamage(level.Menendez.health, level.Menendez.origin, level.player, undefined, "<dev string:x40>");
        level.Menendez function_a6f4ef945631a40b();
      }
    }

    wait 0.1;
  }
}

function private function_e51b46ee88455812() {
  if(!getdvarint(@ "hash_b6aa82400068a911", 0)) {
    return;
  }

  var_c08e416ea9c0b61 = (-3230, -9200, -1530);
  var_b973acb80d025818 = (-2515, -10442, -1534);
  var_4699f902e592bce4 = (-3250, -9421, -960);
  var_82a080114d9dcbe2 = (52, 0, 0);
  var_be1a9095d4431c2e = (1, 0, 0);
  var_3ba51b890dfb66b9 = (0, -1, 0);
  var_c7c710606d9906cd = (-2567, -10512, -1159);
  var_b92a5a6837ed4865 = (42, 90, 0);
  var_5c930a4a5f795b51 = (0, 1, 0);
  var_ec48099dbbf65156 = (1, 0, 0);
  val::group_register("machete_target_select_input_group", ["usability", "killstreaks", "supers", "gesture", "fire", "ads", "weapon_switch", "allow_movement", "offhand_weapons", "allow_jump", "crouch", "prone", "mantle"]);
  level thread function_f59629af6dd2dc83(var_c08e416ea9c0b61, var_4699f902e592bce4, var_82a080114d9dcbe2, var_be1a9095d4431c2e, var_3ba51b890dfb66b9);
  level thread function_f59629af6dd2dc83(var_b973acb80d025818, var_c7c710606d9906cd, var_b92a5a6837ed4865, var_5c930a4a5f795b51, var_ec48099dbbf65156);
}

function private function_f59629af6dd2dc83(position, campos, camangles, var_6db3b44cbcb854b5, var_d8a052d0ee221a1a) {
  level endon(#"player_machete_cleanup");
  var_30834816f774d312 = spawn("trigger_radius", position, undefined, 32, 72);
  var_30834816f774d312.var_16fe894dd0b1b6ee = 3;
  var_81527f08defa026f = spawn("script_model", position, undefined, 1);
  var_81527f08defa026f setModel(%"c_sat_gear_weapons_hero_edge_machete_01");
  var_81527f08defa026f.angles = (180, 0, 0);
  var_30834816f774d312.var_81527f08defa026f = var_81527f08defa026f;
  cam_ent = utility::function_1808878d1c511ce8(campos, camangles);
  cam_ent.var_4803645b4f2e603b = campos;
  cam_ent.var_50e2af5a99d98635 = camangles;
  var_30834816f774d312.cam_ent = cam_ent;
  var_e43b1c3779fc238c = (-2690, -9361, -1855);
  target_marker = utility::spawn_tag_origin(var_e43b1c3779fc238c, (0, 0, 0));
  var_30834816f774d312.target_marker = target_marker;
  var_30834816f774d312 thread function_502b461c7f3f7ab8();
  var_c65b3b3b85d177eb = 0.35;

  while(true) {
    var_9111443cdc2de3ad = outline::outlineenableforall(var_81527f08defa026f, "outlinefill_depth_orange", "level_script");
    var_30834816f774d312 waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    outline::outlinedisable(var_9111443cdc2de3ad, var_81527f08defa026f);

    if(!isDefined(player)) {
      continue;
    }

    var_30834816f774d312 function_88fada7ec7b2544f(player, var_c65b3b3b85d177eb);
    target_marker.origin = var_e43b1c3779fc238c;
    target_marker dontinterpolate();
    target_marker showtoplayer(player);
    player thread function_e08a75a0ba8a3252(target_marker, var_6db3b44cbcb854b5, var_d8a052d0ee221a1a);
    confirmed = player function_3777fe901879ed0f();
    var_e0ae99564f3ab01f = target_marker.origin;
    target_marker hide();

    if(confirmed) {
      var_30834816f774d312.var_16fe894dd0b1b6ee -= 1;
      var_f790246715d28a17 = trace::create_default_contents(1);
      var_687f3eea0075eb21 = trace::sphere_trace(var_e0ae99564f3ab01f + (0, 0, -20), var_e0ae99564f3ab01f + (0, 0, 100), 5, undefined, var_f790246715d28a17);
      target_pos = var_687f3eea0075eb21["shape_position"];
      player scripted_widgets::destroy("scripted_widget_input_prompts_machete_attack");
      var_402653d154a75a2 = (0, randomint(359), 0);
      var_550aaaf4eba428d1 = spawnscriptable(%"sat_ob_machete_attack_target", target_pos, var_402653d154a75a2);

      if(isDefined(var_550aaaf4eba428d1)) {
        level thread namespace_abd9cac0d6bfeb1d::function_bfee43bcb0dcc192(var_550aaaf4eba428d1, player);
        player thread function_f80572388651d297(cam_ent, target_pos, var_402653d154a75a2);

        iprintlnbold("<dev string:x51>");

        msg = player utility::waittill_notify_or_timeout_return("machete_impact", 5);

        if(msg == "machete_impact") {
          var_5b8c09bbc3b502cf = 1.2;
          wait var_5b8c09bbc3b502cf;
        }
      }
    }

    var_30834816f774d312 function_149eecff530b6574(var_c65b3b3b85d177eb);
    cam_ent.origin = cam_ent.var_4803645b4f2e603b;
    cam_ent.angles = cam_ent.var_50e2af5a99d98635;

    if(var_30834816f774d312.var_16fe894dd0b1b6ee > 0) {
      var_ddac7359f57f1447 = 3;
      wait var_ddac7359f57f1447;
      continue;
    }

    break;
  }

  var_30834816f774d312 notify(#"player_machete_cleanup");
}

function private function_88fada7ec7b2544f(player, var_64cbe8abf19abe55) {
  var_891ee1eb15477106 = self;
  var_891ee1eb15477106.var_2ad11194ee9b45bf = player;
  player startcameratween(var_64cbe8abf19abe55);
  player cameralinkTo(var_891ee1eb15477106.cam_ent, "tag_origin", 0, 1);
  player val::set("machete_target_select", "damage", 0);
  player val::set("machete_target_select", "show_weapon_hud", 0);
  player val::group_set("machete_target_select_input_group", 0);
  player function_fdbd6fe685a4f088(1);
  var_9b9a617acbbefcc6 = scripted_widgets::function_652736891a41e948("scripted_widget_input_prompts_machete_attack");
  player scripted_widgets::create("scripted_widget_input_prompts_machete_attack", var_9b9a617acbbefcc6);
  wait var_64cbe8abf19abe55;
}

function private function_149eecff530b6574(var_64cbe8abf19abe55) {
  var_891ee1eb15477106 = self;
  player = var_891ee1eb15477106.var_2ad11194ee9b45bf;
  var_891ee1eb15477106.var_2ad11194ee9b45bf = undefined;

  if(isDefined(player)) {
    player endon(#"death");
    player notify(#"hash_7b4f4f22004c4a24");
    player startcameratween(var_64cbe8abf19abe55);
    player cameraunlink();
    player scripted_widgets::destroy("scripted_widget_input_prompts_machete_attack");
    wait var_64cbe8abf19abe55;
    player function_fdbd6fe685a4f088(0);
    player val::group_reset("machete_target_select_input_group");
    player val::reset_all("machete_target_select");
  }
}

function private function_f80572388651d297(cament, targetpos, targetangles) {
  player = self;
  player endon(#"death_or_disconnect");
  player endon(#"hash_7b4f4f22004c4a24");
  var_3766d5f298eb1503 = 0;
  var_143a01658f6d3b0 = 1;
  var_90ddd447fd5771cd = getdvarint(@ "hash_93ac4cf951b95023", var_143a01658f6d3b0);

  if(var_90ddd447fd5771cd == var_3766d5f298eb1503) {
    var_2b2210ebb0eda265 = 1;
    var_f39f191b77c6a1b5 = 0.3;
    var_1372996106522cfe = 0.6;
    assert(var_f39f191b77c6a1b5 + var_1372996106522cfe < var_2b2210ebb0eda265);
    level utility::delaythread(0.3, &game_utility::fadetoblackforplayer, player, 1, 0.6);
    player waittill(#"hash_239e44f35dbbed45", machete);
    level thread game_utility::fadetoblackforplayer(player, 0, 0.3);
    cament dontinterpolate();

    while(true) {
      var_e4c77603ecb18f31 = (280, -70, 120);
      var_e5a2239d3842f326 = rotatevector(var_e4c77603ecb18f31, machete.angles);
      new_pos = machete.origin + var_e5a2239d3842f326;
      var_3c8b79a3f8f08b83 = new_pos[2] - targetpos[2] < 250;

      if(var_3c8b79a3f8f08b83) {
        var_e4c77603ecb18f31 = (350, -150, 600);
        var_e5a2239d3842f326 = rotatevector(var_e4c77603ecb18f31, targetangles);
        new_pos = targetpos + var_e5a2239d3842f326;
      }

      var_ea40e0af76de736d = vectorNormalize(targetpos - new_pos);
      new_angles = vectortoangles(var_ea40e0af76de736d);
      cament.origin = new_pos;
      cament.angles = new_angles;
      waitframe();
    }

    return;
  }

  if(var_90ddd447fd5771cd == var_143a01658f6d3b0) {
    player waittill(#"hash_239e44f35dbbed45", machete);
    game_utility::fadetoblackforplayer(player, 1, 1);
    var_e4c77603ecb18f31 = (150, -800, 700);
    var_e5a2239d3842f326 = rotatevector(var_e4c77603ecb18f31, targetangles);
    cament.origin = targetpos + var_e5a2239d3842f326;
    cament dontinterpolate();
    level thread game_utility::fadetoblackforplayer(player, 0, 1);

    while(true) {
      var_8185c8993b85b863 = vectorNormalize(machete.origin - cament.origin);
      new_angles = vectortoangles(var_8185c8993b85b863);
      cament.angles = new_angles;
      waitframe();
    }
  }
}

function private function_502b461c7f3f7ab8() {
  var_891ee1eb15477106 = self;
  utility::waittill_any_ents(level, "player_machete_cleanup", var_891ee1eb15477106, "player_machete_cleanup");
  var_891ee1eb15477106 thread function_149eecff530b6574(0.1);
  var_891ee1eb15477106.var_81527f08defa026f delete();
  var_891ee1eb15477106.cam_ent delete();
  var_891ee1eb15477106.target_marker delete();
  var_891ee1eb15477106 delete();
}

function private function_fdbd6fe685a4f088(isoccupied) {
  player = self;

  if(isoccupied) {
    player playerhide();
    return;
  }

  player playershow();
}

function private function_3777fe901879ed0f() {
  player = self;
  player endon(#"death_or_disconnect");
  player notifyonplayercommand("machete_fire", "+attack");
  player notifyonplayercommand("machete_cancel", "+stance");
  player notifyonplayercommand("machete_cancel", "+activate");
  var_5b13fb887df91d06 = utility::waittill_any_return("machete_fire", "machete_cancel");
  player notifyonplayercommandremove("machete_fire", "+attack");
  player notifyonplayercommandremove("machete_cancel", "+stance");
  player notifyonplayercommandremove("machete_cancel", "+activate");
  player notify(#"hash_2e7116bd865240d2");
  return var_5b13fb887df91d06 == "machete_fire";
}

function private function_e08a75a0ba8a3252(marker, var_6db3b44cbcb854b5, var_d8a052d0ee221a1a) {
  player = self;
  player endon(#"death_or_disconnect");
  player endon(#"hash_2e7116bd865240d2");
  var_89e3f2b8272afb8d = 0;
  InvalidOpCode(0x8f);
}