/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18d7039086efdb01.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_208a12cbcccbfa63;
#using script_353e34c229ca1589;
#using script_3cb3908b3094b567;
#using script_409e412fa44b6c91;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_6995a3eb7d571a9f;
#using scripts\mp\common\equipment\support_box.gsc;
#using script_6bfbb3133de71bd5;
#using script_762e73cd6088bff;
#using script_7a62a760eea61a84;
#using script_7af4b8f37e520205;
#using script_7f23d8e377c5b6c4;
#using script_9b5f893c39bde3a;
#using scripts\anim\battlechatter;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\equipment;
#using scripts\mp\execution;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\meatshield;
#using scripts\mp\mp_dialogue;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;

#namespace namespace_87424c153f91443f;

function trainingcourse_init() {
  if(getdvarint(@ "hash_cc23353bb35352e", 0) == 1) {
    setdevdvar(@ "scr_devchangetimelimit", 0);
  }

  setDvar(@ "scr_game_matchstarttime", 0);
  setDvar(@ "scr_game_forceuav", 1);
  out_of_bounds_time = 2;

  setDvar(@ "scr_outofboundstime", out_of_bounds_time);

  level.outofboundstime = out_of_bounds_time;
  setDvar(@ "hash_7bdf6d033065ef17", 0);
  setdvarifuninitialized(@ "hash_5bb18d4eb7794e87", 1);
  setdvarifuninitialized(@ "hash_a8d60dcb66f59524", 0);
  setdvarifuninitialized(@ "hash_82feb18c2130951a", 1);
  setdvarifuninitialized(@ "hash_fb237c32ec4de2b9", 1);
  setdvarifuninitialized(@ "hash_49befb9786f9fda", 0);
  setdvarifuninitialized(@ "hash_8e70563bddaf0da", 1);
  setdvarifuninitialized(@ "hash_49ee092bdec92e4e", 1);
  setdvarifuninitialized(@ "hash_cac037f7cbcd9ab4", 1);
  setdvarifuninitialized(@ "hash_8d82e300c99f95b0", 1);
  setdvarifuninitialized(@ "hash_a414be2abcef64ba", 1);
  setDvar(@ "hash_4528e47c441d9c0a", 1);
  level._effect["vfx_muzzle_flash"] = loadfxasset("vfx_t10_core_weapons_muz_ar_able18");
  level._effect["vfx_sat_gameplay_flare_traincourse"] = loadfxasset("vfx_sat_gameplay_flare_traincourse");
  level.onplayerconnect = &onplayerconnect;
  level.onplayerdisconnect = &onplayerdisconnect;
  level.modespawnclient = &onplayerrespawn;
  level.endgame = &function_9cc26a2c4cf82d07;
  level.var_5cda5e5f3aa0d6cb = &getwinningteam;
  level.var_bf9f86692b45ce4 = &function_bf9f86692b45ce4;
  level.var_6a8434dc97e87103 = 1;
  function_3160c3f47051cdc3();
  callback::add(#"hash_57a74c8771bf7e7", &function_5e1ae482077473ff);
  level.var_f958662d5ff599ae = "t10_decor_gunfight_flag_01";
  level.var_c03063b5f4fc2dde = [];
  level.var_2e61ab2b37d9ba6f = [];
  level.var_6c97adc07a70b7fc = [];
  level.bot_pool = [];
  level.var_e104d2f44c811043 = 0;
  level.var_f5062c36d13e920c = 1;
  level.var_b3e7a6423912e4b7 = function_753a55cf69adc665();

  setDvar(@ "scr_disable_forfeit", 1);

  utility::registersharedfunc(#"gametype", #"hash_e5435a50cbd76321", &utility::always_true);
  utility::registersharedfunc(#"killstreak", #"hash_8d28ad2c7f7f7cac", &namespace_47bdc2ae1bd4d592::function_c4f5af3bc71978ee);
  utility::registersharedfunc(#"killstreak", #"hash_f9b3918b698c1d60", &namespace_47bdc2ae1bd4d592::killstreak_end);
  utility::registersharedfunc(#"killstreak", #"hash_ce704e5491be04ff", &namespace_47bdc2ae1bd4d592::function_5fec3b2add1b94e0);
  utility::registersharedfunc(#"support_box", #"hash_2bcba37b6b3b1e84", &supportbox_used);
  utility::registersharedfunc(#"support_box", #"hash_8cd31b4309cbca76", &supportbox_deleted);
  utility::registersharedfunc(#"killstreak", #"hash_d5feedce982670dd", &namespace_512cbd6ffc19387::function_e8d6f6d526d3e9d2);
  utility::registersharedfunc(#"dart_mark_zero", #"disabletargetmarker", &namespace_512cbd6ffc19387::function_e8d6f6d526d3e9d2);

  if(getdvarint(@ "hash_a66238671043ea83", 0)) {
    utility::registersharedfunc(#"sentry_gun", #"onplaced", &function_fb12393bf40719fa);
    utility::registersharedfunc(#"sentry_gun", #"monitordamage", &function_1ab097e94d229d75);
  }

  callback::add(#"reload_start", &namespace_47bdc2ae1bd4d592::function_aa4c8736e7957afd);

  if(level.var_5c715da980592563) {
    level thread cp01_tent_a_centered_cs::main();
  }

  level.var_790bed8c7949c7c6 = !namespace_47bdc2ae1bd4d592::function_f0999c39797a8308() ? "super_black_hat" : "super_ammo_drop";
  level.var_714c7ea0347def6a = [];
  level.var_67361f68db6dcf34 = [];
  var_5f4f7f5d41deed90 = [];
  var_5f4f7f5d41deed90["instance_1"] = "Intro_cinematic";
  var_5f4f7f5d41deed90["instance_2"] = "Intro_cinematic_02";
  var_5f4f7f5d41deed90["instance_3"] = "Intro_cinematic_03";
  var_5f4f7f5d41deed90["instance_4"] = "Intro_cinematic_04";
  var_5f4f7f5d41deed90["instance_5"] = "Intro_cinematic_05";
  var_5f4f7f5d41deed90["instance_6"] = "Intro_cinematic_06";
  var_5f4f7f5d41deed90["instance_7"] = "Intro_cinematic_07";
  var_5f4f7f5d41deed90["instance_8"] = "Intro_cinematic_08";
  var_5f4f7f5d41deed90["instance_9"] = "Intro_cinematic_09";
  var_c581abd9280ff74d = [];
  var_c581abd9280ff74d["instance_1"] = "Outro_cinematic";
  var_c581abd9280ff74d["instance_2"] = "Outro_cinematic_02";
  var_c581abd9280ff74d["instance_3"] = "Outro_cinematic_03";
  var_c581abd9280ff74d["instance_4"] = "Outro_cinematic_04";
  var_c581abd9280ff74d["instance_5"] = "Outro_cinematic_05";
  var_c581abd9280ff74d["instance_6"] = "Outro_cinematic_06";
  var_c581abd9280ff74d["instance_7"] = "Outro_cinematic_07";
  var_c581abd9280ff74d["instance_8"] = "Outro_cinematic_08";
  var_c581abd9280ff74d["instance_9"] = "Outro_cinematic_09";
  var_afb33f4119b4b3fa = 0;
  var_975b946eeefcaa34 = [];

  do {
    var_61f56a4726715787 = utility::getent_or_struct_array("instance_" + var_afb33f4119b4b3fa + 1, "script_noteworthy");

    if(var_61f56a4726715787.size == 0) {
      break;
    }

    var_975b946eeefcaa34[var_975b946eeefcaa34.size] = var_61f56a4726715787;
    var_afb33f4119b4b3fa++;
  }
  while(var_61f56a4726715787.size > 0);

  for(i = 0; i < var_975b946eeefcaa34.size; i++) {
    var_61f56a4726715787 = var_975b946eeefcaa34[i];
    var_d664bae99cba4e14 = [];

    foreach(ent in var_61f56a4726715787) {
      if(isDefined(ent.targetname) && ent.targetname.size > 0) {
        var_d664bae99cba4e14[ent.targetname] = ent;
      }
    }

    level.var_714c7ea0347def6a[level.var_714c7ea0347def6a.size] = var_d664bae99cba4e14;
  }

  for(i = 0; i < var_afb33f4119b4b3fa; i++) {
    namespace_7bae35317183c034::function_5bda2610dad9e6e9("meatshield", i, (-30873.3, -53757.9, 440), (0, 0, 0), (1028, 1030, 404), (164, 1368, 166));
    namespace_7bae35317183c034::function_5bda2610dad9e6e9("meatshield", i, (-30288.7, -54181.6, 432.507), (0, 74, 0), (1686, 1226, 168), (94, 748, 192));
    namespace_7bae35317183c034::function_5bda2610dad9e6e9("meatshield", i, (-29985, -53306.5, 240.018), (0, 256, 0), (1116, 1924, 248), (254, 952, 424));
    namespace_7bae35317183c034::function_5bda2610dad9e6e9("meatshield", i, (-30736.2, -53972.5, 471.119), (0, 0, 0), (232, 172, 32), (300, 182, 104));
    level.var_67361f68db6dcf34[i] = 0;
  }

  if(getdvarint(@ "hash_a963f82cc98375e8", 1) == 1) {
    level.var_5bbfdd7562b793 = &function_23a8e2e7b02a47ed;
  }

  if(getdvarint(@ "hash_cc23353bb35352e", 0)) {
    if(isDefined(level.var_6c97adc07a70b7fc) && level.var_6c97adc07a70b7fc.size > 0) {
      thread namespace_47bdc2ae1bd4d592::function_7464143c7de6c610(level.var_6c97adc07a70b7fc[0]);
    }
  }

  battlechatter::init_battlechatter();
  mp_dialogue::main();
}

function private function_3160c3f47051cdc3() {
  level.var_f04c44c2cc365ae6 = (-1043, -1095, 480);
  level.var_4c27a30d5434547b = 300;
  level.var_9a263f6a24a22e91 = 300;
  level.var_1998df42818378d8 = "t10_machinery_shooting_target";
  level.var_86909adbf29bcee = "ee_military_shooting_range_target_clay_circle";
  level.var_3db0c01d529ca46 = 1;
  level.var_8a57f85550bb9bfc = "";
  level.var_2852aba0c58f9a49 = 0.3;
  level.var_34ba9885cebac8c8 = 0.2;
  level.var_c05a861787a4b39d = "amb_emt_t10_training_course_target_up";
  level.var_985afc1a619bdf7c = "amb_emt_t10_training_course_target_down";
  level.var_8487ce72cc048693 = "uin_t10_training_course_target_success";
  level.var_4304404996b50194 = "uin_t10_training_course_target_fail";
  level.var_2ca80bcc5333a5a4 = [];
  level.var_2ca80bcc5333a5a4["primary"] = "sat_ar_hawk_mp";
  level.var_2ca80bcc5333a5a4["primary_attachments"] = "";
  level.var_2ca80bcc5333a5a4["secondary"] = "sat_pi_timir_mp";
  level.var_2ca80bcc5333a5a4["secondary_attachments"] = "";
  level.var_2ca80bcc5333a5a4["melee"] = "sat_me_shockbaton_mp";
  level.var_2ca80bcc5333a5a4["lethal"] = "equip_dart_mark_zero";
  level.var_2ca80bcc5333a5a4["tactical_mp"] = "equip_sensor_grenade";
  level.var_2ca80bcc5333a5a4["tactical_br"] = "equip_concussion";
  level.var_2ca80bcc5333a5a4["super_mp"] = "super_black_hat";
  level.var_2ca80bcc5333a5a4["super_mp"] = "super_ammo_drop";
  level.var_60d960ce8b588279 = "equip_concussion";
  level.var_7e2babf8409a9c23 = "sat_me_shockbaton_mp";
  level.var_5c715da980592563 = getdvarint(@ "hash_49befb9786f9fda");
  level.var_9b65db225ac25b95 = getdvarint(@ "hash_5bb18d4eb7794e87");
  level.var_872b628a0b7d0208 = % "sat_ind_pl_violet";
  level.var_d6e283ab87c93e88 = % "sat_ind_pl_violet_proto_skin";
  level.var_37f10e1572a7803b = getdvarint(@ "hash_8e70563bddaf0da");
}

function private function_753a55cf69adc665() {
  order_array = [];

  if(getdvarint(@ "hash_fb237c32ec4de2b9")) {
    order_array[order_array.size] = 0;
    order_array[order_array.size] = 1;
  }

  if(getdvarint(@ "hash_cac037f7cbcd9ab4")) {
    order_array[order_array.size] = 2;
  }

  if(getdvarint(@ "hash_49ee092bdec92e4e")) {
    order_array[order_array.size] = 3;
  }

  if(getdvarint(@ "hash_82feb18c2130951a")) {
    order_array[order_array.size] = 4;
  }

  if(getdvarint(@ "hash_8e70563bddaf0da")) {
    order_array[order_array.size] = 5;
  }

  return order_array;
}

function private shouldspawnbots() {
  return getdvarint(@ "online_is_devmapping", 0);
}

function private function_92dd64e788a3774e(player) {
  player endon(#"disconnect");

  while(true) {
    player waittill(#"luinotifyserver", msg, value);

    if(msg == "versus_done") {
      player utility::ent_flag_set("loading_over");
      break;
    }
  }
}

function private onplayerconnect(player) {
  player endon(#"disconnect");

  if(!isbot(player)) {
    thread function_92dd64e788a3774e(player);
    thread namespace_47bdc2ae1bd4d592::function_95583a45b8caaba9(player);
  }

  player waittill(#"spawned");

  if(isbot(player)) {
    if(namespace_47bdc2ae1bd4d592::function_f0999c39797a8308()) {
      player.sessionuimemberindex = 1;
    }

    botplayerconnect(player);
    return;
  }

  player function_a565dafac620d68e(%"hw_cer_trainingcourse");
  teams::removeplayerfromteam(player, player.team);
  teams::addplayertoteam(player, "allies");
  player.var_cba346acb8396ef5 = 1;
  player.var_968376be0223dc14 = 1;
  player.var_a93832a10298cab6 = namespace_47bdc2ae1bd4d592::function_224cad2522f7a2c2();

  for(i = 0; i < level.var_67361f68db6dcf34.size; i++) {
    if(level.var_67361f68db6dcf34[i] == 0) {
      player.var_349ee6f8c30659f1 = i;
      level.var_67361f68db6dcf34[i] = 1;
      break;
    }
  }

  assert(isDefined(player.var_349ee6f8c30659f1), "<dev string:x24>");
  player.training_course_completed = 0;
  player.var_c9f47db434eca171 = 0;
  player.var_a4cdfc8e7d3898f2 = 0;
  player.tutorial_dictionary = [];
  player.registered_triggers = [];
  player.var_80e907d847fdb68c = [];
  [player.var_f13c1438f54de69f, player.var_b74ac0cc0c4201c1] = namespace_47bdc2ae1bd4d592::function_52ff81cfdbb3f234((2533, 649, 184), (0, -135, 0), player.var_349ee6f8c30659f1);
  player utility::player_prestream_camera(player.var_f13c1438f54de69f);
  player.var_bb4f4ac000751f63 = 0;
  marker = gameobjects::createobjidobject((0, 0, 0), "neutral", (0, 0, 0), undefined, "any", 1, "icon_medium");
  objidpoolmanager::update_objective_icon(marker.objidnum, "sat_ui_icon_waypoint_training_objective");
  objidpoolmanager::update_objective_setbackground(marker.objidnum, namespace_47bdc2ae1bd4d592::function_fb000aeabac687eb());
  objidpoolmanager::function_373aaf492aabde6f(marker.objidnum, 0, 0, 0, 1);
  objidpoolmanager::function_de3fb937d4f45f38(marker.objidnum, 150, 75);
  objidpoolmanager::objective_set_play_intro(marker.objidnum, 0);
  objidpoolmanager::objective_set_play_outro(marker.objidnum, 0);
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(marker);
  player.var_f19b28380e4692c4 = marker;
  var_2ffb2cee2c0ca829 = gameobjects::createobjidobject((0, 0, 0), "neutral", (0, 0, 0), undefined, "any", 1, "icon_medium");
  objidpoolmanager::update_objective_icon(var_2ffb2cee2c0ca829.objidnum, "sat_ui_icon_waypoint_training_walljump");
  objidpoolmanager::update_objective_setbackground(var_2ffb2cee2c0ca829.objidnum, namespace_47bdc2ae1bd4d592::function_fb000aeabac687eb());
  objidpoolmanager::function_373aaf492aabde6f(var_2ffb2cee2c0ca829.objidnum, 0, 0, 0, 1);
  objidpoolmanager::function_de3fb937d4f45f38(var_2ffb2cee2c0ca829.objidnum, 150, 75);
  objidpoolmanager::objective_set_play_intro(var_2ffb2cee2c0ca829.objidnum, 0);
  objidpoolmanager::objective_set_play_outro(var_2ffb2cee2c0ca829.objidnum, 0);
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(var_2ffb2cee2c0ca829);
  player.var_2ffb2cee2c0ca829 = var_2ffb2cee2c0ca829;
  function_5a928d5d3c42d03d(player);
  player utility::ent_flag_set("training_course_tutorials_created");
  namespace_7bae35317183c034::function_89df6b3aced6d8cd(player);
  namespace_7bae35317183c034::function_89df6b3aced6d8cd(player);

  if(shouldspawnbots()) {
    thread function_3dd874a3e7acaa50(player.var_349ee6f8c30659f1);
  }

  thread namespace_47bdc2ae1bd4d592::luinotifylistener(player);
  player utility::ent_flag_wait("player_active");

  thread namespace_7bae35317183c034::function_833acbbe64353915();
  thread namespace_7bae35317183c034::function_893ed490f765fc47();

  if(getdvarint(@ "hash_cc23353bb35352e", 0) == 1) {
    thread namespace_47bdc2ae1bd4d592::function_347c90461fb33c06(player);
  }

  thread namespace_7bae35317183c034::function_fb78e7c7ad8e2157(player);
  [npc_origin, npc_angles] = namespace_47bdc2ae1bd4d592::function_52ff81cfdbb3f234((-30411, -57290, 272), (0, 50, 0), player.var_349ee6f8c30659f1);

  if(level.var_5c715da980592563) {
    player.npc_agent = namespace_512cbd6ffc19387::function_1c93b967fb276438(player, npc_origin, npc_angles);
  } else {
    player.npc_agent = spawn("script_origin", npc_origin);
    player.npc_agent.angles = npc_angles;
  }

  player.npc_agent.var_324f47f53056948 = player;
  player.script_animname = "Player 1";
  setglobalsoundcontext("gametype", "training_course");

  if(level.var_5c715da980592563) {
    if(namespace_47bdc2ae1bd4d592::function_1c1d2c09775c2bea()) {
      thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 0);
      player utility::ent_flag_wait("loading_over");
      thread namespace_47bdc2ae1bd4d592::function_61061c166ccecf71(player, player.npc_agent, namespace_47bdc2ae1bd4d592::function_7b785364ecb1775c(player.var_349ee6f8c30659f1));
    } else {
      namespace_47bdc2ae1bd4d592::function_acd7b230b1df93c1(player.var_349ee6f8c30659f1) thread namespace_47bdc2ae1bd4d592::function_904e69c6ea7095f1(player.npc_agent, 0);
    }
  }

  player utility::ent_flag_wait("loading_over");
  thread namespace_47bdc2ae1bd4d592::function_e79357e1bec9adad(player.npc_agent, ["dx_mp_mptc_mptcstartln1_smta", "dx_mp_mptc_mptcstartln2_smta", "dx_mp_mptc_mptcstartln3_smta"], 0, 2, 0.5);
}

function private function_5e1ae482077473ff(params) {
  if(namespace_47bdc2ae1bd4d592::function_faa438d8de9a4dc9(self) || namespace_7bae35317183c034::function_abaed5b5b01f5e28(self.current_tutorial) || self.var_a7207ed3c6b7e0b6 || self.var_c9f47db434eca171) {
    playerlogic::playerhasmoved();
    return true;
  }

  return false;
}

function private function_23a8e2e7b02a47ed() {
  if(namespace_60583ab69efea94::dontconsiderafk()) {
    namespace_60583ab69efea94::function_a710eba86b2e3782(self, "default", 0, 0);
    return;
  }

  if(!isDefined(self.pers["timePlayedOnFirstSpawn"])) {
    return;
  }

  afkstate = 0;
  var_68603bde46fe49dd = level.var_a0bbd77af44efa42.var_f21903a24e3d5816;
  var_2c85c490d93da8ef = level.var_4dd914bb587df856;
  var_6a7d6630d27ce7fe = "default";

  if(self iscommandinputstale() && self.sessionstate == "playing") {
    afkstate = 2;
    var_6a7d6630d27ce7fe = "training_afkCheck() TRUE, IsCommandInputStale() - " + self.name;
    namespace_60583ab69efea94::function_a710eba86b2e3782(self, var_6a7d6630d27ce7fe, afkstate, level.var_a0bbd77af44efa42.var_66603405b103d2da);
    return;
  }

  if(self iscommandinputrepetitive()) {
    afkstate = 2;
    var_6a7d6630d27ce7fe = "training_afkCheck() TRUE, IsCommandInputRepetitive() - " + self.name;
    namespace_60583ab69efea94::function_a710eba86b2e3782(self, var_6a7d6630d27ce7fe, afkstate, level.var_a0bbd77af44efa42.var_66603405b103d2da);
    return;
  }

  lastdisttrackingpassedtime = self.pers["distTrackingPassedOrResetTime"] ?? 0;
  timesincelastpasseddistcheck = namespace_60583ab69efea94::function_a10af3f5e26c28da() - lastdisttrackingpassedtime;
  afkstate = namespace_60583ab69efea94::function_3a77ec8a437459f(timesincelastpasseddistcheck, var_68603bde46fe49dd, var_2c85c490d93da8ef);

  if(afkstate == 2) {
    var_6a7d6630d27ce7fe = "training_afkCheck() TRUE, getAFKCheckState() " + timesincelastpasseddistcheck;
  }

  namespace_60583ab69efea94::function_a710eba86b2e3782(self, var_6a7d6630d27ce7fe, afkstate, level.var_a0bbd77af44efa42.var_66603405b103d2da);
}

function private botplayerconnect(bot) {
  if(!isbot(bot)) {
    return;
  }

  if(!isDefined(level.bot_pool[level.var_e104d2f44c811043])) {
    level.bot_pool[level.var_e104d2f44c811043] = [];
  }

  var_20c4445d770160ea = level.bot_pool[level.var_e104d2f44c811043].size;
  level.bot_pool[level.var_e104d2f44c811043][var_20c4445d770160ea] = bot;
  var_20c4445d770160ea = level.bot_pool[level.var_e104d2f44c811043].size;

  switch (var_20c4445d770160ea - 1) {
    case 0:
      bot.var_f13c1438f54de69f = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(level.var_f04c44c2cc365ae6, level.var_e104d2f44c811043);
      bot.var_a93832a10298cab6 = namespace_47bdc2ae1bd4d592::function_224cad2522f7a2c2();
      break;
    case 1:
      bot.var_f13c1438f54de69f = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1043, -1095, 480), level.var_e104d2f44c811043);
      bot.var_a93832a10298cab6 = % "sat_usa_training_course_bot_base_skin";
      bot.purpose = "meatshield";
      break;
    case 2:
      bot.var_f13c1438f54de69f = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1043, -1095, 480), level.var_e104d2f44c811043);
      bot.var_a93832a10298cab6 = % "sat_usa_training_course_bot_base_skin";
      bot.purpose = "execution";
      break;
    default:
      break;
  }

  bot.var_349ee6f8c30659f1 = level.var_e104d2f44c811043;
  bot.var_b74ac0cc0c4201c1 = (0, 90, 0);
  bot playerhide();
  namespace_47bdc2ae1bd4d592::function_f84dc38c3e66bb65(bot);
  var_d7a03fd5431c6962 = function_ba1324c1fe3aa6c6();

  if(var_d7a03fd5431c6962 != 0 && var_20c4445d770160ea % var_d7a03fd5431c6962 == 0) {
    level.var_e104d2f44c811043++;
  }
}

function private onplayerdisconnect(player) {
  if(!isDefined(player)) {
    return;
  }

  if(isbot(player)) {
    return;
  }

  player namespace_47bdc2ae1bd4d592::function_ae1b81443a485a25(0, 1);
  namespace_512cbd6ffc19387::function_c06c98d7da9ead59(player);
  player function_72cf2eee8e035013(%"hw_cer_trainingcourse");

  foreach(tutorial in player.tutorial_dictionary) {
    namespace_7bae35317183c034::deletetutorial(player, tutorial, 1);
  }

  var_16b0da908752b6d4 = getaiarray();

  if(!gamelogic_mp::function_45db3a140da5f4b1(player) && var_16b0da908752b6d4 && var_16b0da908752b6d4.size > 0) {
    foreach(agent in var_16b0da908752b6d4) {
      namespace_512cbd6ffc19387::despawnagent(agent);
    }
  }

  player.tutorial_dictionary = undefined;
  player.var_80e907d847fdb68c = undefined;

  foreach(trigger in player.registered_triggers) {
    if(isDefined(trigger)) {
      trigger delete();
    }
  }

  player.registered_triggers = undefined;

  if(isDefined(player.var_f19b28380e4692c4)) {
    objidpoolmanager::returnobjectiveid(player.var_f19b28380e4692c4.objidnum);
    player.var_f19b28380e4692c4 = undefined;
  }

  if(isDefined(player.var_2ffb2cee2c0ca829)) {
    objidpoolmanager::returnobjectiveid(player.var_2ffb2cee2c0ca829.objidnum);
    player.var_2ffb2cee2c0ca829 = undefined;
  }

  if(isDefined(player.var_fc917fdf6c1ee07)) {
    player.var_fc917fdf6c1ee07 delete();
    player.var_fc917fdf6c1ee07 = undefined;
  }

  if(isDefined(player.npc_agent)) {
    if(isDefined(player.npc_agent.var_31a461ef76afc85b) && isDefined(player.var_349ee6f8c30659f1)) {
      namespace_47bdc2ae1bd4d592::function_b6d7c2e57831f94d(player.npc_agent.var_31a461ef76afc85b, player.var_349ee6f8c30659f1);
    }

    if(isDefined(player.npc_agent.wheelchair)) {
      player.npc_agent.wheelchair delete();
    }

    if(isDefined(player.npc_agent.var_5c11ace5ae14ad8)) {
      player.npc_agent.var_5c11ace5ae14ad8 delete();
    }

    player.npc_agent delete();
    player.npc_agent = undefined;
  }

  if(isDefined(player.var_349ee6f8c30659f1)) {
    level.var_67361f68db6dcf34[player.var_349ee6f8c30659f1] = 0;
    bots = namespace_47bdc2ae1bd4d592::function_8658dfb45f6b84c8(player.var_349ee6f8c30659f1);

    foreach(bot in bots) {
      if(isDefined(bot)) {
        bot setOrigin(bot.var_f13c1438f54de69f);
        namespace_47bdc2ae1bd4d592::function_f84dc38c3e66bb65(bot);
        bot playerhide();
      }
    }

    var_f5f9e433b4da9350 = level.var_714c7ea0347def6a[player.var_349ee6f8c30659f1];

    if(isDefined(var_f5f9e433b4da9350["scene_struct_array"])) {
      foreach(scene_struct in var_f5f9e433b4da9350["scene_struct_array"]) {
        scene_struct scene::cleanup(1);
      }
    }
  }
}

function private function_9cc26a2c4cf82d07(winner, endreasontext, nukedetonated) {
  winner = getwinningteam(winner);

  foreach(player in level.players) {
    player namespace_47bdc2ae1bd4d592::function_ae1b81443a485a25(0, 1);
  }

  if(!game_utility_mp::matchmakinggame()) {
    var_c146bd9b0929cc58 = undefined;

    foreach(player in level.players) {
      if(!isbot(player)) {
        var_c146bd9b0929cc58 = player;
        break;
      }
    }

    if(isDefined(var_c146bd9b0929cc58) && namespace_47bdc2ae1bd4d592::function_d39dfc7ac04716ef(var_c146bd9b0929cc58)) {
      namespace_47bdc2ae1bd4d592::function_816ecee4d7db0c68(var_c146bd9b0929cc58, namespace_47bdc2ae1bd4d592::function_d18dd74017e9db87(var_c146bd9b0929cc58.var_349ee6f8c30659f1), 0);
      level notify(#"hash_ee6c6cbce51ca4db");
      exitlevel(0);
      return;
    }
  }

  gamelogic_mp::endgame_regularmp(winner, endreasontext, undefined, undefined, undefined);
}

function private getwinningteam(current_winner) {
  if(!game_utility_mp::matchmakinggame() && isDefined(level.players[0].tutorial_dictionary)) {
    var_4e0fc2dbd25cba8b = 1;

    foreach(tutorial in level.players[0].tutorial_dictionary) {
      if(!namespace_7bae35317183c034::function_faefa119842f585b(tutorial)) {
        var_4e0fc2dbd25cba8b = 0;
        break;
      }
    }

    if(var_4e0fc2dbd25cba8b && isDefined(level.players[0])) {
      current_winner = level.players[0].team;
    }
  }

  return current_winner;
}

function private function_ff3e3429587d5f3b(value) {
  utility::ent_flag_set("training_course_hud_ready");
}

function private function_3dd874a3e7acaa50(var_349ee6f8c30659f1) {
  level endon(#"game_ended");

  if(level.var_9b65db225ac25b95) {
    var_f4b290ab8ded9e7e = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(level.var_f04c44c2cc365ae6, var_349ee6f8c30659f1);
    namespace_47bdc2ae1bd4d592::spawnbot(var_f4b290ab8ded9e7e, (0, 0, 0), "allies", "");
  }

  if(getdvarint(@ "hash_82feb18c2130951a")) {
    var_55091cdd2b677b00 = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1043, -1095, 480), var_349ee6f8c30659f1);
    namespace_47bdc2ae1bd4d592::spawnbot(var_55091cdd2b677b00, (0, 0, 0), "axis", "meatshield");
    var_17537eb6003ffc68 = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1043, -1095, 480), var_349ee6f8c30659f1);
    namespace_47bdc2ae1bd4d592::spawnbot(var_17537eb6003ffc68, (0, 0, 0), "axis", "execution");
  }
}

function private function_ba1324c1fe3aa6c6() {
  var_6912e11add540d80 = 0;

  if(level.var_9b65db225ac25b95) {
    var_6912e11add540d80++;
  }

  if(getdvarint(@ "hash_82feb18c2130951a")) {
    var_6912e11add540d80 += 2;
  }

  return var_6912e11add540d80;
}

function private function_5a928d5d3c42d03d(player) {
  if(getdvarint(@ "hash_fb237c32ec4de2b9")) {
    basic_movement_tutorial = namespace_7bae35317183c034::createtutorial(player, "basic_movement", 0, 2, 0, &function_c0b7d169e34f2418, &function_453ce916fba291a1, undefined, undefined, &function_36f64d6bee634a9, undefined, undefined, undefined, (2461, 510, 184), (0, -123, 0), 1, 1, 2, (2429, 479, 184), 0.5, 0.5, 0.3);
    basic_movement_tutorial.var_47eb83743fd1597 = ["dx_mp_mptc_mptcstation1start_smta"];
    basic_movement_tutorial.var_8c2623b27b71c6bd = ["dx_mp_mptc_mptcobjfailed_smta"];
    basic_movement_tutorial.var_366e9014d86d580a = ["dx_mp_mptc_mptcobjgenscs_smta"];
    basic_movement_tutorial.var_6caae9f87149260b = ["dx_mp_mptc_mptcobjgenscs_smta"];
    basic_equipment_tutorial = namespace_7bae35317183c034::createtutorial(player, "basic_equipment", 1, 2, 0, &function_1399331f1092d5fd, &function_436c4b277d74899c, undefined, &function_ac3d22891fdad690, &function_c986e0685a1ba96, undefined, undefined, undefined, (1127, -743, 192), (0, 15, 0), 1, 1, 2, (1181, -723, 192), 0.7, 0.7, 0.3);
    basic_equipment_tutorial.var_47eb83743fd1597 = ["dx_mp_mptc_mptcstation2start_smta"];
    basic_equipment_tutorial.var_8c2623b27b71c6bd = ["dx_mp_mptc_mptcobjfailed_smta"];
    basic_equipment_tutorial.var_366e9014d86d580a = ["dx_mp_mptc_mptcobjgenscs_smta"];
    basic_equipment_tutorial.var_6caae9f87149260b = ["dx_mp_mptc_mptcobjgenscs_smta"];
    basic_equipment_tutorial.var_85a7b95bc3de3767 = &function_3ac947bc433d7e3c;
  }

  if(getdvarint(@ "hash_cac037f7cbcd9ab4")) {
    var_f0fc80b5a3ac34c7 = namespace_7bae35317183c034::createtutorial(player, "advanced_movement", 2, 2, 1, &function_6a5f62ce088d2268, &function_a7c669b3762337b1, undefined, undefined, &function_c8fc42ecd7aa6c99, &function_fd8d0430d14eb45e, &function_bc21359b5f91f4d9, &function_33bb5547073b6108, (1355, -299, 192), (0, 170, 0), 1, 1, 2, (1052, -297, 192), 0.5, 0.5, 0.3);
    var_f0fc80b5a3ac34c7.var_47eb83743fd1597 = ["dx_mp_mptc_mptcstation3start_smta"];
    var_f0fc80b5a3ac34c7.var_8c2623b27b71c6bd = ["dx_mp_mptc_mptcobjfailed_smta"];
    var_f0fc80b5a3ac34c7.var_366e9014d86d580a = ["dx_mp_mptc_mptcobjgenscs_smta"];
    var_f0fc80b5a3ac34c7.var_6caae9f87149260b = ["dx_mp_mptc_mptcobjgenscs_smta"];
  }

  if(getdvarint(@ "hash_8e70563bddaf0da")) {
    emote_tutorial = namespace_7bae35317183c034::createtutorial(player, "emote", 5, 2, 0, &function_a76af4aa2bc4b71f, &function_6573c78f12412c4a, undefined, undefined, &function_2bea643b5dba5bdc, undefined, undefined, undefined, (-984, -1195, 256), (0, 10, 0), 1, 1, 2, (-964, -1189, 256), 0.5, 0.5, 0.3);
    emote_tutorial.var_47eb83743fd1597 = ["dx_mp_mptc_mptcstation6start_smta"];
    namespace_7bae35317183c034::function_bfa865dfd7b9bfd6(player, emote_tutorial, 1);
  }

  if(getdvarint(@ "hash_49ee092bdec92e4e")) {
    omnisprint_tutorial = namespace_7bae35317183c034::createtutorial(player, "omnisprint", 3, 2, 1, &function_3b9c0f927794c87e, &function_8a06fe6b22498dfb, undefined, &function_f29dca2569af28dd, &function_3d90c6080a706c4b, &function_dd501c559d7a599c, &function_d15857606b573383, &function_eb0c268de30341c2, (-1294, -406, 192), (0, 190, 0), 1, 1, 2, (-1435, -414, 192), 0.5, 0.5, 0.3);
    omnisprint_tutorial.var_47eb83743fd1597 = ["dx_mp_mptc_mptcstation4start_smta"];
    omnisprint_tutorial.var_8c2623b27b71c6bd = ["dx_mp_mptc_mptcobjfailed_smta"];
    omnisprint_tutorial.var_366e9014d86d580a = ["dx_mp_mptc_mptcobjgenscs_smta"];
    omnisprint_tutorial.var_6caae9f87149260b = ["dx_mp_mptc_mptcobjgenscs_smta"];
  }

  if(getdvarint(@ "meatshield_enabled") == 1 && getdvarint(@ "hash_82feb18c2130951a")) {
    meatshield_tutorial = namespace_7bae35317183c034::createtutorial(player, "meatshield", 4, 2, 1, &function_eb3ea60bb4e2122d, &function_eef95cf422ee90cc, &function_7b0997d222bd6ed4, undefined, &function_543c2f2f36cba326, &function_ba41b7a10219ef3b, &function_7d1d9a69f497ce3e, &function_13e58d96d5b1042f, (-1810, -1344, 256), (0, 350, 0), 1, 1, 2, (-1832, -1212, 256), 0.5, 0.5, 0);
    meatshield_tutorial.var_47eb83743fd1597 = ["dx_mp_mptc_mptcstation5start_smta"];
    meatshield_tutorial.var_8c2623b27b71c6bd = ["dx_mp_mptc_mptcobjfailed_smta"];
    meatshield_tutorial.var_366e9014d86d580a = ["dx_mp_mptc_mptcobjgenscs_smta"];
    meatshield_tutorial.var_6caae9f87149260b = ["dx_mp_mptc_mptcobjgenscs_smta"];
    meatshield_tutorial.var_e7e7977f1d016e4c = getdvarfloat(@ "hash_a414be2abcef64ba", 1);
  }

  tutorial_array = [];

  foreach(tutorial in player.tutorial_dictionary) {
    tutorial_array[tutorial_array.size] = tutorial;
  }

  player.var_80e907d847fdb68c = arraysort(tutorial_array, undefined, &namespace_47bdc2ae1bd4d592::function_c25960b107824fa7);

  namespace_47bdc2ae1bd4d592::initdevgui(player.tutorial_dictionary);
}

function private onplayerrespawn(reviverespawn) {
  player = self;
  thread namespace_47bdc2ae1bd4d592::function_9222038b45795d0b(player);
  var_b138c7c63944889f = !isbot(player) || namespace_7bae35317183c034::function_abaed5b5b01f5e28(player.current_tutorial);

  if(var_b138c7c63944889f && namespace_7bae35317183c034::function_cbcead310c3cf8bd(player.current_tutorial)) {
    wait player.current_tutorial.respawn_delay;

    if(player.current_tutorial.fail_state == 1) {
      thread namespace_7bae35317183c034::exittutorial(player, player.current_tutorial, 1, &function_bf9f86692b45ce4);
    } else {
      var_5b94125469baea75 = player.current_tutorial.fail_state == 0;
      thread namespace_7bae35317183c034::restarttutorial(isbot(player) ? player.spectating_player : player, player.current_tutorial, var_5b94125469baea75, player.current_tutorial.fail_state == 2 || isbot(player), 1, !var_5b94125469baea75 && !isbot(player) ? &function_bf9f86692b45ce4 : undefined);

      if(isbot(player)) {
        player playerlogic::spawnplayer(undefined, 0);
      }
    }

    player.current_tutorial.fail_state = -1;
  } else {
    player playerlogic::spawnplayer(undefined, 0);

    if(!player.var_dc692e41504a9076) {
      thread function_ddbdcc7435c44319(player, player.var_f13c1438f54de69f, player.var_b74ac0cc0c4201c1);
      player.var_dc692e41504a9076 = 1;
    } else if(isbot(player)) {
      player setOrigin(player.var_f13c1438f54de69f);
      namespace_47bdc2ae1bd4d592::function_f84dc38c3e66bb65(player);
      player playerhide();
    } else if(player.current_tutorial) {
      player setOrigin(player.current_tutorial.respawn_position);
      player setplayerangles(player.current_tutorial.respawn_angles);
    }

    if(isDefined(player.var_a93832a10298cab6)) {
      namespace_47bdc2ae1bd4d592::setplayerviewmodel(player, level.var_872b628a0b7d0208, player.var_a93832a10298cab6);
    }

    if(!isbot(player)) {
      namespace_512cbd6ffc19387::function_c06c98d7da9ead59(player);
    }
  }

  if(!isbot(player)) {
    thread namespace_7bae35317183c034::function_fb78e7c7ad8e2157(player);
  }

  player function_16332a7775f10aa9();
  player player::function_e4f77222086e66b(1);
}

function private function_ddbdcc7435c44319(player, origin, angles) {
  player endon(#"death_or_disconnect");
  wait 0.5;
  player setOrigin(origin);
  player setplayerangles(angles);

  if(isbot(player)) {
    namespace_47bdc2ae1bd4d592::function_f84dc38c3e66bb65(player);
    player playerhide();
  }
}

function private function_bf9f86692b45ce4(player, tutorial) {
  assert(isDefined(tutorial), "<dev string:x51>");
  player playerlogic::spawnplayer(undefined, 0);
  player player::function_e4f77222086e66b(1);
  player freezecontrols(1);
  namespace_47bdc2ae1bd4d592::function_3f46a4fd28a17454(player, tutorial);
  player setOrigin(tutorial.respawn_position);
  player setplayerangles(tutorial.respawn_angles);
}

function private trainingcourse_watchforplayerdeath(player, tutorial, var_b0168b4849ac579b) {
  player notify(#"hash_1abda89ffc4397ef");
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"hash_1abda89ffc4397ef");
  player endon(#"disconnect");
  player waittill(#"death", attacker);
  var_e1f0ee5f702d4e4f = isDefined(attacker) && (isagent(attacker) || isbot(attacker));
  player namespace_7bae35317183c034::failtutorial(player, tutorial, var_e1f0ee5f702d4e4f, var_b0168b4849ac579b);
}

function private function_275e97f81427089d(tutorial, player) {
  return namespace_7bae35317183c034::function_abaed5b5b01f5e28(tutorial) ? player.spectating_player : player;
}

function private function_3b9c0f927794c87e(player, tutorial) {
  namespace_512cbd6ffc19387::function_bdd8b3c85cece6b4(player.var_349ee6f8c30659f1, "omnisprint_target");
  namespace_512cbd6ffc19387::function_bdd8b3c85cece6b4(player.var_349ee6f8c30659f1, "prone_target");
  tutorial.instance = player.var_349ee6f8c30659f1;
}

function private function_8a06fe6b22498dfb(player, tutorial) {
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player));
  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player);

  foreach(enemy in tutorial.enemy_array) {
    namespace_512cbd6ffc19387::despawnagent(enemy);
    enemy = undefined;
  }

  tutorial.enemy_array = undefined;
}

function private function_f29dca2569af28dd(player, tutorial) {
  player allowmovement(1);
  player allowstand(1);
  player allowcrouch(1);
  player allowjump(1);
  player allowfire(1);
}

function private function_3d90c6080a706c4b(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2264, -645, 191), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"t10_training_course/sprint_right", 0);
  namespace_47bdc2ae1bd4d592::function_5310120afb8b29a0(player, &namespace_47bdc2ae1bd4d592::issprinting, &namespace_47bdc2ae1bd4d592::function_cd38eb9937fdb136, 0.8);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"t10_training_course/sprint_left", 0);
  namespace_47bdc2ae1bd4d592::function_5310120afb8b29a0(player, &namespace_47bdc2ae1bd4d592::issprinting, &namespace_47bdc2ae1bd4d592::function_e7096335df6c927d, 0.8);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"t10_training_course/sprint_backward", 0);
  namespace_47bdc2ae1bd4d592::function_5310120afb8b29a0(player, &namespace_47bdc2ae1bd4d592::issprinting, &namespace_47bdc2ae1bd4d592::function_a6e3df72999a3b25, 0.8);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2264, -645, 191), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/dive_slide_hint");

  if(player usinggamepad()) {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/slide_all_gamepad", 0);
  } else {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/slide_all_kbm", 0);
  }

  namespace_47bdc2ae1bd4d592::function_5310120afb8b29a0(player, &namespace_47bdc2ae1bd4d592::function_a35365e18eb01e84, undefined);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2194, -887, 191), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/slide_shoot", 2);
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"t10_training_course/dive_slide_shoot_hint");
  tutorial.enemy_array = [];
  var_edb2501e70048169 = [[(-2481, -1005, 192), (0, 20, 0)], [(-2379, -1199, 192), (0, 100, 0)], [(-2137, -1245, 191), (0, 100, 0)]];
  function_ff231d4a96017d3c(player, var_edb2501e70048169, &namespace_47bdc2ae1bd4d592::function_b3c46dc14c991111, tutorial, 0);
  var_15c40dc4abc474cd = tutorial.enemy_array.size;
  var_704e34edf90ba234 = 1;

  while(tutorial.enemy_array.size > var_15c40dc4abc474cd - var_704e34edf90ba234) {
    waitframe();
  }

  foreach(enemy in tutorial.enemy_array) {
    namespace_512cbd6ffc19387::despawnagent(enemy);
    enemy = undefined;
  }

  tutorial.enemy_array = [];
  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2264, -645, 191), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");

  if(getdvarint(@ "hash_8d82e300c99f95b0")) {
    if(player usinggamepad()) {
      namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/dive_all_gamepad", 0);
    } else {
      namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/dive_all_kbm", 0);
    }

    namespace_47bdc2ae1bd4d592::function_5310120afb8b29a0(player, &namespace_47bdc2ae1bd4d592::isdiving, undefined);
    namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
    wait 0.7;
  }

  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  player playlocalsound("uin_t10_training_course_objective_success");
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2480, -1044, 192), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");
  player setvelocity((0, 0, 0));
  player allowjump(0);
  wait 1;
  player allowstand(0);
  player allowcrouch(0);
  player setstance("prone", 1, 1);
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/omnimovement_prone_kills", 0);
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/omnimovement_prone_kills_hints");
  var_9dcf6cb07bead0d2 = [[(-2552, -682, 191), (0, 330, 0)], [(-2324, -1425, 192), (0, 180, 0)], [(-1927, -999, 256), (0, 200, 0)]];
  function_ff231d4a96017d3c(player, var_9dcf6cb07bead0d2, &namespace_47bdc2ae1bd4d592::function_47a8618216dcc012, tutorial);

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  wait 0.7;
  thread namespace_7bae35317183c034::completetutorial(player, tutorial);
}

