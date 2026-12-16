/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_180f93ffe3ac9405.gsc
**********************************************/

#using scripts\mp\maps\mp_sat_karma\mp_sat_karma_audio.gsc;
#using scripts\mp\maps\mp_sat_karma\mp_sat_karma_lighting.gsc;
#using scripts\mp\maps\mp_sat_karma\mp_sat_karma_fx.gsc;
#using scripts\mp\maps\mp_sat_karma\gen\mp_sat_karma_art.gsc;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_bca1583bc20c9bb;

function main() {
  namespace_6c1d7c95b474b5d1::main();
  namespace_870e0760cccc7136::main();
  namespace_67eea6f388ab55b2::main();
  namespace_38197f2354830418::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_karma");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  function_5caead65df55abe8();
}

function function_a4695d1ba575480a(params) {}

function private function_5caead65df55abe8() {
  var_72f297cb02772ad9 = getnoentvolumearray("t_outline_players_inside", #script_noteworthy);
  var_16175b5a26f704d1 = getnoentvolumearray("t_show_outline_to", #script_noteworthy);
  level thread function_3e00d2f1c57f9852(var_72f297cb02772ad9[0], var_16175b5a26f704d1[0]);
}

function private function_3e00d2f1c57f9852(var_c3ca4c2fec64d53f, var_3e25ded6f2f7b24a) {
  level endon(#"game_ended");

  while(true) {
    var_e78e6ba573b4f65e = [];
    var_8445a86a30b2b62c = [];
    var_946072d2cc00ad2f = [];

    foreach(player in level.players) {
      if(player istouching(var_c3ca4c2fec64d53f)) {
        if(!isDefined(player.vehicle)) {
          var_e78e6ba573b4f65e[var_e78e6ba573b4f65e.size] = player;
          continue;
        }
      }

      player notify(#"not_in_xray_trigger");
      var_859daedfcea6d454 = player;

      if(isDefined(player.vehicle)) {
        var_859daedfcea6d454 = player.vehicle;
      }

      if(var_859daedfcea6d454 istouching(var_3e25ded6f2f7b24a)) {
        var_8445a86a30b2b62c[var_8445a86a30b2b62c.size] = player;
        continue;
      }

      var_946072d2cc00ad2f[var_946072d2cc00ad2f.size] = player;
    }

    foreach(player in var_e78e6ba573b4f65e) {
      foreach(var_5c63e39515ffc6b in var_8445a86a30b2b62c) {
        var_45e8f548f61c929c = var_5c63e39515ffc6b getentitynumber();

        if(isalive(player) && !isDefined(player.var_e58db4b0b958337b[var_45e8f548f61c929c])) {
          var_2a96b0cd08888744 = outline::outlineenableforplayer(player, var_5c63e39515ffc6b, "sat_karma_security_hudoutline", "level_script");
          player.var_e58db4b0b958337b[var_45e8f548f61c929c] = var_2a96b0cd08888744;
          player thread removeoutlineonnotify(var_2a96b0cd08888744, var_45e8f548f61c929c);
        }
      }

      var_98a41321bf519982 = arraycombine(var_e78e6ba573b4f65e, var_946072d2cc00ad2f);

      foreach(var_197dd3e7d9389f4d in var_98a41321bf519982) {
        if(isDefined(player.var_e58db4b0b958337b[var_197dd3e7d9389f4d getentitynumber()])) {
          player notify(#"viewer_no_longer_in_trigger");
        }
      }
    }

    wait 0.25;
  }
}

function removeoutlineonnotify(var_2a96b0cd08888744, var_1141729c3e8af491) {
  wait_array = ["not_in_xray_trigger", "death", "viewer_no_longer_in_trigger"];
  utility::waittill_any_in_array_return_no_endon_death(wait_array);
  outline::outlinedisable(var_2a96b0cd08888744, self);
  self.var_e58db4b0b958337b[var_1141729c3e8af491] = undefined;
}