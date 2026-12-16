/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66e0763215f56f3d.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_loom\zombie_loom_ride.gsc;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\mp\loot\common_item;

#namespace namespace_d1560d23d8385041;

function private autoexec __init__system__() {
  system::register(#"hash_408ac7c5b03780da", undefined, &init, undefined);
}

function init() {
  if(!getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    return;
  }

  level thread function_d47998b46f74a407();

  level callback::add(#"on_ai_killed", &on_ai_killed);
}

function private function_516730b98cf396ba() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    if(self.var_beebcae9dc0d087a && isalive(self.var_2255f63da40f3f78)) {
      var_95296ebfef60e3c3 = self.var_2255f63da40f3f78;
      var_2dce13ad10744d53 = distance2d(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, self.var_2255f63da40f3f78.origin);

      if(var_2dce13ad10744d53 <= 145) {
        var_95296ebfef60e3c3 ai::magic_bullet_shield();
        var_95296ebfef60e3c3 thread namespace_8d8cc5ae549765e3::function_146e4078d5104641(self);
        start_origin = (level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[0], level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[1], level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[2] + 64);
        final_origin = (var_95296ebfef60e3c3.origin[0], var_95296ebfef60e3c3.origin[1], var_95296ebfef60e3c3.origin[2] + 256);
        var_ddac8e0aea5aff73 = (level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[0], level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[1], level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[2] - 64);
        var_95296ebfef60e3c3 function_786bb6aa1b76c7ee("in_ride_mode", 1);
        var_95296ebfef60e3c3 asm::function_7256f5ba459c840b("stun_ride_in");
        waitframe();
        var_60fa6804b27cc225 = spawn("script_model", var_95296ebfef60e3c3.origin);
        var_60fa6804b27cc225 setModel("tag_origin");
        var_95296ebfef60e3c3 linkTo(var_60fa6804b27cc225);
        waitframe();
        var_60fa6804b27cc225 moveTo(start_origin, 1, 0.25);
        wait 1;
        var_60fa6804b27cc225 moveTo(var_ddac8e0aea5aff73, 1, 0.25);
        wait 1;
        var_95296ebfef60e3c3 ai::stop_magic_bullet_shield();
        var_95296ebfef60e3c3.forceannihilate = 1;
        var_95296ebfef60e3c3 kill();
        var_60fa6804b27cc225 delete();
        wait 1;
        spawnoptions = common_item::function_f5dfaa3bbdf99a33(final_origin, start_origin);
        spawnoptions.var_9161cf0784b6951d = 0;
        spawnoptions.var_2321e933cbdf46d8 = 10;
        spawnoptions.var_34444f0dda11f0d5 = 10;
        spawnoptions.var_18608bd8660b3a19 = 2;
        spawnoptions.var_789c456dda9c8572 = start_origin;
        spawnoptions.var_fd47e835523b473f = 1;
        playsoundatpos(start_origin, #"hash_a19ca105e781181e");
        common_item::function_61c2c0251e742ffd(%"hash_505813c990ca9a5b", 1, spawnoptions);
        return;
      }
    }

    wait 1;
  }
}

function private on_ai_killed(sparams) {
  player = sparams.eattacker;

  if(self.type == "zombie") {
    if(isPlayer(player) && player.var_beebcae9dc0d087a) {
      if(!isDefined(player.var_2f39e4ffb43f6799)) {
        player.var_2f39e4ffb43f6799 = 0;
      }

      player.var_2f39e4ffb43f6799++;
      var_1ff9b37c117e1a26 = level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_loom_ride_ee_mask"];

      if(!var_1ff9b37c117e1a26 && player.var_2f39e4ffb43f6799 >= 15 && !player.var_8b766bb43481c132) {
        player thread function_516730b98cf396ba();
        player.var_8b766bb43481c132 = 1;
      }
    }
  }
}

function function_b9a0b8485c03688b() {
  start_origin = (level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[0], level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[1], level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[2] + 64);
  final_origin = (level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[0] + 86, level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[1], level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[2] + 256);
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(final_origin, start_origin);
  spawnoptions.var_9161cf0784b6951d = 0;
  spawnoptions.var_2321e933cbdf46d8 = 10;
  spawnoptions.var_34444f0dda11f0d5 = 10;
  spawnoptions.var_18608bd8660b3a19 = 2;
  spawnoptions.var_789c456dda9c8572 = start_origin;
  common_item::function_61c2c0251e742ffd(%"hash_505813c990ca9a5b", 1, spawnoptions);
}

function function_74ddcdcee55b335e() {
  level.players[0] thread function_516730b98cf396ba();
}

function function_d47998b46f74a407() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x39>", "<dev string:x50>", &function_74ddcdcee55b335e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x63>", "<dev string:x6d>", &function_b9a0b8485c03688b);
  devgui::function_77df7fe7dd273e10();
}

# /