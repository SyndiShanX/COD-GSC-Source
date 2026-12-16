/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38641523154d0560.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using scripts\mp\interaction.gsc;
#using script_2be847b34eb86a93;
#using scripts\mp\br\gametypes\br_map_quest.gsc;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\poi;

#namespace br_cradle_portal;

function private autoexec __init__system__() {
  system::register(#"br_cradle_portal", #"br_map_quest", &pre_main, undefined);
}

function private pre_main() {
  quest = {
    #on_game_ended: &on_game_ended, #var_8ab8c8cd0330d540: &function_8ab8c8cd0330d540, #on_infil: &on_infil, #on_init: &on_init, #name: "cradle_portal"};
  br_map_quest::register(quest);
}

function on_init() {
  function_92adcbd5e1bc49a7();
  var_af83aee3a5a7e2de = level.var_1c746e400b6a4fcb;
  var_a9b9c73b390e6906 = strtok(br_map_quest::get_setting("portal_destination_ignored_poi"), " ");
  var_b9f8c75c0d2fdce6 = [];

  foreach(var_5206056d06c72ff, poiname in var_af83aee3a5a7e2de) {
    if(!arraycontains(var_a9b9c73b390e6906, poiname)) {
      var_b9f8c75c0d2fdce6[var_5206056d06c72ff] = poiname;
    }
  }

  var_a56e1650b43140be = level.poi_regions;
  var_7c9add284d8bd094 = [];

  foreach(var_877b44f2110697ce, regionid in var_a56e1650b43140be) {
    if(var_b9f8c75c0d2fdce6[regionid]) {
      var_7c9add284d8bd094[var_7c9add284d8bd094.size] = var_877b44f2110697ce;
    }
  }

  self.var_da44d0665e859fd3 = var_7c9add284d8bd094;
  self.var_ace775178450f991 = utility::getStructArray("cradle_portal", "targetname");
  self.var_793f93bbb93e87df = [];

  foreach(portal in self.var_ace775178450f991) {
    if(!isDefined(self.var_793f93bbb93e87df[portal.script_noteworthy ?? "default"])) {
      self.var_793f93bbb93e87df[portal.script_noteworthy ?? "default"] = [];
    }

    self.var_793f93bbb93e87df[portal.script_noteworthy ?? "default"][self.var_793f93bbb93e87df[portal.script_noteworthy ?? "default"].size] = portal;
  }

  level._effect["vfx_sat_gameplay_character_spawn_fjord_cracks_smoke"] = loadfxasset("vfx_sat_gameplay_character_spawn_fjord_cracks_smoke");
  level._effect["vfx_sat_gameplay_character_spawn_fjord_cracks_screen_smoke"] = loadfxasset("vfx_sat_gameplay_character_spawn_fjord_cracks_screen_smoke");

  debug_init();
}

function on_infil() {
  thread function_86a9c40e40a5a0c1();
}

function function_8ab8c8cd0330d540() {
  function_fb067cbae38328a0();
}

function on_game_ended() {
  function_465ea2a8ef0c8d3d();
}

function function_92adcbd5e1bc49a7() {
  var_a4e5415e0b3d3f7f = getscriptbundlenames("cradleportalsettings");
  var_e03a2ccf8f922b58 = "";

  if(var_a4e5415e0b3d3f7f[0] && var_a4e5415e0b3d3f7f.size == 1) {
    cradleportalsettings = getscriptbundle(var_a4e5415e0b3d3f7f[0]);

    foreach(var_d1b7f5fb27e6ca34 in cradleportalsettings.var_1e5c3e58c08eda25) {
      var_e03a2ccf8f922b58 += var_d1b7f5fb27e6ca34.var_40b8e418f3f57eef + " ";
    }
  } else if(var_a4e5415e0b3d3f7f.size > 1) {
    throw ("Too many cradleportalsettings assets loaded for the map. Need only 1.");
  }

  br_map_quest::add_setting("portal_spawn_chance", cradleportalsettings.spawnchance ?? 100);
  br_map_quest::add_setting("portal_spawn_cooldown", cradleportalsettings.var_fba0c0a7b3a836aa ?? 60);
  br_map_quest::add_setting("portal_open_duration", cradleportalsettings.var_88d45c4c9e41bd94 ?? 60);
  br_map_quest::add_setting("teleport_height", cradleportalsettings.teleportheight ?? 10000);
  br_map_quest::add_setting("teleport_offset_radius", cradleportalsettings.teleportoffset ?? 1024);
  br_map_quest::add_setting("portal_safe_radius_from_gas", cradleportalsettings.saferadius ?? 1000);
  br_map_quest::add_setting("max_portals_per_location", cradleportalsettings.var_8fa8038e007cae2 ?? 3);
  br_map_quest::add_setting("max_clusters", cradleportalsettings.var_acdac4c5b877e60d ?? 4);
  br_map_quest::add_setting("portal_destination_ignored_poi", var_e03a2ccf8f922b58);
  br_map_quest::add_setting("circle_index_to_stop_spawn", cradleportalsettings.var_e74c6bd45c938962 ?? 0);
  br_map_quest::add_setting("challenge_name", cradleportalsettings.challengename ?? "");
}

function private function_86a9c40e40a5a0c1() {
  level endon(#"game_ended");
  self endon(#"hash_a8689c0975c653b");
  var_12367bc49adc2160 = br_map_quest::get_setting("portal_spawn_cooldown");
  var_a809043ab8fa6a5e = br_map_quest::get_setting("portal_open_duration");
  var_e74c6bd45c938962 = br_map_quest::get_setting("circle_index_to_stop_spawn");

  if(var_e74c6bd45c938962 > 0) {
    thread function_242bfa82a6506101(var_e74c6bd45c938962);
  }

  while(true) {
    if(!function_da517e5f1f2d869()) {
      wait var_12367bc49adc2160;
      continue;
    }

    function_29ece19eca0e2b20();
    wait var_a809043ab8fa6a5e;
    function_6a395a32953d394f("lifetime_expired");
    wait 8;
  }
}

function private function_242bfa82a6506101(var_e74c6bd45c938962) {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"br_circle_set");

    if(level.br_circle.circleindex + 1 >= var_e74c6bd45c938962) {
      self notify(#"hash_a8689c0975c653b");
      function_6a395a32953d394f("circle_limit_reached");
      wait 8;
      break;
    }
  }
}

function private function_da517e5f1f2d869() {
  var_ad2ef8bfffb4acd6 = br_map_quest::get_setting("portal_spawn_chance");
  return utility::percent_chance(var_ad2ef8bfffb4acd6);
}

function private function_29ece19eca0e2b20() {
  self.var_f3c69ef01eafd0f8 = [];
  var_11649d6c80a3623c = function_adc65caff9383ee6(self.var_793f93bbb93e87df);

  foreach(cluster in var_11649d6c80a3623c) {
    var_de8232fbf2727d56 = function_5ba51521467ef1b0(cluster);

    foreach(location in var_de8232fbf2727d56) {
      var_5ab6ec7cd4c94623 = function_f2f6be4c37d54813(location);
      self.var_f3c69ef01eafd0f8[self.var_f3c69ef01eafd0f8.size] = var_5ab6ec7cd4c94623;
    }
  }
}

function private function_ffb9e3bc871b030(var_a38bf2415d04e936) {
  if(!isDefined(var_a38bf2415d04e936)) {
    return "br_cradle_portal";
  }

  return float(var_a38bf2415d04e936) < 1 ? "br_cradle_portal_01" : "br_cradle_portal";
}

function function_f2f6be4c37d54813(location) {
  payload = location.script_parameters ? function_67b78af3c33ac9a8(location.script_parameters) : undefined;
  var_1337e776b5b4a188 = function_ffb9e3bc871b030(location.script_parameters);
  var_5ab6ec7cd4c94623 = spawnscriptable(var_1337e776b5b4a188, location.origin, location.angles, undefined, payload);
  var_5ab6ec7cd4c94623.interact = interaction::function_2558ae94964fd952(var_5ab6ec7cd4c94623, &function_6b2c4365e54ecb49, undefined, undefined, &function_7a1725749ec14700);
  var_5ab6ec7cd4c94623.var_6b6c38a031407a0b = location.destination;
  var_5ab6ec7cd4c94623.var_10b9084ea4abc3ce = 0;
  var_5ab6ec7cd4c94623.var_938fe585e6edb71d = gettime();
  var_5ab6ec7cd4c94623.var_ceb2afe107018d39 = spawn("noent_volume_trigger_radius", location.origin + (0, 0, -150), 0, 300, 300);
  var_5ab6ec7cd4c94623.var_ceb2afe107018d39.destination = location.destination;
  trigger::makeenterexittrigger(var_5ab6ec7cd4c94623.var_ceb2afe107018d39, &function_19ff9710536ac710, &function_41a2c14022a0942e, undefined, undefined, &function_4b8d3dca87a81d0);
  var_5ab6ec7cd4c94623.var_777cfeb1e4d9ce08 = spawn("noent_volume_trigger_radius", location.origin + (0, 0, -150), 0, 500, 300);
  trigger::makeenterexittrigger(var_5ab6ec7cd4c94623.var_777cfeb1e4d9ce08, undefined, &function_1a24a1e8e173fd61, undefined, undefined, &function_4b8d3dca87a81d0);
  return var_5ab6ec7cd4c94623;
}

function private function_7a1725749ec14700(portal, player) {
  currentweapon = player getcurrentweapon();

  if(weapon::iskillstreakweapon(currentweapon) || player::function_ab853a75bb4247a9(player) || player function_5616aa6e4686fae5() || player isthrowinggrenade()) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"mp_br_ingame/fjord_crack_interact", #type: "HINT_BUTTON"};
}

function private function_41a2c14022a0942e(player, trigger) {
  if(!player isskydiving()) {
    player stopcinematicforplayer(1, 1);
  }
}

function private function_19ff9710536ac710(player, trigger) {
  player predictstreamposuntilcleared(trigger.destination.origin);
  player preloadcinematicforplayer("sat_virgo_cradle_wormhole_transition");
  player.var_78b9d344352268d2 = 1;
}

function private function_1a24a1e8e173fd61(player, trigger) {
  if(player.var_78b9d344352268d2) {
    waitframe();
    player clearpredictedstreampos();
    player.var_78b9d344352268d2 = undefined;
  }
}

function private function_4b8d3dca87a81d0(var_11bf9622e9646279, trigger, payload) {
  return !isPlayer(var_11bf9622e9646279);
}

function private function_6a395a32953d394f(var_e62d1e8a4f697362) {
  foreach(portal in self.var_f3c69ef01eafd0f8) {
    if(portal) {
      portal thread function_1b5949d3c0906eb6(var_e62d1e8a4f697362);
    }
  }
}

function function_1b5949d3c0906eb6(var_e62d1e8a4f697362) {
  var_7237854e3be197ca = self.var_17cd33f8854a75a;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  self.var_17cd33f8854a75a = 1;
  function_eb9ac4e8abf56d19(var_e62d1e8a4f697362);
  self setscriptablepartstate("base", "closeAnticipation");
  wait 8;
  var_bf766119db607f78 = getplayersinradius(self.var_ceb2afe107018d39.origin, 300, 300);

  foreach(player in var_bf766119db607f78) {
    player stopcinematicforplayer(1, 1);
  }

  self.var_ceb2afe107018d39 delete();
  self.var_777cfeb1e4d9ce08 delete();
  self freescriptable();
}

function private function_eb9ac4e8abf56d19(var_e62d1e8a4f697362 = "unknown") {
  var_938fe585e6edb71d = self.var_938fe585e6edb71d ?? 0;
  var_2baa6a66d5206de2 = utility::function_6f5d2e1f1ff70482(gettime() - var_938fe585e6edb71d);
  dlog_recordevent("dlog_event_br_sierra_fjord_cracks_portal_closed", ["teleport_destination_poi_name", self.var_6b6c38a031407a0b.poiname ?? "unknown", "portal_origin_x", self.origin[0] ?? 0, "portal_origin_y", self.origin[1] ?? 0, "portal_origin_z", self.origin[2] ?? 0, "total_player_entered", self.var_10b9084ea4abc3ce ?? 0, "opened_timestamp", var_938fe585e6edb71d, "open_duration", var_2baa6a66d5206de2 ?? 0, "closing_reason", var_e62d1e8a4f697362]);
}

function private function_465ea2a8ef0c8d3d() {
  foreach(portal in self.var_f3c69ef01eafd0f8) {
    if(portal) {
      portal function_eb9ac4e8abf56d19("game_ended");
    }
  }
}

function private function_5ba51521467ef1b0(var_9c19f5f664ff9b33) {
  var_91d1499c80900333 = arrayrandomize(var_9c19f5f664ff9b33);
  saferadius = br_map_quest::get_setting("portal_safe_radius_from_gas");
  var_8fa8038e007cae2 = br_map_quest::get_setting("max_portals_per_location");
  validlocations = [];

  foreach(location in var_91d1499c80900333) {
    destination = function_436ee6bb62e5ed0b();

    if(destination && function_27bec4e854276bd7(location.origin, saferadius)) {
      location.destination = destination;
      validlocations[validlocations.size] = location;

      if(validlocations.size == var_8fa8038e007cae2) {
        break;
      }
    }
  }

  return validlocations;
}

function private function_adc65caff9383ee6(var_db6d700eb508e845) {
  var_75f2524eb447084d = getarraykeys(var_db6d700eb508e845);
  var_cb0c65438eb2b762 = arrayrandomize(var_75f2524eb447084d);
  saferadius = br_map_quest::get_setting("portal_safe_radius_from_gas");
  var_acdac4c5b877e60d = br_map_quest::get_setting("max_clusters");
  validlocations = [];

  foreach(var_2c4600ccaa3fb777 in var_cb0c65438eb2b762) {
    validlocations[validlocations.size] = var_db6d700eb508e845[var_2c4600ccaa3fb777];

    if(validlocations.size == var_acdac4c5b877e60d) {
      break;
    }
  }

  return validlocations;
}

function private function_436ee6bb62e5ed0b() {
  var_91d1499c80900333 = arrayrandomize(self.var_da44d0665e859fd3);
  saferadius = br_map_quest::get_setting("portal_safe_radius_from_gas");

  foreach(location in var_91d1499c80900333) {
    poiorigin = poi::poi_getorigin(location);

    if(function_27bec4e854276bd7(poiorigin, saferadius)) {
      return {
        #poiname: location, #origin: poiorigin
      };
    }
  }
}

function private function_27bec4e854276bd7(location, saferadius) {
  if(!br_circle_util::function_9c40d80155aa568e(location, saferadius)) {
    return false;
  }

  return true;
}

function private function_fb067cbae38328a0() {
  saferadius = br_map_quest::get_setting("portal_safe_radius_from_gas");
  var_2f0435dd15d5647c = [];

  foreach(portal in self.var_f3c69ef01eafd0f8) {
    if(portal && !function_27bec4e854276bd7(portal.var_6b6c38a031407a0b.origin, saferadius)) {
      portal thread function_1b5949d3c0906eb6("gas_nearby");
      var_2f0435dd15d5647c[var_2f0435dd15d5647c.size] = portal;
    }
  }

  foreach(portal in var_2f0435dd15d5647c) {
    self.var_f3c69ef01eafd0f8 = arrayremove(self.var_f3c69ef01eafd0f8, portal);
  }
}

function private function_6b2c4365e54ecb49(player) {
  if(player::function_ab853a75bb4247a9(player) || player function_5616aa6e4686fae5() || player isthrowinggrenade()) {
    return;
  }

  teleportoffset = function_c5e1fd69bdcd3b02();
  self disablescriptableplayeruse(player);
  player val::set("cradle_portal", "gesture", 0);
  player val::set("cradle_portal", "vehicle_use", 0);
  player val::set("cradle_portal", "equipment_secondary", 0);
  function_3fe9741293108956(player, self.var_6b6c38a031407a0b.origin + teleportoffset, (50, 0, 0));
  self.var_10b9084ea4abc3ce += 1;

  if(!isDefined(player)) {
    return;
  }

  player interact_utils::function_6b4911d1597d7dc6(#"hash_2477eed5588e6782");

  if(!isDefined(player.var_39f74f970e298112)) {
    function_a3da5636d8d10d19(player);
    player.var_39f74f970e298112 = 1;
  }

  player dlog_recordplayerevent("dlog_event_br_sierra_fjord_cracks_portal_used", ["teleport_destination_poi_name", self.var_6b6c38a031407a0b.poiname ?? "unknown", "portal_origin_x", self.origin[0] ?? 0, "portal_origin_y", self.origin[1] ?? 0, "portal_origin_z", self.origin[2] ?? 0, "opened_timestamp", self.var_938fe585e6edb71d ?? 0]);

  if(isDefined(self)) {
    self enablescriptableplayeruse(player);
    player interact_utils::function_2589dc899a6731de(#"hash_2477eed5588e6782");
  }

  player val::reset("cradle_portal", "vehicle_use");
  player val::reset("cradle_portal", "gesture");
  player val::reset("cradle_portal", "equipment_secondary");
}

function private function_a3da5636d8d10d19(player) {
  quest = br_map_quest::get_quest("cradle_portal");
  challengename = quest br_map_quest::get_setting("challenge_name");

  if(challengename) {
    challenges::function_37e945722d6497f3(player, challengename, 1, 0);
  }
}

function private function_c5e1fd69bdcd3b02() {
  quest = br_map_quest::get_quest("cradle_portal");
  teleportheight = quest br_map_quest::get_setting("teleport_height");
  var_c8d3bea1a9be8227 = quest br_map_quest::get_setting("teleport_offset_radius");
  randomoffsetx = randomintrange(var_c8d3bea1a9be8227 * -1, var_c8d3bea1a9be8227);
  randomoffsety = randomintrange(var_c8d3bea1a9be8227 * -1, var_c8d3bea1a9be8227);
  return (randomoffsetx, randomoffsety, teleportheight);
}

function private function_3fe9741293108956(player, origin, angles) {
  player endon(#"death_or_disconnect");
  player function_8683380408d3d654(0, 1);
  wait 0.5;
  playFX(utility::getfx("vfx_sat_gameplay_character_spawn_fjord_cracks_smoke"), player.origin);
  playFX(utility::getfx("vfx_sat_gameplay_character_spawn_fjord_cracks_smoke"), origin);
  player setOrigin(origin);
  player setplayerangles(angles);
  player skydive_beginfreefall();
  waitframe();
  playfxontagforclients(utility::getfx("vfx_sat_gameplay_character_spawn_fjord_cracks_screen_smoke"), player, "tag_origin", player);
  wait 1;
  player thread points::doscoreevent(#"hash_8fc58988e4f1e8c4");
}

function private debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>" + "<dev string:x33>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x41>", "<dev string:x5b>", &function_1e576e3f6179943a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x84>", "<dev string:x98>", &function_f87d2343fb9430cf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xba>", "<dev string:xcf>", &function_1fff352e11a732b5, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_1e576e3f6179943a() {
  quest = br_map_quest::get_quest("<dev string:xf3>");

  if(quest.var_f3c69ef01eafd0f8[0]) {
    randomnum = randomint(quest.var_f3c69ef01eafd0f8.size);
    level.players[0] setOrigin(quest.var_f3c69ef01eafd0f8[randomnum].origin + anglesToForward(quest.var_f3c69ef01eafd0f8[randomnum].angles) * 50);
  }
}

function private function_f87d2343fb9430cf() {
  quest = br_map_quest::get_quest("<dev string:xf3>");
  quest function_6a395a32953d394f("<dev string:x101>");
  wait 8;
  quest function_29ece19eca0e2b20();
}

function private function_1fff352e11a732b5() {
  level endon(#"game_ended");
  self endon(#"death");
  color1 = (1, 0, 0);
  color2 = (1, 1, 0);
  quest = br_map_quest::get_quest("<dev string:xf3>");
  saferadius = quest br_map_quest::get_setting("<dev string:x107>");
  teleportheight = quest br_map_quest::get_setting("<dev string:x123>");

  while(true) {
    waitframe();

    foreach(portal in quest.var_f3c69ef01eafd0f8) {
      cylinder(portal.origin + (0, 0, -150), portal.origin + (0, 0, 300), 300, color1);
      cylinder(portal.origin + (0, 0, -150), portal.origin + (0, 0, 300), 500, color2);
      cylinder(portal.var_6b6c38a031407a0b.origin + (0, 0, teleportheight), portal.var_6b6c38a031407a0b.origin + (0, 0, teleportheight + 100), saferadius, (0, 1, 0));
    }
  }
}

# /