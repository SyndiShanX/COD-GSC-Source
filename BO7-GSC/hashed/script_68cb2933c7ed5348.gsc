/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68cb2933c7ed5348.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_26449e17ccb5e71b;
#using script_318bf1750f5608d0;
#using script_359c9cda9983c8fc;
#using script_36f4df0af71365fa;
#using script_407972ed40797fe5;
#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_5151aa1c43d055dc;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using script_764cab28b23ab290;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace ztron_arena_ritual;

function private autoexec __init__system__() {
  system::register(#"ritual", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();

  thread init_devgui();

  namespace_e8cf454f51a4286b::function_c61881897b87656d("ritual", &function_6cb2391add5410cc, &function_acf5022ddd37dee8);
  namespace_e1711960173e16b5::registerchallenge("ritual", "ritual", &function_cf67282ffddf525f);
}

function function_6cb2391add5410cc() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("ritual", "Wetness", 10, "round_about_to_start");
  namespace_652a29c8f9370278::function_35cd7cda9fbadf39("riser_zombie", "ztron_difficulty_new_ai_riser_zombie");

  if(level.ztron.var_34443329fc6f108f == 0 && !level.ztron.var_821569a51a0437ae) {
    level.ztron.var_9b6f9b0f3846ad94.var_7b32fe236a1111ab = &function_8a9f54d6f36ee686;
    thread function_590fed72dacf45f1();
    level.ztron.var_e733dbd4ae561ad5 = "arena_complete_drop_to_fate";
    level.ztron.var_f845f668cc11904f = 1;
    level thread function_bc70642f5962e71a();
  }

  thread function_8a3c383deb683417();
}

function function_bc70642f5962e71a() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155(namespace_296243f309bcb5e7::function_cc95fac45228eccd());
    }

    if(level.ztron.var_655747f80ba601d9 == 1) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("fate");
    }
  }
}

function function_acf5022ddd37dee8() {
  if(level.ztron.var_34443329fc6f108f == 0) {
    function_28a6f701a3bda144();
    level.ztron.var_e733dbd4ae561ad5 = undefined;
    level utility::flag_clear("arena_hold_teleporter");
    return;
  }

  arena = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("lava_cave");
  arena.var_bbb74b6dde0dc6bd = undefined;
}