function private function_dd501c559d7a599c(bot, tutorial) {
  bot.var_74936259d5c25c68 = 1;
  marker = gameobjects::createobjidobject((0, 0, 0), "neutral", (0, 0, 0), undefined, "any", 1, "icon_medium");
  objidpoolmanager::update_objective_icon(marker.objidnum, "sat_ui_icon_waypoint_training_objective");
  objidpoolmanager::update_objective_setbackground(marker.objidnum, namespace_47bdc2ae1bd4d592::function_fb000aeabac687eb());
  objidpoolmanager::function_373aaf492aabde6f(marker.objidnum, 0, 0, 0, 1);
  objidpoolmanager::function_de3fb937d4f45f38(marker.objidnum, 150, 75);
  objidpoolmanager::objective_set_play_intro(marker.objidnum, 0);
  objidpoolmanager::objective_set_play_outro(marker.objidnum, 0);
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(marker);
  bot.var_f19b28380e4692c4 = marker;
  tutorial.objective_marker = namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(bot);
}

function private function_eb0c268de30341c2(bot, tutorial) {
  bot.var_74936259d5c25c68 = 0;
  bot botclearscriptgoal();
  bot allowstand(1);
  bot allowcrouch(1);
  bot allowmovement(1);
  bot allowjump(1);
  bot allowfire(1);

  if(tutorial.objective_marker) {
    namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(tutorial.objective_marker);
    tutorial.objective_marker = undefined;
  }
}

