/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2cfff77311f25e2.gsc
*********************************************/

#using scripts\mp\common\field_upgrades\field_upgrades_dark_flare.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\common\status_effects\effect_frost.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_wiley_fox.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\content_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_24476bda085913ae;

function private autoexec init() {
  level callback::add("special_round_start", &function_39c330fe4210d14e);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"add_zone", &function_f5d56c71c57dc9b);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"remove_zone", &function_c190990973087ae8);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_c8960e5656177e86", &function_aedcaf921d7a4c6b);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_6bb3b928d432c637", &function_9832a7fb908e4fe);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_f95768c13efc10ab", &function_7aa7c5776ec76360);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_d983e6f4b1564c28", &function_69de141b8cd818f3);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_64cf0da6bfd62ef5", &function_7d4f65bb9faac025);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_b44767d370fe4d46", &function_2c8f99c347b1e4e9);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_7ea365545d40085b", &function_b1bd1edee49ff376);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_b6522670fc51bbbc", &function_24495b723936c85);
  utility::registersharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_324af263976eeeca", &function_5b5fb74cc380d3dc);
  function_261fca0e842c8338();
  level callback::add(#"player_connect", &function_b664fdfa437e046b);

  if(getdvarint(@ "hash_8802468c392734e", 1)) {
    level callback::add("on_ascender_attach", &function_29b9a8cd8c8e2022);
    level callback::add("on_ascender_detach", &function_d8084b609e5aab14);
  }

  debug_init();
}

