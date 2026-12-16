/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_rej.gsc
******************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\interaction.gsc;
#using script_2bf5529af94c9a0;
#using script_35ea2ad71d73089b;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\anim_scene.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\shellshock_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\supers;

#namespace namespace_e34b8c1692e43f7d;

function private autoexec init() {
  if(isofflinetoolrun(31)) {
    return;
  }

  utility::flag_wait("create_script_initialized");
  function_5b5671fd1fb3bc89();
  init_fx();
  function_a1d558c956d09c98();
  interactions = [];
  locations = utility::getStructArray("robot_ejection_tube");

  foreach(location in locations) {
    interact = spawnscriptable(%"sat_zm_interact_locust", location.origin, location.angles);
    interact.angles = location.angles;
    interact.script_string = location.script_string;
    interact.script_int = location.script_int;
    interact.var_83e697c7b205b6a0 = 1;
    interact.destination = utility::getStruct(location.target);
    interact.destination.origin -= anglesToForward(interact.destination.angles) * 64;
    interaction::function_2558ae94964fd952(interact, &function_d0ac5d9f5b3db910, undefined, undefined, &function_6ad4cf5205d34898);
    interact setscriptablepartstate("objective", "robot_tube");
    interactions[interactions.size] = interact;
  }

  var_b705fc2219a6bf9b = utility::array_sort_by_script_index(utility::getStructArray("narrative_room"));
  var_3a542af1ed1de2be = utility::getStructArray("random_landing");

  foreach(destination in var_3a542af1ed1de2be) {
    destination.origin -= anglesToForward(destination.angles) * 64;
  }

  foreach(narrative_room in var_b705fc2219a6bf9b) {
    function_8ee095eb5a199975(narrative_room);
  }

  level.var_8fe3af26d8a02f6e = {
    #players: [], #var_d7bf9a8d71ececba: 20, #var_3a542af1ed1de2be: var_3a542af1ed1de2be, #var_b705fc2219a6bf9b: var_b705fc2219a6bf9b, #interactions: interactions
  };

  debug_init();
}

#using_animtree("zm_sat_locust_scriptables");

function private function_5b5671fd1fb3bc89() {
  level.scr_animtree["player"] = #animtree;
  level.scr_anim["player"]["player_sucked_in"][0] = % sat_mp_strafe_fast_jump_air_8;
  level.scr_eventanim["player"]["player_sucked_in"][0] = % "sat_mp_strafe_fast_jump_air_8";
}

function private init_fx() {
  utility::add_fx("begin_eject_up", "vfx_sat_levels_zm_locust_tube_teleport_in_screen");
  utility::add_fx("begin_eject_down", "vfx_sat_levels_zm_locust_tube_teleport_out_screen");
}

function private function_a1d558c956d09c98() {
  level thread function_f57e86327592a6f0();
}

function private function_f57e86327592a6f0() {
  utility::flag_wait("begin_round_logic");
  phone = utility::spawn_tag_origin((6940.01, 9684.69, 673.6));
  lines = ["dx_zm_ltsr_tesr_rvnv_tsrmtrvnvln1", "dx_zm_ltsr_tesr_rvnv_tsrmtrvnvln2", "dx_zm_ltsr_tesr_rvnv_tsrmtrvnvln3"];
  delays = [7, 3, 7];

  for(;;) {
    player = level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b[1].player;

    if(!isent(player) || !isPlayer(player) || !isalive(player)) {
      wait 0.5;
      continue;
    }

    foreach(idx, line in lines) {
      phone playsoundtoplayer(line, player, phone);
      wait delays[idx];

      if(!isent(player) || !isPlayer(player) || !isalive(player)) {
        break;
      }
    }

    wait 2.5;
  }
}

function private function_8ee095eb5a199975(room) {
  room.in_use = 0;

  switch (room.script_index) {
    case 1:
      function_6a5f27c4cf34c3bf(room);
      break;
    case 2:
      function_3245600122d2a135(room);
      break;
    case 3:
      function_ea053ade25d2659e(room);
      break;
  }
}

function private function_d0ac5d9f5b3db910(player) {
  if(!player.var_420915a121e1cc41) {
    return;
  }

  if(self.in_use) {
    return;
  }

  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  function_97b23931f84889b7(self, 0);
  level thread function_282a6b6d6476db81({
    #player: player, #var_d3823b80b1397854: self
  });
}

function private function_6ad4cf5205d34898(interact, player) {
  if(!player.var_420915a121e1cc41) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(interact.in_use) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_rej_in_use", #type: "HINT_NOBUTTON"};
  }

  if(!zm_quest::function_f98968f17772726c(1)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_rej_in_use", #type: "HINT_NOBUTTON"};
  }

  switch (interact.script_string) {
    case #"hash_2c5efc9850d0cbb5":
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_rej_downtown", #type: "HINT_BUTTON"};
    case #"hash_4bd0decdac3b520a":
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_rej_foundry", #type: "HINT_BUTTON"};
    case #"hash_3d2f4fa412dd2fd1":
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_rej_market", #type: "HINT_BUTTON"};
    case #"hash_6e796d4e120a505f":
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_rej_shipyard", #type: "HINT_BUTTON"};
  }
}