function private function_d15857606b573383(bot, tutorial) {
  bot endon(#"hash_ab82ae52a4052a44");
  bot endon(#"death_or_disconnect");
  bot botsetflag("disable_movement", 0);
  bot botsetflag("disable_rotation", 0);
  bot botsetflag("disable_avoidance", 0);
  bot botclearscriptgoal();
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2264, -645, 191), tutorial.instance), 15, "critical", -160);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  wait 0.5;
  bot botsetflag("disable_rotation", 1);
  bot botsetscriptmove(90, 2, 1);
  bot botpressbutton("sprint", 2);
  wait 2.5;
  bot botsetscriptmove(-90, 2, 1);
  bot botpressbutton("sprint", 2);
  wait 2.5;
  bot botsetscriptmove(0, 2, 1);
  wait 0.5;
  bot botpressbutton("sprint", 2);
  bot botsetflag("disable_rotation", 0);
  waitframe();
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2264, -645, 191), tutorial.instance), 15, "critical", 180);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptmove(-90, 2, 1);
  bot botpressbutton("sprint", 2);
  wait 0.5;
  bot botpressbutton("slide", 0.3);
  wait 1;
  bot botclearscriptgoal();
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2135, -687, 191), tutorial.instance), 30, "critical", -115);
  bot waittill(#"goal");
  bot botclearscriptgoal();

  while(true) {
    childthread namespace_47bdc2ae1bd4d592::function_fd6bf4c76734b916(bot, tutorial.enemy_array[0]);
    wait 0.5;
    var_c9bf048306a855c7 = vectortoangles(tutorial.enemy_array[0].origin - bot.origin);
    bot botsetscriptmove(var_c9bf048306a855c7[1], 1.5, 1);
    bot botpressbutton("sprint", 2);
    wait 0.8;
    bot botpressbutton("slide", 0.5);
    wait 0.1;
    bot botpressbutton("attack", 0.75);
    wait 1;
    all_enemies_dead = 1;

    foreach(enemy in tutorial.enemy_array) {
      if(isalive(enemy)) {
        all_enemies_dead = 0;
        break;
      }
    }

    if(all_enemies_dead) {
      break;
    }

    bot notify(#"stop_looking");
    bot botclearscriptgoal();
    bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2135, -687, 191), tutorial.instance), 30, "critical", -115);
    bot waittill(#"goal");
    bot botclearscriptgoal();
  }

  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2264, -645, 191), tutorial.instance), 15, "critical", 180);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptmove(-90, 2, 1);
  bot botpressbutton("sprint", 2);
  wait 0.5;
  bot botpressbutton("dtp", 0.5);
  wait 1.5;
  bot botclearscriptgoal();
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-2480, -1044, 192), tutorial.instance), 30, "critical", -115);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  wait 0.7;

  while(true) {
    var_ed77a890dbc02a9b = undefined;
    var_3181cf170c5705c7 = undefined;

    foreach(enemy in tutorial.enemy_array) {
      if(!isalive(enemy) || enemy.var_a6537bd86d98c4c3) {
        continue;
      }

      trace = trace::ray_trace(bot getEye(), enemy getEye(), [bot, tutorial.var_130d9649a370921e], undefined);

      if(trace["entity"] != enemy) {
        continue;
      }

      var_3c5820f8b063463d = distancesquared(bot.origin, enemy.origin);

      if(!isDefined(var_3181cf170c5705c7) || var_3c5820f8b063463d < var_3181cf170c5705c7) {
        var_ed77a890dbc02a9b = enemy;
        var_3181cf170c5705c7 = var_3c5820f8b063463d;
      }
    }

    if(!isDefined(var_ed77a890dbc02a9b)) {
      waitframe();
      continue;
    }

    bot botsetflag("disable_rotation", 0);
    childthread namespace_47bdc2ae1bd4d592::function_fd6bf4c76734b916(bot, var_ed77a890dbc02a9b);
    wait 0.5;
    bot botpressbutton("ads", 9999);
    thread namespace_47bdc2ae1bd4d592::function_bf3e729263fcc10(bot, var_ed77a890dbc02a9b, 0.5);
    var_ed77a890dbc02a9b waittill(#"death");
    wait 0.3;
    bot botclearbutton("ads");
    all_enemies_dead = 1;

    foreach(enemy in tutorial.enemy_array) {
      if(isalive(enemy)) {
        all_enemies_dead = 0;
        break;
      }
    }

    if(all_enemies_dead) {
      break;
    }
  }

  wait 0.7;
}

