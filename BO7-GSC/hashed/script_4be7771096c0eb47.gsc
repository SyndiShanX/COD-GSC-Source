/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4be7771096c0eb47.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using script_7ebf3468c1644f46;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_353cfc0600fea69a;

function private autoexec __init__system__() {
  system::register("time_out", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("time_out", "time", 180, &enable, &disable, &validation);
  callback::add(#"player_death", &on_player_killed);
}

function enable() {
  self endon(#"disconnect");
  self endon(#"hash_76878974d096fa48");

  foreach(player in level.players) {
    if(isalive(player)) {
      player function_96e306e1705582fb();
    }
  }

  level notify(#"hash_ab710a084b6a94c");
  thread function_fbaf828eb3663411();
  zm_round_spawning::function_b1aacaee86092345(1, "bgb_time_out");
  var_35a76b9286aef10b = utility::callsharedfunc(#"zombie", #"hash_7a31792e034a0033");

  foreach(var_7654d704b9415bab in var_35a76b9286aef10b) {
    if(var_7654d704b9415bab.var_75afeb7d6a870ec0) {
      var_7654d704b9415bab dodamage(var_7654d704b9415bab.health + 1000, var_7654d704b9415bab.origin);
    }
  }

  zm_cleanup_manager::function_ff2f735d3abb2ce0(0, ["elite", "hvt", "boss"]);
  waitframe();
  level.var_f4f8c9a351eaab32.var_2afe3d6a4d95065b = [];
  zm_round_logic::function_895fdc21ab019efe();
  level utility::flag_set("bgb_time_out_active");

  foreach(player in level.players) {
    player playlocalsound(#"hash_49413b60c16e505c");
    player val::set("bgb_time_out", "ignore_afk", 1);
  }
}

function disable() {
  if(isDefined(self)) {
    self notify(#"hash_76878974d096fa48");
  }

  foreach(player in level.players) {
    player playlocalsound(#"hash_a5f62dae5c17e5f2");
    player val::reset("bgb_time_out", "ignore_afk");
  }

  level utility::flag_clear("bgb_time_out_active");
  zm_round_spawning::function_b1aacaee86092345(0, "bgb_time_out");
  level notify(#"hash_76878974d096fa48");
}

function validation() {
  if(level.var_6781718da4f78d1c.state === 2) {
    return false;
  }

  if(level.var_dc81f03d76612023) {
    return false;
  }

  if(zm_round_spawning::function_e4e8cfdae03715ea()) {
    return false;
  }

  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
    return false;
  }

  foreach(player in level.players) {
    if(player bgb::is_enabled("round_off") || player bgb::is_enabled("time_out")) {
      return false;
    }

    if(player != self && (player.var_44c8fd4fb28eb652 === "time_out" || player.var_44c8fd4fb28eb652 === "round_off")) {
      return false;
    }
  }

  return true;
}

function private function_61a240f1bd03847d() {
  self endon(#"disconnect");
  var_24c3037417857a23 = 0.5;
  self.var_2a7a357cf0f6f473 fadeovertime(var_24c3037417857a23);
  self.var_2a7a357cf0f6f473.alpha = 0;
  wait var_24c3037417857a23;

  if(isDefined(self.var_2a7a357cf0f6f473)) {
    self.var_2a7a357cf0f6f473 destroy();
  }
}

function private on_player_killed(deathdata) {
  if(isDefined(self.var_2a7a357cf0f6f473)) {
    function_61a240f1bd03847d();
  }
}

function private function_96e306e1705582fb() {
  self notify(#"hash_a146d9ff01db9cdc");
  self endon(#"hash_a146d9ff01db9cdc");
  self endon(#"death_or_disconnect");

  if(!isDefined(self.var_2a7a357cf0f6f473)) {
    self.var_2a7a357cf0f6f473 = newclienthudelem(self);
    self.var_2a7a357cf0f6f473.x = 0;
    self.var_2a7a357cf0f6f473.y = 0;
    self.var_2a7a357cf0f6f473 setshader("white", 640, 480);
    self.var_2a7a357cf0f6f473.alignx = "left";
    self.var_2a7a357cf0f6f473.aligny = "top";
    self.var_2a7a357cf0f6f473.sort = 1;
    self.var_2a7a357cf0f6f473.horzalign = "fullscreen";
    self.var_2a7a357cf0f6f473.vertalign = "fullscreen";
    self.var_2a7a357cf0f6f473.alpha = 0;
    self.var_2a7a357cf0f6f473.foreground = 1;
    self.var_2a7a357cf0f6f473.archived = 0;
    self.var_2a7a357cf0f6f473.scramblerdisabled = 1;
  }

  var_24c3037417857a23 = 0.2;
  n_target_alpha = 0.8;
  self.var_2a7a357cf0f6f473 fadeovertime(var_24c3037417857a23);
  self.var_2a7a357cf0f6f473.alpha = n_target_alpha;
  wait 0.5;
  function_61a240f1bd03847d();
}

function private function_3a3937eca3559f35(screen_alpha) {
  if(isDefined(self.var_2a7a357cf0f6f473)) {
    self.var_2a7a357cf0f6f473.alpha = clamp(screen_alpha, 0, 1);
  }
}

function function_fbaf828eb3663411() {
  self endon(#"hash_76878974d096fa48");
  self waittill(#"disconnect");
  thread disable();
}