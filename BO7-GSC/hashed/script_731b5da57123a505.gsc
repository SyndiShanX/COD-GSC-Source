/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_731b5da57123a505.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\interaction.gsc;
#using scripts\common\spatial_grid.gsc;
#using scripts\common\callbacks;
#using scripts\common\string;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;

#namespace ob_nightmare_shard;

function private autoexec __init__system__() {
  system::register(#"ob_nightmare_shard", undefined, undefined, &function_32548ff180ee2cda);
}

function function_32548ff180ee2cda() {
  if(!ob::nightmare_shard()) {
    return;
  }

  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(var_bee88dc45b24de19.var_aab22481530ff9ff) {
    return;
  }

  spatial_grid::create_category("nightmare_shard", 0, 1);
  level.var_5a665b183dcc245d = throttle::throttle_initialize("nightmare_shard_update", 1, level.framedurationseconds, 32);
  level.var_94bd1baad9e21bb6 = [];
  utility::add_fx("vfx_sat_wc_gameplay_nightmare_shards_01", "vfx_sat_wc_gameplay_nightmare_shards_01");
  utility::add_fx("vfx_sat_wc_gameplay_nightmare_shards_01_spent", "vfx_sat_wc_gameplay_nightmare_shards_01_spent");
  utility::add_fx("vfx_sat_wc_gameplay_nightmare_shards_collect_01", "vfx_sat_wc_gameplay_nightmare_shards_collect_01");
  level.var_43f768b5281449ba = [];
  var_6756d76cf457f1fc = utility::getStructArray("ob_nightmare_shard", "targetname");

  foreach(struct in var_6756d76cf457f1fc) {
    assert(utility::function_e4e418bde2160c35(struct.script_noteworthy), "<dev string:x24>");
    idnum = int(struct.script_noteworthy);
    id = string::to_string(idnum);
    activeid = "nightmare_shard_active_" + id;
    var_dec8431ea2962752 = "nightmare_shard_inactive_" + id;
    assert(!level.var_43f768b5281449ba[activeid] && !level.var_43f768b5281449ba[var_dec8431ea2962752], "<dev string:x5e>" + idnum + "<dev string:x7e>");
    var_9ddc6081582235fd = structcopy(struct, 1);
    var_a9a2b82e701180be = structcopy(struct, 1);
    var_2159394875de0849 = struct.var_a9c48f59c5f2389a;
    var_9ddc6081582235fd function_3d67696b8c74192a(activeid, idnum, utility::getfx("vfx_sat_wc_gameplay_nightmare_shards_01"), (0, 0, 10), (0, 0, 10), var_2159394875de0849, undefined, 64, &function_dd48a22b4ed6bab, &"sat_ob/collect_nm_shard");
    var_a9a2b82e701180be function_3d67696b8c74192a(var_dec8431ea2962752, idnum, utility::getfx("vfx_sat_wc_gameplay_nightmare_shards_01_spent"), (0, 0, 10), (0, 0, 10), var_2159394875de0849);
    level.var_43f768b5281449ba[activeid] = var_9ddc6081582235fd;
    level.var_43f768b5281449ba[var_dec8431ea2962752] = var_a9a2b82e701180be;

    if(isnumber(var_2159394875de0849) && var_2159394875de0849 > 2048) {
      level.var_94bd1baad9e21bb6[activeid] = var_9ddc6081582235fd;
      level.var_94bd1baad9e21bb6[var_dec8431ea2962752] = var_a9a2b82e701180be;
    }
  }

  callback::add(#"player_connect", &function_d52ce839f819a52d);
  utility::registersharedfunc(#"hash_561b73e89e879cb7", #"hash_bc299ecad4d99dcc", &function_a5131162cc4215cc);
  assert(level.var_43f768b5281449ba.size == 100, "<dev string:x8f>" + 50 + "<dev string:xa6>");
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_71ee52fc1a696852", &function_f834288ed7f4c7bc);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_f7bbfd6c69c317", &function_aea8cac388f5ec79);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_92def64becb968f3", &function_60909aca3a3966b6);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_5ef53f48c8cfe1f", &function_4d6b1c7b06f87683);
}

function private function_2893ff5ee508b10e(data) {
  self endon(#"disconnect");

  if(isnumber(data)) {
    logstring("[OB_NIGHTMARE_SHARD] Saving collecting progression of [" + data + "] for player [" + self.name + "]");
    self setplayerdata(level.var_6f9b00680ed002d8, "nmShards", data, 1);
  }

  waitframe();

  if(self) {
    self function_432458e83a394206(3);
    logstring("[OB_NIGHTMARE_SHARD] Commit player data of [" + self.name + "]");
  }
}

function private function_d52ce839f819a52d(params) {
  thread function_bcee91f543c8f3be();
}

function private function_bcee91f543c8f3be() {
  level endon(#"game_ended");
  guid = self.guid;
  var_3250245e2df59a = [];

  while(self && self isconnected()) {
    var_92333da546b5840 = [];
    nearbystructs = spatial_grid::query("nightmare_shard", self.origin, 2048);

    foreach(struct in level.var_94bd1baad9e21bb6) {
      if(struct.forceupdate || distance(self.origin, struct.origin) < struct.var_2159394875de0849) {
        nearbystructs[nearbystructs.size] = struct;
      }
    }

    function_3bcad145da12f0a7(nearbystructs);

    foreach(struct in nearbystructs) {
      if(!var_3250245e2df59a[struct.id]) {
        struct function_d1aadbbf0de6fa9a(self, struct function_2b6107074e525785(self));
      }

      var_92333da546b5840[struct.id] = struct;
      var_3250245e2df59a[struct.id] = undefined;
    }

    foreach(struct in var_3250245e2df59a) {
      struct function_d1aadbbf0de6fa9a(self, 0);
    }

    var_3250245e2df59a = var_92333da546b5840;
    throttle::throttle_wait_in_queue(level.var_5a665b183dcc245d, self);
    waitframe();
  }

  foreach(struct in var_3250245e2df59a) {
    struct.activeplayers[guid] = undefined;
    struct.activeplayers = function_f943bef551ff028c(struct.activeplayers);

    if(struct.activeplayers.size == 0) {
      if(struct.fxent) {
        struct.fxent delete();
        struct.fxent = undefined;
      }

      if(struct.var_bc2d424568ef7061) {
        struct.var_bc2d424568ef7061 delete();
        struct.var_bc2d424568ef7061 = undefined;
      }
    }
  }
}

function private function_d1aadbbf0de6fa9a(player, shouldactivate) {
  if(shouldactivate) {
    self.activeplayers[player.guid] = player;
    function_382c79de39a4e172(player, 1);
    function_fc11551f81c68ef6(player, 1);
    return;
  }

  self.activeplayers[player.guid] = undefined;
  self.activeplayers = function_f943bef551ff028c(self.activeplayers);
  function_382c79de39a4e172(player, 0);
  function_fc11551f81c68ef6(player, 0);
}

function private function_dd48a22b4ed6bab(player) {
  struct = isent(self) ? self.struct : self;
  var_bc2d424568ef7061 = isent(self) ? self : self.var_bc2d424568ef7061;

  player thread function_e548035f9b31d373(player.name + "<dev string:xc4>" + struct.var_1481cfddc3412012);

  if(var_bc2d424568ef7061) {
    var_bc2d424568ef7061 disableplayeruse(player);
  }

  player thread function_2893ff5ee508b10e(struct.var_1481cfddc3412012);
  player thread function_872c7b07b80b8869(utility::getfx("vfx_sat_wc_gameplay_nightmare_shards_collect_01"), struct.origin, struct.angles, 3);
  wait 0.2;
  level.var_43f768b5281449ba["nightmare_shard_inactive_" + struct.var_1481cfddc3412012] function_d1aadbbf0de6fa9a(player, 1);
  wait 0.1;
  struct function_d1aadbbf0de6fa9a(player, 0);
  level callback::callback("ob_nightmare_shard_collected", {
    #player: player
  });
}

function private function_3d67696b8c74192a(id, var_1481cfddc3412012, fxid, var_b004dd28f1bd06dd, vfxoffset, var_2159394875de0849, model, radius, var_c4ae90cc4b070cb7, hintstring, var_6d47f89a1e72fd2f = undefined, forceupdate) {
  self.id = id;
  self.var_1481cfddc3412012 = var_1481cfddc3412012;
  self.fxid = fxid;
  self.var_b004dd28f1bd06dd = var_b004dd28f1bd06dd ?? (0, 0, 0);
  self.vfxoffset = vfxoffset ?? (0, 0, 0);
  self.var_2159394875de0849 = var_2159394875de0849;
  self.var_1ed6a068249f60a9 = model;
  self.var_1feb5e72a60b0842 = radius;
  self.var_c4ae90cc4b070cb7 = var_c4ae90cc4b070cb7;
  self.var_6d47f89a1e72fd2f = var_6d47f89a1e72fd2f;
  self.hintstring = hintstring;
  self.activeplayers = [];
  self.var_789b7a49ee864fec = undefined;
  self.forceupdate = forceupdate;

  if(!self.forceupdate && !(isnumber(var_2159394875de0849) && var_2159394875de0849 > 2048)) {
    spatial_grid::add("nightmare_shard", self);
  }
}

function private function_fc11551f81c68ef6(player, shouldactivate) {
  if(!self.var_c4ae90cc4b070cb7) {
    return;
  }

  if(shouldactivate) {
    if(!self.var_bc2d424568ef7061) {
      self.var_bc2d424568ef7061 = interaction::register_interact(self.origin + self.var_b004dd28f1bd06dd, self.var_1feb5e72a60b0842, self.var_c4ae90cc4b070cb7, self.hintstring, undefined, undefined, undefined, "HINT_BUTTON");
      self.var_bc2d424568ef7061.angles = self.angles;
      self.var_bc2d424568ef7061.struct = self;
      self.var_bc2d424568ef7061 setusableenabled(1);

      if(self.var_1ed6a068249f60a9) {
        self.var_bc2d424568ef7061 setModel(self.var_1ed6a068249f60a9);
      }

      self.var_bc2d424568ef7061 hide();
      self.var_bc2d424568ef7061 disableplayeruseforallplayers();
    }

    self.var_bc2d424568ef7061 showtoplayer(player);
    self.var_bc2d424568ef7061 enableplayeruse(player);
    return;
  }

  if(self.var_bc2d424568ef7061) {
    if(self.activeplayers.size == 0) {
      self.var_bc2d424568ef7061 delete();
      self.var_bc2d424568ef7061 = undefined;
      return;
    }

    self.var_bc2d424568ef7061 hidefromplayer(player);
    self.var_bc2d424568ef7061 disableplayeruse(player);
  }
}

function private function_382c79de39a4e172(player, shouldactivate) {
  if(!self.fxid) {
    return;
  }

  if(shouldactivate) {
    if(!self.fxent) {
      self.fxent = spawnfx(self.fxid, self.origin + self.vfxoffset, anglesToForward(self.angles), anglestoup(self.angles));
      triggerfx(self.fxent);
      self.fxent hide();
    }

    self.fxent showtoplayer(player);
    return;
  }

  if(self.fxent) {
    if(self.activeplayers.size == 0) {
      self.fxent delete();
      self.fxent = undefined;
      return;
    }

    self.fxent hidefromplayer(player);
  }
}

function private function_2b6107074e525785(player) {
  if(issubstr(self.id, "nightmare_shard_active_")) {
    return !player getplayerdata(level.var_6f9b00680ed002d8, "nmShards", self.var_1481cfddc3412012);
  } else if(issubstr(self.id, "nightmare_shard_inactive_")) {
    return player getplayerdata(level.var_6f9b00680ed002d8, "nmShards", self.var_1481cfddc3412012);
  }

  return 0;
}

function private function_872c7b07b80b8869(fxid, origin, angles, duration) {
  level endon(#"game_ended");
  fxent = spawnfx(fxid, origin, anglesToForward(angles), anglestoup(angles));
  fxent hide();
  fxent showtoplayer(self);
  triggerfx(fxent);
  wait duration ?? 0;
  fxent delete();
}

function private function_a5131162cc4215cc() {
  var_bc8236a32c0f138c = 0;

  for(i = 0; i < 50; i++) {
    if(self getplayerdata(level.var_6f9b00680ed002d8, "nmShards", i)) {
      var_bc8236a32c0f138c++;
    }
  }

  return var_bc8236a32c0f138c;
}

function function_f834288ed7f4c7bc(params) {
  debugtext = "";

  for(i = 0; i < 50; i++) {
    var_2f0ffcf9c9aae572 = self getplayerdata(level.var_6f9b00680ed002d8, "nmShards", i);
    debugtext += i + ": " + var_2f0ffcf9c9aae572 + "";

    if((i + 1) % 5 == 0) {
      debugtext += "\n";
    }
  }

  thread function_e548035f9b31d373(debugtext);

  logstring("[OB_NIGHTMARE_SHARD] " + self.name + "\n" + debugtext);
}

function function_aea8cac388f5ec79(params) {
  var_adc8da645795d231 = int(params[0]);
  var_bc8236a32c0f138c = 0;

  for(i = 0; i < 50; i++) {
    if(!self getplayerdata(level.var_6f9b00680ed002d8, "nmShards", i)) {
      level.var_43f768b5281449ba["nightmare_shard_active_" + i] function_dd48a22b4ed6bab(self);
      var_bc8236a32c0f138c++;

      if(var_bc8236a32c0f138c == var_adc8da645795d231) {
        break;
      }
    }
  }

  thread function_e548035f9b31d373("<dev string:xe5>" + self.name + "<dev string:xed>" + var_bc8236a32c0f138c + "<dev string:xf9>");
}

function function_60909aca3a3966b6(params) {
  var_1c1e51263dfb45cf = params[0];
  var_afe187ca9312a2a7 = level.var_43f768b5281449ba["nightmare_shard_active_" + var_1c1e51263dfb45cf];

  if(var_afe187ca9312a2a7) {
    self setOrigin(var_afe187ca9312a2a7.origin, 1);
  }
}

function private function_4d6b1c7b06f87683(params) {
  thread function_5054f9993a3d2d8a(params);
}

function function_e548035f9b31d373(text) {
  self notify(#"hash_641aa18a3e150391");
  self endon(#"hash_641aa18a3e150391");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!self.var_240eaa56102c75d7) {
    hud = newclienthudelem(self);
    hud.x = 400;
    hud.y = 100;
    hud.foreground = 1;
    hud.color = (0, 0, 1);
    hud.fontscale = 1.5;
    self.var_240eaa56102c75d7 = hud;
  }

  self.var_240eaa56102c75d7 setdevtext(text);
  wait 5;
  self.var_240eaa56102c75d7 setdevtext("<dev string:x10b>");
}

function private function_3bcad145da12f0a7(array) {
  newarray = [];

  foreach(struct in array) {
    if(newarray[struct.id]) {
      assertmsg("<dev string:x10c>" + struct.id + "<dev string:x133>");
    }

    newarray[struct.id] = struct;
  }
}

function private function_5054f9993a3d2d8a(params) {
  self notify(#"hash_d96d21d07de93952");
  self endon(#"hash_d96d21d07de93952");
  me = isPlayer(self) ? self : level.players[0];

  if(!me) {
    return;
  }

  if(level.var_cc33894a2bc27161) {
    level.var_cc33894a2bc27161 = 0;
    return;
  }

  level.var_cc33894a2bc27161 = 1;

  while(true) {
    if(!me) {
      break;
    }

    foreach(var_47b010b770bf2267 in level.var_43f768b5281449ba) {
      var_1c1131a3780225fe = me getplayerdata(level.var_6f9b00680ed002d8, "<dev string:x14b>", var_47b010b770bf2267.var_1481cfddc3412012);
      var_a02acd7d1a25fde1 = 0;

      if(issubstr(var_47b010b770bf2267.id, "<dev string:x154>")) {
        var_a02acd7d1a25fde1 = 1;
      }

      if(var_1c1131a3780225fe && var_a02acd7d1a25fde1 || !var_1c1131a3780225fe && !var_a02acd7d1a25fde1) {
        me function_bcbe45b27ab30c35(var_47b010b770bf2267, var_47b010b770bf2267.id, var_1c1131a3780225fe ? (0, 1, 0) : (1, 0, 0));
      }
    }

    waitframe();
  }
}

function private function_bcbe45b27ab30c35(target, var_487c7510603edfd9, color, sphere_radius) {
  if(!isDefined(var_487c7510603edfd9)) {
    var_487c7510603edfd9 = "<dev string:x10b>";
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  if(!isDefined(sphere_radius)) {
    sphere_radius = 4;
  }

  if(!target || !target.origin || !self) {
    return 0;
  }

  line(self.origin, target.origin, color);
  sphere(target.origin, sphere_radius, color);
  print3d(target.origin, var_487c7510603edfd9 + "<dev string:x16c>" + length(target.origin - self.origin) + "<dev string:x16f>", color, 1, 0.5, 1, 1);
  return 1;
}

# /