function private function_261fca0e842c8338() {
  level.var_3144e59dcfe3d281 = {};
  utility::flag_wait("zm_round_spawning_init_data_done");
  level._effect["scrnfx_special_round"] = loadfxasset("vfx_sat_gameplay_zm_camera_special_round_white");
  level._effect["special_round_cam_vfx"] = loadfxasset("vfx_sat_special_round_transition_white_camera");
  var_1c80f67cb1566528 = getnoentvolumearray("blizzard_volume_zone", #targetname);
  var_198213c5c0a8ab27 = ["zone_start_middle": 1, "zone_shipyard_warehouse_2": 0, "zone_shipyard_warehouse": 0, "zone_shipyard_shore": 1, "zone_robot_shoulder": 1, "zone_robot_head": 0, "zone_lighthouse_int_puzzle_3": 1, "zone_lighthouse_int_puzzle": 1, "zone_foundry_factory_control_room": 0, "zone_foundry_factory": 0, "zone_bridge_2": 1, "zone_bridge": 1];
  values = [#"hash_cb8015cc7cc37466": getdvarfloat(@ "hash_c3c5c24031b1a6d5", 0.2), #"hash_d134198c691e465c": getdvarfloat(@ "hash_542e8b4f28e0da4b", 2), #"hash_d460406e7f624f9": getdvarfloat(@ "hash_ecf4a000f428f852", 0.03), #"hash_84b3bdcd6d969fbd": getdvarfloat(@ "hash_86cce3aefad5221a", 0.75), #"hash_5ebcef68a1aead71": getdvarint(@ "hash_6419325db5e21ba7", 0)];
  level.var_3144e59dcfe3d281.var_1c80f67cb1566528 = var_1c80f67cb1566528;
  level.var_3144e59dcfe3d281.var_198213c5c0a8ab27 = var_198213c5c0a8ab27;
  level.var_3144e59dcfe3d281.values = values;
  level.var_3144e59dcfe3d281.var_ed0319f2c15dcf19 = 0;
  function_4ec03f55a3b139c4();
  function_e7e0d0a07c0facbe();
}

function private function_4ec03f55a3b139c4() {
  function_83eb5fd6191c8c0e("ammo_cache", [2, 3, 5], &function_22851968e771debf);
  function_83eb5fd6191c8c0e("arsenal", [1], &function_7e590a38f4b10486);
  function_83eb5fd6191c8c0e("crafting_table", [1, 1, 2], &function_8e4bb64a4c4856ad);
  function_83eb5fd6191c8c0e("magicbox", [1], &function_2032980fc601670c);
  function_83eb5fd6191c8c0e("pack_a_punch", [1], &function_d6051ca0c67d57de);
  function_83eb5fd6191c8c0e("perk_machine", [2, 3, 5], &function_3084024691a6e082);
  function_83eb5fd6191c8c0e("perk_machine_choice", [1], &function_8356d02f91930684);

  if(level.var_3144e59dcfe3d281.values[#"hash_5ebcef68a1aead71"] > 0) {
    level callback::add("on_round_end", &function_8df385fb029de938);
  }
}

function private function_e7e0d0a07c0facbe() {
  function_e10ea0589d57b570(#"hash_d0449759a6f29541", #"hash_f2bd36f485ab1cbd", 60);
}

function private function_e10ea0589d57b570(key, var_d9a98ad3b14f016a, cooldown) {
  data = {
    #var_2cda4fec82ac854c: 0, #cooldown: cooldown, #var_d9a98ad3b14f016a: var_d9a98ad3b14f016a, #key: key
  };

  if(!isDefined(level.var_3144e59dcfe3d281.var_fedd688ef0bf69fb)) {
    level.var_3144e59dcfe3d281.var_fedd688ef0bf69fb = [];
  }

  assert(!level.var_3144e59dcfe3d281.var_fedd688ef0bf69fb[key], "<dev string:x24>" + key);
  level.var_3144e59dcfe3d281.var_fedd688ef0bf69fb[key] = data;
}

function private function_b664fdfa437e046b(sparams) {
  self.var_79944c65fa2e5812 = 0;
}

function private function_39c330fe4210d14e(sparams) {
  if(getdvarint(@ "hash_5699596ff3c0e8c1", 0)) {
    return;
  }

  var_35341ea5d550fb12 = getdvarint(@ "hash_5f73ed646f0e1ce2", 0);

  if(var_35341ea5d550fb12 > sparams.roundnumber) {
    return;
  }

  logstring("[BLIZZARD ROUND] STARTING Time: " + gettime() + " | Round: " + sparams.roundnumber + " | Zombie Count: " + zm_round_spawning::function_ad358cbb8158789e(sparams.roundnumber) + " | Player Count: " + level.players.size);
  level callback::add("on_round_end", &function_e2fa2e6724f28816);
  function_7d4f65bb9faac025();

  if(level.var_a009ab14ee0d3223.var_90e1d244c1410109["frost_zombie_special_round"] > 0) {
    function_ed026d1982b7191d();
  }
}

function private function_e2fa2e6724f28816(sparams) {
  level callback::remove("on_round_end", &function_e2fa2e6724f28816);
  logstring("[BLIZZARD ROUND] ENDING Time: " + gettime() + " | Round: " + sparams.roundnumber + " | Zombie Count: " + zm_round_spawning::function_ad358cbb8158789e(sparams.roundnumber) + " | Player Count: " + level.players.size);
  function_2c8f99c347b1e4e9();
}

function private function_9bb8d69a37513b3e() {
  level endon(#"end_game");
  self endon(#"death_or_disconnect");

  if(!isalive(self)) {
    self waittill(#"spawned_player");
  }

  if(!isDefined(self.var_d26daaebcba0b12f)) {
    self.var_d26daaebcba0b12f = spawnStruct();
  }

  self.var_d26daaebcba0b12f.var_3dea366373c34bee = 0;
  self.var_d26daaebcba0b12f.var_88f2dce2a5d30478 = 0;
  self.var_d26daaebcba0b12f.var_c27513c8e6407695 = 0;
  utility::function_32b24db3127bff40(#"snow_fx", #"off");
  function_7aa7c5776ec76360(1, 1);
}

function function_7d4f65bb9faac025(var_362f04dba45c4592 = 1) {
  level.var_3144e59dcfe3d281.var_ed0319f2c15dcf19++;

  if(var_362f04dba45c4592) {
    setglobalsoundcontext("zm_locust_special_round", "active");
  }

  if(utility::flag("freeze_on")) {
    return;
  }

  level callback::add(#"player_spawned", &on_player_spawned);
  utility::flag_set("freeze_on");
  utility::array_thread(level.players, &function_c519edb0cfab417c, 2.5);
}

function function_2c8f99c347b1e4e9(var_362f04dba45c4592 = 1, delay = 1) {
  if(level.var_3144e59dcfe3d281.var_ed0319f2c15dcf19 == 0) {
    return;
  }

  level.var_3144e59dcfe3d281.var_ed0319f2c15dcf19--;

  if(level.var_3144e59dcfe3d281.var_ed0319f2c15dcf19 == 0) {
    level callback::remove(#"player_spawned", &on_player_spawned);
    level notify(#"hash_b3ec603b1609e51d");
    utility::flag_clear("freeze_on");

    if(delay >= level.framedurationseconds) {
      wait delay;
    }

    utility::array_thread(level.players, &function_9bb8d69a37513b3e);
  }

  if(var_362f04dba45c4592) {
    setglobalsoundcontext("zm_locust_special_round", "defazult");
  }
}

function private on_player_spawned(params) {
  if(level.var_6781718da4f78d1c.state != 2) {
    return;
  }

  thread function_c519edb0cfab417c();
}

function private function_c519edb0cfab417c(delay) {
  self notify(#"hash_2dc26276fe3791b9");
  self endon(#"hash_2dc26276fe3791b9");
  level endon(#"end_game");
  level endon(#"hash_b3ec603b1609e51d");
  self endon(#"death_or_disconnect");

  if(delay >= level.framedurationseconds) {
    wait delay;
  }

  if(!isalive(self)) {
    self waittill(#"spawned_player");
  }

  while(utility::flag("freeze_on")) {
    if(function_5b5fb74cc380d3dc()) {
      if(self.var_d26daaebcba0b12f.var_88f2dce2a5d30478 / 1000 >= level.var_3144e59dcfe3d281.values[#"hash_d134198c691e465c"]) {
        function_aedcaf921d7a4c6b();
      }
    } else {
      function_9832a7fb908e4fe();

      if(self useButtonPressed()) {
        function_5b5fb74cc380d3dc();
      }
    }

    wait 0.1;
  }
}

function function_aedcaf921d7a4c6b() {
  self notify(#"hash_3304a09353281f2");
  self endon(#"hash_3304a09353281f2");
  self.var_79944c65fa2e5812 = 1;

  if(!status_effects::function_fa35fc2723e956eb("frost", "snow_player_freeze")) {
    function_a06cc02c493cb1(#"hash_d0449759a6f29541", self);
  }

  function_69de141b8cd818f3(level.var_3144e59dcfe3d281.values[#"hash_d460406e7f624f9"], level.var_3144e59dcfe3d281.values[#"hash_84b3bdcd6d969fbd"]);

  if(getdvarint(@ "hash_ab586629fb0936fa", 0)) {
    return;
  }

  utility::function_32b24db3127bff40(#"snow_fx", #"on");
}

function function_9832a7fb908e4fe() {
  self notify(#"hash_5e41075aa9ce6551");
  self endon(#"hash_5e41075aa9ce6551");
  function_7aa7c5776ec76360(level.var_3144e59dcfe3d281.values[#"hash_cb8015cc7cc37466"], 1);

  if(namespace_a9e1f27764c8fdfa::function_6a60f3f46de4255e()) {
    utility::function_32b24db3127bff40(#"snow_fx", #"off");
  }
}

function private function_5b5fb74cc380d3dc() {
  is_player = isPlayer(self);
  var_25063ef7f4899cd0 = isent(self);

  if(!isDefined(self.var_d26daaebcba0b12f)) {
    self.var_d26daaebcba0b12f = spawnStruct();
    self.var_d26daaebcba0b12f.var_3dea366373c34bee = 0;
    self.var_d26daaebcba0b12f.var_88f2dce2a5d30478 = 0;
    self.var_d26daaebcba0b12f.var_5aae62573bee1948 = 0;

    if(!is_player) {
      self.var_d26daaebcba0b12f.zone = undefined;
    }
  }

  var_3856332840049750 = undefined;

  if(!isDefined(var_3856332840049750) && is_player && utility::callsharedfunc(#"hash_4ec2f0575cdb9a26", #"hash_5f2e6769ea79096e")) {
    var_3856332840049750 = 0;
  }

  if(!isDefined(var_3856332840049750) && is_player) {
    if(utility::ent_flag("blizzard_immune")) {
      var_3856332840049750 = 0;
    }
  }

  if(!isDefined(var_3856332840049750) && is_player) {
    if(utility::ent_flag("wiley_fox_active")) {
      var_3856332840049750 = 0;
    }
  }

  if(!isDefined(var_3856332840049750) && var_25063ef7f4899cd0 && isDefined(level.var_3144e59dcfe3d281.var_1c80f67cb1566528)) {
    foreach(zone in level.var_3144e59dcfe3d281.var_1c80f67cb1566528) {
      if(self istouching(zone)) {
        var_3856332840049750 = zone.struct.script_int ?? zone.script_int;
        break;
      }
    }
  }

  if(!isDefined(var_3856332840049750) && is_player && self isonzipline()) {
    var_3856332840049750 = 1;
  }

  if(!isDefined(var_3856332840049750)) {
    if(var_25063ef7f4899cd0) {
      zone = zone_manager::get_current_zone(0, 1);
    } else {
      zone = zone_manager::function_90e5c3e2272b0130(self.origin);
    }

    if(!isDefined(zone)) {
      offset = 75;
      origin = self.origin + anglestoleft(self.angles) * offset;
      zone = zone_manager::function_90e5c3e2272b0130(origin);

      if(!isDefined(zone)) {
        origin = self.origin + anglesToForward(self.angles) * offset;
        zone = zone_manager::function_90e5c3e2272b0130(origin);
      }

      if(!isDefined(zone)) {
        origin = self.origin + anglestoright(self.angles) * offset;
        zone = zone_manager::function_90e5c3e2272b0130(origin);
      }
    }

    if(isDefined(level.var_3144e59dcfe3d281.var_198213c5c0a8ab27[zone.zone_name])) {
      var_3856332840049750 = level.var_3144e59dcfe3d281.var_198213c5c0a8ab27[zone.zone_name];
    }

    if(!is_player) {
      assert(isDefined(zone));
      self.var_d26daaebcba0b12f.zone = zone;
    }
  }

  if(!isDefined(var_3856332840049750)) {
    var_bf9861cb508aca6a = function_7801d05a86b06144(self.origin, 80, 0, 512, 8);
    var_4dc2429ea173fabb = var_bf9861cb508aca6a[0].roomindex;

    foreach(tacpoint in var_bf9861cb508aca6a) {
      if(var_4dc2429ea173fabb && var_4dc2429ea173fabb != tacpoint.roomindex) {
        continue;
      }

      if(tacpoint.var_6f9c4e415e80942f && tacpointexposedtosky(tacpoint, 0)) {
        var_3856332840049750 = 1;
        break;
      }
    }
  }

  if(!isDefined(var_3856332840049750)) {
    if(!ispointindoors(self.origin)) {
      var_3856332840049750 = 1;
    }
  }

  if(is_player && (self isnoclip() || self isufo())) {
    var_3856332840049750 = self.var_d26daaebcba0b12f.var_3dea366373c34bee;
  }

  if(!isDefined(var_3856332840049750) && is_player && var_bf9861cb508aca6a.size == 0 && self.var_d26daaebcba0b12f.var_3dea366373c34bee) {
    var_3856332840049750 = 1;
  }

  if(var_3856332840049750) {
    if(!self.var_d26daaebcba0b12f.var_3dea366373c34bee) {
      self.var_d26daaebcba0b12f.var_3dea366373c34bee = 1;
      self.var_d26daaebcba0b12f.var_5aae62573bee1948 = gettime();
    }

    self.var_d26daaebcba0b12f.var_88f2dce2a5d30478 = gettime() - self.var_d26daaebcba0b12f.var_5aae62573bee1948;
    return 1;
  } else if(self.var_d26daaebcba0b12f.var_3dea366373c34bee) {
    self.var_d26daaebcba0b12f.var_3dea366373c34bee = 0;
    self.var_49dceb0d3a42a66a = 0;
    self.var_d26daaebcba0b12f.var_5aae62573bee1948 = 0;
    return 0;
  }

  return self.var_d26daaebcba0b12f.var_3dea366373c34bee;
}

function function_69de141b8cd818f3(var_56926b2b46bf3799 = level.var_3144e59dcfe3d281.values[#"hash_d460406e7f624f9"], var_b153593682396a35 = level.var_3144e59dcfe3d281.values[#"hash_84b3bdcd6d969fbd"]) {
  if(!isDefined(self.var_e5996377e9a13e32["snow_player_freeze"])) {
    var_9e878d3833615579 = 1 - var_56926b2b46bf3799;
  } else {
    var_9e878d3833615579 = self.var_e5996377e9a13e32["snow_player_freeze"] - var_56926b2b46bf3799;
  }

  if(var_9e878d3833615579 < var_b153593682396a35) {
    var_9e878d3833615579 = var_b153593682396a35;
  }

  if(isalive(self)) {
    if(getdvarint(@ "hash_d5629f422fb42d0b", 0)) {
      return;
    }

    namespace_a9e1f27764c8fdfa::frost("snow_player_freeze", var_9e878d3833615579);
  }
}

function function_7aa7c5776ec76360(var_56926b2b46bf3799 = level.var_3144e59dcfe3d281.values[#"hash_cb8015cc7cc37466"], var_1b6abc5afa1e2dfb = 1, var_8d338e57bff1de14 = 0) {
  if(!isDefined(self.var_e5996377e9a13e32["snow_player_freeze"])) {
    return;
  } else {
    var_9e878d3833615579 = self.var_e5996377e9a13e32["snow_player_freeze"] + var_56926b2b46bf3799;
  }

  if(var_9e878d3833615579 > var_1b6abc5afa1e2dfb) {
    var_9e878d3833615579 = var_1b6abc5afa1e2dfb;
  }

  if(var_9e878d3833615579 >= var_1b6abc5afa1e2dfb && !var_8d338e57bff1de14) {
    namespace_a9e1f27764c8fdfa::function_469529075965d8a7("snow_player_freeze");
    return;
  }

  if(isalive(self)) {
    var_9e878d3833615579 = min(var_9e878d3833615579, var_1b6abc5afa1e2dfb);
    namespace_a9e1f27764c8fdfa::frost("snow_player_freeze", var_9e878d3833615579);
  }
}

function function_f5d56c71c57dc9b(zone) {
  assert(isDefined(zone));
  assert(!arraycontains(level.var_3144e59dcfe3d281.var_1c80f67cb1566528, zone));
  level.var_3144e59dcfe3d281.var_1c80f67cb1566528[level.var_3144e59dcfe3d281.var_1c80f67cb1566528.size] = zone;
}

function function_c190990973087ae8(zone) {
  assert(isDefined(zone));
  assert(arraycontains(level.var_3144e59dcfe3d281.var_1c80f67cb1566528, zone));
  level.var_3144e59dcfe3d281.var_1c80f67cb1566528 = arrayremove(level.var_3144e59dcfe3d281.var_1c80f67cb1566528, zone);
}

function private function_83eb5fd6191c8c0e(type, counts, var_d3bac50198d1971e, var_918deafff926aa73, var_edbe04c4f66601dc) {
  if(!isDefined(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad)) {
    level.var_3144e59dcfe3d281.var_2882a70e5c0738ad = {};
  }

  if(!isDefined(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402)) {
    level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402 = [];
  }

  if(!isDefined(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen)) {
    level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen = [];
  }

  level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type] = [];
  level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402[type] = {
    #counts: counts, #var_edbe04c4f66601dc: var_edbe04c4f66601dc, #var_918deafff926aa73: var_918deafff926aa73, #var_d3bac50198d1971e: var_d3bac50198d1971e
  };
}

function function_552908a89853a9b0(feature, type) {
  return arraycontains(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type], feature);
}

function private function_6dd48b8aeadb285c() {
  count = 0;

  foreach(arr in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen) {
    count += arr.size;
  }

  return count;
}

function private function_ed026d1982b7191d() {
  profilestart();

  foreach(type, data in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402) {
    function_6e0869914c401b2d(type, data.counts);
  }

  profilestop();
}

function private function_6e0869914c401b2d(type, counts, position) {
  var_d313564ded8684be = [];
  features = function_fd842def0a3fa624(type);

  foreach(feature in features) {
    if([[level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402[type].var_d3bac50198d1971e]](feature)) {
      var_d313564ded8684be[var_d313564ded8684be.size] = feature;
    }
  }

  debug_enabled = getdvarint(@ "hash_69e6f131ff1fd48e", 0);

  if(debug_enabled) {
    var_31855f99a2135aea = arrayremove(features, var_d313564ded8684be);

    foreach(feature in var_31855f99a2135aea) {
      debug::sphere(feature, 32, (1, 0, 0), 60, "<dev string:x3f>");
    }
  }

  if(var_d313564ded8684be.size == 0) {
    return;
  }

  var_ba1e50a3fe722430 = function_6733ec537a6e870d(counts);

  var_c1a5b4c01d655762 = [];

  if(position) {
    var_d313564ded8684be = function_628bac9faa9d1e86(var_d313564ded8684be, position);
  } else {
    var_d313564ded8684be = arrayrandomize(var_d313564ded8684be);
  }

  foreach(feature in var_d313564ded8684be) {
    if(!level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type] || level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type].size < var_ba1e50a3fe722430) {
      function_b1bd1edee49ff376(feature, type);

      var_c1a5b4c01d655762[var_c1a5b4c01d655762.size] = feature;
    }
  }

  if(debug_enabled) {
    var_cd92863d86217bbb = arrayremove(var_d313564ded8684be, var_c1a5b4c01d655762);

    foreach(feature in var_cd92863d86217bbb) {
      debug::sphere(feature, 32, (1, 1, 0), 60, "<dev string:x3f>");
    }

    foreach(feature in var_c1a5b4c01d655762) {
      debug::sphere(feature, 32, (0, 1, 0), 60, "<dev string:x3f>");
    }

    println("<dev string:x52>" + type + "<dev string:x5a>" + var_ba1e50a3fe722430 + "<dev string:x69>" + var_c1a5b4c01d655762.size + "<dev string:x75>" + var_cd92863d86217bbb.size + "<dev string:x8d>" + var_d313564ded8684be.size + "<dev string:xa0>" + features.size);
  }
}

function private function_36bf91b09b833cfd(feature, type) {
  if(![[level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402[type].var_d3bac50198d1971e]](feature)) {
    return false;
  }

  function_b1bd1edee49ff376(feature, type);
  return true;
}

function private function_2d6d59027ecb07f3(type, position) {
  profilestart();
  features = function_fd842def0a3fa624(type);

  if(position) {
    features = function_628bac9faa9d1e86(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_7b2ed0ff567880d9[type], position);
  }

  foreach(feature in features) {
    if(!level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type] || !arraycontains(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type], feature)) {
      if(function_36bf91b09b833cfd(feature, type)) {
        profilestop();
        return true;
      }
    }
  }

  profilestop();
  return false;
}

function private function_22851968e771debf(feature) {
  if(!isDefined(feature.var_38ab0335efaa5fa5)) {
    return false;
  }

  ammocache = feature.var_38ab0335efaa5fa5;

  if(!isDefined(ammocache.var_d26daaebcba0b12f)) {
    ammocache function_5b5fb74cc380d3dc();
  }

  if(feature.var_5fa49ee5a5054b51) {
    feature.var_5fa49ee5a5054b51 = 0;
    return false;
  }

  assert(isDefined(ammocache.var_d8e3b07237845727) && ammocache.var_d8e3b07237845727.size > 0);

  if(ammocache.var_94d1ab5da995e573 || !ammocache.var_d26daaebcba0b12f.var_3dea366373c34bee || !ammocache.var_d26daaebcba0b12f.zone.is_enabled) {
    return false;
  }

  return true;
}

function private function_7e590a38f4b10486(feature) {
  if(!isDefined(feature.var_ed56d91af64d44bc)) {
    return false;
  }

  var_f460c84aff091d0 = feature.var_ed56d91af64d44bc.interact;
  var_9a94a9bcfed18f96 = feature;

  if(!isDefined(var_9a94a9bcfed18f96.var_d26daaebcba0b12f)) {
    var_9a94a9bcfed18f96 function_5b5fb74cc380d3dc();
  }

  if(feature.var_5fa49ee5a5054b51) {
    feature.var_5fa49ee5a5054b51 = 0;
    return false;
  }

  assert(isDefined(var_f460c84aff091d0.var_d8e3b07237845727) && var_f460c84aff091d0.var_d8e3b07237845727.size > 0);

  if(!var_9a94a9bcfed18f96.var_5929513b9515fde7 || !var_9a94a9bcfed18f96.var_d26daaebcba0b12f.var_3dea366373c34bee || !var_9a94a9bcfed18f96.var_d26daaebcba0b12f.zone.is_enabled) {
    return false;
  }

  return true;
}

function private function_8e4bb64a4c4856ad(feature) {
  if(!isDefined(feature.var_7fac639c5e7fd54)) {
    return false;
  }

  crafting_table = feature.var_7fac639c5e7fd54;

  if(!isDefined(crafting_table.var_d26daaebcba0b12f)) {
    crafting_table function_5b5fb74cc380d3dc();
  }

  if(feature.var_5fa49ee5a5054b51) {
    feature.var_5fa49ee5a5054b51 = 0;
    return false;
  }

  assert(isDefined(crafting_table.interact.var_d8e3b07237845727) && crafting_table.interact.var_d8e3b07237845727.size > 0);

  if(crafting_table.interact getscriptablepartstate("usable") == "off" || !crafting_table.var_d26daaebcba0b12f.var_3dea366373c34bee || !crafting_table.var_d26daaebcba0b12f.zone.is_enabled) {
    return false;
  }

  return true;
}

function private function_2032980fc601670c(feature) {
  if(!isDefined(feature.mdl_magicbox)) {
    return false;
  }

  mdl_magicbox = feature.mdl_magicbox;

  if(!isDefined(mdl_magicbox.var_d26daaebcba0b12f)) {
    mdl_magicbox function_5b5fb74cc380d3dc();
  }

  if(feature.var_5fa49ee5a5054b51) {
    feature.var_5fa49ee5a5054b51 = 0;
    return false;
  }

  assert(isDefined(mdl_magicbox.interact.var_d8e3b07237845727) && mdl_magicbox.interact.var_d8e3b07237845727.size > 0);

  if(!feature.var_f14b2b4820b635e7 || !feature.var_9870f882980ab31b || !mdl_magicbox.var_d26daaebcba0b12f.var_3dea366373c34bee || mdl_magicbox.var_d26daaebcba0b12f.zone && !mdl_magicbox.var_d26daaebcba0b12f.zone.is_enabled) {
    return false;
  }

  return true;
}

function private function_d6051ca0c67d57de(feature) {
  if(!isDefined(feature.var_370acb837a3a86c3)) {
    return false;
  }

  s_pap = feature;
  var_370acb837a3a86c3 = feature.var_370acb837a3a86c3;

  if(!isDefined(var_370acb837a3a86c3.var_d26daaebcba0b12f)) {
    var_370acb837a3a86c3 function_5b5fb74cc380d3dc();
  }

  if(feature.var_5fa49ee5a5054b51) {
    feature.var_5fa49ee5a5054b51 = 0;
    return false;
  }

  assert(isDefined(var_370acb837a3a86c3.var_d8e3b07237845727) && var_370acb837a3a86c3.var_d8e3b07237845727.size > 0);

  if(!s_pap.var_1c9754ecd2f9d888 || !var_370acb837a3a86c3.var_d26daaebcba0b12f.var_3dea366373c34bee || !var_370acb837a3a86c3.var_d26daaebcba0b12f.zone.is_enabled) {
    return false;
  }

  return true;
}

function private function_3084024691a6e082(feature) {
  if(!isDefined(feature.var_b69810c6c14b1634)) {
    return false;
  }

  perk_machine = feature.var_b69810c6c14b1634;

  if(!isDefined(perk_machine.var_d26daaebcba0b12f)) {
    perk_machine function_5b5fb74cc380d3dc();
  }

  if(feature.var_5fa49ee5a5054b51) {
    feature.var_5fa49ee5a5054b51 = 0;
    return false;
  }

  assert(isDefined(perk_machine.var_d8e3b07237845727) && perk_machine.var_d8e3b07237845727.size > 0);

  if(perk_machine getscriptablepartstate("base") == "power_off" || !perk_machine.var_d26daaebcba0b12f.var_3dea366373c34bee || !perk_machine.var_d26daaebcba0b12f.zone.is_enabled) {
    return false;
  }

  return true;
}

function private function_8356d02f91930684(feature) {
  assert(feature.var_646a6e83c12f8d37);

  if(!isDefined(feature.var_b69810c6c14b1634)) {
    return false;
  }

  perk_machine = feature.var_b69810c6c14b1634;

  if(!isDefined(perk_machine.var_d26daaebcba0b12f)) {
    perk_machine function_5b5fb74cc380d3dc();
  }

  if(feature.var_5fa49ee5a5054b51) {
    feature.var_5fa49ee5a5054b51 = 0;
    return false;
  }

  assert(isDefined(perk_machine.var_d8e3b07237845727) && perk_machine.var_d8e3b07237845727.size > 0);

  if(perk_machine getscriptablepartstate("base") == "power_off" || !perk_machine.var_d26daaebcba0b12f.var_3dea366373c34bee || !perk_machine.var_d26daaebcba0b12f.zone.is_enabled) {
    return false;
  }

  return true;
}

function private function_fd842def0a3fa624(type) {
  if(level.var_1bc31921d079dc44[type]) {
    features = [];

    foreach(feature in level.var_f301c0b95ea728e2) {
      if(feature.targetname == type) {
        features[features.size] = feature;
      }
    }
  } else if(type == "exfil") {
    features = level.var_d59cf14644e9665e.var_c7cfc464905e7bcd;
  } else {
    assert(isDefined(level.contentmanager.spawnedinstances[type]) && isDefined("<dev string:xb3>" + type));
    instances = level.contentmanager.spawnedinstances[type];
    assert(instances.size == 1, "<dev string:xdb>" + type + "<dev string:x109>" + instances.size);
    instance = instances[0];
    var_dcd011e2d015ea36 = getarraykeys(instance.var_1d6cddfc47031bff);
    assert(var_dcd011e2d015ea36.size == 1, "<dev string:x110>" + var_dcd011e2d015ea36.size + "<dev string:x13b>" + type);
    var_cfe770d2eea2d281 = var_dcd011e2d015ea36[0];
    features = content_manager::function_7ec7d5222792f72e(instance, var_cfe770d2eea2d281);
  }

  level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_7b2ed0ff567880d9[type] = features;
  assert(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_7b2ed0ff567880d9[type] && level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_7b2ed0ff567880d9[type].size > 0);
  return features;
}

function private function_b1bd1edee49ff376(feature, type) {
  profilestart();
  content_manager::function_cd2c8989a7d5086f(feature, type);

  if(!isDefined(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type])) {
    level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type] = [];
  }

  level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type][level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type].size] = feature;

  switch (type) {
    case #"hash_afb7a15b602d9304":
      origin = feature.var_7fac639c5e7fd54.origin;
      angles = feature.var_7fac639c5e7fd54.angles;
      break;
    default:
      origin = feature.origin;
      angles = feature.angles;
      break;
  }

  feature thread function_9a3d31a8aa61be4c(origin, angles, type);
  profilestop();
}

function private function_9a3d31a8aa61be4c(origin, angles, type) {
  if(type == "perk_machine") {
    if(self.script_noteworthy == "specialty_quickrevive") {
      origin += anglesToForward(angles) * 15;
    }

    if(self.script_noteworthy == "specialty_d_mod") {
      origin = origin + anglesToForward(angles) * 13 + anglestoleft(angles) * 7;
    }

    if(self.script_noteworthy == "specialty_juggernog") {
      origin += anglestoleft(angles) * 5;
    }
  } else if(type == "pack_a_punch") {
    origin = origin - (0, 0, 3) + anglesToForward(angles) * 15 + anglestoleft(angles) * 4;
  } else if(type == "perk_machine_choice") {
    origin += anglesToForward(angles) * 30;
  } else if(type == "magicbox") {
    origin -= (0, 0, 6);
  } else if(type == "ammo_cache") {
    origin = origin - (0, 0, 8) + anglesToForward(angles) * 3;
  }

  self.block = spawnscriptable(%"sat_zm_blocker_ice", (round(origin[0]), round(origin[1]), round(origin[2])), angleclamp180(angles));

  switch (type) {
    case #"hash_931085bca905939f":
      state = function_d3f506778d83c0ac(self.script_noteworthy);
      self.block setscriptablepartstate(#"model", state);
      break;
    case #"hash_1336cb49eeae215b":
    case #"hash_e2bb00c8d8784ca1":
      self.block setscriptablepartstate(#"model", #"hash_fbdfc6c2eb8b36ac");
      break;
    case #"hash_5891c5d26e07968a":
      self.block setscriptablepartstate(#"model", #"hash_fbdfc8c2eb8b3a12");
      break;
    case #"hash_8d04d2dfe9bb6085":
      self.block setscriptablepartstate(#"model", #"hash_fbdfc3c2eb8b3193");
      break;
    case #"hash_7c31479cf04292f":
    case #"hash_afb7a15b602d9304":
      self.block setscriptablepartstate(#"model", #"hash_fbdfc2c2eb8b2fe0");
      break;
    case #"hash_9d0a476e90f0e5d7":
      if(!isDefined(self.var_370acb837a3a86c3.var_e9bf98a002472909)) {
        self.var_370acb837a3a86c3.var_e9bf98a002472909 = 1.5;
      }

      self.block setscriptablepartstate(#"model", #"hash_fbdfc2c2eb8b2fe0");
      break;
  }

  round_number = zm_round_logic::function_c00961f92fc28240();

  var_abe30e269e8c2f16 = getdvarint(@ "hash_3b4a4ecb5ae10157", 0);

  if(var_abe30e269e8c2f16 > 0) {
    var_abe30e269e8c2f16 = round_number;
  }

  self.block.health = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a("health_zombie_boss_virgil_ice_wall", round_number, 1);
  self.block.maxhealth = self.block.health;
  self.block.var_af70f02bb9462edd = 1;
  self.block.var_436fc13baa7377d8 = 0;
  self.block.var_18d4007b123c953a = 0;
  self.block.var_f1cea18296af82be = 3;
  namespace_b32960bc5245468d::function_3b554181b86df63c(self.block);
  namespace_38dab43635f9f620::function_3b554181b86df63c(self.block);

  self.block thread function_dec84ce6ad017cbd();

  self.block.basearchetype = "none";
  self.block.elementalweakness = ["fire": 1];
  self.block.optional_params = {
    #var_1b385b02b42dcb6a: getdvarfloat(@ "hash_5b145f52334f3633", 0.45), #var_6fe7823903365aa: 1
  };
  self.block namespace_d50fa30cd4ed0709::function_616a001ab0405289(&namespace_e495dd30b8e3f508::function_2220168ba514a45f);
  self.block callback::add(#"hash_11e40a4909e138f7", &function_b324343d117c97b4);
  self.block.feature = self;
  self.block.var_7b2ed0ff567880d9 = type;
  self.block.var_f65a976ae63f4337 = {
    #startround: round_number
  };

  if(level.var_3144e59dcfe3d281.values[#"hash_5ebcef68a1aead71"] > 0) {
    self.block.var_f65a976ae63f4337.var_e38bbccf301df4fd = round_number + level.var_3144e59dcfe3d281.values[#"hash_5ebcef68a1aead71"];
  }
}

function private function_d3f506778d83c0ac(type) {
  switch (type) {
    case #"hash_a05b09269a304697":
      return #"hash_fbdfc2c2eb8b2fe0";
    case #"hash_5b88c6956390309e":
    case #"hash_8ce81fd37af3e66b":
    case #"hash_903fa971f2027571":
    case #"hash_ad7ceb3a37ee891c":
      return #"hash_fbdfc6c2eb8b36ac";
    case #"hash_4485ea5afc8ef4ec":
      return #"hash_fbdfc2c2eb8b2fe0";
    case #"hash_474f00cba8142b0b":
    case #"hash_8f7f900f28dfcf96":
      return #"hash_fbdfc9c2eb8b3bc5";
    case #"hash_47874f94af82bbae":
    case #"hash_8b9ba3dfc17ec0a4":
      return #"hash_fbdfc2c2eb8b2fe0";
  }
}

function private function_b324343d117c97b4(params) {
  profilestart();
  feature = self.feature;
  var_db47e3d44444ed97 = callback::response(1, #"hash_3e2eb4cb47f0d7b3", params);

  if(!var_db47e3d44444ed97) {
    player_radius = 512;
    var_827e6c420604dd2 = % "itemspawnentry:zm_t10_item_salvage_green";
    itembundle = getscriptbundle(var_827e6c420604dd2);

    if(isPlayer(params.eattacker) || isPlayer(params.einflictor)) {
      angles = feature.angles;

      if(self.var_7b2ed0ff567880d9 != "magicbox") {
        spawnoptions = common_item::function_b5f9898fe07a29f9(feature);
      } else {
        angles += (0, 90, 0);
        spawnoptions = common_item::function_65c7b093a7001815(feature.origin, angles);
      }

      spawnoptions.var_90cdc5dbcd319e5d = 1;
      spawnoptions.var_23d3495c57d61bdf = 1;
      nearbyplayers = getplayersinradius(feature.origin, player_radius);

      foreach(player in nearbyplayers) {
        level thread utility::callsharedfunc(#"zombie", #"hash_26befc250486510c", feature.origin, angles, player);
      }

      itemcount = 1;

      for(i = 0; i < itemcount; i++) {
        common_item::function_61c2c0251e742ffd(itembundle, undefined, spawnoptions);
      }

      if(self.var_f65a976ae63f4337.startround == zm_round_logic::function_c00961f92fc28240() && !(params.damagetype == 0 || params.damagetype == 3)) {
        feature.var_5fa49ee5a5054b51 = 1;
      }
    }
  }

  function_24495b723936c85(feature, self.var_7b2ed0ff567880d9);
  profilestop();
}

function private function_8df385fb029de938(params) {
  profilestart();

  foreach(type, data in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402) {
    foreach(feature in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type]) {
      if(params.roundnumber + params.var_e7c2c09903c13bf7 >= feature.var_7a82f7e6dfebeceb.var_e38bbccf301df4fd) {
        function_24495b723936c85(feature, type);
      }
    }
  }

  profilestop();
}

function private function_6733ec537a6e870d(counts) {
  if(counts.size == 1) {
    return counts[0];
  }

  round_number = zm_round_logic::function_c00961f92fc28240();

  var_5d3f38c701a532c9 = getdvarint(@ "hash_108fbcaeb3199642", 0);

  if(var_5d3f38c701a532c9 > 0) {
    return counts[var_5d3f38c701a532c9 - 1];
  }

  if(round_number <= 15) {
    return counts[0];
  } else if(round_number <= 30) {
    return counts[1];
  }

  return counts[2];
}

function private function_9756134621149fa0(type, position) {
  feature = function_d1927495c09577f9(type, position);

  if(!feature) {
    return false;
  }

  function_24495b723936c85(feature, type);
  return true;
}

function private function_d1927495c09577f9(type, position) {
  if(position) {
    return function_b21056d585c710d(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type], position);
  }

  return level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type][0];
}

function private function_24495b723936c85(feature, type) {
  profilestart();
  content_manager::function_13d44270fee9b51c(feature, type);
  assert(arraycontains(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type], feature), "<dev string:x147>");
  level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type] = arrayremove(level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen[type], feature);

  if(feature.block) {
    feature.block setscriptablepartstate(#"effects", #"destroy");
    feature.block utility::delaycall(level.framedurationseconds, &freescriptable);
  }

  feature notify(#"hash_cb34b0a726af3eac");
  profilestop();
}

function private function_a06cc02c493cb1(key, player, forced) {
  if(!isxhash(key)) {
    key = getxhash(key);
  }

  data = level.var_3144e59dcfe3d281.var_fedd688ef0bf69fb[key];
  assert(data, "<dev string:x170>" + key);

  if(!player || !isalive(player)) {
    return;
  }

  cooldown = data.cooldown;

  if(utility::flag("solo_game")) {
    cooldown *= 2;
  }

  if(!forced) {
    if(!utility::time_has_passed(data.var_2cda4fec82ac854c, cooldown)) {
      return;
    }
  }

  data.var_2cda4fec82ac854c = gettime();

  if(!player zm_vo::function_c8eac744bb525580()) {
    return;
  }

  player thread zm_vo::function_8c1a12974bd11f01(data.var_d9a98ad3b14f016a);
}

function private function_29b9a8cd8c8e2022(params) {
  if(level.var_3144e59dcfe3d281.var_ed0319f2c15dcf19 == 0) {
    return;
  }

  zone = zone_manager::get_current_zone();

  if(zone.zone_name == "zone_foundry_north" || zone.zone_name == "zone_foundry_tower") {
    return;
  }

  utility::function_32b24db3127bff40(#"zipline_camera", #"camera_on_zm_sat_locust");
}

function private function_d8084b609e5aab14(params) {
  utility::function_32b24db3127bff40(#"zipline_camera", #"camera_off");
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  function_6e42f15e70425dd7();
  function_5bfc1e85e3bfc58f();
  function_5f2af39dfc983aac();
  function_643a518e1e651942();
}

function private function_6e42f15e70425dd7() {
  devgui::function_9082edeb5db93280("<dev string:x18e>");

  foreach(type, data in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402) {
    devgui::function_cd4e263c1f3018ae(type, "<dev string:x1b0>" + type, &function_2aa10b4a6ee84cb7);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x1c3>");

  foreach(type, data in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402) {
    devgui::function_cd4e263c1f3018ae(type, "<dev string:x1e7>" + type, &function_ad632afdfed250e2);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_5bfc1e85e3bfc58f() {
  devgui::function_9082edeb5db93280("<dev string:x1fc>");

  foreach(type, data in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402) {
    devgui::function_cd4e263c1f3018ae(type, "<dev string:x226>" + type, &function_448069d8c8b8de2f);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x241>");

  foreach(type, data in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402) {
    devgui::function_cd4e263c1f3018ae(type, "<dev string:x26d>" + type, &function_316f3275dbf2f5b2);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_5f2af39dfc983aac() {
  setdevdvarifuninitialized(@ "hash_69e6f131ff1fd48e", 0, 0, 1);
  setdevdvarifuninitialized(@ "hash_108fbcaeb3199642", 0, 0, 4);
  devgui::function_9082edeb5db93280("<dev string:x28a>");

  for(i = 0; i < 4; i++) {
    devgui::function_cd4e263c1f3018ae(i == 0 ? "<dev string:x2a9>" : i, "<dev string:x2af>" + i, &function_8a588c294a5a1ced);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_2aa10b4a6ee84cb7(args) {
  function_da0dfd000b11ad52(args[0]);
}

function private function_ad632afdfed250e2(args) {
  function_992eb1ac8a362bb(args[0]);
}

function private function_448069d8c8b8de2f(args) {
  function_da0dfd000b11ad52(args[0], level.players[0].origin);
}

function private function_316f3275dbf2f5b2(args) {
  function_992eb1ac8a362bb(args[0], level.players[0].origin);
}

function private function_da0dfd000b11ad52(type, position) {
  result = function_2d6d59027ecb07f3(type, position);
  count = function_6dd48b8aeadb285c();
  iprintln((result ? "<dev string:x2c2>" : "<dev string:x2c8>") + "<dev string:x2d2>" + type + "<dev string:x2f9>" + count);
}

function private function_992eb1ac8a362bb(type, position) {
  result = function_9756134621149fa0(type, position);
  count = function_6dd48b8aeadb285c();
  iprintln((result ? "<dev string:x2c2>" : "<dev string:x2c8>") + "<dev string:x30c>" + type + "<dev string:x2f9>" + count);
}

function private function_8a588c294a5a1ced(args) {
  val = int(args[0]);
  setDvar(@ "hash_108fbcaeb3199642", val);
  level notify(#"hash_5f1c9ab6f2b0c5b7");

  if(val == 0) {
    foreach(type, features in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.frozen) {
      foreach(feature in features) {
        function_24495b723936c85(feature, type);
      }
    }

    return;
  }

  foreach(type, data in level.var_3144e59dcfe3d281.var_2882a70e5c0738ad.var_8b825f6012846402) {
    function_6e0869914c401b2d(type, data.counts);
  }
}

function private function_dec84ce6ad017cbd() {
  self endon(#"death");

  for(;;) {
    if(getdvarint(@ "hash_69e6f131ff1fd48e", 0)) {
      debug::print3d(self, self.health + "<dev string:x335>" + self.maxhealth, (1, 1, 1), level.framedurationseconds, undefined, "<dev string:x337>", 1, 1, undefined);
    }

    waitframe();
  }
}

function private function_643a518e1e651942() {
  setdevdvarifuninitialized(@ "hash_ab586629fb0936fa", 0, 0, 1);
  setdevdvarifuninitialized(@ "hash_d5629f422fb42d0b", 0, 0, 1);
  devgui::function_9082edeb5db93280("<dev string:x33d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35c>", "<dev string:x36c>", &function_ff5c23262169352);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x385>", "<dev string:x396>", &function_8bf04211ecbc8443);
  devgui::function_77df7fe7dd273e10();
}

function private function_ff5c23262169352() {
  var_df3c888d6c722ead = !getdvarint(@ "hash_ab586629fb0936fa", 0);
  setDvar(@ "hash_ab586629fb0936fa", var_df3c888d6c722ead);

  if(var_df3c888d6c722ead) {
    foreach(player in level.players) {
      player utility::function_32b24db3127bff40(#"snow_fx", #"off");
    }
  }
}

function private function_8bf04211ecbc8443() {
  var_df3c888d6c722ead = !getdvarint(@ "hash_d5629f422fb42d0b", 0);
  setDvar(@ "hash_d5629f422fb42d0b", var_df3c888d6c722ead);

  if(var_df3c888d6c722ead) {
    foreach(player in level.players) {
      player namespace_a9e1f27764c8fdfa::function_469529075965d8a7("<dev string:x3b0>");
    }
  }
}

# /