function private function_eb3ea60bb4e2122d(player, tutorial) {
  bots = namespace_47bdc2ae1bd4d592::function_8658dfb45f6b84c8(player.var_349ee6f8c30659f1);
  assert(isDefined(bots), "<dev string:x7a>");
  tutorial.var_297da6963f59190a = "sat_mp_execution_000_knife_default";
  tutorial.instance = player.var_349ee6f8c30659f1;
  tutorial.var_130d9649a370921e = undefined;
  tutorial.var_13be3896ebd78536 = undefined;
  propweapon = execution::execution_getpropweaponbyref(tutorial.var_297da6963f59190a);
  player giveweapon(propweapon, 1);
  player giveexecution(tutorial.var_297da6963f59190a, propweapon);

  while(!isDefined(tutorial.var_130d9649a370921e) && !isDefined(tutorial.var_13be3896ebd78536)) {
    wait 0.2;

    foreach(bot in bots) {
      outofbounds::enableoobimmunity(bot);
      bot setinfiniteammo(1);
      bot botsetflag("force_sprint", 0);
      bot botsetflag("disable_automatic_sprint", 1);
      bot.health = bot.maxhealth;

      if(bot.purpose == "meatshield") {
        bot.var_8fb8f45c364f280b = 1;
        tutorial.var_130d9649a370921e = bot;
        continue;
      }

      if(bot.purpose == "execution") {
        bot.var_13eff957910d4ec9 = 1;
        tutorial.var_13be3896ebd78536 = bot;
      }
    }
  }

  tutorial.enemy_array = [];
  tutorial.var_52d61057297d7e25 = 0;
}