function function_8a9f54d6f36ee686() {
  level endon(#"ztron_game_is_over");
  level waittill(#"waiting_on_arena_completed");

  if(namespace_296243f309bcb5e7::function_f0074a88198bb785(undefined, 0)) {
    level waittill(#"hash_7dd47c99b7707b1c");
  }

  level notify(#"hash_18198cb75d8aea2e");
}

function private function_3114b0747117e984() {
  self notify(#"hash_6c3aba6f0cd9ef3c");
  self endon(#"hash_6c3aba6f0cd9ef3c");
  level utility::waittill_any("ztron_teleporter_taken", "waiting_on_arena_completed", "arena_completed", "ztron_game_is_over");
  trigger = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("ritual_shaft_trigger", #targetname);

  if(trigger) {
    trigger thread namespace_e8cf454f51a4286b::function_73f90694864f2eae();
  }
}

function private function_590fed72dacf45f1() {
  level endon(#"ztron_teleporter_taken", #"waiting_on_arena_completed", #"arena_completed", #"ztron_game_is_over");
  trigger = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("ritual_shaft_trigger", #targetname);

  if(!isDefined(trigger)) {
    return;
  }

  thread function_3114b0747117e984();
  level waittill(#"hash_824e1ffce3b44832");
  level notify(#"hash_de7231834b51fa26");
  level utility::flag_set("arena_hold_teleporter");
  function_3a1a354d1c77da58();
  trigger thread namespace_e8cf454f51a4286b::function_58e6a12ecfe3c747("tag_origin", "ztron_arena_exit", "ui_hud_ztron_icon_round_exit", trigger.origin);
  level utility::flag_clear("arena_hold_teleporter");
  level notify(#"teleporter_spawned");
  trigger waittill(#"trigger", player);
  var_19448800ef65c43f = player;

  foreach(player in level.players) {
    player notify(#"hash_f3a9ebdebe8462ce");
  }

  waitframe();
  origin = trigger.origin;

  foreach(player in level.players) {
    var_4f958026b93b4d8f = player === var_19448800ef65c43f;

    if(!var_4f958026b93b4d8f) {
      if(!isalive(player) || player.ztron.respawning) {
        player namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef();
      }

      player namespace_50e888b3bf11cfc3::function_9fbc0b40b3c0f437(1);
      player namespace_52aba2f352ef9408::teleport_player(origin, player.angles);
      wait 0.1;
      player namespace_50e888b3bf11cfc3::function_9fbc0b40b3c0f437(0);
    }

    player thread function_636fa0ee2db66876();
  }

  trigger thread namespace_e8cf454f51a4286b::function_73f90694864f2eae();
  wait 2;
  level notify(#"ztron_teleporter_taken");
}

function function_636fa0ee2db66876() {
  self notify(#"hash_c81e2fca5b3aed5f");
  self endon(#"hash_c81e2fca5b3aed5f");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  namespace_52aba2f352ef9408::fade_out(0, 0, 1);
  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4(0);
  val::set("ztron_arena_ritual", "allow_movement", 0);
  var_f78b120c69fb840d = 44;
  namespace_50e888b3bf11cfc3::setCameraDown(var_f78b120c69fb840d);
  velocity = self getvelocity();
  self setvelocity((0, 0, velocity[2]));
  wait 2;
  val::reset_all("ztron_arena_ritual");
  namespace_50e888b3bf11cfc3::setCameraDown(0);
}

function function_c835eb0fdd7017d() {
  level.ztron.var_91517987ca332e2a = 0;
  level waittill(#"ztron_challenge_round_spawning");
  level.ztron.var_91517987ca332e2a = level.zombies.size;
  level thread namespace_e8cf454f51a4286b::function_bf1d1ae5d9863498();
}

function function_cf67282ffddf525f() {
  level endon(#"arena_completed", #"ztron_game_is_over");
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("riser_zombie");
  level utility::flag_set("ztron_challenge_round_spawning");
  var_5e1d2aba28bb0316 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("riser_zombie");
  origin = level.ztron.var_9b6f9b0f3846ad94.center.origin;
  level.ztron.var_3743f136c5ccb72 = utility::getStructArray("ritual_rise_spot", "targetname");
  level.ztron.var_b73d65bda084ba92 = 0;
  level.ztron.var_cbfc78346d18c0a0 = &function_75db2f307ab81f6c;
  level.ztron.var_aa9e2c7ca33bc903 = &function_c835eb0fdd7017d;
  wait 5;
  Waves = 5 + 4 * level.ztron.var_34443329fc6f108f;
  level.ztron.var_a593aa94dc733518 = "walk";

  if(level.ztron.var_95d8c7a469393957) {
    Waves += 3;
    level.ztron.var_a593aa94dc733518 = "sprint";
  }

  var_82c0555606f4d519 = level.ztron.var_3743f136c5ccb72.size;
  maxspeed = "sprint";
  level thread namespace_e8cf454f51a4286b::function_bf1d1ae5d9863498();

  while(Waves > 0) {
    if(!utility::flag("ztron_challenge_round_spawning")) {
      break;
    }

    numai = var_82c0555606f4d519;

    while(numai > 0 && utility::flag("ztron_challenge_round_spawning")) {
      namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_5e1d2aba28bb0316, 1, origin, 0, undefined, level.players[0], undefined, level.ztron.var_9b6f9b0f3846ad94, undefined, -1, 0, 1);
      numai--;
      level.ztron.var_91517987ca332e2a++;
      waitframe();
    }

    while(namespace_52aba2f352ef9408::function_cdd411b0cc1f9d80().size > 10) {
      wait 0.25;
    }

    Waves--;

    if(level.ztron.var_a593aa94dc733518 != maxspeed) {
      level.ztron.var_a593aa94dc733518 = namespace_716664f8e46a5c3f::function_301ea1a231b88fb2(level.ztron.var_a593aa94dc733518);
    }
  }

  level.ztron.var_a593aa94dc733518 = undefined;
  level.ztron.var_cbfc78346d18c0a0 = undefined;
  level.ztron.var_3743f136c5ccb72 = undefined;
  level.ztron.var_b73d65bda084ba92 = undefined;
  level.ztron.var_aa9e2c7ca33bc903 = undefined;
  utility::flag_clear("ztron_challenge_round_spawning");
}

function function_75db2f307ab81f6c() {
  spot = level.ztron.var_b73d65bda084ba92;
  level.ztron.var_b73d65bda084ba92++;

  if(level.ztron.var_b73d65bda084ba92 > level.ztron.var_3743f136c5ccb72.size) {
    level.ztron.var_b73d65bda084ba92 = 0;
  }

  return level.ztron.var_3743f136c5ccb72[spot];
}

function private function_8a3c383deb683417() {
  level endon(#"ztron_teleporter_taken", #"waiting_on_arena_completed", #"arena_completed", #"ztron_game_is_over");
  var_4b294095408be786 = utility::getStruct("ritual_middle_rock", "targetname");
  origin = var_4b294095408be786.origin;
  angles = var_4b294095408be786.angles ?? (0, 0, 0);
  self.var_4b294095408be786 = utility::spawn_model("sat_zm_ztron_props_rock", origin, angles);
  self.var_4b294095408be786 solid();
  self.var_4b294095408be786.navobstacle = function_8bf6c5fe849106c4(self.var_4b294095408be786.origin, (0, 0, 0), 8, 60, 128);
  self.var_4b294095408be786 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "arena_completed");
  self.var_1e20875c34be9dbe = utility::getStructArray("ritual_event_elemental_terrain", "targetname");
  var_d8f93fa2cabdaea = utility::getStruct("ritual_event_eruption_spot", "targetname");
  self.var_45d9d21dce46851e = utility::spawn_model("tag_origin", var_d8f93fa2cabdaea.origin, var_d8f93fa2cabdaea.angles);
  self.var_45d9d21dce46851e thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "arena_completed");
  var_3a557a91152df700 = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("ritual_shaft_blocker", "targetname");

  if(isDefined(var_3a557a91152df700)) {
    if(!isDefined(var_3a557a91152df700.var_41b852170f1ff922)) {
      var_3a557a91152df700.var_41b852170f1ff922 = var_3a557a91152df700.origin;
    }
  }

  thread function_2a2e06c9575b8238();
}

function private function_6bafef87adddd6b9() {
  self notify(#"hash_fb860f980e9b6d2a");
  self endon(#"hash_fb860f980e9b6d2a");
  level endon(#"ztron_game_is_over", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 <= 2) {
      break;
    }
  }

  if(level.ztron.var_655747f80ba601d9 == 2) {
    wait randomfloatrange(5, 10);
  }

  thread function_2ab133cfb4367aef();
  wait 0.1;
  thread function_bf3617eea82b1fe5();
}

function private function_2c4fd89e0c90d303() {
  self notify(#"hash_a67baa0ab875daea");
  self endon(#"hash_a67baa0ab875daea");
  level endon(#"ztron_game_is_over", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 1) {
      break;
    }
  }

  function_cbbb6784da32c4f3();
}

function private function_2a2e06c9575b8238() {
  level endon(#"ztron_game_is_over", #"arena_completed");
  thread function_6bafef87adddd6b9();
  thread function_2c4fd89e0c90d303();
}

function private function_bf3617eea82b1fe5() {
  if(!isDefined(self.var_4b294095408be786)) {
    return;
  }

  destroynavobstacle(self.var_4b294095408be786.navobstacle);
  launchpoint = self.var_4b294095408be786.origin + (randomfloatrange(-48, 48), randomfloatrange(-48, 48), -8);
  launchvector = vectornormalize2((randomfloatrange(-1, 1), randomfloatrange(-1, 1), 0)) * 16000 + (0, 0, 8000);
  self.var_4b294095408be786 physicslaunchserver(self.var_4b294095408be786.origin, launchvector);
  self.var_4b294095408be786 namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(1.5);
}

function private function_2ab133cfb4367aef() {
  if(!isDefined(self.var_1e20875c34be9dbe)) {
    return;
  }

  foreach(var_b107b25d793b0faf in self.var_1e20875c34be9dbe) {
    targets = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(var_b107b25d793b0faf.target, "targetname");
    targets = arraycombine(targets, utility::getStructArray(var_b107b25d793b0faf.target, "targetname"));
    var_b107b25d793b0faf.var_58db86a141acef46 = [];
    var_b107b25d793b0faf.scriptables = [];
    var_ef88dfe3d7a9e8fb = [];

    foreach(target in targets) {
      if(isstruct(target) && target.script_noteworthy == "lava_model" && isDefined(target.script_parameters)) {
        var_f87120e371a2593c = utility::spawn_model(target.script_parameters, target.origin + (0, 0, -32), target.angles ?? (0, 0, 0));
        var_f87120e371a2593c movez(32, 2);
        var_b107b25d793b0faf.var_f87120e371a2593c = var_f87120e371a2593c;
      } else if(isstruct(target) && target.script_noteworthy == "lava_vfx") {
        var_c795db181976af48 = spawnscriptable("scriptable_zombie_triton_lava_bomb_aoe_ztron", target.origin);
        var_c795db181976af48 setscriptablepartstate("impact", "impact");
        var_ef88dfe3d7a9e8fb[var_ef88dfe3d7a9e8fb.size] = var_c795db181976af48;
      }

      if(issubstr(target.code_classname, "trigger_box")) {
        var_438d37e15dc949d1 = createnavbadplacebyent(target, 14.9);
        var_b107b25d793b0faf.var_58db86a141acef46[var_b107b25d793b0faf.var_58db86a141acef46.size] = var_438d37e15dc949d1;
      }
    }

    wait 2;

    foreach(var_c795db181976af48 in var_ef88dfe3d7a9e8fb) {
      var_c795db181976af48 setscriptablepartstate("impact", "off");
      var_c795db181976af48 freescriptable();
    }

    var_b107b25d793b0faf.var_427cf7fb16283179 = 1;
    namespace_8b88d3ab6f21188c::function_e77e60658a87d640(var_b107b25d793b0faf);
  }
}

function private function_3a1a354d1c77da58() {
  if(!isDefined(self.var_1e20875c34be9dbe)) {
    return;
  }

  foreach(var_b107b25d793b0faf in self.var_1e20875c34be9dbe) {
    targets = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(var_b107b25d793b0faf.target, "targetname");

    foreach(target in targets) {
      if(var_b107b25d793b0faf.var_b7158c1f5f531a77) {
        var_c795db181976af48 = spawnscriptable("scriptable_zombie_triton_lava_bomb_aoe_ztron", target.origin + (0, 0, 32));

        if(var_c795db181976af48) {
          var_c795db181976af48 thread function_1b1d36bddb2d52f1(4);
          var_c795db181976af48 setscriptablepartstate("impact", "impact");
        }

        var_b107b25d793b0faf.var_b7158c1f5f531a77 = 0;
      }
    }

    if(isDefined(var_b107b25d793b0faf.var_f87120e371a2593c)) {
      var_b107b25d793b0faf.var_f87120e371a2593c movez(-3000, 18);
      var_b107b25d793b0faf.var_f87120e371a2593c thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(18);
      var_b107b25d793b0faf.var_f87120e371a2593c = undefined;
    }

    foreach(var_438d37e15dc949d1 in var_b107b25d793b0faf.var_58db86a141acef46) {
      if(isDefined(var_438d37e15dc949d1)) {
        destroynavobstacle(var_438d37e15dc949d1);
      }
    }

    var_b107b25d793b0faf notify(#"destroy_hazard");
  }

  var_3a557a91152df700 = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("ritual_shaft_blocker", "targetname");

  if(isDefined(var_3a557a91152df700)) {
    var_3a557a91152df700.origin = var_3a557a91152df700.var_41b852170f1ff922 + (0, 0, 5000);
  }
}

function function_1b1d36bddb2d52f1(delays) {
  wait delays;
  self setscriptablepartstate("impact", "off");
  self freescriptable();
}

function private function_70d0be5ba4fc648c() {
  level endon(#"arena_completed", #"ztron_game_is_over");
  self waittill(#"movedone");
  self hide();
}

function private function_28a6f701a3bda144() {
  if(!isDefined(self.var_1e20875c34be9dbe)) {
    return;
  }

  foreach(var_b107b25d793b0faf in self.var_1e20875c34be9dbe) {
    targets = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(var_b107b25d793b0faf.target, "targetname");

    foreach(target in targets) {
      if(issubstr(target.code_classname, "script_brushmodel") && isDefined(target.var_374b9973f14448cb)) {
        target.origin = target.var_374b9973f14448cb;
        target show();
      }
    }
  }

  var_3a557a91152df700 = namespace_52aba2f352ef9408::function_95ca81ff822c3de4("ritual_shaft_blocker", "targetname");

  if(isDefined(var_3a557a91152df700)) {
    var_3a557a91152df700.origin = var_3a557a91152df700.var_41b852170f1ff922;
  }
}

function private function_cbbb6784da32c4f3() {
  level endon(#"arena_completed", #"ztron_game_is_over", #"round_over");

  while(true) {
    wait randomfloatrange(5, 10);
    thread function_9b7125cfe09c237a();
  }
}

function private function_9b7125cfe09c237a() {
  if(!isDefined(self.var_45d9d21dce46851e)) {
    return;
  }

  var_2a4702ddc5563519 = randomintrange(3, 5);
  var_cf83279b53c1ca3c = self.var_45d9d21dce46851e.origin;
  var_4ac4787b2dbe79ae = 32;
  var_2933247699724bd5 = 96;
  var_1616157cf51c0058 = 720;

  if(level.ztron.var_95d8c7a469393957) {
    var_1616157cf51c0058 += 720;
  }

  while(var_2a4702ddc5563519) {
    angle = randomfloat(360);
    origin_offset = randomfloatrange(var_4ac4787b2dbe79ae * 0.5, var_4ac4787b2dbe79ae);
    var_1ee0fb87e7a6465 = randomfloatrange(var_2933247699724bd5 * 0.5, var_2933247699724bd5);
    var_3551bf6fc1b656b1 = randomfloatrange(var_1616157cf51c0058 * 0.5, var_1616157cf51c0058);
    x = cos(angle);
    y = sin(angle);
    var_3b035b7204475b94 = var_cf83279b53c1ca3c + (x, y, 0) * origin_offset;
    var_8173e8e98603d359 = (x, y, 0) * var_1ee0fb87e7a6465 + (0, 0, var_3551bf6fc1b656b1);

    targetpoint = var_3b035b7204475b94 + var_8173e8e98603d359;
    level thread namespace_9b1aa3bb57fcf203::drawsphere(var_3b035b7204475b94, 8, 20, (1, 0, 0));
    level thread namespace_9b1aa3bb57fcf203::drawsphere(targetpoint, 16, 20, (0, 1, 0));
    level thread namespace_9b1aa3bb57fcf203::drawline(var_3b035b7204475b94, targetpoint, 20, (0, 0, 1));

    var_7ec7135f55808cad = self.var_45d9d21dce46851e launchgrenade("sat_ztron_lava_grenade", var_3b035b7204475b94, var_8173e8e98603d359);

    if(isDefined(var_7ec7135f55808cad)) {
      var_7ec7135f55808cad thread function_223f2797910bb198();
    }

    var_2a4702ddc5563519--;
  }
}

function private function_223f2797910bb198() {
  playFXOnTag(utility::getfx("ztron_lava_ball"), self, "tag_origin");
  self waittill(#"explode", origin, var_4cd1a139c1b0c2b7);
  thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(origin, self.angles, 128, 5, 8, "scriptable_zombie_triton_lava_bomb_aoe_ztron");
}

function private init_devgui() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x4d>", &function_4b96a37e1ffbf206);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x66>", "<dev string:x7d>", &function_663aa6f2b45f44f0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9a>", "<dev string:xb3>", &function_debb7629298b6d13);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd2>", "<dev string:xe8>", &function_e0d95a74077ee3dd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x104>", "<dev string:x10f>", &function_5317c97419438547);
  devgui::function_77df7fe7dd273e10();
}

function private function_4b96a37e1ffbf206() {
  level.ztron.var_9b6f9b0f3846ad94 function_bf3617eea82b1fe5();
}

function private function_663aa6f2b45f44f0() {
  level.ztron.var_9b6f9b0f3846ad94 function_2ab133cfb4367aef();
}

function private function_debb7629298b6d13() {
  level.ztron.var_9b6f9b0f3846ad94 function_3a1a354d1c77da58();
}

function private function_e0d95a74077ee3dd() {
  level.ztron.var_9b6f9b0f3846ad94 function_28a6f701a3bda144();
}

function private function_5317c97419438547() {
  level.ztron.var_9b6f9b0f3846ad94 function_9b7125cfe09c237a();
}

# /