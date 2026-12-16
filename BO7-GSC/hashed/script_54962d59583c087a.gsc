/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54962d59583c087a.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_ash.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_kodomo_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_assault_rounds.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_78dcf58fc37b7ffa;

function private autoexec __init__system__() {
  system::register(#"hash_7eaaa1b8ced481b", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a7e7c6427056574b", 0) || !getdvarint(@ "hash_fbb239063c7dae31", 1)) {
    return;
  }

  namespace_fef732b69f24a565::main();
  level utility::flag_wait("zm_quest_initialized");
  level.var_d3728bb5805885c6 = zm_quest::get_quest(#"hash_8bc45e75e2152e8e");
  utility::flag_init("kodomo_triggered");
  zm_quest::register_quest_step(#"hash_8bc45e75e2152e8e", #"Serenity", &function_4b576e719379810f, &function_68c0f04d31296f2a);
  level zm_save::function_1f44a48caae2acbf();
  level.var_d3728bb5805885c6 thread zm_quest::start_quest(#"hash_8bc45e75e2152e8e");
}

function private function_4b576e719379810f(b_skipped, var_97787b06ac7d7c0f) {
  if(!var_97787b06ac7d7c0f) {
    level.var_d3728bb5805885c6.var_212d2fa4cbff80d = utility::getStruct("tk_toy_ken");
    level thread function_b27eb0849899a482();
    level utility::flag_wait("kodomo_triggered");
  }
}

function private function_68c0f04d31296f2a(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("kodomo_triggered");
}

function private function_b27eb0849899a482() {
  level endon(#"game_ended");
  level endon(#"hash_2ed4f8403a39da7c");
  trig = getnoentvolumearray("tk_trig_area_ken", #targetname)[0];
  level.var_d3728bb5805885c6.var_c2235ba0ad4a7429 = trig;

  while(true) {
    trig waittill(#"trigger", player);

    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player) || player.var_e81005ef731582b2 || !utility::function_af749a6c1f8241f0(player, level.var_d3728bb5805885c6.var_212d2fa4cbff80d.origin, 20)) {
      continue;
    }

    if(!player.var_e81005ef731582b2) {
      player thread function_102900b9f9e1ecc8(trig);
    }

    wait 0.1;
  }
}

function private function_102900b9f9e1ecc8(trig) {
  self endon(#"death_or_disconnect");
  level endon(#"hash_2ed4f8403a39da7c");
  var_228f5b38a069a713 = gettime();
  self.var_e81005ef731582b2 = 1;

  while(true) {
    wait 1;

    while(level utility::flag("ar_active") || level utility::flag("exfil_active")) {
      wait 5;
      var_228f5b38a069a713 = gettime();
    }

    var_7ad5ff667cf81866 = self getstance();

    if(var_7ad5ff667cf81866 != "crouch" && var_7ad5ff667cf81866 != "prone") {
      self.var_e81005ef731582b2 = undefined;
      return;
    }

    if(!self istouching(trig)) {
      self.var_e81005ef731582b2 = undefined;
      return;
    }

    if(!utility::function_af749a6c1f8241f0(self, level.var_d3728bb5805885c6.var_212d2fa4cbff80d.origin, 20)) {
      self.var_e81005ef731582b2 = undefined;
      return;
    }

    var_9e4aa299444e906c = gettime() - var_228f5b38a069a713;

    if(var_9e4aa299444e906c >= 15000) {
      level thread function_b1e24fed225da4ea();
      return;
    }
  }
}

function private function_b1e24fed225da4ea() {
  level endon(#"game_ended");
  level notify(#"hash_2ed4f8403a39da7c");
  level utility::flag_set("kodomo_triggered");
  var_56b9bb528c1e9c38 = namespace_132acff499720d13::function_bb933b778292b564("zone_main_bailey");
  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed80e464c09fd4c9");
  level namespace_c885ed79305d37ad::function_a0ca938f7360747e("zone_main_bailey");
  trig = getnoentvolumearray("tk_trig_area", #targetname)[0];
  level.var_d3728bb5805885c6.var_e1ee27d82fc76057 = [];
  level.var_d3728bb5805885c6.var_63832eaf01cc334f = [];
  level.var_d3728bb5805885c6.var_9bfa010626310f69 = trig;
  level.var_d3728bb5805885c6.var_3d552debb640a02 = createnavbadplacebybounds(level.var_d3728bb5805885c6.var_c2235ba0ad4a7429.origin, (50, 50, 150), (0, 0, 0));
  level thread function_1021cb9352ab4ed(level.var_d3728bb5805885c6.var_c2235ba0ad4a7429.origin);
  level thread function_ce6c8c8f2169ef06(trig);
  wait 110;
  level notify(#"hash_be65714cd677b77d");

  if(level.var_d3728bb5805885c6.var_3d552debb640a02) {
    destroynavobstacle(level.var_d3728bb5805885c6.var_3d552debb640a02);
  }

  var_f8373945efaf680a = arraycopy(level.var_d3728bb5805885c6.var_e1ee27d82fc76057);

  foreach(player in var_f8373945efaf680a) {
    if(isDefined(player)) {
      function_2c86bc1b6970ba00(player);
    }
  }

  level namespace_c885ed79305d37ad::function_35ed61636451860f("zone_main_bailey");
}

function function_1021cb9352ab4ed(origin) {
  level endon(#"game_ended");
  a_zombies = getaiarrayinradius(origin, 150, "team_two_hundred");

  foreach(zombie in a_zombies) {
    if((!isDefined(zombie.aicategory) || zombie.aicategory == "normal") && !zombie zombie_knockdown::function_19d6107cb6bdff5c()) {
      zombie thread zombie_knockdown::function_6fc167d4a3590991(origin, 300);
      waitframe();
    }
  }
}

function private function_ce6c8c8f2169ef06(trig) {
  level endon(#"game_ended");
  level endon(#"hash_be65714cd677b77d");

  while(true) {
    trig waittill(#"trigger", player);

    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    if(arraycontains(level.var_d3728bb5805885c6.var_e1ee27d82fc76057, player)) {
      continue;
    }

    if(arraycontains(level.var_d3728bb5805885c6.var_63832eaf01cc334f, player)) {
      continue;
    }

    player thread function_ec19feefa0b64846();
  }
}

function private function_ec19feefa0b64846() {
  level.var_d3728bb5805885c6.var_e1ee27d82fc76057[level.var_d3728bb5805885c6.var_e1ee27d82fc76057.size] = self;
  self playlocalsound(#"hash_ae5baf18149ce3b");

  if(getdvarint(@ "hash_4b514f08cf43681", 1)) {
    self playlocalsound(#"hash_de5a4718bea8c1a");
  }

  self setsoundsubmix("zm_sat_hornet_ee_tkee", -1, 1);
  val::set("kodomo_serene", "ignoreme", 1);
  pbgpostfxbundlestart(self, %"hash_25668659f5362a0b");

  if(!self getcamerathirdperson()) {
    self setscriptablepartstate("hornet_cb_vfx", "on");
  }

  self.var_20a9fad42d8ccc79 = 1;
  thread function_a895610891033663();
  thread function_d3c0062a30a3789a();
}

function private function_a895610891033663() {
  self endon(#"death_or_disconnect");
  level endon(#"hash_be65714cd677b77d");
  self endon(#"hash_a5c53e127495622");
  self waittill(#"weapon_fired");
  function_2c86bc1b6970ba00(self);
}

function private function_d3c0062a30a3789a() {
  self endon(#"death_or_disconnect");
  level endon(#"hash_be65714cd677b77d");
  self endon(#"hash_a5c53e127495622");
  trig = level.var_d3728bb5805885c6.var_9bfa010626310f69;

  while(self istouching(trig)) {
    wait 1;
  }

  function_2c86bc1b6970ba00(self);
}

function private function_2c86bc1b6970ba00(player) {
  if(!isDefined(player)) {
    return;
  }

  player.var_e81005ef731582b2 = undefined;
  level.var_d3728bb5805885c6.var_63832eaf01cc334f[level.var_d3728bb5805885c6.var_63832eaf01cc334f.size] = self;
  player val::reset("kodomo_serene", "ignoreme");
  player clearsoundsubmix("zm_sat_hornet_ee_tkee");
  player stoplocalsound(#"hash_ae5baf18149ce3b");

  if(getdvarint(@ "hash_4b514f08cf43681", 1)) {
    player stoplocalsound(#"hash_de5a4718bea8c1a");
  }

  if(player.var_20a9fad42d8ccc79 && !player utility::ent_flag("skr_buff")) {
    pbgpostfxbundleend(player, %"hash_25668659f5362a0b");
    player setscriptablepartstate("hornet_cb_vfx", "off");
  }

  player.var_20a9fad42d8ccc79 = undefined;
  level.var_d3728bb5805885c6.var_e1ee27d82fc76057 = arrayremove(level.var_d3728bb5805885c6.var_e1ee27d82fc76057, player);
  player notify(#"hash_a5c53e127495622");
}