function function_282a6b6d6476db81(params) {
  player = params.player;
  player endon(#"death_or_disconnect");
  level callback::callback(#"hash_a533dd0ef17a6d8f", params);
  function_382e0313c97fd3ab(player);

  if(!params.var_3d43a63b0ace2da6) {
    var_d11c9cfa8c0c4542 = getdvarint(@ "hash_e53420f91b4c3c9", 0);

    if(!var_d11c9cfa8c0c4542) {
      if(utility::percent_chance(level.var_8fe3af26d8a02f6e.var_d7bf9a8d71ececba)) {
        var_d11c9cfa8c0c4542 = !level callback::response(1, #"hash_462433e659e82d48");
      } else {
        level.var_8fe3af26d8a02f6e.var_d7bf9a8d71ececba += 1;
      }
    }
  }

  if(var_d11c9cfa8c0c4542) {
    var_ec480d9ae219ab4f = function_b938ebbbff3b0b39(level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b);

    if(var_ec480d9ae219ab4f) {
      destination = var_ec480d9ae219ab4f;
      destination thread function_c5cf411876d55854(destination);
      level.var_8fe3af26d8a02f6e.var_d7bf9a8d71ececba = 20;
    } else {
      var_d11c9cfa8c0c4542 = 0;
      destination = params.var_d3823b80b1397854.destination;
    }
  } else {
    destination = params.var_d3823b80b1397854.destination;
  }

  if(!var_d11c9cfa8c0c4542 && !isDefined(destination)) {
    destination = function_b938ebbbff3b0b39(level.var_8fe3af26d8a02f6e.var_3a542af1ed1de2be, 1);

    if(!isDefined(destination)) {
      destination = utility::array_random(level.var_8fe3af26d8a02f6e.var_3a542af1ed1de2be);
    }
  }

  player thread function_a901738d82b58ff3(destination, params.var_d3823b80b1397854);
  player thread utility::player_prestream_camera(destination.origin, 10);

  if(!isstruct(params.var_d3823b80b1397854)) {
    activateworldevent("we_tube_activate_" + params.var_d3823b80b1397854.script_int);
    player playsoundevent(%"hash_67c1781803a59f8a");
    player playsoundevent(%"hash_6223b71849482c6f");
  }

  if(!var_d11c9cfa8c0c4542) {
    destination thread function_c5cf411876d55854(destination);
  }

  player function_e5d475eae45782c9(params.var_d3823b80b1397854.origin, params.var_d3823b80b1397854.angles, params.var_a8f377bd77c5267e);
  player function_a8a80f1808204b25(params.var_d3823b80b1397854, params.var_a8f377bd77c5267e ? 0 : 2, params.var_a8f377bd77c5267e);

  if(!isstruct(params.var_d3823b80b1397854)) {
    deactivateworldevent("we_tube_activate_" + params.var_d3823b80b1397854.script_int);
  }

  if(var_d11c9cfa8c0c4542) {
    player playsoundevent(%"sndevent_teleportation_begin_3d", player);
    var_e72cf1b6faed92d6 = function_b938ebbbff3b0b39(level.var_8fe3af26d8a02f6e.var_3a542af1ed1de2be, 1);
    var_e72cf1b6faed92d6 thread function_c5cf411876d55854(destination);
    player function_6b4a863987e3a49(destination.origin, vectortoangles(destination.origin - player.origin));
    player function_5e6fbf9ef5db2557(destination.origin, 0, destination.angles, 1);
    player function_db4902451e1e6733(destination, 10);
    player function_6b4a863987e3a49(var_e72cf1b6faed92d6.origin + (0, 0, var_e72cf1b6faed92d6.script_int), vectortoangles(var_e72cf1b6faed92d6.origin - player.origin));
    player function_5e6fbf9ef5db2557(var_e72cf1b6faed92d6.origin, var_e72cf1b6faed92d6.script_int, var_e72cf1b6faed92d6.angles, 0);
  } else {
    player function_6b4a863987e3a49(destination.origin + (0, 0, destination.script_int), vectortoangles(destination.origin - player.origin));
    player function_5e6fbf9ef5db2557(destination.origin, destination.script_int, destination.angles, 0);
  }

  if(player) {
    player notify(#"hash_f54f0bf69da2a1ec");
  }

  function_af8345218d143fe7(player, destination);
}

function private function_97b23931f84889b7(var_d3823b80b1397854, var_6e0886f38ec3ad8) {
  assert(!isent(var_d3823b80b1397854) && var_d3823b80b1397854 isscriptableinstance() && var_d3823b80b1397854 getscriptableisusableonanypart(), "<dev string:x24>");

  if(var_6e0886f38ec3ad8) {
    assert(!var_d3823b80b1397854 function_ef43fd0a946e1594(), "<dev string:x41>");
    var_d3823b80b1397854.in_use = 0;
    var_d3823b80b1397854 setscriptablepartstate("interact", "enabled_64");
    var_d3823b80b1397854 setscriptablepartstate("objective", "robot_tube");
    return;
  }

  assert(var_d3823b80b1397854 function_ef43fd0a946e1594(), "<dev string:x74>");
  var_d3823b80b1397854.in_use = 1;
  var_d3823b80b1397854 setscriptablepartstate("interact", "default");
  var_d3823b80b1397854 setscriptablepartstate("objective", "default");
}

function private function_e5d475eae45782c9(origin, angles, var_a3aa82839b55e230 = 0) {
  self endon(#"death_or_disconnect");
  self notify(#"hash_c14f946ebf4aaea3");
  self notify(#"close_interactive_note");
  function_49271b9f192f91af(var_a3aa82839b55e230);
  function_c52f914088fc2a7f(origin, angles);
}

function function_6b4a863987e3a49(origin, angles) {
  function_c52f914088fc2a7f(origin, angles);
}

function private function_bdfe60e963332a43(actor, height = 2000, move_time = 2.5, fade_time = 0.33) {
  if(height > 0) {
    self playRumbleOnEntity("heavy_3s");
    thread hud_util::fade_out(fade_time, "white");
    self playsoundevent(%"hash_6ee85bf996c56d94");
    self.var_eacd55755a8320e8 movez(height, move_time, 0.5);
    self.var_eacd55755a8320e8 waittill(#"movedone");
  } else {
    hud_util::fade_out(fade_time, "white");
  }

  self.var_eacd55755a8320e8 delete();

  if(actor.player_rig) {
    actor.player_rig delete();
  }
}

function function_9b26b9212e8a24b(origin, angles) {
  assert(self.var_eacd55755a8320e8, "<dev string:xa9>");
  actor = anim_scene::anim_scene_create_actor(self, "player", 1, 0);
  actor.angles = angles;
  actor.player_rig = spawn("script_arms", origin, 0, 0, self);
  actor.player_rig.angles = angles;
  actor.player_rig.animname = actor.animname;
  actor.player_rig.entity = self;
  actor.player_rig useanimtree(#animtree);
  self playerlinktoabsolute(actor.player_rig, "tag_player");
  actor.player_rig linkTo(self.var_eacd55755a8320e8);
  actor.player_rig hide();
  thread function_aa24807231579b1e(actor);
  thread function_630203ad8b2c6680(actor);
  return actor;
}

function private function_835dff1a0b6f91e8(actor) {
  self endon(#"death_or_disconnect");
  self.var_eacd55755a8320e8 thread anim_scene::anim_scene_loop([actor], "player_sucked_in", 0, 0, undefined);
  self.var_eacd55755a8320e8 waittill(#"movedone");
  self.var_eacd55755a8320e8 anim_scene::anim_scene_stop();
  self stopanimscriptsceneevent();
  val::reset_all("anim_scene");
  actor.player_rig delete();
}

function private function_630203ad8b2c6680(actor) {
  self notify(#"hash_d45edc6078d1fa21");
  self endon(#"hash_d45edc6078d1fa21");
  self endon(#"death_or_disconnect");
  actor.player_rig endon(#"death");
  shown = 0;

  for(;;) {
    if(actor.player_rig islinked()) {
      var_e58482c6512cb416 = actor.player_rig getlinkedchildren();

      if(!arraycontains(var_e58482c6512cb416, self)) {
        actor.player_rig hide();
        waitframe();
        continue;
      }
    }

    if(self getcamerathirdperson() && shown) {
      actor.player_rig hide();
      shown = 0;
    } else if(!self getcamerathirdperson() && !shown) {
      shown = 1;
      actor.player_rig showonlytoplayer(self);
    }

    waitframe();
  }
}

function private function_aa24807231579b1e(actor) {
  actor.player_rig endon(#"death");
  self waittill(#"death_or_disconnect");

  if(actor.player_rig) {
    actor.player_rig delete();
  }
}

function private function_c52f914088fc2a7f(origin, angles) {
  self setvelocity((0, 0, 0));
  self dontinterpolate();
  self setOrigin(origin);
  self setplayerangles(angles);
  self setstance("stand", 1, 1, 1);
}

function function_49271b9f192f91af(var_a3aa82839b55e230 = 0) {
  self endon(#"death_or_disconnect");
  function_6ed8e1f2e1ad9b47();
  thread function_785193c243415d9f();
  function_56db6f6859124c85();
  function_9a39ca3ca367363c();
  function_a486f2148a06ab16();
  inventory_utility::givegunlessweapon();

  if(var_a3aa82839b55e230) {
    self waittill(#"weapon_change");
  }
}

function private function_6ed8e1f2e1ad9b47() {
  if(self isonascender()) {
    self dropoffascender();
    waitframe();
  }

  if(self isemoteactive()) {
    self stopemote();
    waitframe();
  }

  if(self isonladder()) {
    val::set(#"hash_46ccd37542b93aee", "ladder", 0);
    waitframe();
  }

  if(self ismantling()) {
    self cancelmantle();
    waitframe();
  }
}

function private function_56db6f6859124c85() {
  if(!zm_quest::function_9b18c35fba5c3d31()) {
    return;
  }

  supers_mp::superusefinished();
}

function private function_9a39ca3ca367363c() {
  self canceloffhands();
  self releaseoffhand();
  self stopanimscriptsceneevent();
  self stopgestureviewmodel();
  killstreakdeploy::streakdeploy_cancelalldeployments();
  self notify(#"equip_deploy_cancel");

  if(self isviewmodelanimplaying()) {
    self stopviewmodelanim();
  }
}

function private function_a486f2148a06ab16() {
  val::set(#"hash_46ccd37542b93aee", "weapon", 0);
  val::set(#"hash_46ccd37542b93aee", "freezecontrols", 1);
  val::set(#"hash_46ccd37542b93aee", "ignore_playable_area_check", 1);
  val::set(#"hash_46ccd37542b93aee", "ignoreme", 1);
  val::set(#"hash_46ccd37542b93aee", "show_hud", 0);
  val::set(#"hash_46ccd37542b93aee", "crouch", 0);
  val::set(#"hash_46ccd37542b93aee", "prone", 0);
}

function private function_785193c243415d9f() {
  player_utility::function_99d180c3f0ca93b8(self, "disabled", 0, 1);

  if(self getcamerathirdperson()) {
    self notify(#"zm_down_toggle");
    self.var_80b47a6852268227 = 1;
    waitframe();
  }

  self.disable_third_person_toggle = 1;
}

function private function_a8a80f1808204b25(var_d3823b80b1397854, countdown_time = 2, var_9d0d50adffb30cb6 = 0) {
  self endon(#"death_or_disconnect");
  self.var_eacd55755a8320e8 = utility::spawn_tag_origin(self.origin, self getplayerangles());
  actor = function_9b26b9212e8a24b(self.var_eacd55755a8320e8.origin, self.var_eacd55755a8320e8.angles);

  if(countdown_time >= level.framedurationseconds) {
    wait countdown_time;
  }

  if(!var_9d0d50adffb30cb6) {
    playfxontagforclients(utility::getfx("begin_eject_up"), self, "j_head", self);
    function_bdfe60e963332a43(actor);
    stopfxontagforclients(utility::getfx("begin_eject_up"), self, "j_head", self);
  } else {
    function_bdfe60e963332a43(actor, 0, undefined, 0.25);
  }

  self notify(#"hash_979094f521d8ec6a");

  if(!isstruct(var_d3823b80b1397854)) {
    function_97b23931f84889b7(var_d3823b80b1397854, 1);
  }
}

function function_5e6fbf9ef5db2557(position, height, var_5236311d2b2bcfe4, var_2acaeb2a3bb6873d, time, fade_in_time) {
  self endon(#"death_or_disconnect");
  var_bcbee7dfeecac022 = vectortoangles(position - self.origin);
  var_bcbee7dfeecac022 += var_5236311d2b2bcfe4;
  self.var_eacd55755a8320e8 = utility::spawn_tag_origin(self.origin, var_bcbee7dfeecac022);
  actor = function_9b26b9212e8a24b(self.var_eacd55755a8320e8.origin, self.var_eacd55755a8320e8.angles);
  playfxontagforclients(utility::getfx("begin_eject_down"), self, "j_head", self);
  function_b2435c8b71589176(actor, height * -1, var_5236311d2b2bcfe4, var_2acaeb2a3bb6873d, time, fade_in_time);
  stopfxontagforclients(utility::getfx("begin_eject_down"), self, "j_head", self);
}

function private function_b2435c8b71589176(actor, height = -3000, var_5236311d2b2bcfe4, var_2acaeb2a3bb6873d = 0, time = 3, fade_in_time = 0.35) {
  self endon(#"death_or_disconnect");

  if(!var_2acaeb2a3bb6873d) {
    assert(height < 0);
    self setshowcontrail(1);
    thread function_835dff1a0b6f91e8(actor);
    self.var_eacd55755a8320e8 movez(height + 32, time, time);
    wait 0.15;
    level callback::callback(#"hash_3e4093a7794b1a98", {
      #player: self
    });
    self playsoundevent(%"hash_393afb55a2f3b889");
    self playsoundevent(%"hash_6ba91055bf13c4c8");
    val::reset_all(#"narrative_room");
    zm_quest::disable_specific_player_bgb(0);
    self function_d88e8eab88c50c13(0);
    player::showminimap();
    thread hud_util::fade_in(fade_in_time, "white");
    wait time - 0.15 - 0.2;
    self setshowcontrail(0);
    thread hud_util::fade_out(0, "black");
    wait 0.35;
  } else {
    thread hud_util::fade_in(fade_in_time, "white");
    val::set(#"narrative_room", "ignore_playable_area_check", 1);
    val::set(#"narrative_room", "sprint", 0);
    val::set(#"narrative_room", "killstreaks", 0);
    val::set(#"narrative_room", "supers", 0);
    val::set(#"narrative_room", "ignore_afk", 1);
    val::set(#"narrative_room", "round_spawning_ignore_player", 1);
    val::set(#"narrative_room", "show_compass", 0);
    val::set(#"narrative_room", "melee", 0);
    val::set(#"narrative_room", "offhand_weapons", 0);
    val::set(#"narrative_room", "fire", 0);
    val::set(#"narrative_room", "allow_battlechatter_vo", 0);
    zm_quest::disable_specific_player_bgb(1);
    self function_d88e8eab88c50c13(1);
    player::hideminimap(1);
  }

  self setplayerangles(var_5236311d2b2bcfe4);

  if(!var_2acaeb2a3bb6873d) {
    var_cbfe29a1057e216e = 2.5;
    shellshock_utility::_shellshock(%"falldamage", #"damage", var_cbfe29a1057e216e);
    thread function_aac21b520ad82c51();
    thread function_7a9d3f3b4a49e7b8();
    self playsoundevent(%"hash_254035c5eb2fb816");
    self playsoundevent(%"hash_6509dcc65829f6bb");
    wait 1;
  } else {
    actor.player_rig delete();
  }

  if(self.var_eacd55755a8320e8) {
    self.var_eacd55755a8320e8 delete();
  }

  function_9641a074298de689();

  if(!var_2acaeb2a3bb6873d) {
    hud_util::fade_in(0.5, "black");
  }

  function_446fceff58281321();
  self notify(#"hash_27f6236b0086be3c");
}

function private function_db4902451e1e6733(room, time) {
  self endon(#"death_or_disconnect");
  room.player = self;
  function_241d85333be1a0d8(1);
  self playsoundevent(%"hash_4c5c6971eaf5201");
  var_5b155d07f926bf72 = 2;
  function_b88604d878c3f65f(room, time, var_5b155d07f926bf72);
  pbgpostfxbundlestart(self, %"cer_zm_topaz_sam_teleport");
  self playsoundevent(%"hash_6cfdfc1554d0b4a3");
  wait var_5b155d07f926bf72;
  hud_util::fade_out(0.5, "white");
  pbgpostfxbundleend(self, %"cer_zm_topaz_sam_teleport");
  function_49271b9f192f91af(1);
  wait 1;
  function_241d85333be1a0d8(0);
  room.player = undefined;
}

function private function_b88604d878c3f65f(room, time, var_5b155d07f926bf72) {
  room endon(#"hash_6af4da4bf85e432f");
  self endon(#"death_or_disconnect");
  start_time = gettime();
  played = function_62fb0f329a6049d5(room);

  if(played) {
    elapsed_time = gettime() - start_time;
    remaining_time = time - int(elapsed_time * 0.001);
    wait_time = max(remaining_time + var_5b155d07f926bf72, var_5b155d07f926bf72);
    wait wait_time;
    return;
  }

  wait time - var_5b155d07f926bf72;
}

function private function_aac21b520ad82c51(var_8473f30fa3f8a348 = 1, var_79aebce64a2c1ae4 = 1, var_8c9e277ebb899529 = 0) {
  self setscriptablepartstate(#"jump_effects", #"impact_med");
  zm_quest::function_835556fe63cd2edd(self.origin, 256, 0, 1, var_8473f30fa3f8a348, var_79aebce64a2c1ae4, var_8c9e277ebb899529, 0);
}

function private function_7a9d3f3b4a49e7b8() {
  players = getplayersinradius(self.origin, 64);

  if(players.size == 0) {
    return;
  }

  if(players.size == 1 && players[0] == self) {
    return;
  }

  players = arrayremove(players, self);

  foreach(player in players) {
    player utility::knockback_flat((0, randomfloat(360), 0), 1200);
  }
}

function private function_9641a074298de689() {
  function_db6385f2e2e3db29();
  inventory_utility::takegunlessweapon();
  val::reset(#"hash_46ccd37542b93aee", "weapon");
  val::reset(#"hash_46ccd37542b93aee", "freezecontrols");
  val::reset(#"hash_46ccd37542b93aee", "ignore_playable_area_check");
  val::reset(#"hash_46ccd37542b93aee", "crouch");
  val::reset(#"hash_46ccd37542b93aee", "prone");
}

function private function_446fceff58281321() {
  function_fa3f9d60ebae7f50();
}

function private function_fa3f9d60ebae7f50() {
  val::reset_all(#"hash_46ccd37542b93aee");
}

function private function_db6385f2e2e3db29() {
  self.disable_third_person_toggle = undefined;
  player_utility::function_c14762bb6e0b4edb(self);

  if(!self.var_80b47a6852268227) {
    return;
  }

  self notify(#"zm_down_toggle");
  self.var_80b47a6852268227 = undefined;
}

function function_b938ebbbff3b0b39(objects, var_8c4f696b34c85c19 = 0) {
  objects = arrayrandomize(objects);

  foreach(object in objects) {
    if(object.in_use) {
      continue;
    }

    if(var_8c4f696b34c85c19) {
      if(!isDefined(object.zone)) {
        object.zone = zone_manager::function_90e5c3e2272b0130(object.origin);
      }

      if(!object.zone.is_enabled) {
        continue;
      }
    }

    object.in_use = 1;
    return object;
  }
}

function private function_c5cf411876d55854(destination) {
  destination waittill(#"hash_24d02f19befb76ac");
  self.in_use = 0;
}

function private function_bfc2a75b61244a9b(time) {
  self endon(#"death_or_disconnect");
  hud_util::fade_out(time, "white");
  pbgpostfxbundleend(self, %"cer_zm_topaz_sam_teleport");
}

function function_241d85333be1a0d8(state) {
  self sethidenameplate(state);
  self function_66dc8b6ae969f66d(state);
  self function_5b3d07ad769e8d62(state);

  if(state == 1) {
    self setsoundsubmix("sat_zm_locust_mute_tyr_vo");
  } else {
    self clearsoundsubmix("sat_zm_locust_mute_tyr_vo");
  }

  self.var_d125c0ff0fff3d7b = state;
}

function private function_a901738d82b58ff3(destination, var_d3823b80b1397854) {
  level endon(#"game_ended");
  self endon(#"hash_f54f0bf69da2a1ec");
  self waittill(#"disconnect");

  if(!isstruct(var_d3823b80b1397854)) {
    deactivateworldevent("we_tube_activate_" + var_d3823b80b1397854.script_int);
  }

  function_af8345218d143fe7(self, destination);
}

function private function_382e0313c97fd3ab(player) {
  if(!arraycontains(level.var_8fe3af26d8a02f6e.players, player)) {
    level.var_8fe3af26d8a02f6e.players[level.var_8fe3af26d8a02f6e.players.size] = player;
  }

  if(level.var_8fe3af26d8a02f6e.players.size == 1 && !utility::flag("rej_is_busy")) {
    utility::flag_set("rej_is_busy");
  }

  var_dc4fa75655c6106d = utility::get_alive_players();
  var_dc4fa75655c6106d = arrayremove(var_dc4fa75655c6106d, level.var_8fe3af26d8a02f6e.players);
  level.var_8fe3af26d8a02f6e.players = function_5713d46873b29625(level.var_8fe3af26d8a02f6e.players);
  terminal = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7a3714875e632df");
  terminal.var_324f47f53056948 = var_dc4fa75655c6106d;
}

function private function_af8345218d143fe7(player, destination) {
  if(player) {
    level.var_8fe3af26d8a02f6e.players = arrayremove(level.var_8fe3af26d8a02f6e.players, player);
  } else {
    level.var_8fe3af26d8a02f6e.players = function_5713d46873b29625(level.var_8fe3af26d8a02f6e.players);
  }

  var_dc4fa75655c6106d = utility::get_alive_players();
  var_dc4fa75655c6106d = arrayremove(var_dc4fa75655c6106d, level.var_8fe3af26d8a02f6e.players);
  terminal = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7a3714875e632df");
  terminal.var_324f47f53056948 = var_dc4fa75655c6106d;

  if(level.var_8fe3af26d8a02f6e.players.size == 0 && utility::flag("rej_is_busy")) {
    utility::flag_clear("rej_is_busy");
  }

  destination notify(#"hash_24d02f19befb76ac");
}

function function_bd49eada343b664e() {
  return utility::flag("rej_is_busy");
}

function function_e27acb77a788e767() {
  return level.var_8fe3af26d8a02f6e.players;
}

function private function_62fb0f329a6049d5(room, var_19c985d92d0cb925, hero, forced = 0) {
  level endon(#"zm_game_over");
  self endon(#"disconnect");

  if(overlord::function_dce0a14273dfa0a8()) {
    return false;
  }

  foreach(flag in level.var_bbe2ae9963c25f75) {
    if(utility::flag(flag)) {
      return false;
    }
  }

  if(!isDefined(var_19c985d92d0cb925)) {
    var_1295c7593ecd25a3 = getdvarint(@ "hash_8cfef0dcd7cf8ac1", 0);

    if(var_1295c7593ecd25a3 > 0) {
      var_19c985d92d0cb925 = var_1295c7593ecd25a3 - 1;
      forced = 1;
    }
  }

  if(!isDefined(hero)) {
    var_6b99dec6ecdf6c38 = getdvarint(@ "hash_e372274a6bcf3212", 0);

    if(var_6b99dec6ecdf6c38 > 0) {
      keys = getarraykeys(room.dialogues.data);
      keys = arraysort(keys);
      hero = keys[var_6b99dec6ecdf6c38 - 1];
      forced = 1;
    }
  }

  if(!forced) {
    forced = getdvarint(@ "hash_e53420f91b4c3c9", 0);
  }

  if(!isDefined(hero)) {
    hero = zm_vo::function_470ff6ad4f437db1();
  }

  if(!forced) {
    if(!isDefined(hero)) {
      return false;
    }

    if(!utility::percent_chance(60)) {
      return false;
    }

    if(arraycontains(room.dialogues.played, hero)) {
      return false;
    }
  }

  if(!isDefined(hero)) {
    return false;
  }

  var_eec95fe3ef2610e9 = room.dialogues.data[hero];

  if(!isDefined(var_19c985d92d0cb925)) {
    var_19c985d92d0cb925 = randomint(var_eec95fe3ef2610e9.size);
  }

  if(!forced) {
    room.dialogues.played[room.dialogues.played.size] = hero;
  }

  lines = var_eec95fe3ef2610e9[var_19c985d92d0cb925];

  if(lines.size == 0) {
    return false;
  }

  self.var_324f47f53056948 = self;
  overlord::function_724ca7b94bf1fb66(1);

  foreach(dialogue in lines) {
    dialogue::say_dialogue(dialogue);

    if(!isalive(self)) {
      break;
    }
  }

  overlord::function_724ca7b94bf1fb66(0);
  self.var_324f47f53056948 = undefined;
  return true;
}

function private function_6a5f27c4cf34c3bf(room) {
  data = [];
  data["carver"] = [["dx_zm_ltsr_tesr_ward_tsrbmcarva1ln1", "dx_zm_ltsr_tesr_carv_tsrbmcarva1ln2"], ["dx_zm_ltsr_tesr_detw_tsrbmcarva2ln1", undefined, "dx_zm_ltsr_tesr_carv_tsrbmcarva2ln3"], ["dx_zm_ltsr_tesr_carv_tsrbmcarva3"]];
  data["grey"] = [["dx_zm_ltsr_tesr_grey_tsrbmgreya1ln1", "dx_zm_ltsr_tesr_ward_tsrbmgreya1ln2"], ["dx_zm_ltsr_tesr_grey_tsrbmgreya2ln1", "dx_zm_ltsr_tesr_ssrh_tsrbmgreya2ln2"], ["dx_zm_ltsr_tesr_grey_tsrbmgreya3"]];
  data["maya"] = [["dx_zm_ltsr_tesr_maya_tsrbmmayaa1ln1", "dx_zm_ltsr_tesr_ward_tsrbmmayaa1ln2"], ["dx_zm_ltsr_tesr_maya_tsrbmmayaa2ln1", "dx_zm_ltsr_tesr_ssfh_tsrbmmayaa2ln2"], ["dx_zm_ltsr_tesr_maya_tsrbmmayaa3"]];
  data["weaver"] = [["dx_zm_ltsr_tesr_ward_tsrbmweava1ln1", "dx_zm_ltsr_tesr_weav_tsrbmweava1ln2"], ["dx_zm_ltsr_tesr_detw_tsrbmweava2ln1", "dx_zm_ltsr_tesr_weav_tsrbmweava2ln2"], ["dx_zm_ltsr_tesr_weav_tsrbmweava3"]];
  data["dempsey"] = [["dx_zm_ltsr_tesr_ward_tsrbmambra1ln1", "dx_zm_ltsr_tesr_ambr_tsrbmambra1ln2"], ["dx_zm_ltsr_tesr_ssfh_tsrbmambra2ln1", "dx_zm_ltsr_tesr_ambr_tsrbmambra2ln2"], ["dx_zm_ltsr_tesr_ambr_tsrbmambra3"]];
  data["nikolai"] = [["dx_zm_ltsr_tesr_mgnt_tsrbmmgnta1ln1", "dx_zm_ltsr_tesr_ward_tsrbmmgnta1ln2"], ["dx_zm_ltsr_tesr_ssrh_tsrbmmgnta2ln1", "dx_zm_ltsr_tesr_mgnt_tsrbmmgnta2ln2"], ["dx_zm_ltsr_tesr_mgnt_tsrbmmgnta3"]];
  data["richtofen"] = [["dx_zm_ltsr_tesr_ward_tsrbmprpla1ln1", "dx_zm_ltsr_tesr_prpl_tsrbmprpla1ln2"], ["dx_zm_ltsr_tesr_prpl_tsrbmprpla2ln1", "dx_zm_ltsr_tesr_detw_tsrbmprpla2ln2", undefined], ["dx_zm_ltsr_tesr_prpl_tsrbmprpla3"]];
  data["takeo"] = [["dx_zm_ltsr_tesr_ward_tsrbmscara1ln1", "dx_zm_ltsr_tesr_scar_tsrbmscara1ln2"], ["dx_zm_ltsr_tesr_scar_tsrbmscara2ln1", "dx_zm_ltsr_tesr_detw_tsrbmscara2ln2", "dx_zm_ltsr_tesr_lvtw_tsrbmscara2ln3"], ["dx_zm_ltsr_tesr_scar_tsrbmscara3"]];
  room.dialogues = {
    #data: data, #played: []
  };
}

function private function_3245600122d2a135(room) {
  data = [];
  data["carver"] = [["dx_zm_ltsr_tesr_ward_tsrmtcarva1ln1", "dx_zm_ltsr_tesr_carv_tsrmtcarva1ln2"], ["dx_zm_ltsr_tesr_carv_tsrmtcarva2ln1", "dx_zm_ltsr_tesr_detw_tsrmtcarva2ln2"], ["dx_zm_ltsr_tesr_carv_tsrmtcarva3"]];
  data["grey"] = [["dx_zm_ltsr_tesr_ward_tsrmtgreya1ln1", "dx_zm_ltsr_tesr_grey_tsrmtgreya1ln2"], ["dx_zm_ltsr_tesr_ssrh_tsrmtgreya2ln1", "dx_zm_ltsr_tesr_grey_tsrmtgreya2ln2"], ["dx_zm_ltsr_tesr_grey_tsrmtgreya3"]];
  data["maya"] = [["dx_zm_ltsr_tesr_maya_tsrmtmayaa1ln1", "dx_zm_ltsr_tesr_ward_tsrmtmayaa1ln2"], ["dx_zm_ltsr_tesr_maya_tsrmtmayaa2ln1", "dx_zm_ltsr_tesr_ssfh_tsrmtmayaa2ln2"], ["dx_zm_ltsr_tesr_maya_tsrmtmayaa3"]];
  data["weaver"] = [["dx_zm_ltsr_tesr_weav_tsrmtweava1ln1", "dx_zm_ltsr_tesr_ward_tsrmtweava1ln2"], ["dx_zm_ltsr_tesr_weav_tsrmtweava2ln1", "dx_zm_ltsr_tesr_lvtw_tsrmtweava2ln2", "dx_zm_ltsr_tesr_detw_tsrmtweava2ln3"], ["dx_zm_ltsr_tesr_weav_tsrmtweava3"]];
  data["dempsey"] = [["dx_zm_ltsr_tesr_ambr_tsrmtambra1ln1", "dx_zm_ltsr_tesr_ward_tsrmtambra1ln2"], ["dx_zm_ltsr_tesr_ssfh_tsrmtambra2ln1", "dx_zm_ltsr_tesr_ambr_tsrmtambra2ln2"], ["dx_zm_ltsr_tesr_ambr_tsrmtambra3"]];
  data["nikolai"] = [["dx_zm_ltsr_tesr_ward_tsrmtmgnta1ln1", "dx_zm_ltsr_tesr_mgnt_tsrmtmgnta1ln2"], ["dx_zm_ltsr_tesr_mgnt_tsrmtmgnta2ln1", "dx_zm_ltsr_tesr_ssrh_tsrmtmgnta2ln2"], ["dx_zm_ltsr_tesr_mgnt_tsrmtmgnta3"]];
  data["richtofen"] = [["dx_zm_ltsr_tesr_prpl_tsrmtprpla1ln1", "dx_zm_ltsr_tesr_ward_tsrmtprpla1ln2"], ["dx_zm_ltsr_tesr_lvtw_tsrmtprpla2ln1", "dx_zm_ltsr_tesr_prpl_tsrmtprpla2ln2"], ["dx_zm_ltsr_tesr_prpl_tsrmtprpla3"]];
  data["takeo"] = [["dx_zm_ltsr_tesr_ward_tsrmtscara1ln1", "dx_zm_ltsr_tesr_scar_tsrmtscara1ln2"], ["dx_zm_ltsr_tesr_psor_tsrmtscara2ln1", "dx_zm_ltsr_tesr_scar_tsrmtscara2ln2"], ["dx_zm_ltsr_tesr_scar_tsrmtscara3"]];
  room.dialogues = {
    #data: data, #played: []
  };
}

function private function_ea053ade25d2659e(room) {
  data = [];
  data["carver"] = [["dx_zm_ltsr_tesr_ward_tsrcrcarva1ln1", "dx_zm_ltsr_tesr_carv_tsrcrcarva1ln2"], [undefined], ["dx_zm_ltsr_tesr_carv_tsrcrcarva3"]];
  data["grey"] = [[undefined], ["dx_zm_ltsr_tesr_grey_tsrcrgreya2"], ["dx_zm_ltsr_tesr_grey_tsrcrgreya3"]];
  data["maya"] = [["dx_zm_ltsr_tesr_ward_tsrcrmayaa1ln1", "dx_zm_ltsr_tesr_maya_tsrcrmayaa1ln2"], ["dx_zm_ltsr_tesr_lvtw_tsrcrmayaa2ln1", "dx_zm_ltsr_tesr_maya_tsrcrmayaa2ln2"], ["dx_zm_ltsr_tesr_maya_tsrcrmayaa3"]];
  data["weaver"] = [["dx_zm_ltsr_tesr_ward_tsrcrweava1ln1", "dx_zm_ltsr_tesr_weav_tsrcrweava1ln2"], ["dx_zm_ltsr_tesr_weav_tsrcrweava2ln1", "dx_zm_ltsr_tesr_detw_tsrcrweava2ln2"], ["dx_zm_ltsr_tesr_weav_tsrcrweava3"]];
  data["dempsey"] = [["dx_zm_ltsr_tesr_ward_tsrcrambra1ln1", "dx_zm_ltsr_tesr_ambr_tsrcrambra1ln2"], ["dx_zm_ltsr_tesr_lvtw_tsrcrambra2ln1", "dx_zm_ltsr_tesr_ambr_tsrcrambra2ln2", "dx_zm_ltsr_tesr_detw_tsrcrambra2ln3"], ["dx_zm_ltsr_tesr_ambr_tsrcrambra3"]];
  data["nikolai"] = [["dx_zm_ltsr_tesr_ward_tsrcrmgnta1ln1", "dx_zm_ltsr_tesr_mgnt_tsrcrmgnta1ln2"], ["dx_zm_ltsr_tesr_mgnt_tsrcrmgnta2"], ["dx_zm_ltsr_tesr_mgnt_tsrcrmgnta3"]];
  data["richtofen"] = [["dx_zm_ltsr_tesr_ward_tsrcrprpla1ln1", "dx_zm_ltsr_tesr_prpl_tsrcrprpla1ln2", "dx_zm_ltsr_tesr_ward_tsrcrprpla1ln3"], ["dx_zm_ltsr_tesr_prpl_tsrcrprpla2ln1", "dx_zm_ltsr_tesr_sslo_tsrcrprpla2ln2"], ["dx_zm_ltsr_tesr_prpl_tsrcrprpla3"]];
  data["takeo"] = [["dx_zm_ltsr_tesr_scar_tsrcrscara1ln1", "dx_zm_ltsr_tesr_ward_tsrcrscara1ln2"], ["dx_zm_ltsr_tesr_scar_tsrcrscara2ln1", "dx_zm_ltsr_tesr_detw_tsrcrscara2ln2", "dx_zm_ltsr_tesr_scar_tsrcrscara2ln3"], ["dx_zm_ltsr_tesr_scar_tsrcrscara3"]];
  room.dialogues = {
    #data: data, #played: []
  };
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  setdevdvarifuninitialized(@ "hash_e53420f91b4c3c9", 0, 0, 1);
  setdevdvarifuninitialized(@ "hash_8cfef0dcd7cf8ac1", 0, 0, 3);
  setdevdvarifuninitialized(@ "hash_e372274a6bcf3212", 0, 0, 8);
  devgui::function_9082edeb5db93280("<dev string:xc7>");
  var_a9a0274d8d7eeabe = ["<dev string:xec>", "<dev string:xf5>", "<dev string:xfb>"];

  for(i = 0; i < level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b.size; i++) {
    room = level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b[i];
    room_name = var_a9a0274d8d7eeabe[room.script_index - 1];
    devgui::function_cd4e263c1f3018ae("<dev string:x104>" + room_name + "<dev string:x110>", "<dev string:x116>" + i, &function_fd1b9037a9486b8b);
    devgui::function_cd4e263c1f3018ae("<dev string:x104>" + room_name + "<dev string:x126>", "<dev string:x12f>" + i, &function_19370230a5633071);

    foreach(key, val in level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b[i].dialogues.data) {
      foreach(idx, alt in val) {
        devgui::function_cd4e263c1f3018ae("<dev string:x140>" + room_name + "<dev string:x14f>" + key + "<dev string:x14f>" + idx + 1, "<dev string:x151>" + i + "<dev string:x164>" + key + "<dev string:x164>" + idx, &function_546b029907402628);
      }
    }
  }

  devgui::function_581b7f2e243b8ae4("<dev string:x166>", @ "hash_8cfef0dcd7cf8ac1");
  devgui::function_581b7f2e243b8ae4("<dev string:x17d>", @ "hash_e372274a6bcf3212");
  devgui::function_eaac4ba4b3caf621("<dev string:x195>", @ "hash_e53420f91b4c3c9");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b1>", "<dev string:x1c5>", &function_5041e3785da53a07);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d6>", "<dev string:x1e5>", &function_2744b580ba622c0e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f4>", "<dev string:x206>", &function_f555955867537180);
  devgui::function_77df7fe7dd273e10();
}

function private function_fd1b9037a9486b8b(args) {
  level.player thread function_6608371ef472e561(int(args[0]));
}

function private function_19370230a5633071(args) {
  contents = trace::create_character_contents();
  trace = namespace_e495dd30b8e3f508::function_b478c8317b58c808(level.player, getaiarray(), contents);

  if(trace["<dev string:x217>"] && isPlayer(trace["<dev string:x217>"])) {
    trace["<dev string:x217>"] thread function_6608371ef472e561(int(args[0]));
  }
}

function private function_6608371ef472e561(index) {
  destination = level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b[index];
  function_382e0313c97fd3ab(self);
  var_e72cf1b6faed92d6 = function_b938ebbbff3b0b39(level.var_8fe3af26d8a02f6e.var_3a542af1ed1de2be, 1);
  var_e72cf1b6faed92d6 thread function_c5cf411876d55854(destination);
  function_6b4a863987e3a49(destination.origin, vectortoangles(destination.origin - self.origin));
  function_5e6fbf9ef5db2557(destination.origin, 0, destination.angles, 1);
  destination.player = self;
  played = function_62fb0f329a6049d5(destination);

  while(!self meleeButtonPressed()) {
    waitframe();
  }

  destination.player = undefined;
  function_6b4a863987e3a49(var_e72cf1b6faed92d6.origin + (0, 0, var_e72cf1b6faed92d6.script_int), vectortoangles(var_e72cf1b6faed92d6.origin - self.origin));
  function_5e6fbf9ef5db2557(var_e72cf1b6faed92d6.origin, var_e72cf1b6faed92d6.script_int, var_e72cf1b6faed92d6.angles, 0);
  function_af8345218d143fe7(self, destination);
}

function private function_5041e3785da53a07(args) {
  level thread function_299be440a465c91e();
}

function private function_299be440a465c91e() {
  if(utility::flag("<dev string:x1c5>")) {
    level.player.var_eacd55755a8320e8 notify(#"movedone");
    level.player function_446fceff58281321();
    level.player.var_eacd55755a8320e8 thread utility::function_439f7faeb95d2028(level.framedurationseconds);
    utility::flag_clear("<dev string:x1c5>");
    return;
  } else {
    utility::flag_set("<dev string:x1c5>");
  }

  level.player function_49271b9f192f91af(1);
  level.player function_c52f914088fc2a7f(level.player.origin, level.player getplayerangles());
  level.player.var_eacd55755a8320e8 = level.player utility::spawn_tag_origin(level.player.origin, level.player getplayerangles());
  actor = level.player function_9b26b9212e8a24b(level.player.var_eacd55755a8320e8.origin, level.player.var_eacd55755a8320e8.angles);
  level.player thread function_835dff1a0b6f91e8(actor);
}

function private function_2744b580ba622c0e(params) {
  players = level.players;

  if(players.size > 1) {
    players = arrayremove(players, level.player);
    player = function_47c86977a18df38b(players, level.player.origin);
  } else {
    player = players[0];
  }

  player thread function_aac21b520ad82c51();
}

function private function_f555955867537180(params) {
  level.player thread function_eb0bfcc2efad6dbb();
}

function private function_eb0bfcc2efad6dbb() {
  function_db4902451e1e6733(5);
  hud_util::fade_in(1, "<dev string:x21e>");
  function_9641a074298de689();
  function_446fceff58281321();
}

function private function_546b029907402628(params) {
  var_b141b32b20e43325 = int(params[0]);
  key = params[1];
  alt = int(params[2]);
  room = level.var_8fe3af26d8a02f6e.var_b705fc2219a6bf9b[var_b141b32b20e43325];
  level.player function_62fb0f329a6049d5(room, alt, key, 1);
}

# /