function private function_eef95cf422ee90cc(player, tutorial) {
  if(player ismeatshieldactive() || player ismeatshieldattacker()) {
    player meatshield::function_db06fbfec0ffa2eb();
  }

  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player);
  bots = namespace_47bdc2ae1bd4d592::function_8658dfb45f6b84c8(player.var_349ee6f8c30659f1);

  foreach(bot in bots) {
    if(isalive(bot)) {
      bot setOrigin(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1043, -1095, 480), player.var_349ee6f8c30659f1));
      namespace_47bdc2ae1bd4d592::function_f84dc38c3e66bb65(bot);
      bot playerhide();
    }

    bot.is_dead = undefined;
    bot = undefined;
  }

  foreach(enemy in tutorial.enemy_array) {
    namespace_512cbd6ffc19387::despawnagent(enemy);
    enemy = undefined;
  }

  tutorial.enemy_array = undefined;
  propweapon = execution::execution_getpropweaponbyref(tutorial.var_297da6963f59190a);
  player takeweapon(propweapon);
  player enableexecutionattack();
  tutorial.var_52d61057297d7e25 = undefined;
}

function private function_7b0997d222bd6ed4(player, tutorial) {
  foreach(enemy in tutorial.enemy_array) {
    if(isalive(enemy)) {
      enemy enabletraversals(0);
      enemy utility::set_movement_speed(0);
    }
  }
}

function private function_543c2f2f36cba326(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"death_or_disconnect");
  thread trainingcourse_watchforplayerdeath(player, tutorial);
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/execution_aproach", 2);

  while(true) {
    tutorial.var_13be3896ebd78536 playershow();
    tutorial.var_13be3896ebd78536 setOrigin(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1694, -1355, 256), player.var_349ee6f8c30659f1));
    tutorial.var_13be3896ebd78536 setplayerangles(namespace_47bdc2ae1bd4d592::function_2e52e3ebd7fff7bd((0, 0, 0), player.var_349ee6f8c30659f1));
    message = tutorial.var_13be3896ebd78536 utility::waittill_any_return("death", "execution_begin_victim");
    tutorial.var_52d61057297d7e25 = 1;
    wait 5;

    if(message == "execution_begin_victim") {
      break;
    }
  }

  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/meatshield_panel", 2);

  while(true) {
    tutorial.var_130d9649a370921e playershow();
    tutorial.var_130d9649a370921e setOrigin(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1542, -1317, 256), player.var_349ee6f8c30659f1));
    tutorial.var_130d9649a370921e setplayerangles(namespace_47bdc2ae1bd4d592::function_2e52e3ebd7fff7bd((0, 0, 0), player.var_349ee6f8c30659f1));
    message = tutorial.var_130d9649a370921e utility::waittill_any_return("death", "meatshield_victim_grabbed");
    tutorial.var_52d61057297d7e25 = 1;

    if(message == "meatshield_victim_grabbed") {
      break;
    }

    wait 3;
  }

  var_744cf45964fd35f4 = [[(-1236, -1292, 256), 100, 125], [(-1172, -1206, 256), 100, 100], [(-1263, -1173, 256), 100, 125]];
  thread trainingcourse_watchforplayerdeath(player, tutorial, var_744cf45964fd35f4.size > 1);
  thread function_aeafa117a848bcfe(tutorial, player, tutorial.var_130d9649a370921e);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/meatshield_sequence_pt_1", 2);
  tutorial notify(#"hash_42455a27db2370ad");

  if(var_744cf45964fd35f4.size > 1 && !isbot(player)) {
    namespace_47bdc2ae1bd4d592::function_98702f770499bea1(function_275e97f81427089d(tutorial, player), 0, var_744cf45964fd35f4.size);
  }

  var_6b11c4561a62886c = namespace_47bdc2ae1bd4d592::function_3f5c1e59764b640d([[%"body_c_sat_usa_pl_gray_proto", %"head_c_sat_usa_pl_gray_proto"]]);
  var_1bfb4983b04de4d0 = 9999;
  tutorial.var_52d61057297d7e25 = 0;

  foreach(var_c1c171012d2864f in var_744cf45964fd35f4) {
    spawn_point = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_c1c171012d2864f[0], player.var_349ee6f8c30659f1);
    movement_delay = var_c1c171012d2864f[1];
    speed = !namespace_7bae35317183c034::function_abaed5b5b01f5e28(tutorial) ? var_c1c171012d2864f[2] : 70;
    angles = vectortoangles(player.origin - spawn_point);
    enemy = namespace_512cbd6ffc19387::spawnagent(spawn_point, angles, 100, namespace_47bdc2ae1bd4d592::function_3e92b89fd90af5ab(player), 1);
    enemy.favoriteenemy = player;
    thread function_67f98dc0911f51c9(player, enemy, movement_delay, speed);
    var_5d742401d8f13aaa = tutorial.var_a5fd41050e0ceb34 == 0 ? randomfloatrange(2, 4) : 10;
    thread function_8fb8aa45f72b2af(player, enemy, var_5d742401d8f13aaa, 0.3, 0.6);
    tutorial.enemy_array[tutorial.enemy_array.size] = enemy;
    thread function_5f9c8959f158543d(player, enemy, tutorial, var_744cf45964fd35f4.size);

    if(var_5d742401d8f13aaa < var_1bfb4983b04de4d0) {
      var_1bfb4983b04de4d0 = var_5d742401d8f13aaa;
    }
  }

  thread function_e130e0f4e6610f2(player, tutorial, var_1bfb4983b04de4d0);
  childthread function_b7e85cbe2b2017cb(tutorial.var_130d9649a370921e);

  while(tutorial.var_130d9649a370921e ismeatshieldvictim() || tutorial.var_130d9649a370921e isinexecutionvictim()) {
    waitframe();
  }

  foreach(enemy in tutorial.enemy_array) {
    if(isalive(enemy)) {
      namespace_512cbd6ffc19387::function_b3d358f2f43b564c(enemy, 1);
      namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player);
      thread namespace_7bae35317183c034::restarttutorial(player, tutorial, 0, 1, 0, undefined);
    }
  }

  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  wait 2;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/meatshield_panel", 2);

  while(!isalive(tutorial.var_130d9649a370921e)) {
    waitframe();
  }

  while(true) {
    tutorial.var_130d9649a370921e playershow();
    tutorial.var_130d9649a370921e setOrigin(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1088, -1220, 256), player.var_349ee6f8c30659f1));
    tutorial.var_130d9649a370921e setplayerangles(namespace_47bdc2ae1bd4d592::function_2e52e3ebd7fff7bd((0, 0, 0), player.var_349ee6f8c30659f1));
    message = tutorial.var_130d9649a370921e utility::waittill_any_return("death", "meatshield_victim_grabbed");
    tutorial.var_52d61057297d7e25 = 1;

    if(message == "meatshield_victim_grabbed") {
      break;
    }

    wait 3;
  }

  player disableexecutionattack();
  thread trainingcourse_watchforplayerdeath(player, tutorial, var_744cf45964fd35f4.size > 1);
  thread function_aeafa117a848bcfe(tutorial, player, tutorial.var_130d9649a370921e);

  while(!player ismeatshieldattacker()) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/meatshield_sequence_pt_2", 2);
  tutorial notify(#"hash_42455a27db2370ad");
  tutorial.enemy_array = [];
  tutorial.var_52d61057297d7e25 = 0;
  var_95826500596f4354 = [[(-905, -1119, 256), (0, -180, 0)], [(-866, -1258, 256), (0, -180, 0)], [(-857, -1182, 256), (0, -180, 0)]];

  if(var_95826500596f4354.size > 1 && !isbot(player)) {
    namespace_47bdc2ae1bd4d592::function_98702f770499bea1(function_275e97f81427089d(tutorial, player), 0, var_95826500596f4354.size);
  }

  foreach(var_cec5bd2c8fd8a32f in var_95826500596f4354) {
    spawn_point = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_cec5bd2c8fd8a32f[0], player.var_349ee6f8c30659f1);
    [agent_origin, agent_angles] = namespace_47bdc2ae1bd4d592::function_52ff81cfdbb3f234(var_cec5bd2c8fd8a32f[0], var_cec5bd2c8fd8a32f[1], player.var_349ee6f8c30659f1);
    enemy = namespace_512cbd6ffc19387::spawnagent(agent_origin, agent_angles, 100, namespace_47bdc2ae1bd4d592::function_3e92b89fd90af5ab(player), 1);
    enemy.favoriteenemy = player;
    enemy.var_a6537bd86d98c4c3 = 1;
    namespace_512cbd6ffc19387::function_b3d358f2f43b564c(enemy, 1);
    tutorial.enemy_array[tutorial.enemy_array.size] = enemy;
    thread function_5f9c8959f158543d(player, enemy, tutorial, var_95826500596f4354.size);
  }

  childthread function_b7e85cbe2b2017cb(tutorial.var_130d9649a370921e);

  while(tutorial.var_130d9649a370921e ismeatshieldvictim() || tutorial.var_130d9649a370921e isinexecutionvictim()) {
    waitframe();
  }

  wait 3;

  foreach(enemy in tutorial.enemy_array) {
    if(isalive(enemy)) {
      namespace_512cbd6ffc19387::function_b3d358f2f43b564c(enemy, 1);
      thread namespace_7bae35317183c034::restarttutorial(player, tutorial, 0, 1, 0, undefined);
    }
  }

  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  thread namespace_7bae35317183c034::completetutorial(player, tutorial);
}

function private function_b7e85cbe2b2017cb(bot) {
  bot endon(#"disconnect");
  bot waittill(#"death");
  bot.is_dead = 1;
}

function private function_b0481593100b7378(player, var_130d9649a370921e) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"death_or_disconnect");
  var_130d9649a370921e endon(#"death_or_disconnect");
  childthread namespace_47bdc2ae1bd4d592::function_fd6bf4c76734b916(var_130d9649a370921e, player);
  fire_time = weaponfiretime(var_130d9649a370921e getcurrentweapon());
  wait 2;
  var_d7c6dfbb9ba6c365 = cos(35);

  while(true) {
    if(namespace_47bdc2ae1bd4d592::function_7517ebd4fc6719f0(var_130d9649a370921e, player, var_d7c6dfbb9ba6c365)) {
      var_130d9649a370921e botpressbutton("attack");
      wait fire_time;
      continue;
    }

    var_130d9649a370921e botsetscriptgoal(player.origin, 32, "critical");
    var_130d9649a370921e utility::waittill_any_return("goal", "entity_in_view");
    var_130d9649a370921e botclearscriptgoal();
  }
}

function private function_5f9c8959f158543d(player, enemy, tutorial, var_3585171bd7e4c1a) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  enemy waittill(#"death");
  tutorial.var_52d61057297d7e25++;
  tutorial.enemy_array = arrayremove(tutorial.enemy_array, enemy);
  namespace_47bdc2ae1bd4d592::function_baee265bb13dd11e(function_275e97f81427089d(tutorial, player), tutorial.var_52d61057297d7e25, var_3585171bd7e4c1a);
}

function private function_aeafa117a848bcfe(tutorial, player, bot) {
  player endon(#"hash_ab82ae52a4052a44");
  tutorial endon(#"hash_42455a27db2370ad");
  player endon(#"disconnect");

  while(true) {
    bot waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath);

    if(attacker == player && utility::isbulletdamage(meansofdeath) || !isalive(bot)) {
      player playlocalsound("uin_t10_training_course_target_fail");
      break;
    }
  }
}

function private function_67f98dc0911f51c9(player, enemy, seconds, speed) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"death_or_disconnect");
  enemy endon(#"death");
  wait seconds;
  enemy enabletraversals(1);
  enemy utility::set_movement_speed(speed);
  enemy setgoalentity(player, 500);
}

function private function_8fb8aa45f72b2af(player, enemy, initial_delay, var_79ea16789429813e, var_79c728789403611c) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"death_or_disconnect");
  enemy endon(#"death");
  wait initial_delay;

  while(true) {
    trace = trace::ray_trace(enemy getEye(), player getEye(), enemy, undefined);
    player_forward = vectorNormalize(anglesToForward(player.angles));
    enemy_forward = vectorNormalize(anglesToForward(enemy.angles));
    dot_product = vectordot(player_forward, enemy_forward);
    var_4d2649a66c02267d = dot_product > -0.1 && isDefined(trace["entity"]);
    namespace_512cbd6ffc19387::function_bc2d17578622fd93(enemy, player, var_4d2649a66c02267d);

    if(isDefined(trace["entity"])) {
      enemy notify(#"shoot_player");
    }

    wait randomfloatrange(var_79ea16789429813e, var_79c728789403611c);
  }
}

function private function_e130e0f4e6610f2(player, tutorial, var_51148b3a280f33e6) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"death_or_disconnect");
  wait var_51148b3a280f33e6;

  do {
    var_8be15f16f56ed326 = undefined;

    foreach(enemy in tutorial.enemy_array) {
      if(isalive(enemy)) {
        var_8be15f16f56ed326 = enemy;
        break;
      }
    }

    if(!isDefined(var_8be15f16f56ed326)) {
      break;
    }

    var_8be15f16f56ed326 utility::waittill_any("shoot_player", "death");
    player dodamage(40, player.origin, var_8be15f16f56ed326, undefined, "MOD_RIFLE_BULLET", var_8be15f16f56ed326.primaryweapon);
    wait randomfloatrange(1, 2);
  }
  while(true);
}

