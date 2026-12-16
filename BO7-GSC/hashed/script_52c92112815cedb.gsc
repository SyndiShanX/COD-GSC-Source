/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_52c92112815cedb.gsc
*********************************************/

#using script_10f6fed49001c470;
#using scripts\mp\loot\common_inventory.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_294e8d1ebcb1de03;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_48a5b607db42e429;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_73805a7d72edcbab;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;

#namespace namespace_9d7e01970b106799;

function private autoexec __init__system__() {
  system::register(#"hash_735fc0fea76e8b53", [#"activity_common", #"hash_a7c9bf1de28fd508"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("WZ_CONTRACT_IRONCLAD_BUNKER_PHASE", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_BUNKER_PHASE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_BUNKER_PHASE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_BUNKER_PHASE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_BUNKER_PHASE", 3, &function_d4acef179eb9f9b2);
  level.elite_ironclad.bunker = {
    #structs: []
  };

  foreach(script_noteworthy in ["cq_buystation", "cq_cache"]) {
    foreach(struct in utility::getStructArray(script_noteworthy, "script_noteworthy")) {
      if(!isDefined(level.elite_ironclad.bunker.structs[script_noteworthy])) {
        level.elite_ironclad.bunker.structs[script_noteworthy] = [];
      }

      level.elite_ironclad.bunker.structs[script_noteworthy][level.elite_ironclad.bunker.structs[script_noteworthy].size] = struct;
    }
  }

  if(getdvarint(@ "hash_f9f928c78b3ef153", 0)) {
    level thread function_4f45bcac9a8c3376();
  }

  function_e604b819860705ae();
}

function private function_e604b819860705ae() {
  var_2ba69d88abe636ca = "<dev string:x24>";
  devgui::function_9082edeb5db93280(var_2ba69d88abe636ca);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x70>", "<dev string:x8a>", &function_a36ecc5af9b525fc);
  devgui::function_77df7fe7dd273e10();
}

function private function_48a9174eeda2decd() {
  foreach(activity_instance in activity_common::function_394486cf35d84dc8()) {
    if(activity_instance_common::getactivitytype(activity_instance) != "<dev string:xa4>") {
      continue;
    }

    return activity_instance;
  }

  return;
}

function function_a36ecc5af9b525fc() {
  host = gamelogic_mp::gethostplayer(1);

  if(!isDefined(host)) {
    return;
  }

  activity = function_48a9174eeda2decd();

  if(!isDefined(activity) || !isDefined(activity.var_44829bd64afe0b5e)) {
    return;
  }

  var_b718a4324486dcc = getclosestpointonnavmesh(activity.var_44829bd64afe0b5e.origin);

  if(!isDefined(var_b718a4324486dcc)) {
    return;
  }

  host setOrigin(var_b718a4324486dcc);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  activity_instance.analytics = {};
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance namespace_5c4d20478f7c27fb::function_4e9e312232df58ab("elite_ironclad_bunker");
  level.elite_ironclad.var_449fbce3a1386b34.state = 5;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
  hud_util::showsplashtoteam(activity_instance.team, "elite_ironclad_console_start", undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  computer = activity_instance function_509c72596da0ce06();
  var_44829bd64afe0b5e = namespace_e14671bfc73f6500::function_160bda82ad64eb2d(computer.origin);

  if(getdvarint(@ "hash_a353af43e8b24574", 1) || getdvarint(@ "hash_335ee4106d778c93", 1)) {
    thread namespace_e14671bfc73f6500::function_b7ac27ac5cb3126f(var_44829bd64afe0b5e.origin);
  }

  activity_instance.computer = computer;
  activity_instance.var_44829bd64afe0b5e = var_44829bd64afe0b5e;
  var_44829bd64afe0b5e function_d3d061ec1b1b1b85();
  activity_instance function_a7722cfb69fc3bf4(computer.origin);
  activity_instance function_9556e98f76b66365(computer.origin + (0, 0, 36));
  activity_instance thread function_78349f82062915ff();
  activity_instance thread function_17d68a8cf5b1eba8(computer.origin);
  var_d47fd3ae90cbf049 = common_kiosk::function_27da31038bf50233(function_ab9e9e670a326cee(computer.origin));
  common_kiosk::hideobjective(var_d47fd3ae90cbf049);
  thread function_79469e158e26fb6e();

  foreach(var_c6dbe1d282a9cdc4 in function_4adc7196f7d85588(computer.origin)) {
    common_cache::function_9bc018c1b8aad720("br_elite_ironclad_bunker_cache", var_c6dbe1d282a9cdc4.origin, var_c6dbe1d282a9cdc4.angles, undefined, level.commonitem.var_f4a0cd0e44af4832);
  }

  activity_instance.analytics.start_time = gettime();
  activity_instance thread function_664c8dc40839effe();
}

function private function_664c8dc40839effe() {
  self endon(#"activityend");
  self endon(#"instance_destroyed");
  level waittill(#"hash_442174b0f51c4742", unoid);
  self.analytics.hatch_opened_time = gettime();
  self.analytics.hatch_opened_player = unoid;
}

function private function_79469e158e26fb6e() {
  scriptable = function_509c72596da0ce06();
  origin = scriptable.origin + (0, 0, -100);
  screen1 = spawnscriptable("wz_sat_scriptable_ironclad_bunker_computer", origin, scriptable.angles);
  screen2 = spawnscriptable("wz_sat_scriptable_ironclad_bunker_computer", origin, scriptable.angles);
  waitframe();
  screen1 setscriptablepartstate("computer", "stream_screen_1");
  screen2 setscriptablepartstate("computer", "stream_screen_2");
}

function private function_d3d061ec1b1b1b85() {
  interact = interaction::register_interact(self.origin + (0, 0, 30), 100, &function_123366e738382e0c, &function_4cdfeafbdf955c2b);
  interact.var_44829bd64afe0b5e = self;
  self.interact = interact;
  interact setusefov(180);
  interact setusepriority(-2);
  interact sethintdisplayrange(500);
  interact disableplayeruseforallplayers();

  foreach(player in level.teamdata[level.elite_ironclad.var_d87e380efda88326]["players"]) {
    interact enableplayeruse(player);
  }

  if(getdvarint(@ "hash_598b9ca170274e0e", 0) == 1) {
    interact thread function_2c51fb6761d261d3(interact);
  }
}

function private function_4cdfeafbdf955c2b(usable, player) {
  if(player.team != level.elite_ironclad.var_d87e380efda88326) {
    return {
      #interactable: 0, #string: &"", #type: "HINT_NODISPLAY"};
  }

  var_aa428fed24d02e9b = player utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", "super");

  if(var_aa428fed24d02e9b.name == % "hash_18bbe4ece9b75940") {
    return {
      #interactable: 1, #string: &"MP_BR_INGAME/BUNKER_USABLE", #type: "HINT_BUTTON"};
  }

  return {
    #interactable: 0, #string: &"BR_ELITE_IRONCLAD/ELITE_IRONCLAD_HARD_DRIVE_REQUIRED_HINT", #type: "HINT_NOBUTTON"};
}

function private function_123366e738382e0c(player) {
  var_aa428fed24d02e9b = player utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", "super");

  if(var_aa428fed24d02e9b.name == % "hash_18bbe4ece9b75940") {
    namespace_e14671bfc73f6500::function_b823cb475a92c33c(self.var_44829bd64afe0b5e.origin);
    namespace_e14671bfc73f6500::function_57187b3d0e82cd9c(self.var_44829bd64afe0b5e, 2);
    namespace_8aff24d5f9f2964::function_86e69830b4062c31({
      #var_22392512aa68e918: "elite_ironclad_bunker_step_start", #scope: 1
    });
    level.elite_ironclad.var_449fbce3a1386b34.state = 6;
    level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
    self disableplayeruseforallplayers();
    level notify(#"hash_442174b0f51c4742", player getplayerunoid());
  }
}

function activity_ended() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance.analytics.ended_time = gettime();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_44829bd64afe0b5e.interact delete();
  activity_instance.interact delete();
  activity_instance game_utility::questcircle_delete();
  a = activity_instance.analytics;
  origin = activity_instance_common::function_776ee11e7acc64a5(activity_instance);
  dlog_recordevent("dlog_event_br_elite_ironclad_bunker", ["start_time", a.start_time ?? 0, "hatch_opened_time", a.hatch_opened_time ?? 0, "drive_inserted_time", a.drive_inserted_time ?? 0, "ended_time", a.ended_time ?? 0, "x", origin[0], "y", origin[1], "z", origin[2], "hatch_opened_player", a.hatch_opened_player ?? 0, "drive_inserted_player", a.drive_inserted_player ?? 0, "ended_player", a.ended_player ?? 0]);
}

function private function_509c72596da0ce06() {
  activity_instance = self;
  var_738d55aaa4906b80 = getentitylessscriptablearray("cq_computer", #script_noteworthy);
  origin = activity_instance_common::function_776ee11e7acc64a5(activity_instance);
  computer = utility::function_c8d94894e1fd8fc8(origin, var_738d55aaa4906b80);
  return computer;
}

function private function_b40cbdc48b039779() {
  scriptable = function_509c72596da0ce06();
  return scriptable.origin;
}

function private function_acaaa8116020395f() {
  var_b5796ba09bdd5562 = (49.25, -338.5, -337.5);
  return function_b40cbdc48b039779() - var_b5796ba09bdd5562;
}

function private function_ab9e9e670a326cee(var_7095250616f1f6fa) {
  foreach(struct in level.elite_ironclad.bunker.structs["cq_buystation"]) {
    if(distance2dsquared(struct.origin, var_7095250616f1f6fa) <= 1000000) {
      return struct;
    }
  }

  return {
    #angles: (0, 0, 0), #origin: (-16, -160, -336) + function_acaaa8116020395f()
  };
}

function private function_4adc7196f7d85588(var_7095250616f1f6fa) {
  var_ff5f58f55b6f6975 = [];

  foreach(struct in level.elite_ironclad.bunker.structs["cq_cache"]) {
    if(distance2dsquared(struct.origin, var_7095250616f1f6fa) <= 1000000) {
      var_ff5f58f55b6f6975[var_ff5f58f55b6f6975.size] = struct;
    }
  }

  if(var_ff5f58f55b6f6975.size) {
    return var_ff5f58f55b6f6975;
  }

  var_89ca1e6b98bafeb4 = function_acaaa8116020395f();
  return [{
    #angles: (0, 180, 0), #origin: (40, 72, -336) + var_89ca1e6b98bafeb4
  }, {
    #angles: (0, 90, 0), #origin: (120, 0, -336) + var_89ca1e6b98bafeb4
  }];
}

function private function_17d68a8cf5b1eba8(origin) {
  activity = self;
  level endon(#"game_ended");
  var_cc632cf565050325 = utility::function_edc4cc03e9e60b3e(@ "hash_f447e56f0bba1282", 25000, self.var_332f929de1894b2b.var_8bb1212dac2e5612);

  if(getdvarint(@ "hash_2e3efa34bacc9b3b", 0) == 1) {
    function_62b6208065ec5d98(var_cc632cf565050325);
  } else if(getdvarint(@ "hash_c46fd50f74910053", 1) == 1) {
    function_f2297c4e992f95de(var_cc632cf565050325);
  }

  if(getdvarint(@ "hash_461a6706bfc596bc", 1) == 1) {
    var_29efba2c60f03c7a = utility::function_edc4cc03e9e60b3e(@ "hash_eef3da452c3bfe5a", 300, self.var_332f929de1894b2b.var_52a33f78726c8c2d);
    activity thread function_bff5002d2d384727(var_29efba2c60f03c7a);
  }

  if(getdvarint(@ "hash_8aae0f5df1a59b1b", 1) == 1) {
    var_9376c48f583b5e58 = utility::function_edc4cc03e9e60b3e(@ "hash_797addb6e88dca74", 2000, self.var_332f929de1894b2b.var_b0b2341c12c43a5c);
    origin += math::random_vector_2d() * randomfloatrange(0, var_9376c48f583b5e58);
  }

  level.br_circle.var_2e11f4ecf29d6512 = &function_161291fd0eb6aab3;
  level thread br_circle::function_12748a0eaec05dd2(origin);
}

function private function_161291fd0eb6aab3(circleindex) {
  return [0, 0];
}

function private function_bff5002d2d384727(var_29efba2c60f03c7a) {
  activity = self;
  activity endon(#"activity_failed");
  level endon(#"game_ended");
  level waittill(#"calc_circle_centers");
  var_3d77a543be283bd9 = level.br_circle.circleindex + 1;
  var_319921fa018dfe7d = distance2d(level.br_level.br_circlecenters[var_3d77a543be283bd9], level.br_level.br_circlecenters[var_3d77a543be283bd9 + 1]);
  var_9f31ae5b3ca3c58f = level.br_level.br_circleradii[var_3d77a543be283bd9] - level.br_level.br_circleradii[var_3d77a543be283bd9 + 1];
  var_90d12cf3c2917c38 = var_319921fa018dfe7d + var_9f31ae5b3ca3c58f;
  var_f845e35058e35154 = var_90d12cf3c2917c38 / level.br_level.br_circleclosetimes[var_3d77a543be283bd9];

  if(var_f845e35058e35154 > var_29efba2c60f03c7a) {
    level.br_level.br_circleclosetimes[var_3d77a543be283bd9] = int(var_90d12cf3c2917c38 / var_29efba2c60f03c7a);
  }
}

function function_62b6208065ec5d98(var_cc632cf565050325) {
  var_f9a7e0376f46c876 = getdvarfloat(@ "hash_e5f12241f3e05666", 0.5);
  var_e608edf69e913c66 = level.br_circle.circleindex + 2;

  for(i = var_e608edf69e913c66; i < level.br_level.br_circleradii.size; i++) {
    level.br_level.br_circleradii[i] = var_cc632cf565050325;
    var_cc632cf565050325 *= var_f9a7e0376f46c876;
  }

  level.br_level.br_circleradii[level.br_level.br_circleradii.size - 1] = 0;
}

function private function_f2297c4e992f95de(var_cc632cf565050325) {
  var_f9a7e0376f46c876 = getdvarfloat(@ "hash_b4290488b3f4a07", 0.5);
  var_e608edf69e913c66 = level.br_circle.circleindex + 2;
  lastcircleindex = level.br_level.br_circleradii.size - 1 - level.br_level.br_movingcirclecount;
  var_ee81a413703bd72f = level.br_level.br_circleradii[lastcircleindex];

  if(var_e608edf69e913c66 >= lastcircleindex) {
    level.br_circle.var_6c75683522d175ff = &function_161291fd0eb6aab3;
    function_62b6208065ec5d98(var_cc632cf565050325);
    return;
  }

  for(i = var_e608edf69e913c66; i < lastcircleindex; i++) {
    level.br_level.br_circleradii[i] = int(var_cc632cf565050325);

    if(var_cc632cf565050325 * var_f9a7e0376f46c876 > var_ee81a413703bd72f) {
      var_cc632cf565050325 *= var_f9a7e0376f46c876;
      continue;
    }

    var_cc632cf565050325 -= (var_cc632cf565050325 - var_ee81a413703bd72f) * var_f9a7e0376f46c876;
  }
}

function private function_78349f82062915ff() {
  activity = self;
  activity endon(#"activity_failed");
  level endon(#"game_ended");

  if(!level.circleclosing) {
    level waittill(#"br_circle_started");
  }

  level waittill(#"br_circle_started");
  setDvar(@ "hash_47d8674c992e098", 1);
  br_circle::pausecircle(1);
}

function function_a7722cfb69fc3bf4(origin) {
  game_utility::questcircle_create("bunker_mystery_circle", origin, 500);
  game_utility::questcircle_hidefromall();

  foreach(player in self.playerparticipants) {
    game_utility::questcircle_showtoplayer(player);
  }
}

function function_9556e98f76b66365(origin) {
  interact = interaction::register_interact(origin, 60, &function_ae767d7ac0111355, &function_786e517e29503b71);
  interact setCursorHint("HINT_BUTTON");
  interact sethinticon("ui_map_icon_elite_crown");
  interact disableplayeruseforallplayers();

  foreach(player in level.teamdata[level.elite_ironclad.var_d87e380efda88326]["players"]) {
    interact enableplayeruse(player);
  }

  interact.activity = self;
  self.interact = interact;
}

function function_ae767d7ac0111355(player) {
  interact = self;

  if(!interact.var_ac8a39dcb4295f5) {
    interact function_5fc199db625223a8(player);
    return;
  }

  interact function_94b4c526ee45f780(player);
  interact stoploopsound();
}

function private function_5fc199db625223a8(player) {
  if(!player function_dbb369258e8a5af3()) {
    return;
  }

  interact = self;
  activity = interact.activity;
  computer = activity.computer;
  players = activity.playerparticipants;

  foreach(participant in players) {
    participant.plotarmor = undefined;
  }

  player thread function_3ad7bf3150980aa8();
  player function_7dd5fe78090ea74b();
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_da5de86e82247545(player, %"hash_18bbe4ece9b75940", 0);
  level.elite_ironclad.var_449fbce3a1386b34.state = 7;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
  interact makeunusable();
  computer function_1adfe13ac3156d48(1);
  activity.analytics.drive_inserted_time = gettime();
  activity.analytics.drive_inserted_player = player getplayerunoid();
  activity function_b1493b9f53392e15();
  activity function_1b4714e1899745ad();
  wait 1;
  level.elite_ironclad.var_449fbce3a1386b34.state = 8;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
  interact makeusable();
  interact.var_ac8a39dcb4295f5 = 1;
  interact playLoopSound("evt_ironclad_bunker_console_ready_waiting");
}

function private function_94b4c526ee45f780(player) {
  interact = self;
  activity = interact.activity;
  computer = activity.computer;
  interact makeunusable();
  computer function_1adfe13ac3156d48(2);
  activity.analytics.ended_player = player getplayerunoid();
  level.elite_ironclad.var_449fbce3a1386b34.state = 9;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
  activity function_13a01f334c3eee29();
  hud_util::showsplashtoallexceptteam(activity.team, activity.var_332f929de1894b2b.var_9f792ec4605db541, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  activity_instance_common::endactivity(activity, 1);
}

function function_3ad7bf3150980aa8() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  weapobj = makeweapon("saw_ges_plyr_hard_drive");
  self giveandfireoffhand(weapobj);
  wait 1.5;

  if(self hasweapon(weapobj)) {
    self takeweapon(weapobj);
  }
}

function private function_dbb369258e8a5af3() {
  player = self;

  if(player common_inventory::function_383caa18a4383073(139800)) {
    return true;
  }

  itemtype = common_item::function_9deb822f286163b1(139800);
  var_8fb8e1fb220cca48 = player common_item::function_c4c43ebb7aa636dc(itemtype, spawnStruct(), 0);

  if(var_8fb8e1fb220cca48 && var_8fb8e1fb220cca48.name) {
    currentlootid = common_item::function_b01955b20c77371d(var_8fb8e1fb220cca48.name);
    return (currentlootid == 139800);
  }

  return false;
}

function private function_7dd5fe78090ea74b() {
  player = self;

  if(player common_inventory::function_383caa18a4383073(139800)) {
    player common_inventory::function_d1993196b2bcf62d(139800, 1);
    return;
  }

  itemtype = common_item::function_9deb822f286163b1(139800);
  player common_item::function_bbba261e6fdc7e52(itemtype, {
    #count: 1
  }, 0);
}

function private function_b1493b9f53392e15() {
  foreach(player in level.players) {
    game_utility::questcircle_showtoplayer(player);
  }

  hud_util::showsplashtoallexceptteam(self.team, self.var_332f929de1894b2b.var_91b16c68d0499ae3, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: "elite_ironclad_bunker_enemy_step_start", #scope: 2
  });
}

function private function_1b4714e1899745ad() {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  activity.var_e986c05e28598e81 = 0;
  var_e986c05e28598e81 = utility::function_48f723fdc612ec65(@ "hash_33c2bdce6eb3c140", 20, activity.var_332f929de1894b2b.var_e986c05e28598e81);

  while(true) {
    activity function_8087c3502069a640();
    activity.var_4a62b0f6788ba18e = activity.var_e986c05e28598e81 / 1000 / var_e986c05e28598e81;
    players = activity.playerparticipants;

    foreach(player in players) {
      player setclientomnvar("ui_securing_progress", activity.var_4a62b0f6788ba18e);
    }

    waitframe();
    activity.var_e986c05e28598e81 += level.frameduration;

    if(activity.var_e986c05e28598e81 >= var_e986c05e28598e81 * 1000) {
      break;
    }
  }

  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: "elite_ironclad_bunker_secured", #scope: 1
  });

  foreach(player in activity.playerparticipants) {
    player setclientomnvar("ui_securing", 0);
    player setclientomnvar("ui_securing_progress", 0);
  }
}

function private function_8087c3502069a640() {
  foreach(player in self.playerparticipants) {
    var_3fa54b6f21d04b52 = 1;
    var_3fa54b6f21d04b52 &= player::isreallyalive(player);

    if(var_3fa54b6f21d04b52) {
      player setclientomnvar("ui_securing", 27);
      continue;
    }

    player setclientomnvar("ui_securing", 0);
  }
}

function function_1adfe13ac3156d48(state) {
  computer = self;
  computer.state = state % 4;

  switch (computer.state) {
    case 0:
      computer setscriptablepartstate("computer", "bootup");
      break;
    case 1:
      computer setscriptablepartstate("computer", "ready");
      break;
    case 2:
      computer setscriptablepartstate("computer", "active");
      break;
    case 3:
      computer setscriptablepartstate("computer", "inactive");
      break;
  }
}

function function_13a01f334c3eee29() {
  activity = self;
  dropdata = activity function_ae32e5b6e706d543();
  elite_ironclad_truck::function_a7e2236022afedda(dropdata.origin, dropdata.angles);
}

function private function_ae32e5b6e706d543() {
  activity = self;
  var_3c95b3f04eb6b29d = activity.computer.origin;
  var_7ff9d23b95e8829 = elite_ironclad_truck::function_4e3cabfb53aa6261(var_3c95b3f04eb6b29d);
  spawn_data = {
    #angles: vectortoangles(vectorNormalize(var_7ff9d23b95e8829[1] - var_7ff9d23b95e8829[0])), #origin: var_7ff9d23b95e8829[0]
  };
  return spawn_data;
}

function function_786e517e29503b71(interact, player) {
  if(player.team != level.elite_ironclad.var_d87e380efda88326) {
    return {
      #interactable: 0, #string: &"", #type: "HINT_NODISPLAY"};
  }

  if(interact.var_ac8a39dcb4295f5) {
    return {
      #string: &"MP_BR_INGAME/ELITE_IRONCLAD_CONSOLE_DESC", #type: "HINT_BUTTON"};
  }

  if(!player function_dbb369258e8a5af3()) {
    return {
      #interactable: 0, #string: &"BR_ELITE_IRONCLAD/ELITE_IRONCLAD_HARD_DRIVE_REQUIRED_HINT", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"BR_ELITE_IRONCLAD/ELITE_IRONCLAD_CONSOLE_HINT", #type: "HINT_BUTTON"};
}

function private function_4f45bcac9a8c3376() {
  level endon(#"game_ended");
  var_738d55aaa4906b80 = getentitylessscriptablearray("<dev string:xc6>", #script_noteworthy);

  while(true) {
    waitframe();

    foreach(computer in var_738d55aaa4906b80) {
      print3d(computer.origin + (0, 0, 500), "<dev string:xd2>" + computer.targetname, (0, 0.75, 0), 1, 50, 1, 1);
    }
  }
}

function private function_2c51fb6761d261d3(interact) {
  if(!isDefined(interact)) {
    return;
  }

  drawframes = 15;
  color = (0, 1, 0);

  while(isDefined(interact)) {
    origin = interact.origin;
    cylinder(origin, origin + (0, 0, interact.var_cfb168905b4e59ca), interact.var_cfb168905b4e59ca, color, 0, drawframes);
    forward = anglesToForward(interact.angles);
    var_fad22e3fec496af4 = origin + forward * interact.var_cfb168905b4e59ca * 1.5;
    line(origin, var_fad22e3fec496af4, (1, 0, 0), 1, 0, drawframes);
    wait level.framedurationseconds * drawframes;
  }
}

# /