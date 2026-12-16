/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7204344a1167b7a8.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_32d93a194074fa6a;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_6981400abfcd765c;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\common\powerups\powerups;
#using scripts\mp\hud_message;
#using scripts\mp\rank;

#namespace namespace_dbe99c6e40a11f7e;

function autoexec main() {
  if(getdvarint(@ "hash_5f4c8ff726eb8e87", 0)) {
    level thread init();

    debug_init();
  }
}

function init() {
  namespace_567218689409ed7a::init(&function_3ee3b5dc0ba61dc4, &function_4aa1d175b03e7bb2, 1);
  wait 1;
  root = powerups::function_8ee77fc699f9d8c3();
  bundle = powerups::function_7b1dd8e8c5ce76a0();
  root.var_6e722124536aa109 = getdvarfloat(@ "hash_7948f34b09080935", bundle.var_1f33ff37e7838dbc);
  root.var_641661c7073dd003 = getdvarfloat(@ "hash_4e713f489454977f", bundle.var_3d01bdd4221215e2);
  root.var_6cd2e2a3fe7ea414 = getdvarfloat(@ "hash_59bd7161c6f93044", bundle.var_3a8d076dd0f5523c);
  root.ftue_enabled = getdvarint(@ "hash_f5cbffbd7abd0eb8", 1);
  root.var_5bedcf2850c2985f = getdvarint(@ "hash_7a7f041ab83276e7", 1);
  utility::registersharedfunc(#"powerups", #"dopowerupscoreevent", &function_4dfff50b5990a2f1);
  utility::registersharedfunc(#"powerups", #"droppowerup", &function_c1bcd808300a53e7);
  root.var_f5dfcec9ed595419 = 1;
  root.var_590db19d7aaa65 = 1;
  utility::registersharedfunc(#"powerups", #"dopowerupscoreevent", &function_4dfff50b5990a2f1);
  utility::registersharedfunc(#"powerups", #"droppowerup", &function_c1bcd808300a53e7);
  utility::registersharedfunc(#"powerups", #"hash_83f466ecbcf4b5c", &function_aaf3aad5434f15e6);
  utility::registersharedfunc(#"powerups", #"hash_b62399caeae7e835", &function_32002226bb48a278);
  level.powerup_timeout_override = &function_d05fabffa0ed7c2e;
  level thread function_de768942f7b39402();
}

function function_de768942f7b39402() {
  level endon(#"game_ended");
  level waittill(#"prematch_fade_done");
  init_callbacks();
}

function init_callbacks() {
  root = powerups::function_8ee77fc699f9d8c3();

  if(root.var_6e722124536aa109 > 0) {
    level callback::add("lootcache_looted", &function_ab18818ac78184d1);
  }

  if(root.var_641661c7073dd003 > 0) {
    level callback::add(#"player_death", &function_25d98b3e4f8404eb);
    level callback::add("on_ai_killed", &function_86be59809e5021a4);
  }

  if(!function_347b1d7244bb492a()) {
    foreach(powerup in root.powerups) {
      if(isDefined(powerup.scriptable)) {
        scriptable::scriptable_addusedcallbackbypart(powerup.scriptable, &function_73a13f9356310ce7);
      }
    }
  }
}

function function_25d98b3e4f8404eb(params) {
  foreach(ref in self.var_bb807542a9b20cf0) {
    powerups::function_e9316ecd77ceb343("hud_powerup_" + ref);
  }

  powerups::function_b6d20332b27fa42e();
  function_9ff23442f3fea29c(params.attacker);
}

function function_86be59809e5021a4(params) {
  function_9ff23442f3fea29c(params.eattacker);
}

function function_9ff23442f3fea29c(attacker) {
  if(attacker == self || !isPlayer(attacker) || attacker br_public::isplayeringulag() || self.vehicle) {
    if(getdvarint(@ "hash_340406f5e0972920")) {
      if(!isDefined(attacker)) {
        function_f92b2dbeab56ebb(self.origin, "<dev string:x24>", "<dev string:x52>", 0);
      }

      if(attacker == self) {
        function_f92b2dbeab56ebb(self.origin, "<dev string:x56>", "<dev string:x52>", 0);
      }

      if(!isPlayer(attacker)) {
        function_f92b2dbeab56ebb(self.origin, "<dev string:x7e>", "<dev string:x52>", 0);
      }
    }

    return;
  }

  root = powerups::function_8ee77fc699f9d8c3();
  roll = randomfloatrange(0, 1);
  var_dcef9be67174ef20 = isPlayer(self) ? root.var_641661c7073dd003 : root.var_6cd2e2a3fe7ea414;
  var_dcef9be67174ef20 *= root.var_f5dfcec9ed595419;

  if(roll > var_dcef9be67174ef20) {
    if(getdvarint(@ "hash_340406f5e0972920")) {
      var_8ab5b154237cd1cf = isPlayer(self) ? "<dev string:xab>" : "<dev string:xb2>";
      function_f92b2dbeab56ebb(self.origin, "<dev string:xb5>" + var_8ab5b154237cd1cf + "<dev string:xc4>" + roll + "<dev string:xd5>" + var_dcef9be67174ef20 + "<dev string:xe7>", "<dev string:x52>", 0);
    }

    return;
  }

  context = spawnStruct();
  context.player = attacker;
  context.victim = self;
  context.method = "kill";

  if(getdvarint(@ "hash_340406f5e0972920")) {
    var_8ab5b154237cd1cf = isPlayer(self) ? "<dev string:xab>" : "<dev string:xb2>";
    function_f92b2dbeab56ebb(self.origin, "<dev string:xb5>" + var_8ab5b154237cd1cf + "<dev string:xc4>" + roll + "<dev string:xe9>" + var_dcef9be67174ef20 + "<dev string:xe7>", "<dev string:xfb>", 0);
  }

  level thread function_9dc6ca249bdd2cd3(self.origin, context);
}

function function_ab18818ac78184d1(params) {
  root = powerups::function_8ee77fc699f9d8c3();

  if(params.player br_public::isplayeringulag()) {
    return;
  }

  roll = randomfloatrange(0, 1);

  if(roll > root.var_6e722124536aa109 * root.var_f5dfcec9ed595419) {
    if(getdvarint(@ "hash_340406f5e0972920")) {
      function_f92b2dbeab56ebb(params.cacheinstance.origin, "<dev string:x101>" + roll + "<dev string:xd5>" + root.var_6e722124536aa109 + "<dev string:xe7>", "<dev string:x52>", 0);
    }

    return;
  }

  var_de871460bc51277b = var_de871460bc51277b ?? params.cacheinstance.origin;
  var_a8613ee6f50b32dc = undefined;
  var_6e42fa8934079576 = isDefined(var_a8613ee6f50b32dc) ? anglesToForward(params.cacheinstance.angles + (0, var_a8613ee6f50b32dc, 0)) : anglestoleft(params.cacheinstance.angles);
  spawn_origin = var_de871460bc51277b + var_6e42fa8934079576 * 50 + (0, 0, root.powerup_vars["drop_height_offset"]);
  context = spawnStruct();
  context.player = params.player;
  context.cache = params.cacheinstance;
  context.method = "cache";
  context.var_de871460bc51277b = var_de871460bc51277b;

  if(getdvarint(@ "hash_340406f5e0972920")) {
    function_f92b2dbeab56ebb(params.cacheinstance.origin, "<dev string:x101>" + roll + "<dev string:xe9>" + root.var_6e722124536aa109 + "<dev string:xe7>", "<dev string:xfb>", 0);
  }

  level thread function_9dc6ca249bdd2cd3(spawn_origin, context);
}

function function_9dc6ca249bdd2cd3(location, context) {
  root = powerups::function_8ee77fc699f9d8c3();

  if(isDefined(context)) {
    powerup = function_c7f1f2207b6657bc(location, context);
  } else {
    powerup = utility::array_random(root.var_cdd9ffb88ab17460);
  }

  source = "undefined";

  switch (context.method) {
    case #"hash_dc0a55772fe305c5":
      source = "cache";
      break;
    case #"hash_611825599f1b56f9":
      source = isPlayer(context.victim) ? "player" : "ai";
      break;
  }

  function_52bad1f01672b8e4(powerup, source);
  function_c1bcd808300a53e7(powerup, location);
}

function function_c7f1f2207b6657bc(location, context) {
  if(getdvarint(@ "hash_340406f5e0972920")) {
    var_f1e47669f7416b3e = 0;
  }

  root = powerups::function_8ee77fc699f9d8c3();
  weights = [];
  sum = 0;

  foreach(powerup_ref in root.var_cdd9ffb88ab17460) {
    if(context.player.var_631ee2c4edd21820 == powerup_ref) {
      if(getdvarint(@ "hash_340406f5e0972920")) {
        function_f92b2dbeab56ebb(location, "<dev string:x125>" + powerup_ref + "<dev string:x12f>", "<dev string:x52>", var_f1e47669f7416b3e);
        var_f1e47669f7416b3e++;
      }

      continue;
    }

    info = powerups::function_f8915bbacc690486(powerup_ref);

    if(isDefined(info.func_should_drop_with_regular_powerups)) {
      var_66646fcceb16b26f = [[info.func_should_drop_with_regular_powerups]]();

      if(!var_66646fcceb16b26f) {
        if(getdvarint(@ "hash_340406f5e0972920")) {
          function_f92b2dbeab56ebb(location, "<dev string:x125>" + powerup_ref + "<dev string:x157>", "<dev string:x52>", var_f1e47669f7416b3e);
          var_f1e47669f7416b3e++;
        }

        continue;
      }
    }

    chance = 1;

    switch (context.method) {
      case #"hash_611825599f1b56f9":
        chance = info.var_3d01bdd4221215e2 ?? chance;
        break;
      case #"hash_dc0a55772fe305c5":
        chance = info.var_1f33ff37e7838dbc ?? chance;
        break;
    }

    if(isDefined(info.var_73b0c01f8e3a1d0e)) {
      chance = [[info.var_73b0c01f8e3a1d0e]](chance, context);
    }

    if(chance <= 0) {
      if(getdvarint(@ "hash_340406f5e0972920")) {
        function_f92b2dbeab56ebb(location, "<dev string:x125>" + powerup_ref + "<dev string:x170>", "<dev string:x52>", var_f1e47669f7416b3e);
        var_f1e47669f7416b3e++;
      }

      continue;
    }

    weight = int(1000 * chance);
    weights[powerup_ref] = weight;
    sum += weight;
  }

  var_ddf24b010015c8af = randomintrange(0, sum);
  var_c4f08400c4885fc5 = "";

  foreach(powerup_ref, weight in weights) {
    var_ddf24b010015c8af -= weight;

    if(var_ddf24b010015c8af <= 0) {
      var_c4f08400c4885fc5 = powerup_ref;
      break;
    }
  }

  context.player.var_631ee2c4edd21820 = var_c4f08400c4885fc5;

  if(getdvarint(@ "hash_340406f5e0972920")) {
    foreach(powerup_ref, weight in weights) {
      if(powerup_ref == var_c4f08400c4885fc5) {
        function_f92b2dbeab56ebb(location, "<dev string:x125>" + powerup_ref + "<dev string:x188>" + weight, "<dev string:xfb>", var_f1e47669f7416b3e);
      } else {
        function_f92b2dbeab56ebb(location, "<dev string:x125>" + powerup_ref + "<dev string:x188>" + weight, "<dev string:x193>", var_f1e47669f7416b3e);
      }

      var_f1e47669f7416b3e++;
    }
  }

  return var_c4f08400c4885fc5;
}

function function_347b1d7244bb492a() {
  return getdvarint(@ "hash_22a13e9daae02e19", 0) == 0;
}

function function_77c68420f36bbaa0(player) {
  level endon(#"game_ended");

  if(!player val::get("powerup_pickup")) {
    return false;
  }

  root = powerups::function_8ee77fc699f9d8c3();
  info = powerups::function_f8915bbacc690486(self.ref);

  if(!info.var_a5947be6c50a6f68 && !isPlayer(player)) {
    return false;
  }

  if(!info.powerupcanpickupinlaststand && player.inlaststand) {
    return false;
  }

  level thread function_9cb32c6aa5df51(self.ref);
  utility::function_7c10ea82c1e305b8("effects", "grab");
  utility::function_7c10ea82c1e305b8("model", "hide");

  if(isDefined(info.var_45d15f3dfa9e51c3)) {
    a_players = player powerups::function_d9e236f6cd5a99a4(self.ref, self.origin);

    foreach(var_299cbdc598dfc72e in a_players) {
      if(isalive(var_299cbdc598dfc72e)) {
        var_299cbdc598dfc72e function_917833ebc5dec151(info.var_45d15f3dfa9e51c3);
      }
    }
  }

  level callback::callback(#"player_powerup", {
    #player: player, #powerup: self
  });
  player powerups::powerup_activate(self.ref, self);

  if(isDefined(info.splashreference)) {
    player hud_message::showsplash(info.splashreference);
  }

  player namespace_9d8e359c3b1041e5::dopowerupscoreeventsharedfunc();

  if(!isDefined(player.var_aba5734958a86143)) {
    player.var_aba5734958a86143 = [];
  }

  if(root.ftue_enabled && !player.var_aba5734958a86143[self.ref]) {
    player.var_aba5734958a86143[self.ref] = 1;
    player thread ftue_play(self.ref);
  }

  self notify(#"powerup_grabbed", player);
  thread function_a77cdd5e98c61643();
  return true;
}

function function_8e55608e34fdffe4(var_e272431efe9b6f6f) {
  root = powerups::function_8ee77fc699f9d8c3();

  foreach(ref, powerup in root.powerups) {
    if(powerup.scriptable == var_e272431efe9b6f6f) {
      return ref;
    }
  }
}

function function_73a13f9356310ce7(instance, part, state, player, bautouse, usestring) {
  if(!isDefined(instance.ref)) {
    instance.ref = function_8e55608e34fdffe4(part);
  }

  instance function_77c68420f36bbaa0(player);
}

function function_c1bcd808300a53e7(powerup_ref, spawn_pos, var_54e3619c650b5218) {
  root = powerups::function_8ee77fc699f9d8c3();
  info = powerups::function_f8915bbacc690486(powerup_ref);

  if(!isDefined(info.scriptable)) {
    return powerups::powerup_drop(powerup_ref, spawn_pos, var_54e3619c650b5218);
  }

  height_offset = (0, 0, root.powerup_vars["drop_height_offset"]);
  ground_pos = getgroundposition(spawn_pos, 1, 15000);

  if(spawn_pos[2] - ground_pos[2] >= 15000) {
    return;
  }

  ground_pos += height_offset;
  payload = calcscriptablepayloadgravityarc(spawn_pos, ground_pos);
  powerup = spawnscriptable(info.scriptable, ground_pos, (0, 0, 0), undefined, payload);
  powerup utility::function_7c10ea82c1e305b8("effects", "spawn");
  powerup utility::function_7c10ea82c1e305b8("model", root.var_5bedcf2850c2985f ? "dropped" : "show");
  powerup.ref = powerup_ref;
  var_431b27fafafe9216 = powerup utility::function_7c45b71b8e0d3cff();

  if(function_347b1d7244bb492a()) {
    if(isDefined(var_431b27fafafe9216) && !isDefined(var_431b27fafafe9216.groundent.vehicletype)) {
      powerup utility::scriptable_setparententity(var_431b27fafafe9216.groundent, var_431b27fafafe9216.localorigin + height_offset, var_431b27fafafe9216.localangles);
      powerup.trigger = spawn("trigger_radius", ground_pos, 0, 10, 10);
      powerup.trigger enablelinkTo();
      powerup.trigger linkTo(var_431b27fafafe9216.groundent, "", var_431b27fafafe9216.localorigin + height_offset, var_431b27fafafe9216.localangles);
    } else {
      powerup.trigger = spawn("noent_volume_trigger_radius", ground_pos, 0, 10, 10);
    }
  }

  powerup thread function_582a75d142142a41(var_54e3619c650b5218);

  if(function_347b1d7244bb492a()) {
    powerup thread function_3bc3921a4bffc614(1);
  }

  powerup thread function_1cc6bc5082784d23();
  return powerup;
}

function function_582a75d142142a41(var_54e3619c650b5218) {
  if(var_54e3619c650b5218 < 0) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"powerup_grabbed");
  self endon(#"hash_eb1606b32e26dbc8");
  self endon(#"death");
  powerup_info = powerups::function_f8915bbacc690486(self.ref);
  lifetime = var_54e3619c650b5218 ?? powerup_info.var_60abd2a73af466c4;
  blinktime = 10;
  var_f871cc195317af90 = 3;
  var_94adba0a81c4216c = lifetime - blinktime;
  wait var_94adba0a81c4216c;
  self.var_e273a3c3affc79c0 = 0.5;
  self.var_72dc8ded5cc26e19 = "blink_show_audio";
  childthread function_9beadc48d51ffee9();
  wait blinktime - var_f871cc195317af90;
  self.var_e273a3c3affc79c0 = 0.25;
  self.var_72dc8ded5cc26e19 = "blink_show";
  wait var_f871cc195317af90;
  utility::function_7c10ea82c1e305b8("blink", "off");
  utility::function_7c10ea82c1e305b8("effects", "timed_out");
  utility::function_7c10ea82c1e305b8("model", "hide");
  thread function_a77cdd5e98c61643();
}

function function_9beadc48d51ffee9() {
  state = 1;

  while(true) {
    state = !state;
    state_name = state ? "blink_hide_audio" : self.var_72dc8ded5cc26e19;
    utility::function_7c10ea82c1e305b8("blink", state_name);
    wait self.var_e273a3c3affc79c0;
  }
}

function function_3bc3921a4bffc614(delay) {
  level endon(#"game_ended");
  self endon(#"hash_eb1606b32e26dbc8");
  self endon(#"death");
  wait delay;
  root = powerups::function_8ee77fc699f9d8c3();

  while(true) {
    self.trigger waittill(#"trigger", ent);
    player = ent;

    if(isDefined(root.var_d3bf519d8023999a)) {
      player = ent[[root.var_d3bf519d8023999a]]();
    }

    if(isDefined(player) && player::isreallyalive(player)) {
      if(function_77c68420f36bbaa0(player)) {
        return;
      }
    }
  }
}

function function_1cc6bc5082784d23() {
  self endon(#"death");
  self endon(#"hash_eb1606b32e26dbc8");
  level waittill(#"game_ended");
  thread function_a77cdd5e98c61643();
}

function function_aaf3aad5434f15e6(mod) {
  root = powerups::function_8ee77fc699f9d8c3();
  root.var_f5dfcec9ed595419 = max(mod, 1);
}

function function_32002226bb48a278(mod) {
  root = powerups::function_8ee77fc699f9d8c3();
  root.var_590db19d7aaa65 = max(mod, 0.1);
}

function function_d05fabffa0ed7c2e(lifetime) {
  root = powerups::function_8ee77fc699f9d8c3();
  return lifetime * root.var_590db19d7aaa65;
}

function function_917833ebc5dec151(alias) {
  soundname = tolower(alias);

  if(soundexists(soundname)) {
    if(!isDefined(self.var_7325e0e63abc4e1f)) {
      self.var_7325e0e63abc4e1f = 0;
    }

    if(self.var_7325e0e63abc4e1f - gettime() < 0) {
      soundlength = lookupsoundlength(soundname, 1);
      self.var_7325e0e63abc4e1f = gettime() + soundlength;
      self playsoundtoplayer(soundname, self);
    }
  }
}

function ftue_play(ref) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!ftue_progress::ftue_enabled()) {
    return;
  }

  if(!isDefined(ref)) {
    return;
  }

  tip = hashcat(#"powerup_", ref);
  ftue_tip::function_c9cca7ed21647155(tip);
  wait 8;
  params = {
    #duration: 8
  };
  ftue_tip::function_84dafc5c5a3f97ff(tip, 1, params);
  self notify(#"hash_326f272aeeb9057");
}

function function_a77cdd5e98c61643() {
  self notify(#"hash_eb1606b32e26dbc8");

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  wait 0.25;
  self freescriptable();
}

function function_3ee3b5dc0ba61dc4(eventstring, points, victim) {
  if(!isPlayer(self) || player::isinlaststand(self)) {
    return;
  }

  points::doscoreevent(eventstring, undefined, points, undefined, victim, undefined, undefined, undefined, undefined, 1);
}

function function_4aa1d175b03e7bb2(value) {
  assert(isPlayer(self), "<dev string:x19a>");
  self.point_scalar = value;
  rank::addrankxpmultiplier(value, "br_poweurup");
}

function function_4dfff50b5990a2f1() {
  if(!isPlayer(self)) {
    return;
  }

  thread points::doscoreevent(#"br_powerup");
}

function function_9cb32c6aa5df51(powerup_name) {
  eventparams = [];
  eventparams[eventparams.size] = "powerup_name";
  eventparams[eventparams.size] = powerup_name;
  dlog_recordevent("dlog_event_br_powerup_collected", eventparams);
}

function function_52bad1f01672b8e4(powerup_name, spawn_method) {
  eventparams = ["powerup_name", powerup_name, "spawn_method", spawn_method];
  dlog_recordevent("dlog_event_br_powerup_spawned", eventparams);
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x1c6>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d3>", "<dev string:x1e8>", &function_8c05c64a7542ebf6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x20c>", "<dev string:x21c>", &function_c3d5aff16a51ed5d);
  devgui::function_77df7fe7dd273e10();
}

function function_8c05c64a7542ebf6() {
  origin = level.player.origin + (0, 0, 500);
  info = powerups::function_f8915bbacc690486("<dev string:x23c>");
  scriptable_name = info.scriptable;
  ent = spawn("<dev string:x24a>", origin);
  ent setModel("<dev string:x257>");
  powerup = spawnscriptable(scriptable_name, origin, (0, 0, 0));
  powerup utility::function_7c10ea82c1e305b8("<dev string:x262>", "<dev string:x26a>");
  powerup utility::scriptable_setparententity(ent, (0, 0, 0), (0, 0, 0));
  ent thread function_b7b101579f3d647c();
  ent = spawn("<dev string:x24a>", origin);
  ent setModel("<dev string:x257>");
  powerup = spawnscriptable(scriptable_name, origin, (0, 0, 0));
  powerup utility::function_7c10ea82c1e305b8("<dev string:x262>", "<dev string:x26a>");
  powerup utility::scriptable_setparententity(ent, (0, 0, 0), (0, 0, 0));
  ent thread function_6e48b71b6315e671();
  ent = spawn("<dev string:x24a>", origin);
  ent setModel("<dev string:x257>");
  powerup = spawnscriptable(scriptable_name, origin, (0, 0, 0));
  powerup utility::function_7c10ea82c1e305b8("<dev string:x262>", "<dev string:x26a>");
  powerup utility::scriptable_setparententity(ent, (0, 100, 0), (0, 0, 0));
  ent thread function_6e48b61b6315e43e();
}

function function_b7b101579f3d647c() {
  origin = self.origin;

  while(true) {
    newpos = origin;
    newpos += (0, 250, 0) * sin(gettime() * 0.05);
    newpos += (250, 0, 0) * cos(gettime() * 0.05);
    self.origin = newpos;
    waitframe();
  }
}

function function_6e48b71b6315e671() {
  origin = self.origin;

  while(true) {
    self moveTo(origin + (0, 0, -500), 3);
    wait 3;
    self moveTo(origin, 3);
    wait 3;
  }
}

function function_6e48b61b6315e43e() {
  while(true) {
    self rotateby((0, 180, 0), 5);
    wait 5;
  }
}

function function_c3d5aff16a51ed5d() {
  if(!getdvarint(@ "hash_340406f5e0972920")) {
    function_d54d6f4f8e92a6df();
    return;
  }

  function_ac1574f68caacd63();
}

function function_d54d6f4f8e92a6df() {
  setDvar(@ "hash_340406f5e0972920", 1);
  iprintlnbold("<dev string:x270>");
}

function function_ac1574f68caacd63() {
  setDvar(@ "hash_340406f5e0972920", 0);
  iprintlnbold("<dev string:x28b>");
  level notify(#"hash_ab17fba335cd85fd");
}

function function_f92b2dbeab56ebb(v_pos, var_166ae00b4da0d41d, str_color, var_f1e47669f7416b3e) {
  debug::print3d(v_pos, var_166ae00b4da0d41d, str_color, undefined, "<dev string:x2a7>", undefined, 1, 0.15, 35 - 2 * var_f1e47669f7416b3e);
}

# /