function private function_ba41b7a10219ef3b(bot, tutorial) {
  bot setinfiniteammo(1);
  bot.takedamage = 1;
}

function private function_13e58d96d5b1042f(bot, tutorial) {
  bot meatshield::function_db06fbfec0ffa2eb();
  bot setinfiniteammo(0);
  bot botclearscriptgoal();
  bot botclearbutton("ads");
  bot enableexecutionattack();
  bot botsetflag("disable_rotation", 1);
  bot botsetflag("disable_movement", 1);
  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(bot);
}

function private function_7d1d9a69f497ce3e(bot, tutorial) {
  bot endon(#"hash_ab82ae52a4052a44");
  bot endon(#"death_or_disconnect");
  bot.var_e404556cbd0d36fd = &namespace_512cbd6ffc19387::function_2d459ce49ce8b45e;
  wait 1;
  bot botsetflag("disable_movement", 0);
  bot botsetflag("disable_rotation", 0);
  bot botsetflag("disable_avoidance", 1);
  direction_vector = vectorNormalize(tutorial.var_13be3896ebd78536.origin - bot.origin);
  offset_scaler = 15;
  bot botsetscriptgoal(tutorial.var_13be3896ebd78536.origin - direction_vector * offset_scaler, 32, "critical");
  bot waittill(#"goal");
  bot botsetflag("disable_rotation", 1);
  bot botsetflag("disable_movement", 1);
  bot botsetflag("disable_avoidance", 0);
  bot botclearscriptgoal();
  wait 1;
  propweapon = execution::execution_getpropweaponbyref(tutorial.var_297da6963f59190a);
  bot giveweapon(propweapon, 0, 0, 0, 1);
  bot giveexecution(tutorial.var_297da6963f59190a, propweapon);
  bot botpressbutton("melee", 5);
  tutorial.var_13be3896ebd78536 notify(#"execution_begin_victim");
  wait 6;
  bot botsetflag("disable_movement", 0);
  bot botsetflag("disable_rotation", 0);
  bot botsetflag("disable_avoidance", 1);
  direction_vector = vectorNormalize(tutorial.var_130d9649a370921e.origin - bot.origin);
  offset_scaler = 15;
  bot botsetscriptgoal(tutorial.var_130d9649a370921e.origin - direction_vector * offset_scaler, 32, "critical");
  bot waittill(#"goal");
  bot botsetflag("disable_rotation", 1);
  bot botsetflag("disable_movement", 1);
  bot botsetflag("disable_avoidance", 0);
  bot botclearscriptgoal();
  bot botpressbutton("melee");
  waitframe();
  bot botpressbutton("melee");
  wait 0.35;
  tutorial.var_130d9649a370921e startmeatshield(bot);
  wait 1;

  while(true) {
    var_ed77a890dbc02a9b = undefined;
    var_3181cf170c5705c7 = undefined;

    foreach(enemy in tutorial.enemy_array) {
      if(!isalive(enemy) || enemy.var_a6537bd86d98c4c3) {
        continue;
      }

      trace = trace::ray_trace(bot getEye(), enemy getEye(), [bot, tutorial.var_130d9649a370921e], undefined);

      if(trace["entity"] != enemy) {
        continue;
      }

      var_3c5820f8b063463d = distancesquared(bot.origin, enemy.origin);

      if(!isDefined(var_3181cf170c5705c7) || var_3c5820f8b063463d < var_3181cf170c5705c7) {
        var_ed77a890dbc02a9b = enemy;
        var_3181cf170c5705c7 = var_3c5820f8b063463d;
      }
    }

    if(!isDefined(var_ed77a890dbc02a9b)) {
      waitframe();
      continue;
    }

    bot botsetflag("disable_rotation", 0);
    childthread namespace_47bdc2ae1bd4d592::function_fd6bf4c76734b916(bot, var_ed77a890dbc02a9b);
    wait 0.5;
    bot botpressbutton("ads", 9999);
    thread namespace_47bdc2ae1bd4d592::function_bf3e729263fcc10(bot, var_ed77a890dbc02a9b, 0.5);
    var_ed77a890dbc02a9b waittill(#"death");
    wait 0.3;
    bot botclearbutton("ads");
    all_enemies_dead = 1;

    foreach(enemy in tutorial.enemy_array) {
      if(isalive(enemy)) {
        all_enemies_dead = 0;
        break;
      }
    }

    if(all_enemies_dead) {
      break;
    }
  }

  wait 0.1;
  bot botpressbutton("melee");
  bot botsetflag("disable_rotation", 0);
  bot botsetflag("disable_movement", 0);

  while(!isalive(tutorial.var_130d9649a370921e)) {
    waitframe();
  }

  bot botclearscriptgoal();
  wait 0.5;
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1116, -1224, 256), tutorial.instance), 15, "critical", 30);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  wait 0.5;
  tutorial.var_130d9649a370921e startmeatshield(bot);
  waitframe();
  bot botlookatpoint(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-857, -1182, 286), tutorial.instance), 10, "script_forced");
  wait 2;
  bot botpressbutton("lethal", 2);
  bot botlookatpoint(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-857, -1182, 286), tutorial.instance), 10, "script_forced");
}

function private function_6a5f62ce088d2268(player, tutorial) {
  tutorial.objective_marker = namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player);
  player.var_2a4ede05fc25fdf5 = spawn("trigger_box", (0, 0, 0), 0, (75, 75, 75), (75, 75, 75));
  tutorial.instance = player.var_349ee6f8c30659f1;

  sphere(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((940, -299, 360)), 100, (0, 0, 250), 0, 20);

  trigger::makeenterexittrigger(player.var_2a4ede05fc25fdf5, undefined, &namespace_47bdc2ae1bd4d592::function_95a092e082485aa3);
}

function private function_a7c669b3762337b1(player, tutorial) {
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(tutorial.objective_marker);
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(player.var_2ffb2cee2c0ca829);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  tutorial.objective_marker notify(#"end");
  tutorial.objective_marker = undefined;
  player.var_2a4ede05fc25fdf5 delete();

  if(player.var_2a4ede05fc25fdf5) {
    player.var_2a4ede05fc25fdf5 delete();
  }

  if(player.var_9e4ea32e1350d9a7) {
    player.var_9e4ea32e1350d9a7 delete();
  }
}

function private function_c8fc42ecd7aa6c99(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  var_55c61cb2204b5bb3 = [[(796, -373, 395), (1096, -190, 261)], [(841, -386, 395), (989, -649, 248)], [(-627, 161, 340), (-363, 311, 259)], [(805, -897, 193), (502, -960, 319)]];
  namespace_47bdc2ae1bd4d592::function_5affed654bd85d67(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_55c61cb2204b5bb3[0][0], player.var_349ee6f8c30659f1), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_55c61cb2204b5bb3[0][1], player.var_349ee6f8c30659f1), player.var_2a4ede05fc25fdf5, undefined, "uin_t10_training_course_objective_success", undefined, "vfx_sat_gameplay_flare_traincourse");
  namespace_47bdc2ae1bd4d592::function_5affed654bd85d67(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_55c61cb2204b5bb3[3][0], player.var_349ee6f8c30659f1), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_55c61cb2204b5bb3[3][1], player.var_349ee6f8c30659f1), player.var_2a4ede05fc25fdf5, undefined, "uin_t10_training_course_objective_success", undefined, "vfx_sat_gameplay_flare_traincourse");
  namespace_47bdc2ae1bd4d592::function_5affed654bd85d67(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_55c61cb2204b5bb3[1][0], player.var_349ee6f8c30659f1), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_55c61cb2204b5bb3[1][1], player.var_349ee6f8c30659f1), player.var_2a4ede05fc25fdf5, undefined, "uin_t10_training_course_objective_success", undefined, "vfx_sat_gameplay_flare_traincourse");
  namespace_47bdc2ae1bd4d592::function_5affed654bd85d67(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_55c61cb2204b5bb3[2][0], player.var_349ee6f8c30659f1), namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_55c61cb2204b5bb3[2][1], player.var_349ee6f8c30659f1), player.var_2a4ede05fc25fdf5, undefined, "uin_t10_training_course_objective_success", undefined, "vfx_sat_gameplay_flare_traincourse");
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1295, -408, 192), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");
  wait 0.7;
  thread namespace_7bae35317183c034::completetutorial(player, tutorial);
}

function private function_fd8d0430d14eb45e(bot, tutorial) {
  marker = gameobjects::createobjidobject((0, 0, 0), "neutral", (0, 0, 0), undefined, "any", 1, "icon_medium");
  objidpoolmanager::update_objective_icon(marker.objidnum, "sat_ui_icon_waypoint_training_objective");
  objidpoolmanager::update_objective_setbackground(marker.objidnum, namespace_47bdc2ae1bd4d592::function_fb000aeabac687eb());
  objidpoolmanager::function_373aaf492aabde6f(marker.objidnum, 0, 0, 0, 1);
  objidpoolmanager::function_de3fb937d4f45f38(marker.objidnum, 150, 75);
  objidpoolmanager::objective_set_play_intro(marker.objidnum, 0);
  objidpoolmanager::objective_set_play_outro(marker.objidnum, 0);
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(marker);
  bot.var_f19b28380e4692c4 = marker;
  var_2ffb2cee2c0ca829 = gameobjects::createobjidobject((0, 0, 0), "neutral", (0, 0, 0), undefined, "any", 1, "icon_medium");
  objidpoolmanager::update_objective_icon(var_2ffb2cee2c0ca829.objidnum, "sat_ui_icon_waypoint_training_walljump");
  objidpoolmanager::update_objective_setbackground(var_2ffb2cee2c0ca829.objidnum, namespace_47bdc2ae1bd4d592::function_fb000aeabac687eb());
  objidpoolmanager::function_373aaf492aabde6f(var_2ffb2cee2c0ca829.objidnum, 0, 0, 0, 1);
  objidpoolmanager::function_de3fb937d4f45f38(var_2ffb2cee2c0ca829.objidnum, 150, 75);
  objidpoolmanager::objective_set_play_intro(var_2ffb2cee2c0ca829.objidnum, 0);
  objidpoolmanager::objective_set_play_outro(var_2ffb2cee2c0ca829.objidnum, 0);
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(var_2ffb2cee2c0ca829);
  bot.var_2ffb2cee2c0ca829 = var_2ffb2cee2c0ca829;
  tutorial.objective_marker = namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(bot);
  bot.var_2a4ede05fc25fdf5 = spawn("trigger_box", (0, 0, 0), 0, (75, 75, 75), (75, 75, 75));
  trigger::makeenterexittrigger(bot.var_2a4ede05fc25fdf5, undefined, &namespace_47bdc2ae1bd4d592::function_95a092e082485aa3);
  bot.takedamage = 0;
  glassradiusdamage(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((940, -299, 360), tutorial.instance), 45, 45, 100);
  glassradiusdamage(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((911, -399, 360), tutorial.instance), 45, 45, 100);
  glassradiusdamage(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-392, 224, 404), tutorial.instance), 100, 100, 100);
  glassradiusdamage(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1225, -367, 235), tutorial.instance), 45, 45, 100);
  glassradiusdamage(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((460, -148, 380), tutorial.instance), 45, 45, 100);
}

