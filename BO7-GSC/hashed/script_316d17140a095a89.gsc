/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_316d17140a095a89.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_2913428424697f6c;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using script_2b3f8b011222f912;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using scripts\mp\zm\zm_utility.gsc;
#using script_3d91366b290e8832;
#using script_407972ed40797fe5;
#using script_46a67238111daff0;
#using script_4cbc77054fb47f6c;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using scripts\common\ai\aitypes\zombie_mimic\zombie_mimic_prop_spawn.gsc;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_764cab28b23ab290;
#using script_778531fe28c80026;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_71a8a7e5a5ce9ac;

function private autoexec __init__system__() {
  system::register(#"hash_99ac3fefa2c1758b", undefined, undefined, &init);
}

function init() {
  thread function_a8e01993e996d244();
  utility::add_fx("ztron_rail_shooter_on_hit_vfx", "vfx_t10_gameplay_zm_punching_blood_camera");
}

function function_a8e01993e996d244() {
  level utility::flag_wait("ztron_bonus_room_initialized");
  var_a8d8980c65b4b0de = namespace_296243f309bcb5e7::function_98dedbfc79dc3572("rail_shooter");

  if(var_a8d8980c65b4b0de.size > 0) {
    foreach(room in var_a8d8980c65b4b0de) {
      room function_47585f072acb3fd4();
      room.var_663f1e39277bee54 = &function_4e68efb7e5ea16ab;
    }
  }

  namespace_c6844df2197438db::function_4ac735395b173fe("rail_shooter_cannon_fire_OS", "evt_rampart_cannon_fire");

  level thread function_ac7ee3673d6e340d();
}

function function_47585f072acb3fd4() {
  self.Freecam = 0;
  self.var_16e0539cc53af155 = utility::getStructArray("bonus_" + self.name + "_player_spawnpoint", "targetname");
  self.var_294215aa7a72adcb = utility::getStruct("bonus_" + self.name + "_rail", "targetname");
  self.var_cb62e10daa36bb5b = utility::getStructArray("bonus_" + self.name + "_egg", "targetname");
  self.var_1c69197740146ac5 = utility::getStructArray("bonus_" + self.name + "_chicken", "targetname");
  self.var_97f279d17d1049ca = utility::getStructArray("bonus_" + self.name + "_exit_target", "targetname");
}

function function_4e68efb7e5ea16ab(room) {
  room thread function_503ca0b44b9896db();
  room.var_1fbfe6996f3460d9 = 1;
  room.timeout = 999;
  level.ztron.var_98dff9cf623f94a3 = 800;
  level.var_ba362d5be96483cb = 1;
  level.ztron.var_25d66715e26f3180 = 1;
  level.ztron.var_45536c77fdfa4ea7 = 0;
  level callback::add("on_zombie_ai_spawned", &function_c66508b90dc7aa38);
  level zombie_utils::function_dfae6a5bd222c586(&function_3f2d93e30b02b9f8);
  utility::registersharedfunc(#"egg", #"hash_700cc6f35f4590a8", &function_1c69df6c3fd6c1aa);
  utility::registersharedfunc(#"player", #"onrejoin", &function_dd1fa62b48800adb);
  level waittill(#"hash_9d2492f7742c7564");
  room.var_95b0aa96f613ed63 = 0;
  room.var_a9c53d70463b786e = [];
  namespace_a9612201fa22447e::function_8a888030d7860092(0);
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  namespace_a9612201fa22447e::function_2bea9afab8148cc7(0);

  foreach(player in level.players) {
    if(!level.ztron.var_95d8c7a469393957) {
      player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(1);
    }

    player.ignoreme = 1;
    player.takedamage = 0;
  }

  room function_8e1bc631ba3f96a2();
  room function_c67d7e93723f96db();
  room function_a141073b9133017f();
  room function_69e5091b3b2366ed();
  room function_9fb16ae2c245be92();
  room function_6496745c27f3802();
  room thread function_1afa4e6cbef6d2b0();
  room thread function_e9897b6f98035952(room.var_294215aa7a72adcb);
  function_1d12678b393b9ea9(1);
  level thread namespace_a9612201fa22447e::function_6e791be3702fa2a8("RAIL_SHOOTER_RELOAD_HINT", 0, 10, 1);
  level.ztron.var_f6a33d41e2af442c = &function_1e776a27c92c8e9a;
  level.ztron.var_2e9bbb5f5a0cd240 = 0.5;
}

function function_8e1bc631ba3f96a2() {
  if(!isDefined(level.players[0])) {
    return;
  }

  self.var_3f497c75a85b6183 = utility::spawn_model("tag_origin", level.players[0].origin, level.players[0].angles);

  foreach(player in level.players) {
    player playerlinkTo(self.var_3f497c75a85b6183);
  }
}

function function_503ca0b44b9896db() {
  level utility::waittill_any("bonus_room_expired", "ztron_game_is_over", "bonus_room_exit_taken");

  if(isDefined(self.var_906ed39ecc92ab82)) {
    self.var_906ed39ecc92ab82 delete();
    self.var_906ed39ecc92ab82 = undefined;
  }

  if(isDefined(self.var_3f497c75a85b6183)) {
    foreach(player in level.players) {
      player unlink();
    }

    self.var_3f497c75a85b6183 delete();
    self.var_3f497c75a85b6183 = undefined;
  }

  level.ztron.var_45536c77fdfa4ea7 = undefined;
  level.ztron.var_25d66715e26f3180 = undefined;
  level.var_ba362d5be96483cb = 0;
  self.var_95b0aa96f613ed63 = 0;
  self.var_b41b56b0b2c7eabc = undefined;
  setomnvar("ui_ztron_rail_shooter_lives", -1);
  level callback::remove("on_zombie_ai_spawned", &function_c66508b90dc7aa38);
  level zombie_utils::function_10c0c35c21e3ed9d(&function_3f2d93e30b02b9f8);
  utility::registersharedfunc(#"egg", #"hash_700cc6f35f4590a8", undefined);
  utility::registersharedfunc(#"player", #"onrejoin", undefined);
  function_1d12678b393b9ea9(0);
  function_de0a56b5ec14699e();
  namespace_a9612201fa22447e::function_8a888030d7860092(-1);
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  namespace_a9612201fa22447e::function_2bea9afab8148cc7(1);

  foreach(player in level.players) {
    player namespace_a9612201fa22447e::function_f7e6c4641e827bf8(0);
    player.ignoreme = 0;
    player.takedamage = 1;
  }

  function_ceb3d99095ddd245();
  level.ztron.var_a593aa94dc733518 = undefined;
  level.ztron.var_98dff9cf623f94a3 = 256;
  level.ztron.var_f6a33d41e2af442c = undefined;
  level.ztron.var_2e9bbb5f5a0cd240 = undefined;

  level.ztron.var_8a9067aa4cd65369.var_d3060df21967839b = undefined;
}

function function_ceb3d99095ddd245() {
  if(isDefined(self.var_f4286bbf602e3abf)) {
    objidpoolmanager::returnobjectiveid(self.var_f4286bbf602e3abf);
    self.var_f4286bbf602e3abf = undefined;
  }
}

function function_a141073b9133017f() {
  foreach(var_63a5deff7672297d in self.var_97f279d17d1049ca) {
    function_8df2fac9e9c2ac74(var_63a5deff7672297d);
  }
}

function function_8df2fac9e9c2ac74(var_63a5deff7672297d) {
  var_d4cf20513a1affd5 = utility::spawn_model("sat_zm_ztron_props_barrier_wooden", var_63a5deff7672297d.origin, var_63a5deff7672297d.angles);
  var_d4cf20513a1affd5 solid();
  var_d4cf20513a1affd5 setCanDamage(1);
  var_3f5cb59d11674f9f = undefined;

  if(level.players.size > 1 && level.players.size - level.ztron.var_909f9ee392414e7.size > 1) {
    var_d4cf20513a1affd5.maxhealth = 999999;
    var_3f5cb59d11674f9f = 0;
  } else {
    var_d4cf20513a1affd5.maxhealth = getdvarint(@ "hash_24d5388d50a91741", 3200);
    var_3f5cb59d11674f9f = 1;
  }

  var_f4286bbf602e3abf = spawnStruct();
  var_f4286bbf602e3abf.origin = var_d4cf20513a1affd5.origin + (64, 0, 0);
  self.var_f4286bbf602e3abf = namespace_296243f309bcb5e7::function_8366aa370d503825(var_f4286bbf602e3abf, 1, "ui_hud_ztron_icon_abort_exit", &"ztron_hud/abort");
  thread function_6dcbc2bf0483ee8b(var_d4cf20513a1affd5, var_3f5cb59d11674f9f);
  var_d4cf20513a1affd5.health = var_d4cf20513a1affd5.maxhealth;
  var_d4cf20513a1affd5 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_expired");
  var_d4cf20513a1affd5 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(self, "bonus_room_abort_closed");
}

function function_6dcbc2bf0483ee8b(var_d4cf20513a1affd5, var_3f5cb59d11674f9f) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"bonus_room_abort_closed");
  var_d795c856be508cc7 = 0;

  if(var_3f5cb59d11674f9f) {
    var_d4cf20513a1affd5 waittill(#"death", attacker);

    if(isPlayer(attacker)) {
      var_d795c856be508cc7 = 1;
    }
  } else {
    var_d4cf20513a1affd5.var_9016c84e735e3ad6 = [];
    var_d4cf20513a1affd5 thread function_bd2e40dc47e75537(self);

    while(var_d4cf20513a1affd5.var_9016c84e735e3ad6.size < 2) {
      var_d4cf20513a1affd5 waittill(#"damage", idamage, eattacker);

      if(level.players.size < 2 && isPlayer(eattacker)) {
        break;
      }

      var_d4cf20513a1affd5.lastdamagetime = gettime();
      var_d4cf20513a1affd5.health = var_d4cf20513a1affd5.maxhealth;

      if(isPlayer(eattacker) && !arraycontains(var_d4cf20513a1affd5.var_9016c84e735e3ad6, eattacker)) {
        var_d4cf20513a1affd5.var_9016c84e735e3ad6 = arraycombineunique(var_d4cf20513a1affd5.var_9016c84e735e3ad6, [eattacker]);
        text = &"ztron_hud/abort";

        if(var_d4cf20513a1affd5.var_9016c84e735e3ad6.size == 1) {
          text = &"ztron_hud/abort_12";
          leavingplayer = var_d4cf20513a1affd5.var_9016c84e735e3ad6[0];
          leavingplayer namespace_a9612201fa22447e::function_e5c28b773c483dbb("MULTIPLAYER_LEAVE_RAIL_SHOOTER");
        } else if(var_d4cf20513a1affd5.var_9016c84e735e3ad6.size == 2) {
          text = &"ztron_hud/abort_22";
        }

        if(isDefined(self.var_f4286bbf602e3abf)) {
          objidpoolmanager::update_objective_setfriendlylabel(self.var_f4286bbf602e3abf, text);
          objidpoolmanager::update_objective_setneutrallabel(self.var_f4286bbf602e3abf, text);
          objidpoolmanager::update_objective_setenemylabel(self.var_f4286bbf602e3abf, text);
        }
      }
    }

    var_d795c856be508cc7 = 1;
  }

  if(var_d795c856be508cc7) {
    playFX(utility::getfx("ztron_shooter_abort_plank_death"), var_d4cf20513a1affd5.origin);
    var_d4cf20513a1affd5 delete();
    function_4cc8e93c902b230b(0, 0.5);
  }
}

function private function_bd2e40dc47e75537(room) {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  self endon(#"death");

  while(true) {
    if(self.var_9016c84e735e3ad6.size > 0 && isDefined(self.lastdamagetime) && gettime() - self.lastdamagetime > 6000) {
      self.var_9016c84e735e3ad6 = [];
      text = &"ztron_hud/abort";

      if(isDefined(room.var_f4286bbf602e3abf)) {
        objidpoolmanager::update_objective_setfriendlylabel(room.var_f4286bbf602e3abf, text);
        objidpoolmanager::update_objective_setneutrallabel(room.var_f4286bbf602e3abf, text);
        objidpoolmanager::update_objective_setenemylabel(room.var_f4286bbf602e3abf, text);
      }
    }

    wait 0.1;
  }
}

function function_e9897b6f98035952(var_f178b8bb8939abbb, var_de24e4672b03e406 = 0, var_7e64cd5dd9326628 = 0) {
  self notify(#"hash_ebb640e3f539960c");
  self endon(#"hash_ebb640e3f539960c");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  level endon(#"ztron_game_is_over");
  assert(var_f178b8bb8939abbb.origin);

  if(!isDefined(var_f178b8bb8939abbb.angles)) {
    var_f178b8bb8939abbb.angles = (0, 0, 0);
  }

  if(level.ztron.var_8a9067aa4cd65369.var_d3060df21967839b) {
    var_de24e4672b03e406 = 0;
    var_7e64cd5dd9326628 = 0.2;
  }

  if(var_de24e4672b03e406 > 0) {
    wait var_de24e4672b03e406;
  }

  foreach(player in level.players) {
    player.var_9b3b81b6e4dccab5.var_26d4773974e1912f = 0;

    if(var_7e64cd5dd9326628 > 0) {
      player.ztron.var_a98fd395d6cb8233 moveTo(var_f178b8bb8939abbb.origin, var_7e64cd5dd9326628);
      player.ztron.var_a98fd395d6cb8233 rotateTo(var_f178b8bb8939abbb.angles, var_7e64cd5dd9326628);
      continue;
    }

    player.ztron.var_a98fd395d6cb8233.origin = var_f178b8bb8939abbb.origin;
    player.ztron.var_a98fd395d6cb8233.angles = var_f178b8bb8939abbb.angles;
  }

  if(var_7e64cd5dd9326628 > 0) {
    wait var_7e64cd5dd9326628;
  }

  if(isDefined(self.var_3f497c75a85b6183)) {
    self.var_3f497c75a85b6183 moveTo(var_f178b8bb8939abbb.origin + (0, 0, -256), 0.1);
  }

  self.var_489324418b93d10f = var_f178b8bb8939abbb;
  self.var_5dd664cf133cfb2 = var_f178b8bb8939abbb;
  function_d8490895303c8a1a();
  triggers = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(var_f178b8bb8939abbb.targetname, "target");

  foreach(trigger in triggers) {
    if(trigger.code_classname == "trigger_box") {
      var_62cbe0f94d94e5ce = createnavobstaclebyent(trigger);
      self.var_a9c53d70463b786e[self.var_a9c53d70463b786e.size] = var_62cbe0f94d94e5ce;
    }
  }

  var_f8afea635a67a518 = utility::getStructArray(var_f178b8bb8939abbb.targetname, "target");

  foreach(event in var_f8afea635a67a518) {
    if(event.targetname == "<dev string:x24>" + "<dev string:x2b>" + "<dev string:x38>" && level.ztron.var_8a9067aa4cd65369.var_ebd74f33daf1acfb) {
      level.ztron.var_8a9067aa4cd65369.var_d3060df21967839b = 0;
      continue;
    }

    if(event.script_noteworthy == "<dev string:x3d>" && level.ztron.var_8a9067aa4cd65369.var_90841d00d86412a5) {
      level.ztron.var_8a9067aa4cd65369.var_d3060df21967839b = 0;
    }
  }

  foreach(event in var_f8afea635a67a518) {
    if(!level.ztron.var_8a9067aa4cd65369.var_d3060df21967839b) {
      function_523b742a5483cb6b(event);
    }
  }

  thread function_7732c9f50224c7af();
}

function function_1afa4e6cbef6d2b0() {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  self endon(#"room_done");

  while(true) {
    self waittill(#"hash_aee0b5014bd1cacc");
    thread function_3423b68fe468b62f();
  }
}

function function_d8490895303c8a1a() {
  var_509f7c0937f5e7c = namespace_52aba2f352ef9408::function_3fe38741460a4a49(self.var_489324418b93d10f.origin + anglesToForward(self.var_489324418b93d10f.angles) * 30) + (0, 0, 5);
  var_509f7c0937f5e7c = getclosestpointonnavmesh(var_509f7c0937f5e7c);

  if(!isDefined(self.var_906ed39ecc92ab82)) {
    self.var_906ed39ecc92ab82 = utility::spawn_model(%"decor_barrels_gameplay_flammable_ztron", var_509f7c0937f5e7c);
    self.var_906ed39ecc92ab82 setCanDamage(1);
    self.var_906ed39ecc92ab82.health = 100000;
    self.var_906ed39ecc92ab82 solid();
    self.var_906ed39ecc92ab82.var_c34347c54e3dce81 = 1;

    foreach(player in level.players) {
      self.var_906ed39ecc92ab82 hidefromplayer(player);
    }

    self.var_906ed39ecc92ab82 function_b81ce6aecb8b29b0(1);
    thread function_b7c91d8a11f6f25b();
    level.ztron.var_906ed39ecc92ab82 = self.var_906ed39ecc92ab82;
    return;
  }

  self.var_906ed39ecc92ab82.origin = var_509f7c0937f5e7c;
}

function function_b81ce6aecb8b29b0(var_910ec22f8a92c7ca) {
  if(var_910ec22f8a92c7ca) {
    zombie_attractor_manager::add_attractor(self, 0, 1024, 1);
    self.var_cc4e9ac3081b5705 = 1;
    return;
  }

  zombie_attractor_manager::remove_attractor(self);
  self.var_cc4e9ac3081b5705 = 0;
}

function function_f81bbefeb591e9b1() {
  return isDefined(self.var_575c05e759c7104d) && self.var_575c05e759c7104d.activetime >= gettime();
}

function function_61da22ae3d4d40b6() {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  self endon(#"death");
  function_801e0530d10badf8();
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_shield_start", undefined, self);

  if(!isDefined(self.var_575c05e759c7104d)) {
    self.var_575c05e759c7104d = spawn("trigger_radius", self.origin, 1, 60, 72);
    self.var_575c05e759c7104d.activetime = 0;
    self.var_575c05e759c7104d thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_expired");
    self.var_575c05e759c7104d thread namespace_5dacfe5e65973b06::function_6a4a8b99a74657bb(self);
  } else {
    self.var_575c05e759c7104d.origin = self.origin;
  }

  self.var_911bf8491a240885 = namespace_b477ed59276103f8::function_574a3236c59da7d8("ztron_player_shield_short", self.origin);
  self.var_911bf8491a240885 thread namespace_52aba2f352ef9408::function_f7544bfa701db406(self);
  var_f548a5c3215d81da = 1000;
  activetime = gettime() + var_f548a5c3215d81da;

  if(self.var_575c05e759c7104d.activetime < activetime) {
    self.var_575c05e759c7104d.activetime = activetime;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_shield_half", undefined, self);
  wait 1;
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_shield_stop", undefined, self);
  function_801e0530d10badf8();
}

function function_801e0530d10badf8() {
  if(isDefined(self.var_575c05e759c7104d)) {
    self.var_575c05e759c7104d.activetime = 0;
  }

  if(isDefined(self.var_911bf8491a240885)) {
    namespace_b477ed59276103f8::stopfx(self.var_911bf8491a240885);
    self.var_911bf8491a240885 = undefined;
  }
}

function function_b7c91d8a11f6f25b() {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  self endon(#"room_done");
  attractor = self.var_906ed39ecc92ab82;
  attractor.var_9f55292d48073df6 = 8;
  attractor.var_30d65d8da897ce8c = attractor.var_9f55292d48073df6;
  attractor.var_be4f500b14219ad8 = 0;
  setomnvar("ui_ztron_rail_shooter_lives", attractor.var_30d65d8da897ce8c);

  while(attractor.var_30d65d8da897ce8c > 0) {
    attractor waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath);

    if(attractor.health < 100000) {
      attractor.health = 100000;
    }

    if(!isai(attacker) || attacker.var_6ee50ca7cd16e905) {
      continue;
    }

    if(attacker function_2462cd7340935051(self.var_5dd664cf133cfb2, 120)) {
      namespace_9b1aa3bb57fcf203::debugmsg("---------------- KILLING ZOMBIE OUTSIDE FOV: " + attacker.origin);
      attacker thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
      continue;
    }

    attractor.var_be4f500b14219ad8 = 0;

    foreach(player in level.players) {
      if(player namespace_5dacfe5e65973b06::function_afac1199d03801b2()) {
        attractor.var_be4f500b14219ad8 = 1;
        break;
      }
    }

    if(isai(attacker) && !function_f81bbefeb591e9b1() && function_54a71c4624dc5f21(meansofdeath)) {
      if(!attractor.var_be4f500b14219ad8) {
        attractor.var_30d65d8da897ce8c--;
        setomnvar("ui_ztron_rail_shooter_lives", attractor.var_30d65d8da897ce8c);
      }

      if(attractor.var_30d65d8da897ce8c > 0) {
        attractor thread function_61da22ae3d4d40b6();

        foreach(player in level.players) {
          playfxontagforclients(utility::getfx("ztron_rail_shooter_on_hit_vfx"), player.ztron.var_a98fd395d6cb8233, "tag_origin", player);
        }
      }
    }
  }

  function_4cc8e93c902b230b(0);
}

function private function_2462cd7340935051(sourceent, fov) {
  sourceentforward = vectornormalize2(anglesToForward(sourceent.angles));
  sourcetotarget = self.origin - sourceent.origin - sourceentforward * 30;
  sourcetotarget = vectornormalize2(sourcetotarget);
  return vectordot(sourceentforward, sourcetotarget) < cos(fov / 2);
}

function private function_54a71c4624dc5f21(meansofdeath) {
  return meansofdeath == "MOD_MELEE" || meansofdeath == "MOD_PROJECTILE_SPLASH";
}

function private function_4cc8e93c902b230b(win, waittime = 3) {
  if(isDefined(self.var_906ed39ecc92ab82)) {
    self.var_906ed39ecc92ab82 delete();
    self.var_906ed39ecc92ab82 = undefined;
  }

  namespace_a9612201fa22447e::function_e43f76fd8ed80050(win);
  wait waittime;

  if(isDefined(self.exit)) {
    if(win) {
      self.exit notify(#"Won");
    } else {
      self.exit notify(#"lost");
    }
  }

  self notify(#"room_done");
  setomnvar("ui_ztron_rail_shooter_lives", -1);
}

function private function_3423b68fe468b62f() {
  self notify(#"hash_997af2a84e25762e");
  self endon(#"hash_997af2a84e25762e");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");
  var_5ce4df652d7e8c6b = 0;
  var_10f4f4a7d3975a9a = 140;
  var_f178b8bb8939abbb = self.var_489324418b93d10f;

  if(isDefined(var_f178b8bb8939abbb.script_parameters)) {
    args = strtok(var_f178b8bb8939abbb.script_parameters, ";");
    var_5ce4df652d7e8c6b = float(args[0]);

    if(args.size > 1) {
      var_10f4f4a7d3975a9a = float(args[1]);
    }
  }

  if(!isDefined(var_f178b8bb8939abbb.target)) {
    wait var_5ce4df652d7e8c6b;
    function_4cc8e93c902b230b(1);
    return;
  }

  var_776c170482261e6 = utility::getStruct(var_f178b8bb8939abbb.target, "targetname");
  var_77c67da93e9cdf81 = distance(self.var_489324418b93d10f.origin, var_776c170482261e6.origin);
  var_fbe16c42d42040db = var_77c67da93e9cdf81 / var_10f4f4a7d3975a9a;
  thread function_e9897b6f98035952(var_776c170482261e6, var_5ce4df652d7e8c6b, var_fbe16c42d42040db);
}

function private function_523b742a5483cb6b(event) {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");

  if(event.targetname == "bonus_" + "rail_shooter" + "_enemy_spawn") {
    thread namespace_296243f309bcb5e7::function_bd3a5142e2a2e9d6(event, 1, 0.2, getdvarfloat(@ "hash_359cff8946ee07f5", 1), getdvarfloat(@ "hash_e5e8fa9b0f08c566", 0.8), 30);

    if(!self.var_b41b56b0b2c7eabc) {
      self notify(#"bonus_room_abort_closed");
      self.var_b41b56b0b2c7eabc = 1;
      function_ceb3d99095ddd245();
    }

    return;
  }

  if(event.targetname == "bonus_" + "rail_shooter" + "_egg" && self.var_906ed39ecc92ab82.var_cc4e9ac3081b5705) {
    self.var_906ed39ecc92ab82 function_b81ce6aecb8b29b0(0);
    function_67d00f00f2067e9(event);
    return;
  }

  if(event.targetname == "bonus_" + "rail_shooter" + "_egg_enemy_spawn") {
    thread function_15146526f7c5c6cf(event, "basic_zombie", 1, 1.6);
    return;
  }

  if(event.targetname == "bonus_" + "rail_shooter" + "_tutorial") {
    thread function_1e03d805838998fa(event);
    return;
  }

  if(event.script_noteworthy == "bonus_" + "rail_shooter" + "_giftbox_zombie") {
    thread function_3fd6a55d2476e5e2(event);
    return;
  }

  if(event.targetname == "bonus_" + "rail_shooter" + "_jump_scare") {
    thread function_8521170b4fbb44d7(event);
    return;
  }

  if(event.targetname == "bonus_" + "rail_shooter" + "_jump_scare_trigger") {
    thread function_fd1f4c921de25dde(event);
    return;
  }

  if(event.targetname == "bonus_" + "rail_shooter" + "_event_pickup") {
    thread function_e57857c7c6ab607(event);
    return;
  }

  if(event.targetname == "bonus_" + "rail_shooter" + "_gems_rain") {
    thread function_aafa66f13d2466e8(event);
    return;
  }

  if(event.script_noteworthy == "cannon_fire") {
    function_6490115021094381(event);
  }
}

function private function_7732c9f50224c7af() {
  self notify(#"hash_908e0e27bbcadbf5");
  self endon(#"hash_908e0e27bbcadbf5");
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken");

  if(self.var_9fb19f65f52f6d7.size > 0) {
    var_55d02b58b67a7927 = gettime();

    while(self.var_9fb19f65f52f6d7.size > 0) {
      if(gettime() > var_55d02b58b67a7927 + 45000) {
        foreach(egg in self.var_9fb19f65f52f6d7) {
          egg namespace_4e36c859ad6a5d59::function_6fe6459f9d496b05();
        }

        self.var_9fb19f65f52f6d7 = [];
      }

      self.var_9fb19f65f52f6d7 = function_5713d46873b29625(self.var_9fb19f65f52f6d7);
      wait 0.1;
    }

    self notify(#"hash_8fd619007bc88f5");
    self.var_906ed39ecc92ab82 function_b81ce6aecb8b29b0(1);
  }

  while(self.var_95b0aa96f613ed63 || namespace_52aba2f352ef9408::function_cdd411b0cc1f9d80().size > 0) {
    wait 0.1;
  }

  self notify(#"hash_aee0b5014bd1cacc");

  if(self.var_a9c53d70463b786e.size > 0) {
    foreach(var_62cbe0f94d94e5ce in self.var_a9c53d70463b786e) {
      destroynavobstacle(var_62cbe0f94d94e5ce);
    }

    self.var_a9c53d70463b786e = [];
  }
}

function function_1d12678b393b9ea9(shouldfreeze = 1) {
  foreach(player in level.players) {
    player.ztron.var_54df4fa299d172d2 = shouldfreeze;
    player.ztron.var_557a2e6d2ffa015c = shouldfreeze;
    player.var_b5bed2b7dafd7815 = shouldfreeze;
    player allowmovement(!shouldfreeze);
    player.ignoreme = shouldfreeze;
    player allowmelee(!shouldfreeze);
  }
}

function function_c67d7e93723f96db() {
  foreach(player in level.players) {
    player lerpfovscalefactor(0, 0);
    player namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(4);

    if(!isDefined(player.ztron.var_a98fd395d6cb8233)) {
      player.ztron.var_a98fd395d6cb8233 = spawn("script_model", player.origin);
      player.ztron.var_a98fd395d6cb8233 setModel("tag_origin");
      player cameralinkTo(player.ztron.var_a98fd395d6cb8233, "tag_origin", 1, 1);
    }

    player.ztron.var_a98fd395d6cb8233.origin = player.origin + anglesToForward(player.angles) * -1 * 100 + (0, 0, 50);

    if(!isDefined(player.var_9b3b81b6e4dccab5)) {
      player.var_9b3b81b6e4dccab5 = utility::spawn_model("tag_origin", player.ztron.var_a98fd395d6cb8233.origin + anglesToForward(player.ztron.var_a98fd395d6cb8233.angles) * 10, player.ztron.var_a98fd395d6cb8233.angles);
    }

    player.var_9b3b81b6e4dccab5 notsolid();
    ui::lui_registercallback("ui_crosshair_coordinate", &function_48541c7425a645e);
    ui::lui_registercallback("ui_recenter_crosshair", &function_4b857d1a85f47042);
    player val::set("topdowncamera", "ads", 0);
    player namespace_388683a08a841bc8::function_913be41a44d6ca7a(%"hash_40e30fa230008d42");
    player.ztron.weaponLevel = 0;
    player.ztron.var_18fa818f9cc3998f = 0;
    player namespace_388683a08a841bc8::function_951f0c703dffc47(0, 700);
    setomnvar("ztron_rail_shooter_crosshair_ent_" + player.sessionuimemberindex, player.var_9b3b81b6e4dccab5 getentitynumber());
    player.angles = player.ztron.var_a98fd395d6cb8233.angles;
    player thread function_6508a2757f847983();
    player thread function_b9e80015b9a39c5(self);
    player thread function_3fdcee38c88e3067();
    player thread function_efef40449066469b();
  }
}

function function_6508a2757f847983() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  self.var_9b3b81b6e4dccab5.xoffset = 0;
  self.var_9b3b81b6e4dccab5.yoffset = 0;
  self.var_9b3b81b6e4dccab5.var_26d4773974e1912f = gettime();
  self.var_9b3b81b6e4dccab5.usinggamepad = self usinggamepad();

  if(!isDefined(self.var_4bcbff13860feedc)) {
    self.var_4bcbff13860feedc = utility::spawn_model("tag_origin", self.var_9b3b81b6e4dccab5.origin, self.var_9b3b81b6e4dccab5.angles);
  }

  self.var_4bcbff13860feedc notsolid();
  var_a13b24e58d3effdb = getdvarint(@ "hash_6bf8f8239af616ab", 1);
  var_9cdafa69fea317ab = getdvarint(@ "hash_cd0afc5770d649d", 1500);

  while(isDefined(self.var_9b3b81b6e4dccab5) && isDefined(self.var_4bcbff13860feedc) && isDefined(self.ztron.var_a98fd395d6cb8233)) {
    worldpos = self function_7f2e1ce5e354ab94((self.var_9b3b81b6e4dccab5.xoffset, self.var_9b3b81b6e4dccab5.yoffset, 0), 90, 10);

    if(isDefined(worldpos)) {
      self.var_9b3b81b6e4dccab5.origin = worldpos;
    }

    dirvec = self.var_9b3b81b6e4dccab5.origin - self.ztron.var_a98fd395d6cb8233.origin;
    aimangles = vectortoangles(dirvec);
    var_fbf2683b9286ae1c = vectorNormalize(anglesToForward(aimangles));
    self.var_4bcbff13860feedc.angles = aimangles;
    self.var_4bcbff13860feedc.origin = self.ztron.var_a98fd395d6cb8233.origin + var_fbf2683b9286ae1c * 4;

    if(var_a13b24e58d3effdb) {
      curtime = gettime();
      var_3b2733b015ef6abc = self getplayerangles();

      if(self.var_9b3b81b6e4dccab5.usinggamepad != self usinggamepad()) {
        if(self usinggamepad()) {
          self.var_9b3b81b6e4dccab5.var_26d4773974e1912f = gettime();
          self setclientomnvar("ztron_rail_shooter_crosshair_recenter", 0);
        } else {
          self setplayerangles((0, 0, 0));
          self setclientomnvar("ztron_rail_shooter_crosshair_recenter", 2);
        }

        self.var_9b3b81b6e4dccab5.usinggamepad = self usinggamepad();
      } else if(self usinggamepad()) {
        self.var_9b3b81b6e4dccab5.usinggamepad = 1;

        if(abs(self getrightstickx()) > 0.05 || abs(self getrightsticky()) > 0.05 || self attackButtonPressed()) {
          self.var_9b3b81b6e4dccab5.var_26d4773974e1912f = gettime();
          self setclientomnvar("ztron_rail_shooter_crosshair_recenter", 0);
        }

        if(!self attackButtonPressed() && curtime - self.var_9b3b81b6e4dccab5.var_26d4773974e1912f > var_9cdafa69fea317ab) {
          self setclientomnvar("ztron_rail_shooter_crosshair_recenter", 1);
          self.var_9b3b81b6e4dccab5.var_26d4773974e1912f = gettime();
        }

        if(abs(var_3b2733b015ef6abc[0]) > 80) {
          self setplayerangles((0, var_3b2733b015ef6abc[1], var_3b2733b015ef6abc[2]));
        }
      }
    }

    waitframe();
  }
}

function function_48541c7425a645e(value) {
  if(isDefined(self.var_9b3b81b6e4dccab5)) {
    yvalue = value % 10000;
    self.var_9b3b81b6e4dccab5.yoffset = yvalue - 1000;
    self.var_9b3b81b6e4dccab5.xoffset = (value - yvalue) / 10000 - 1000;
  }
}

function function_4b857d1a85f47042(value) {
  function_c15f9c0199b79cde();
}

function function_c15f9c0199b79cde() {
  viewangles = self getplayerangles();
  newangles = (0, viewangles[1], viewangles[2]);
  self setplayerangles(newangles);
  self.var_9b3b81b6e4dccab5.yoffset = 0;
  self.var_9b3b81b6e4dccab5.xoffset = 0;
}

function function_d8329b4fb0807fc9(room) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  while(true) {
    if(getdvarint(@ "hash_570fe8c64f20bdbf", 0)) {
      dirvec = self.var_9b3b81b6e4dccab5.origin - self.ztron.var_a98fd395d6cb8233.origin;
      aimangles = vectortoangles(dirvec);
      var_fbf2683b9286ae1c = anglesToForward(aimangles);
      camstart = self.ztron.var_a98fd395d6cb8233.origin + var_fbf2683b9286ae1c * 4;
      var_3d6d8960dd667702 = camstart + var_fbf2683b9286ae1c * 10000;
      contents = trace::create_all_contents();
      trace = trace::ray_trace(camstart, var_3d6d8960dd667702, [self, self.var_9b3b81b6e4dccab5, self.var_4bcbff13860feedc], contents);
      hitpos = trace["<dev string:x49>"] ?? var_3d6d8960dd667702;

      if(distancesquared(camstart, hitpos) < 64) {
        hitpos = camstart + var_fbf2683b9286ae1c * 16;
      }

      color = (1, 1, 0);

      if(isDefined(trace["<dev string:x52>"]) && trace["<dev string:x52>"].var_c34347c54e3dce81) {
        color = (1, 0, 0);
      }

      level thread namespace_9b1aa3bb57fcf203::drawsphere(hitpos, 6, 0.1, color);
      level thread namespace_9b1aa3bb57fcf203::drawline(camstart, hitpos, 0.1, (0, 1, 0));
    }

    wait 0.1;
  }
}

function function_b9e80015b9a39c5(room) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  if(getdvarint(@ "hash_570fe8c64f20bdbf", 0)) {
    thread function_d8329b4fb0807fc9(room);
  }

  while(isDefined(self.var_4bcbff13860feedc) && isDefined(self.var_9b3b81b6e4dccab5) && isDefined(self.ztron.var_a98fd395d6cb8233)) {
    self waittill(#"weapon_fired", weaponobj);
    weapon = self getcurrentweapon();

    if(weaponobj != weapon) {
      continue;
    }

    function_acab0a1adb7f3838();
    scriptmodelsetweapon(self.var_4bcbff13860feedc, weapon);
    contents = trace::create_all_contents();
    tracestart = self.var_4bcbff13860feedc.origin;
    traceend = self.var_4bcbff13860feedc.origin + anglesToForward(self.var_4bcbff13860feedc.angles) * 10000;
    trace = trace::ray_trace(tracestart, traceend, [self, self.var_9b3b81b6e4dccab5, self.var_4bcbff13860feedc], contents);

    if(isDefined(trace["position"]) && isDefined(trace["entity"]) && trace["entity"].var_c34347c54e3dce81) {
      tracestart = trace["position"] + vectorNormalize(anglesToForward(self.var_4bcbff13860feedc.angles)) * 4;
    }

    magicbullet(weapon, tracestart, traceend, self, self.var_4bcbff13860feedc);
  }
}

function function_3fdcee38c88e3067() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  while(isDefined(self.var_9b3b81b6e4dccab5) && isDefined(self.ztron.var_a98fd395d6cb8233)) {
    if(self isreloading()) {
      value = -1;
    } else {
      value = self getweaponammoclip(self getcurrentweapon());
    }

    setomnvar("ztron_rail_shooter_ammo_player_" + self.sessionuimemberindex, value);
    waitframe();
  }
}

function function_acab0a1adb7f3838() {
  weapon = self getcurrentweapon();
  clipammo = self getweaponammoclip(weapon);
  stockammo = self getweaponammostock(weapon);
  currentammo = clipammo + stockammo;

  if(currentammo < 100) {
    maxstock = weaponmaxammo(weapon);
    self setweaponammostock(weapon, maxstock);
  }
}

function function_de0a56b5ec14699e() {
  foreach(player in level.players) {
    player function_33ace2cc6e47c6d1(player.sessionuimemberindex);
  }
}

function function_33ace2cc6e47c6d1(var_b3436aea225d875) {
  profilestart();

  if(isDefined(self.var_9b3b81b6e4dccab5)) {
    self.var_9b3b81b6e4dccab5 delete();
  }

  if(isDefined(self.var_4bcbff13860feedc)) {
    self.var_4bcbff13860feedc delete();
  }

  if(isDefined(self)) {
    self lerpfovscalefactor(1, 0);
    self.ztron.var_dcf9ab22b803b383 = 0;
    self setclientomnvar("ztron_rail_shooter_crosshair_recenter", 0);
  }

  setomnvar("ztron_rail_shooter_crosshair_ent_" + var_b3436aea225d875, -1);
  setomnvar("ztron_rail_shooter_ammo_player_" + var_b3436aea225d875, -2);
  profilestop();
}

function function_efef40449066469b() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  var_b3436aea225d875 = self.sessionuimemberindex;
  self waittill(#"disconnect");
  function_33ace2cc6e47c6d1(var_b3436aea225d875);
}

function private function_c66508b90dc7aa38(params) {
  self.var_e404556cbd0d36fd = &namespace_d50fa30cd4ed0709::function_ddf5f982ca376898;
}

function function_3f2d93e30b02b9f8(params) {
  if(params.smeansofdeath != "MOD_MELEE") {
    switch (params.shitloc) {
      case #"hash_8a1772f5f912c880":
      case #"hash_b107b5547c755d23":
        params.idamage *= 4;
        break;
      case #"hash_92bbfe494d03d772":
        params.idamage *= 5;
        break;
      case #"hash_1cbc508a2fe01b79":
      case #"hash_51d5d0b9add9cc5a":
      case #"hash_810a7426c8bac3ac":
      case #"hash_d42e71cd9f1e822f":
        params.idamage *= 0.8;
        break;
      case #"hash_5d5aac570f6fd382":
      case #"hash_7b36142458a6c2d5":
      case #"hash_a638fec9040cfcf4":
      case #"hash_a7980c387477e7bb":
        params.idamage *= 0.6;
        break;
      case #"hash_da51cc36a471058":
      case #"hash_168c74e879f0ba11":
      case #"hash_9536712388e65bce":
      case #"hash_da2f35145aa58933":
        params.idamage *= 0.4;
        break;
      default:
        break;
    }
  }

  return params.idamage;
}

function function_69e5091b3b2366ed() {
  self.var_c4cd394168772e62 = [];
  self.var_9fb19f65f52f6d7 = [];

  foreach(egg in self.var_cb62e10daa36bb5b) {
    bundlename = namespace_bf36a39c10a995db::function_71e133b37011bee6("ztron_egg");
    params = spawnStruct();
    params.var_da5fd6bd30c679b7 = 1;
    params.var_8d30c9983768991 = 1;
    params.var_8112c2cb42fc763c = 512;
    params.overridelifetime = 9999;
    var_3896b3b53e9ed744 = namespace_bf36a39c10a995db::spawnitem(bundlename, egg.origin, 0, undefined, params);
    var_50c2507a0762d3c0 = var_3896b3b53e9ed744;
    var_50c2507a0762d3c0.maxhealth = 120;
    var_50c2507a0762d3c0.health = 120;
    var_50c2507a0762d3c0.curhealth = 120;
    var_50c2507a0762d3c0.target = egg.target;
    self.var_c4cd394168772e62[self.var_c4cd394168772e62.size] = var_3896b3b53e9ed744;
  }
}

function private function_9fb16ae2c245be92() {
  self.var_e5f9ec88d8c61c3f = utility::getStructArray("bonus_" + self.name + "_tutorial", "targetname");

  foreach(var_5574c44e65663b41 in self.var_e5f9ec88d8c61c3f) {
    var_5574c44e65663b41.var_1208d6e629e8fac8 = namespace_76c71286a169eb9e::function_b18e5953164335be(var_5574c44e65663b41);
    var_5574c44e65663b41.var_1208d6e629e8fac8 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_expired");
  }
}

function function_67d00f00f2067e9(var_b9251a377f9eca4a) {
  foreach(egg in self.var_c4cd394168772e62) {
    if(egg.target == var_b9251a377f9eca4a.target) {
      thread function_e98cc43b1565e900(egg);
      self.var_c4cd394168772e62 = arrayremove(self.var_c4cd394168772e62, egg);
      self.var_9fb19f65f52f6d7 = arraycombineunique(self.var_9fb19f65f52f6d7, [egg]);
    }
  }
}

function function_e98cc43b1565e900(egg) {
  egg thread namespace_4e36c859ad6a5d59::function_11b925d295f56c6(randomfloatrange(20, 30));
}

function function_1c69df6c3fd6c1aa(origin) {
  var_ab11c629789b279a = common_item::function_e36125b8d87d8baf(%"hash_77bc6b41bd96c606", 1);

  foreach(player in level.players) {
    params = spawnStruct();
    params.scale = 2;
    params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 200);
    var_1b2f4c181924da43 = "shooterEggPrize" + namespace_bf36a39c10a995db::function_455e0473ac09c74f();
    player thread function_863b1ea6b2c7cb07(var_1b2f4c181924da43);
    namespace_bf36a39c10a995db::function_af944a15bb37bdc9(var_ab11c629789b279a[0], origin, undefined, undefined, params, var_1b2f4c181924da43);
  }
}

function function_dd1fa62b48800adb(player) {
  player lerpfovscalefactor(0, 0);
  player setplayerangles((0, 0, 0));
}

function function_15146526f7c5c6cf(var_d7c0643926904bfe, ainame, enemycount, interval) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"hash_8fd619007bc88f5");
  var_410cf583d632eec7 = namespace_652a29c8f9370278::function_96eea0d09d5640d1(ainame);

  if(!isDefined(var_410cf583d632eec7)) {
    return;
  }

  while(true) {
    for(i = 0; i < enemycount; i++) {
      pos = var_d7c0643926904bfe.origin + anglesToForward((0, randomfloat(360), 0)) * (10 + randomfloat(20));
      enemy = namespace_652a29c8f9370278::function_acee91c445fafd29(var_410cf583d632eec7, pos, var_d7c0643926904bfe.targetplayer, undefined, 1, 1);

      if(!enemy.ztron.boss) {
        enemy thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(30);
      }

      basehealth = (clamp(enemy.maxhealth - level.ztron.var_f1569c16a29ffcbf, 0, 35000) + 90) * getdvarfloat(@ "hash_359cff8946ee07f5", 1);
      overridehealth = basehealth + basehealth * (level.players.size - 1) * getdvarfloat(@ "hash_e5e8fa9b0f08c566", 0.8);
      enemy ztron_ai_zombie::function_c2855d9e890d2005(overridehealth);
      enemy.var_361a087ab08adc1c = "run";
      enemy notify(#"kill_think");
      wait 0.1;
    }

    wait interval;
  }
}

function function_6496745c27f3802() {
  foreach(chicken in self.var_1c69197740146ac5) {
    function_9a7325254a3f8154(chicken);
  }
}

function function_9a7325254a3f8154(chicken) {
  var_483fd196efc2a466 = utility::spawn_model("ztron_chicken", chicken.origin, chicken.angles);
  var_8c496e6decf0bae = spawn("script_model", chicken.origin);
  var_8c496e6decf0bae setModel("sat_zm_ztron_props_bird_cage");
  var_8c496e6decf0bae setCanDamage(1);
  var_8c496e6decf0bae solid();
  var_483fd196efc2a466 setCanDamage(0);
  var_8c496e6decf0bae.maxhealth = 160;
  var_8c496e6decf0bae.health = var_8c496e6decf0bae.maxhealth;
  var_483fd196efc2a466 notsolid();
  var_8c496e6decf0bae thread function_1e58bc9d31148a4f();
  var_8c496e6decf0bae thread function_48429b792a90927d();
  var_8c496e6decf0bae thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "bonus_room_expired");
  var_483fd196efc2a466 thread namespace_52aba2f352ef9408::function_f7544bfa701db406(var_8c496e6decf0bae);
  var_483fd196efc2a466 thread function_322d489ae55f9328();
  var_483fd196efc2a466.var_8c496e6decf0bae = var_8c496e6decf0bae;

  if(chicken.script_label == "rail_shooter_hint_2") {
    chicken.var_4d080f710fb8349e = var_8c496e6decf0bae;
  }
}

#using_animtree("script_model");

function function_322d489ae55f9328() {
  self endon(#"death");
  self useanimtree(#animtree);
  self.animname = "chicken";

  while(isDefined(self)) {
    animation::anim_single_solo(self, "dance");
    waittime = getanimlength(level.scr_anim["chicken"]["dance"]);
    wait waittime;
  }
}

function function_1e58bc9d31148a4f() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(isDefined(attacker) && damage >= 0) {
      var_3f23721405e49c19 = damage > self.maxhealth ? self.maxhealth : damage;
      namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(attacker, self, "none", meansofdeath, objweapon, var_3f23721405e49c19, point, undefined, undefined, 0, 0);
    }
  }
}

function function_48429b792a90927d() {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self waittill(#"death", attacker);

  if(isPlayer(attacker)) {
    function_bd7262065a47373b(attacker);
  }

  self delete();
}

function function_bd7262065a47373b(attacker) {
  attacker function_85a5d9b80154ec86(self.origin, 60);
  attacker namespace_bb872699c4855b6e::function_7febfbfc901efb42(1000, self);
}

function private function_58d9b5ca4b4627db(spots, label) {
  foreach(spot in spots) {
    if(spot.script_label == label) {
      if(isDefined(spot.var_4d080f710fb8349e) && spot.var_4d080f710fb8349e.health > 0) {
        return true;
      }
    }
  }

  return false;
}

function private function_1e03d805838998fa(eventstruct) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");

  if(!isDefined(eventstruct.var_1208d6e629e8fac8)) {
    return;
  }

  switch (int(eventstruct.script_noteworthy)) {
    case 1:
      if(function_58d9b5ca4b4627db(self.var_20eee2a5921c6537, "rail_shooter_hint_1")) {
        eventstruct.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("crab_hint_droplight", 1);
      }

      break;
    case 2:
      if(function_58d9b5ca4b4627db(self.var_1c69197740146ac5, "rail_shooter_hint_2")) {
        eventstruct.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("crab_shooter_hint_chicken", 1);
      }

      break;
    case 3:
      eventstruct.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("crab_shooter_hint_egg", 1);
      break;
    case 4:
      if(function_58d9b5ca4b4627db(self.var_20eee2a5921c6537, "rail_shooter_hint_4")) {
        eventstruct.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("crab_shooter_hint_oil_trap", 1);
      }

      break;
    case 5:
      eventstruct.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("crab_shooter_hint_outra", 1);
      break;
    case 6:
      eventstruct.var_1208d6e629e8fac8 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1("rail_shooter_welcome", 1);
      break;
    default:
      break;
  }

  self waittill(#"hash_aee0b5014bd1cacc");
  eventstruct.var_1208d6e629e8fac8 namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(10);
}

function private function_3fd6a55d2476e5e2(event) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  var_410cf583d632eec7 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("basic_zombie");
  targetposstruct = utility::getStruct(event.targetname, "target");
  targetpos = getclosestpointonnavmesh(targetposstruct.origin);
  var_fff94875d54cc7b6 = namespace_652a29c8f9370278::function_acee91c445fafd29(var_410cf583d632eec7, event.origin, undefined, undefined, 1, 1);
  var_fff94875d54cc7b6.var_361a087ab08adc1c = "sprint";
  var_fff94875d54cc7b6 setbtgoalpos(3, targetpos);
  var_fff94875d54cc7b6 thread function_8d70735949dc0a1c(targetpos);
  var_fff94875d54cc7b6 callback::add(#"on_ai_killed", &function_cf672819d8e4e94b);
  Gift = spawn("script_model", event.origin);
  Gift setscale(0.75);
  Gift setModel("sat_zm_ztron_props_christmas_gift_01");
  Gift notsolid();
  Gift linkTo(var_fff94875d54cc7b6, "j_spine4", (0, 10, 0), (90, 90, 0));
  Gift thread namespace_52aba2f352ef9408::function_f7544bfa701db406(var_fff94875d54cc7b6);
}

function function_8d70735949dc0a1c(targetpos) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  self endon(#"death");

  while(true) {
    if(distance(self.origin, targetpos) < 16) {
      self kill();
      break;
    }

    wait 0.1;
  }
}

function function_cf672819d8e4e94b(params) {
  if(isPlayer(params.eattacker)) {
    params.eattacker function_85a5d9b80154ec86(self.origin);
  }
}

function function_8dd77aba50b688c3(itemname) {
  isvalid = 1;
  type = getscriptbundlefieldvalue(itemname, #"genericstring");

  if(isDefined(type)) {
    var_8f68bdf2157380d3 = namespace_bf36a39c10a995db::function_230d60331b07b7da(type, #"hash_87300e1dbd3aa856");

    if(isDefined(var_8f68bdf2157380d3)) {
      params = spawnStruct();
      isvalid = [[var_8f68bdf2157380d3]](params);
    }
  } else {
    isvalid = 0;
  }

  return isvalid;
}

function function_bc1a79042a238b1c(itemname) {
  if(function_8dd77aba50b688c3(itemname)) {
    return itemname;
  }

  var_eb248c905421c7 = [%"hash_3fb48f7c7b8bf5dd", %"hash_11a8464cc7637313", %"hash_120d2778edbdb51"];

  if(arraycontains(var_eb248c905421c7, itemname)) {
    var_eb248c905421c7 = arrayremove(var_eb248c905421c7, itemname);

    foreach(var_fe256afc9849f2e3 in var_eb248c905421c7) {
      if(function_8dd77aba50b688c3(var_fe256afc9849f2e3)) {
        return var_fe256afc9849f2e3;
      }
    }
  }

  return % "hash_71e67abf5be8f846";
}

function function_85a5d9b80154ec86(origin, var_ae74a4be74e49b9a = 30) {
  spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(origin);
  var_b11745f5583ad1df = randomint(100);

  if(var_b11745f5583ad1df < var_ae74a4be74e49b9a) {
    itemnames = common_item::function_e36125b8d87d8baf(%"hash_358e9e6c69f664b3", 1);
  } else {
    itemnames = common_item::function_e36125b8d87d8baf(%"hash_32c5e96f5f7bc1ca", 5);
  }

  if(itemnames) {
    foreach(itemname in itemnames) {
      itemname = function_bc1a79042a238b1c(itemname);
      var_1b2f4c181924da43 = "shooterGiftItem" + namespace_bf36a39c10a995db::function_455e0473ac09c74f();
      thread function_863b1ea6b2c7cb07(var_1b2f4c181924da43);
      namespace_bf36a39c10a995db::function_af944a15bb37bdc9(itemname, origin, 52, spawnoptions, undefined, var_1b2f4c181924da43);
    }
  }
}

function function_863b1ea6b2c7cb07(var_1b2f4c181924da43) {
  level endon(#"bonus_room_expired");
  level endon(#"bonus_room_exit_taken");
  level endon(#"ztron_game_is_over");
  level waittill(var_1b2f4c181924da43, iteminfo);
  item = iteminfo.entity;
  item.owner = self;
  item thread function_9a7bc3decdc1d49e(self);
}

function private function_9a7bc3decdc1d49e(player) {
  self notify(#"hash_6627fc2c51d2189e");
  self endon(#"hash_6627fc2c51d2189e");
  self endon(#"death");
  wait 1;

  if(self) {
    thread namespace_bf36a39c10a995db::function_5dce405b07e4f28c(player);
  }
}

function function_8521170b4fbb44d7(event) {
  if(!isDefined(self.var_6607ad81dcdc44a4)) {
    self.var_6607ad81dcdc44a4 = [];
  }

  prop = utility::spawn_model("decor_barrel_wood_ztron", event.origin, event.angles);
  prop.var_82209d06b3fad29d = [];
  prop.team = zm_utility::function_bd2c15d9f0354e97();
  self.var_6607ad81dcdc44a4 = arraycombineunique(self.var_6607ad81dcdc44a4, [prop]);
}

function function_fd1f4c921de25dde(event) {
  level thread namespace_a3764ff99ce0cd56::function_b8a2fee812bf9ede(self.var_6607ad81dcdc44a4[randomint(self.var_6607ad81dcdc44a4.size)], level.players);
}

function function_e57857c7c6ab607(event) {
  namespace_bf36a39c10a995db::function_6607be6e510e8f54([event]);
}

function function_aafa66f13d2466e8(event) {
  level endon(#"bonus_room_expired", #"bonus_room_exit_taken", #"ztron_game_is_over");
  timeleft = gettime() + 10000;
  params = spawnStruct();
  params.scale = 1;
  params.shootable = 1;

  while(timeleft > gettime()) {
    namespace_bf36a39c10a995db::function_d0a061baefd87906(event.origin, 1, 100, undefined, params);
    wait 1;
  }
}

function private function_1e776a27c92c8e9a(player) {
  if(!isDefined(player)) {
    return;
  }

  sessionuimemberindex = player.sessionuimemberindex;
  yoffset = sessionuimemberindex % 2 ? 30 : -30;
  zoffset = sessionuimemberindex < 2 ? 20 : -20;
  var_b7e295786fca3ba7 = anglestoright(player.ztron.var_a98fd395d6cb8233.angles);
  upvector = anglestoup(player.ztron.var_a98fd395d6cb8233.angles);
  offset = yoffset * var_b7e295786fca3ba7 + zoffset * upvector;
  return player.ztron.var_a98fd395d6cb8233.origin + offset;
}

function function_6490115021094381(event) {
  namespace_c6844df2197438db::function_877f67a87f79e14d("rail_shooter_cannon_fire_OS", event.origin);
}

function function_ac7ee3673d6e340d() {
  categoryname = namespace_296243f309bcb5e7::function_26fbf99313eff547("<dev string:x2b>");
  devgui::function_9082edeb5db93280("<dev string:x59>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6d>" + categoryname + "<dev string:x7d>", "<dev string:x90>", &function_d1e3f303ccdac61c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6d>" + categoryname + "<dev string:x9f>", "<dev string:xb4>", &function_90841d00d86412a5);
  devgui::function_77df7fe7dd273e10();
}

function function_d1e3f303ccdac61c() {
  level.ztron.var_8a9067aa4cd65369.var_ebd74f33daf1acfb = 1;
  level.ztron.var_8a9067aa4cd65369.var_d3060df21967839b = 1;
}

function function_90841d00d86412a5() {
  level.ztron.var_8a9067aa4cd65369.var_90841d00d86412a5 = 1;
  level.ztron.var_8a9067aa4cd65369.var_d3060df21967839b = 1;
}

# /