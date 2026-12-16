/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c34295b60b7d53c.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_451a85c4240fcc59;
#using script_46a67238111daff0;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_88202cd1fcbe89e9;

function private autoexec __init__system__() {
  system::register(#"hash_f4d0c1cdd8f35630", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  utility::add_fx("ztron_horn", "vfx_sat_zm_horn_ztron");
  utility::add_fx("ztron_team_shift", "vfx_sat_zm_powerup_timeshift_red_ztron");
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"coat_of_arms", #"use", &function_cfc51b505723d200);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_coatofarms_active_lp", "evt_ztron_pickup_coatofarms_active_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_coatofarms_active_end", "evt_ztron_pickup_coatofarms_active_end");
}

function function_cfc51b505723d200(params) {
  player = params.player;
  item = params.scriptable;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  ground_pos = utility::drop_to_ground(item.origin, 30, -100);
  level thread function_48af9b28a56a2c8c(ground_pos, player, itemdata.duration);
}

function function_48af9b28a56a2c8c(origin, player, duration = 20) {
  var_26dad9e6f542326d = utility::spawn_model("sat_zm_ztron_props_coat_of_arms", origin + (0, 0, 36));

  if(!isDefined(var_26dad9e6f542326d)) {
    return;
  }

  var_26dad9e6f542326d notsolid();
  trigger = spawn("trigger_radius", var_26dad9e6f542326d.origin, 0, 245, 60);

  if(!isDefined(trigger)) {
    var_26dad9e6f542326d delete();
    return;
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_coatofarms_active_lp", undefined, var_26dad9e6f542326d);
  trigger.owner = player;
  trigger.color = player.ztron.color;
  trigger enablelinkTo();
  trigger linkTo(var_26dad9e6f542326d);
  trigger.radius = 245;
  trigger.opentime = 3000;
  trigger.var_762a38322adba6f7 = gettime() + trigger.opentime;
  playFXOnTag(utility::getfx("ztron_team_shift"), var_26dad9e6f542326d, "tag_origin");
  trigger thread function_cb7d14c0b71793fe(player namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration), player.team);
  duration = 3.1;

  if(player.ztron.var_2588c7465d7536b2 & 16384) {
    duration *= 1.5;
  }

  player utility::waittill_any_timeout(duration, "ztron_exit_taken", "ztron_teleporter_taken");
  stopFXOnTag(utility::getfx("ztron_team_shift"), var_26dad9e6f542326d, "tag_origin");
  namespace_c6844df2197438db::function_7f6675ec960961b3(var_26dad9e6f542326d);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_coatofarms_active_end", undefined, var_26dad9e6f542326d);
  wait 1;

  if(isDefined(var_26dad9e6f542326d)) {
    var_26dad9e6f542326d delete();
  }

  if(isDefined(trigger)) {
    trigger delete();
  }
}

function function_cb7d14c0b71793fe(duration, owner_team) {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", guy);

    if(isPlayer(guy)) {
      continue;
    }

    if(!isDefined(guy.ztron)) {
      continue;
    }

    if(guy.var_cb7d26c0b717bb94) {
      continue;
    }

    if(guy.var_f225572ed4a40adf || guy.ztron.boss) {
      continue;
    }

    if(guy isragdoll()) {
      continue;
    }

    if(!isalive(guy) || guy.health <= 0) {
      continue;
    }

    if(guy.team == owner_team) {
      continue;
    }

    if(isDefined(self.var_762a38322adba6f7)) {
      time = gettime();

      if(time < self.var_762a38322adba6f7) {
        dist = distance(guy.origin, self.origin);
        frac = dist / self.radius;
        diff = time - self.birthtime;
        var_31bb62494c3f67fa = diff / self.opentime;

        if(frac > var_31bb62494c3f67fa) {
          continue;
        }
      }
    }

    self.owner thread namespace_5dacfe5e65973b06::function_9dbd11353321b474("coatofarms", guy.var_945ef487faad2413);
    guy thread function_cb59f7c0b6f10c7f(self, duration, owner_team);
    guy thread namespace_52aba2f352ef9408::function_b0697f1cfec70e89(level, "ztron_exit_taken", "ztron_teleporter_taken", "round_over");
  }
}

function private function_cb59f7c0b6f10c7f(trigger, duration, new_team) {
  self endon(#"death");
  self.var_cb7d26c0b717bb94 = 1;
  color = trigger.color;
  namespace_b477ed59276103f8::function_a2884eba34f8ea6b(utility::getfx("ztron_horn"), self, "tag_origin");
  namespace_b477ed59276103f8::function_a2884eba34f8ea6b(utility::getfx("ztron_player_trail_" + color), self, "tag_origin");
  self.oldteam = self.team;
  var_e5975c7339c7fc4d = self.meleedamage;
  self.meleedamage = 750;
  self.team = new_team;
  function_e985dc41bc98059b();
  result = level utility::function_61754ffd8e0a4959(duration, "coat_shift_back", "slayer_round_finished", "round_over");
  namespace_b477ed59276103f8::function_e27a6bea74e7c33d(utility::getfx("ztron_horn"), self, "tag_origin");
  namespace_b477ed59276103f8::function_e27a6bea74e7c33d(utility::getfx("ztron_player_trail_" + color), self, "tag_origin");
  self.var_cb7d26c0b717bb94 = undefined;
  self.team = self.oldteam;
  self.meleedamage = var_e5975c7339c7fc4d;
  function_e985dc41bc98059b();

  if(result["message"] == "slayer_round_finished" || result["message"] == "round_over") {
    thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.1);
  }
}

function private function_e985dc41bc98059b() {
  self clearenemy();
  self.favoriteenemy = undefined;
  namespace_716664f8e46a5c3f::function_29bbc6846013b71b();

  if(isDefined(self.favoriteenemy)) {
    self getenemyinfo(self.favoriteenemy);
  }
}

function function_37139f6968a68641(trigger) {
  level endon(#"ztron_game_is_over");
  setdvarifuninitialized(@ "hash_530aba970305c0c", 1);

  while(isDefined(trigger)) {
    if(getdvarint(@ "hash_530aba970305c0c")) {
      drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    }

    waitframe();
  }
}

# /