function private function_33bb5547073b6108(bot, tutorial) {
  bot botclearscriptgoal();

  if(tutorial.objective_marker) {
    namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(tutorial.objective_marker);
    tutorial.objective_marker = undefined;
  }

  if(bot.var_2ffb2cee2c0ca829) {
    namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(bot.var_2ffb2cee2c0ca829);
    bot.var_2ffb2cee2c0ca829 = undefined;
  }

  if(bot.var_2a4ede05fc25fdf5) {
    bot.var_2a4ede05fc25fdf5 delete();
  }

  bot.takedamage = 1;
}

function private function_bc21359b5f91f4d9(bot, tutorial) {
  bot endon(#"hash_ab82ae52a4052a44");
  bot endon(#"death_or_disconnect");
  wait 1;
  bot botclearscriptgoal();
  bot botsetscriptgoal(bot.origin, 15, "critical", 160);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetflag("disable_movement", 0);
  bot botsetflag("disable_rotation", 0);
  bot botsetflag("disable_avoidance", 0);
  bot botsetscriptmove(180, 0.4, 1);
  wait 0.4;
  bot botsetscriptmove(140, 1.75, 1);
  wait 1.25;
  bot botpressbutton("jump");
  wait 0.25;
  bot botpressbutton("jump");
  wait 0.5;
  bot botsetscriptmove(180, 0.7, 1);
  wait 0.7;
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((430, -890, 256), tutorial.instance), 30, "critical", 0);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptmove(-50, 1, 1);
  wait 0.5;
  bot botpressbutton("jump");
  wait 0.15;
  bot botpressbutton("jump");
  wait 1;
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((966, -750, 192), tutorial.instance), 30, "critical", 110);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptmove(80, 0.6, 1);
  bot botpressbutton("sprint", 2);
  wait 0.3;
  bot botpressbutton("jump");
  wait 0.25;
  bot botpressbutton("jump");
  bot botsetscriptgoal(bot.origin, 30, "critical", 110);
  bot botsetscriptmove(110, 0.9, 1);
  wait 1;
  bot botsetscriptmove(120, 0.5, 1);
  wait 0.5;
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((892, -280, 320), tutorial.instance), 20, "critical", 0);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptmove(0, 1, 1);
  wait 1;
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((415, -24, 224), tutorial.instance), 20, "critical", 93);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((383, 277, 224), tutorial.instance), 20, "critical", 150);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-133, 425, 224), tutorial.instance), 20, "critical", -150);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-300, 235, 224), tutorial.instance), 20, "critical", 147);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptmove(147, 2, 1);
  bot botpressbutton("sprint");
  wait 0.1;
  bot botpressbutton("jump");
  wait 0.25;
  bot botpressbutton("jump");
  wait 1;
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-723, 12, 320), tutorial.instance), 30, "critical", -170);
  bot waittill(#"goal");
  bot botclearscriptgoal();
  bot botsetscriptmove(-142, 1, 1);
  bot botpressbutton("sprint");
  wait 0.2;
  bot botpressbutton("jump");
  wait 0.9;
  bot botsetscriptgoal(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-1279, -392, 192), tutorial.instance), 30, "critical", -175);
  bot waittill(#"goal");
  bot botclearscriptgoal();
}

function private function_c0b7d169e34f2418(player, tutorial) {
  tutorial.objective_marker = namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player);

  foreach(weap in player.primaryweapons) {
    if(weaponclass(weap) == "pistol" && !weapon::isbackuppistol(weap)) {
      player switchtoweaponimmediate(weap);
      break;
    }
  }
}

function private function_453ce916fba291a1(player, tutorial) {
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(tutorial.objective_marker);
  tutorial.objective_marker = undefined;
  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player);

  foreach(enemy in tutorial.enemy_array) {
    namespace_512cbd6ffc19387::despawnagent(enemy);
    enemy = undefined;
  }

  tutorial.enemy_array = undefined;
}

function private function_36f64d6bee634a9(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  childthread namespace_47bdc2ae1bd4d592::function_2943c40f56fbdcdb(player);
  wait 0.5;
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"t10_training_course/sprint");
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((1439, -944, 192), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/shoot_hip_fire", 1);
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"t10_training_course/reload_hint");
  tutorial.enemy_array = [];
  var_dc6253e420bee492 = [[(1232, -987, 192), (0, 10, 0)], [(1086, -803, 192), (0, -10, 0)]];
  function_ff231d4a96017d3c(player, var_dc6253e420bee492, &namespace_47bdc2ae1bd4d592::function_d77cbbfc99789ed, tutorial);

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  player playlocalsound("uin_t10_training_course_objective_success");
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"t10_training_course/swap_weapon", 0);
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/swap_weapon_hint");
  player waittill(#"weapon_change");
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  player playlocalsound("uin_t10_training_course_objective_success");
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/shoot_ads_fire", 1);
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/ads_hint");
  var_1d2d28316c8796ef = [[(958, -963, 271), (0, 0, 0)], [(954, -793, 192), (0, 0, 0)], [(551, -851, 255), (0, 0, 0)]];
  function_ff231d4a96017d3c(player, var_1d2d28316c8796ef, &namespace_47bdc2ae1bd4d592::function_d492e313412afcee, tutorial);

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  player playlocalsound("uin_t10_training_course_objective_success");
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((1074, -956, 192), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/crouch", 0);
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/crouch_hint");
  var_ef439897d7fe363f = [[(877, -609, 192), (0, -50, 0)], [(798, -616, 280), (0, -50, 0)], [(1074, -628, 192), (0, -50, 0)]];
  function_ff231d4a96017d3c(player, var_ef439897d7fe363f, &namespace_47bdc2ae1bd4d592::function_68c70ac70582a0ba, tutorial);

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  player playlocalsound("uin_t10_training_course_objective_success");
  wait 0.7;

  if(player usinggamepad()) {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/prone_shoot_gamepad", 2);
  } else {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/prone_shoot_kbm", 2);
  }

  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/prone_hint");
  var_a95d65877aa2e2d7 = [[(863, -632, 192), (0, -50, 0)], [(569, -381, 320), (0, -50, 0)], [(550, -560, 256), (0, -30, 0)]];
  function_ff231d4a96017d3c(player, var_a95d65877aa2e2d7, &namespace_47bdc2ae1bd4d592::function_47a8618216dcc012, tutorial);

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  player playlocalsound("uin_t10_training_course_objective_success");
  wait 0.5;
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  player playlocalsound("uin_t10_training_course_objective_success");
  wait 1;
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/swap_melee_weapon", 0);
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/melee_weapon_hint");

  while(true) {
    player waittill(#"weapon_change", weapon);

    if(weapon_utility::isknifeonly(weapon.basename)) {
      break;
    }
  }

  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  player playlocalsound("uin_t10_training_course_objective_success");
  wait 0.7;
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/basic_movement_melee_target", 2);
  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"t10_training_course/cycle_weapons_hint");
  var_18d3b2aaafe89af1 = [[(1081, -881, 192), (0, 90, 0)]];
  function_ff231d4a96017d3c(player, var_18d3b2aaafe89af1, &namespace_47bdc2ae1bd4d592::function_44f847700d0d15e8, tutorial);

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  wait 0.7;
  thread namespace_7bae35317183c034::completetutorial(player, tutorial);
}

function private function_ff231d4a96017d3c(player, var_fb6cdb749f14fb09, var_866744e27c70eb1c, tutorial, var_782f1fed86714825 = 1) {
  if(var_782f1fed86714825 && !isbot(player)) {
    namespace_47bdc2ae1bd4d592::function_98702f770499bea1(function_275e97f81427089d(tutorial, player), 0, var_fb6cdb749f14fb09.size);
  }

  if(!(var_fb6cdb749f14fb09 && var_866744e27c70eb1c && tutorial)) {
    return;
  }

  foreach(agent_info in var_fb6cdb749f14fb09) {
    [agent_origin, agent_angles] = namespace_47bdc2ae1bd4d592::function_52ff81cfdbb3f234(agent_info[0], agent_info[1], player.var_349ee6f8c30659f1);
    agent = namespace_512cbd6ffc19387::spawnagent(agent_origin, agent_angles, 50, namespace_47bdc2ae1bd4d592::function_3e92b89fd90af5ab(player), 1);
    agent.favoriteenemy = player;
    agent.var_4a874452f6cc8b16 = var_866744e27c70eb1c;
    tutorial.enemy_array[tutorial.enemy_array.size] = agent;
    thread function_ae849778a0fd4b66(player, agent, tutorial, var_fb6cdb749f14fb09.size, var_782f1fed86714825);
  }
}

function private function_ae849778a0fd4b66(player, enemy, tutorial, var_3585171bd7e4c1a, var_782f1fed86714825 = 1) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  enemy waittill(#"death");
  tutorial.enemy_array = arrayremove(tutorial.enemy_array, enemy);
  var_a332f6a69d7107d6 = var_3585171bd7e4c1a - tutorial.enemy_array.size;

  if(var_782f1fed86714825) {
    namespace_47bdc2ae1bd4d592::function_baee265bb13dd11e(function_275e97f81427089d(tutorial, player), var_a332f6a69d7107d6, var_3585171bd7e4c1a);
  }
}

function private function_1399331f1092d5fd(player, tutorial) {
  tutorial.equipment_state = "";
  tutorial.objective_marker = namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player);
}

function private function_ac3d22891fdad690(player, tutorial) {
  if(player.killstreak) {
    player.killstreak notify(#"killstreakExit");
  }
}

function private function_436c4b277d74899c(player, tutorial) {
  player killstreaks::clearkillstreaks();
  player equipment_mp::setequipmentslotammo("primary", 0);
  player equipment_mp::setequipmentslotammo("secondary", 0);
  player supers_mp::clearsuper();
  player equipment_mp::takeequipment("super");
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(namespace_47bdc2ae1bd4d592::function_49422e31150c2fc9(player));

  foreach(enemy in tutorial.enemy_array) {
    namespace_512cbd6ffc19387::despawnagent(enemy);
    enemy = undefined;
  }

  tutorial.enemy_array = undefined;

  if(tutorial.sentry_turret) {
    tutorial.sentry_turret utility::callsharedfunc(#"mini_sentry", #"destroy");
  }

  if(player.support_box) {
    player.support_box thread support_box::supportbox_destroy(0);
  }

  if(player.turret) {
    player.turret notify(#"kill_turret", 1, 0);
    player.turret = undefined;
  }

  player notify(#"equip_deploy_cancel");
  player val::set("deploy", "crate_use", 1);
  namespace_47bdc2ae1bd4d592::function_1e7bef24ea2f4123(tutorial.objective_marker);
  tutorial.objective_marker = undefined;
  tutorial.equipment_state = undefined;
}

function private function_3ac947bc433d7e3c(player, tutorial) {
  player equipment_mp::setequipmentslotammo("primary", 0);
  player equipment_mp::setequipmentslotammo("secondary", 0);
  player supers_mp::clearsuper();
  player equipment_mp::takeequipment("super");
  player val::set("deploy", "crate_use", 0);

  if(tutorial.equipment_state == "super") {
    player val::set("deploy", "crate_use", 1);
    player perkpackage::perkpackage_giveimmediate(level.var_790bed8c7949c7c6);
    return;
  }

  if(tutorial.equipment_state == "lethal") {
    player equipment_mp::setequipmentslotammo("primary", 1);
    return;
  }

  if(tutorial.equipment_state == "tactical") {
    player equipment_mp::setequipmentslotammo("secondary", 1);
  }
}

function private function_c986e0685a1ba96(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;
  tutorial.equipment_state = "tactical";
  tutorial.enemy_array = [];
  var_a00c57f3b536dc4 = !namespace_47bdc2ae1bd4d592::function_f0999c39797a8308();

  if(var_a00c57f3b536dc4) {
    if(player.pers["sharedGamerProfiles"]["BumperPingEnabled"]) {
      namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/tactical_objective_bumper_ping", 2);
    } else {
      namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/tactical_objective", 2);
    }

    namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/tactical_equipment_hint");
  } else {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/tactical_objective_br", 2);
    namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/tactical_equipment_hint_br");
  }

  var_c8706d47054f26b7 = [[(1293, -526, 192), (0, 270, 0)], [(1403, -584, 192), (0, 270, 0)]];
  namespace_47bdc2ae1bd4d592::function_98702f770499bea1(function_275e97f81427089d(tutorial, player), 0, var_c8706d47054f26b7.size);
  function_ff231d4a96017d3c(player, var_c8706d47054f26b7, var_a00c57f3b536dc4 ? &function_3b6f37acb7d85fbb : &function_8ead094a1b2ffbf3, tutorial, 1);

  foreach(enemy in tutorial.enemy_array) {
    if(var_a00c57f3b536dc4) {
      thread function_2194fa68cfdc92bd(player, enemy);
      continue;
    }

    enemy.allowpain = 1;
  }

  player equipment_mp::setequipmentslotammo("secondary", 1);
  player equipment_mp::setequipmentslotammo("primary", 0);
  thread namespace_47bdc2ae1bd4d592::function_28b3ec81efa51820(player, "secondary", 3.5);

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  player notify(#"hash_a7ea00f8b30470a0");
  player equipment_mp::setequipmentslotammo("secondary", 0);
  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);

  if(namespace_47bdc2ae1bd4d592::function_33427acbfd53222(player)) {
    namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  }

  wait 1.5;
  namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((1315, -291, 192), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");
  wait 1.5;
  tutorial.equipment_state = "lethal";
  player equipment_mp::setequipmentslotammo("secondary", 0);
  player equipment_mp::setequipmentslotammo("primary", 1);
  namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/lethal_objective", 2);

  if(var_a00c57f3b536dc4) {
    namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"t10_training_course/equipment_hint");
  }

  var_a600227a636380ac = [[(754, -285, 192), (0, 0, 0)], [(755, -362, 192), (0, 0, 0)]];
  namespace_47bdc2ae1bd4d592::function_98702f770499bea1(function_275e97f81427089d(tutorial, player), 0, var_c8706d47054f26b7.size);
  function_ff231d4a96017d3c(player, var_a600227a636380ac, &isexplosivedamage, tutorial, 1);
  thread namespace_47bdc2ae1bd4d592::function_28b3ec81efa51820(player, "primary", 3.5);

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  player notify(#"hash_a7ea00f8b30470a0");
  player equipment_mp::setequipmentslotammo("primary", 0);
  namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);

  if(namespace_47bdc2ae1bd4d592::function_33427acbfd53222(player)) {
    namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  }

  player playlocalsound("uin_t10_training_course_objective_success");
  wait 1.5;

  if(level.superglobals.staticsuperdata[level.var_790bed8c7949c7c6]) {
    tutorial.equipment_state = "super";

    if(level.var_790bed8c7949c7c6 == "super_black_hat") {
      function_121e065ede45fe1b(player, tutorial);
    } else if(level.var_790bed8c7949c7c6 == "super_ammo_drop") {
      function_6a3fd1d87fc96163(player, tutorial);
    }

    player supers_mp::clearsuper();
    player equipment_mp::takeequipment("super");
  }

  wait 1.5;

  if(var_a00c57f3b536dc4 || getdvarint(@ "hash_a66238671043ea83", 0)) {
    namespace_47bdc2ae1bd4d592::function_7107038b2232bbb2(player, tutorial.objective_marker, namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((1232, -279, 192), player.var_349ee6f8c30659f1), undefined, "uin_t10_training_course_objective_success");

    if(!var_a00c57f3b536dc4) {
      player allowmovement(0);
    }

    wait 1.5;
    tutorial.equipment_state = "killstreak";
    function_e67b0367766f83cd(player, tutorial, var_a00c57f3b536dc4 ? "rcxd" : "sentry_gun", var_a00c57f3b536dc4 ? undefined : &function_eb87c423ef5985ba, var_a00c57f3b536dc4 ? [[(-30, -150, 224), (0, 0, 0)]] : [[(754, -285, 192), (0, 0, 0)], [(755, -362, 192), (0, 0, 0)]], var_a00c57f3b536dc4 ? &function_ea91c864e6fa597b : &function_520705495475392f, var_a00c57f3b536dc4 ? &"sat_training_course/activate_killstreak_objective" : &"sat_training_course/activate_killstreak_objective_br", var_a00c57f3b536dc4 ? &"t10_training_course/killstreak_objective" : undefined, var_a00c57f3b536dc4 ? &"sat_training_course/scorestreak_hint" : undefined, var_a00c57f3b536dc4 ? &"t10_training_course/scorestreaks_hint" : undefined);
  }

  thread namespace_7bae35317183c034::completetutorial(player, tutorial);
}

function private function_121e065ede45fe1b(player, tutorial) {
  if(player usinggamepad()) {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/field_upgrade_controller", 0);
  } else {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/field_upgrade_kbm", 0);
  }

  if(!namespace_47bdc2ae1bd4d592::function_f0999c39797a8308()) {
    namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/field_upgrade_hint");
  }

  player perkpackage::perkpackage_giveimmediate(level.var_790bed8c7949c7c6);
  var_4aeb6bd7d983ffe2 = [[(-1296, 594, 432), (0, 180, 0)]];
  var_73c6ebdc3069b08 = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(var_4aeb6bd7d983ffe2[0][0], player.var_349ee6f8c30659f1);
  var_fb3e4be54b46b262 = namespace_47bdc2ae1bd4d592::function_2e52e3ebd7fff7bd(var_4aeb6bd7d983ffe2[0][1], player.var_349ee6f8c30659f1);
  var_b3a85940483bce35 = namespace_512cbd6ffc19387::spawnagent(var_73c6ebdc3069b08, var_fb3e4be54b46b262, 50, namespace_47bdc2ae1bd4d592::function_3e92b89fd90af5ab(player), 0);
  var_b3a85940483bce35 perk::giveperk("specialty_hack_immunity");
  var_b3a85940483bce35.ignoreme = 0;
  var_b3a85940483bce35.var_e09d9d99243f8f4f = 1;
  namespace_512cbd6ffc19387::function_b3d358f2f43b564c(var_b3a85940483bce35, 1);
  tutorial.enemy_array[tutorial.enemy_array.size] = var_b3a85940483bce35;
  var_d07fb9dde1d81405 = namespace_47bdc2ae1bd4d592::function_8658dfb45f6b84c8(player.var_349ee6f8c30659f1)[0];
  tutorial.sentry_turret = utility::callsharedfunc(#"mini_sentry", #"hash_7d3657a712f9688b", var_d07fb9dde1d81405, "sat_mini_sentry_mp", namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((779, -317, 202), player.var_349ee6f8c30659f1), (0, 0, 0), namespace_47bdc2ae1bd4d592::function_3e92b89fd90af5ab(player), 0);
  var_49fda05320fa9bdb = 1;

  while(var_49fda05320fa9bdb) {
    var_67c907dcd9d8feab = weapon::function_3aafcaf7ff6dea9e();

    foreach(mine in var_67c907dcd9d8feab) {
      if(mine.owner == var_d07fb9dde1d81405) {
        tutorial.sentry_turret = mine;
        tutorial.sentry_turret notify(#"monitordamageend");
        var_49fda05320fa9bdb = 0;
        break;
      }
    }

    waitframe();
  }

  outline::outlineenableforall(tutorial.sentry_turret, "outline_nodepth_red", "level_script");
  tutorial.sentry_turret waittill(#"hash_e78a81b571901528");
  wait 1.5;
  tutorial.sentry_turret utility::callsharedfunc(#"mini_sentry", #"destroy");
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);

  if(namespace_47bdc2ae1bd4d592::function_33427acbfd53222(player)) {
    namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  }

  tutorial.enemy_array = [];
  namespace_512cbd6ffc19387::despawnagent(var_b3a85940483bce35);
  player playlocalsound("uin_t10_training_course_objective_success");
}

function private function_6a3fd1d87fc96163(player, tutorial) {
  tutorial.equipment_state = "super";

  if(player usinggamepad()) {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"t10_training_course/field_upgrade_gamepad", 0);
  } else {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"t10_training_course/field_upgrade_kbm", 0);
  }

  namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/field_upgrade_hint_br");
  player perkpackage::perkpackage_giveimmediate(level.var_790bed8c7949c7c6);
  player waittill(#"grenade_fire", grenade);
  player supers_mp::clearsuper();
  player equipment_mp::takeequipment("super");
  wait 1.5;
  player equipment_mp::setequipmentslotammo("secondary", 0);
  player equipment_mp::setequipmentslotammo("primary", 0);
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  player playlocalsound("uin_t10_training_course_objective_success");
}

function private supportbox_used(player, grenade) {
  player.support_box = grenade;
}

function private supportbox_deleted(player, grenade) {
  player.support_box = undefined;
}

function private function_fb12393bf40719fa(turret, marker) {
  turret endon(#"death");
  turret.owner endon(#"hash_ab82ae52a4052a44");
  turret.owner endon(#"disconnect");
  turret.owner.turret = turret;
  turret waittill(#"hash_db521cf8a268eb0a");
  turret setCanDamage(0);
  turret.useownerobj setusableenabled(0);
}

function private function_1ab097e94d229d75(turret) {}

function private function_e67b0367766f83cd(player, tutorial, killstreak, var_177c73e9cbc46c5e, var_9955c8e47741aec, var_9496c6364502e4f4, var_f43f637480ebcfa9, var_5c1bdda59670aac6, var_c56cc91ec332198f, var_1e052a5780de4972) {
  do {
    if(var_f43f637480ebcfa9) {
      namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, var_f43f637480ebcfa9, 0);
    }

    if(var_c56cc91ec332198f) {
      namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, var_c56cc91ec332198f);
    }

    player killstreaks::awardkillstreak(killstreak);
    player waittill(#"streak_activated", streak_name);

    if(!player.killstreak) {
      player.killstreak = player.vehicle ?? player.turret;
    }

    childthread namespace_47bdc2ae1bd4d592::function_740cfce5f00967a5(player);
    function_ff231d4a96017d3c(player, var_9955c8e47741aec, var_9496c6364502e4f4, tutorial, 0);
    thread function_b9bbd3611eaaf5af(player, tutorial);

    if(var_177c73e9cbc46c5e) {
      childthread[[var_177c73e9cbc46c5e]](player, tutorial);
    }

    if(var_f43f637480ebcfa9) {
      namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
    }

    if(var_c56cc91ec332198f) {
      namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
    }

    if(var_5c1bdda59670aac6) {
      namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, var_5c1bdda59670aac6, 0);
    }

    if(var_1e052a5780de4972) {
      namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, var_1e052a5780de4972);
    }

    msg = player utility::waittill_any_return("killstreak_death", "target_dead");

    if(msg == "target_dead") {
      if(var_5c1bdda59670aac6) {
        namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
      }

      if(var_1e052a5780de4972) {
        namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
      }

      break;
    }

    foreach(agent in tutorial.enemy_array) {
      agent kill();
    }

    wait 2;
  }
  while(true);

  wait 1.5;
  player playlocalsound("uin_t10_training_course_objective_success");
}

function private function_b9bbd3611eaaf5af(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");

  while(tutorial.enemy_array.size > 0) {
    waitframe();
  }

  player notify(#"target_dead");
}

function private function_eb87c423ef5985ba(player, tutorial) {
  player allowmovement(1);

  if(player.turret) {
    foreach(enemy in tutorial.enemy_array) {
      player.turret settargetentity(enemy);
      enemy waittill(#"death");
      wait 1;
    }
  }
}

function private function_2194fa68cfdc92bd(player, enemy) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  enemy.var_3b6f37acb7d85fbb = 0;

  while(true) {
    if(enemy.var_1f4aa153cbdc3919) {
      break;
    }

    waitframe();
  }

  enemy.var_3b6f37acb7d85fbb = 1;
}

function private function_ea91c864e6fa597b(attacker, smeansofdeath, weapon) {
  return isDefined(weapon) && weapon.basename == "rcxd_sat" && damage_effects::function_ae27c589e09c3181(smeansofdeath);
}

function private function_520705495475392f(attacker, smeansofdeath, weapon) {
  return smeansofdeath == "MOD_RIFLE_BULLET" && attacker && attacker.classname == "misc_turret";
}

function private isexplosivedamage(attacker, smeansofdeath, weapon) {
  return smeansofdeath == "MOD_EXPLOSIVE";
}

function private function_3b6f37acb7d85fbb(attacker, smeansofdeath, weapon) {
  return self.var_3b6f37acb7d85fbb;
}

function private function_8ead094a1b2ffbf3(attacker, smeansofdeath, weapon) {
  return utility::isstunned() || utility::isflashed();
}

function private function_a76af4aa2bc4b71f(player, tutorial) {}

function private function_6573c78f12412c4a(player, tutorial) {}

function private function_759b1273ca979ce8() {
  if(!challenges::challengesenabledforplayer()) {
    return;
  }

  gamemode = challenges::getchallengegamemode();
  gametype = challenges::function_9edd00e9e48c0821();
  aeeventname = #"cer_training_emote_complete";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gamemode")] = gamemode;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gametype")] = gametype;
  self function_2e45314624fdfdb8(self, aeeventid, eventparams);
}

function private function_2bea643b5dba5bdc(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 0.5;

  if(player usinggamepad()) {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/emote_objective_gamepad", 0);
  } else {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/emote_objective_kbm", 0);
  }

  while(!player isemoteactive()) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);

  while(player isemoteactive()) {
    waitframe();
  }

  if(player usinggamepad()) {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/inspect_objective_gamepad", 0);
  } else {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/inspect_objective_kbm", 0);
  }

  while(!player function_985124b0e1e74f2e()) {
    waitframe();
  }

  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);

  while(player function_985124b0e1e74f2e()) {
    waitframe();
  }

  if(player usinggamepad()) {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/spray_tutorial_gamepad", 0);
  } else {
    namespace_47bdc2ae1bd4d592::function_a6e8c085165e0898(player, &"sat_training_course/spray_tutorial_kbm", 0);
  }

  player waittill(#"hash_3cfef8fe440a7a42");
  namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);

  if(false) {
    namespace_7bae35317183c034::function_bfa865dfd7b9bfd6(player, tutorial, 1);
  }

  thread namespace_7bae35317183c034::completetutorial(player, tutorial);
}