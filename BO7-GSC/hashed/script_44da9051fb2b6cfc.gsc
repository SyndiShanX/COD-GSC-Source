/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_44da9051fb2b6cfc.gsc
**********************************************/

#using script_11b1dfcd25787e62;
#using scripts\mp\agents\agent_utils.gsc;
#using script_44d041e3f6378fc4;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\supers;
#using scripts\mp\vehicles\damage;

#namespace super_guild_bot;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_guild_bot");
  assert(bundle, "<dev string:x24>");
  supers_mp::function_48aaa60b2ce7b8a1("super_guild_bot", undefined, undefined, &begin_use, &function_42b8ffb39222aa83);
}

function private begin_use() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_guild_bot");

  if(self.var_5f2e8944b4640169) {
    return false;
  }

  thread spawn(bundle);
  return true;
}

function private spawn(bundle) {
  level endon(#"game_ended");
  self endon(#"death");

  if(bundle.guild_bot_spawn_delay) {
    wait bundle.guild_bot_spawn_delay;
  }

  var_b55c39ad7fcab92a = function_d72fb01cc550e003(bundle);

  if(!var_b55c39ad7fcab92a || !function_793eb604e6cb411a(var_b55c39ad7fcab92a, bundle)) {
    function_7e31d9880116206a();
    return;
  }

  if(!level._effect["ally_guild_bot_swarm_attack"]) {
    level._effect["ally_guild_bot_swarm_attack"] = loadfxasset(bundle.var_ec2f4fc0f6a183fe);
  }

  var_b9fa94c5f61e9e39 = ai_spawn_director::function_e19f6a00c4bb7490("ally_guild_bot_ob", 0, 1, 1, 0, 3);
  function_64ac8c4e752f4dca(var_b9fa94c5f61e9e39, 0);
  params = {
    #var_789cb6b6be71394b: bundle.var_9e2622d7e8fed669, #var_c2e52c96e4b7b6c1: bundle.name, #var_3d14a40ab1fee5ff: bundle.hudicon, #var_8e48fe283e46f627: function_90bb13a1ee99beca(bundle), #var_cc9837556404bb83: &function_a1e5bc28c0c7f7d7, #var_b9fa94c5f61e9e39: var_b9fa94c5f61e9e39, #var_62eb9a798fdb4b6c: bundle.var_e7b9d3ca165363e1, #var_1a5070ee6c87d726: bundle.var_8152e9e9bcfc7c06, #var_8dbe0f7ca9374e84: {
      #var_4f8595de83e2cfef: bundle.var_7f6a1d44ada0749b, #radius_max: bundle.var_6fa1fc0b0631e77a, #radius_min: bundle.var_44c29bd43b3fbff8
    }, #var_611078ba810d865a: utility::function_b720276ae54a4d70(bundle.var_d670dde8e3f11a64, "Target Out Of Sight Timeout not defined for super_guild_bot.") * 1000, #var_277919b855165467: bundle.var_a18e4945244a6407, #cooldowns: function_6c00c01c0d130a4b(), #distances: function_c495256f34b790c1(), #location: var_b55c39ad7fcab92a
  };
  ob_ally_guild_bot::function_5231a2c77cc8b4eb(bundle.guild_bot_ai_type, params);
  self waittill(#"hash_ee87f7d86c4ef5a8", agent);
  disconnect_event_aggregator::function_f460203966e88ab0(&on_player_disconnect);
  agent thread function_1e33b514722659d6(bundle.usetime, bundle.var_7c5abfe4e7ae6e90, bundle.var_5d1b2de81327b11);
  agent function_8b63810f6a08c589(bundle.var_4c09401990b14d28, bundle.var_1690b72dcac49ed6);
  assert(agent, "<dev string:x4a>");
  self.var_5f2e8944b4640169 = agent;
  self.var_5f2e8944b4640169.var_521ed6bcb7ebcbb0 = function_a01af1696c6592e3();
}

function private on_player_disconnect(player) {
  player function_42b8ffb39222aa83(0, undefined);
}

function private function_8b63810f6a08c589(var_4168b869420b7a9a, var_b6de9dc725147e22) {
  if(!var_4168b869420b7a9a || !var_b6de9dc725147e22) {
    return;
  }

  if(!threatbiasgroupexists("guildbot")) {
    createthreatbiasgroup("guildbot");
    setthreatbias("guildbot", "team_two_hundred", var_4168b869420b7a9a);
    setthreatbias("guildbot", "team_hundred_ninety", var_b6de9dc725147e22);
  }

  self setthreatbiasgroup("guildbot");
}

function private function_1e33b514722659d6(use_time, sound, var_7171e3386f043368) {
  level endon(#"game_ended");
  self endon(#"death");
  wait use_time - var_7171e3386f043368;
  self playSound(sound);
}

function private function_7e31d9880116206a() {
  function_9b0065d6803f0742(self, &"hash_3a0336bd5089b1fd");
  slot = supers_mp::function_d46fc482bb0d0edd("super_guild_bot");
  supers_mp::refundsuper(slot);
}

function private function_d72fb01cc550e003(bundle) {
  var_f774377c0b22ed7b = bundle.guild_bot_spawn_angles ?? 0;
  forward_vector = anglesToForward(self.angles);
  current_angle = var_f774377c0b22ed7b;
  var_46f55ab0c22fe66b = 24;
  var_4d020ff6a53caedb = 15;
  var_8b5dfaab5f6ad26b = 50;

  for(i = 0; i < var_4d020ff6a53caedb; i++) {
    spawn_angles = (0, current_angle, 0);
    var_b8a8aa974e628787 = rotatevector(forward_vector, spawn_angles * -1);
    var_49afe58e30f58ad9 = vectorNormalize(var_b8a8aa974e628787) * bundle.var_c09cd6416c22d23a;
    var_5b670d3bc8ba6f8c = self.origin + var_49afe58e30f58ad9;
    var_f8cf8404481675d4 = getclosestpointonnavmesh(var_5b670d3bc8ba6f8c);

    if(getdvarint(@ "hash_8feb3c04fc621c4a", 0)) {
      sphere(var_f8cf8404481675d4, 16, (1, 0, 0), 0, 100);
    }

    var_1ee22348ced85e75 = getgroundposition(var_f8cf8404481675d4, 12);
    var_b55c39ad7fcab92a = var_1ee22348ced85e75 + (0, 0, 5);
    trace_start = self.origin + (0, 0, var_8b5dfaab5f6ad26b);
    result = trace::ray_trace(trace_start, var_b55c39ad7fcab92a, self, undefined, 0, 0, 0, undefined, self.team);

    if(getdvarint(@ "hash_8feb3c04fc621c4a", 0)) {
      line(trace_start, var_b55c39ad7fcab92a, (0, 1, 0), 1, 0, 100);
      sphere(var_b55c39ad7fcab92a, 16, (0, 1, 0), 0, 100);

      if(result["<dev string:x90>"] < 0.9) {
        debugstar(result["<dev string:x99>"], (0, 1, 0), 100, "<dev string:xa2>");
      }
    }

    if(result["fraction"] > 0.9) {
      return var_b55c39ad7fcab92a;
    }

    current_angle += var_46f55ab0c22fe66b;
  }
}

function private function_a1e5bc28c0c7f7d7(owner) {
  slot = supers_mp::function_d46fc482bb0d0edd("super_guild_bot");
  owner thread supers_mp::function_719fe414226610d0(slot, self);
  owner agent_utils::function_bc89b9076dd93902(&function_943d8dd3946c8611);
  owner agent_utils::function_83de736d67f930bf(&function_943d8dd3946c8611);

  if(!isDefined(owner.var_1a7d1b6efaad038f)) {
    owner.var_1a7d1b6efaad038f = [];
  }

  owner.var_1a7d1b6efaad038f[owner.var_1a7d1b6efaad038f.size] = &function_aa9126731a497a96;
  owner damage::set_post_mod_damage_callback("veh_guild_sentry_turret", &function_a03877fcbd187e7c);
  function_ebe1c45c9667070b(owner);
  self setscriptablepartstate("spawn", "fade_in");
  owner notify(#"hash_ee87f7d86c4ef5a8", self);
}

function private function_90bb13a1ee99beca(bundle) {
  var_ec1c9b2d13137cfc = utility::function_b720276ae54a4d70(bundle.var_d33494bc0a84d856, "Death Explosion Damage not defined for super_guild_bot.");
  var_8e48fe283e46f627 = {
    #var_b7b08bd246ebbb38: bundle.var_1ae8beee7724a693, #var_1488d5b0b0d8e0ea: bundle.var_6e12a85ddc9dc67, #delay: bundle.var_9a9b974cd6423a66, #radius: utility::function_b720276ae54a4d70(bundle.var_4b4336589a2b30e5, "Death Explosion Radius not defined for super_guild_bot."), #damage: function_6ae208851e863c0e(var_ec1c9b2d13137cfc), #vfx: utility::function_b720276ae54a4d70(bundle.var_c3de5e85086c4c15, "Death Explosion VFX not defined for super_guild_bot.")
  };
  return var_8e48fe283e46f627;
}

function private function_c495256f34b790c1() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_guild_bot");
  distances = [];
  distances["follow_owner"] = utility::function_b720276ae54a4d70(bundle.var_a42ddcb2ba24c861, "Follow Distance not defined for super_guild_bot.");
  distances["revive_teammate"] = utility::function_b720276ae54a4d70(bundle.var_c2ec81dc201c7ef5, "Revive Distance not defined for super_guild_bot.");
  distances["vertical_teleport"] = utility::function_b720276ae54a4d70(bundle.var_5de47359aa9d5a86, "Vertical Teleport Distance not defined for super_guild_bot.");
  distances["horizontal_teleport"] = utility::function_b720276ae54a4d70(bundle.var_39e96a1d9978c760, "Horizontal Teleport Distance not defined for super_guild_bot.");
  distances["post_teleport_distance"] = utility::function_b720276ae54a4d70(bundle.var_71b83b2f968d362e, "Post Teleport Spawn Distance not defined for super_guild_bot.");
  distances["follow_owner_combat"] = utility::function_b720276ae54a4d70(bundle.var_74f4ba0ebbfcab86, "Combat Distance not defined for super_guild_bot.");
  distances["revive_range"] = utility::function_b720276ae54a4d70(bundle.var_95e0a4f30cf3d93b, "Revive Range not defined for super_guild_bot.");
  distances["perfect_awareness_zone"] = utility::function_b720276ae54a4d70(bundle.var_9f74b79a26c27281, "Perfect Awareness Zone Radius not defined for super_guild_bot.");
  distances["ping_range"] = utility::function_b720276ae54a4d70(bundle.var_5fafabcbd2a75a34, "Ping Radius not defined for super_guild_bot.");
  distances["update_combat_max_horizontal_distance"] = utility::function_b720276ae54a4d70(bundle.var_e4b15b6e3ea6f901, "Combat Max Horizontal Distance not defined for super_guild_bot.");
  distances["update_combat_max_vertical_distance"] = utility::function_b720276ae54a4d70(bundle.var_406ac46b8887a14f, "Combat Max Vertical Distance not defined for super_guild_bot.");
  distances["update_combat_target_offset"] = utility::function_b720276ae54a4d70(bundle.var_752ef883d72c6ca6, "Combat Target Offset Distance not defined for super_guild_bot.");
  return distances;
}

function private function_6c00c01c0d130a4b() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_guild_bot");
  cooldowns = [];
  cooldowns["follow_owner"] = utility::function_b720276ae54a4d70(bundle.var_ec16c9c1d5a534ab, "Follow Cooldown not defined for super_guild_bot.");
  cooldowns["follow_owner_combat"] = utility::function_b720276ae54a4d70(bundle.var_ec16c9c1d5a534ab, "Follow Cooldown not defined for super_guild_bot.");
  cooldowns["wander"] = utility::function_b720276ae54a4d70(bundle.var_bab692630b4dd0c7, "Wander Cooldown not defined for super_guild_bot.");
  cooldowns["update_combat_position"] = utility::function_b720276ae54a4d70(bundle.var_da57a4208316e5c6, "Combat Position Update Cooldown not defined for super_guild_bot.");
  return cooldowns;
}

function private function_793eb604e6cb411a(var_b55c39ad7fcab92a, bundle) {
  var_195ea6ef6b6345c6 = bundle.var_5648ff22c3b4fdb0;
  return distancesquared(self.origin, var_b55c39ad7fcab92a) < squared(var_195ea6ef6b6345c6);
}

function private function_ebe1c45c9667070b(owner) {
  self.health = self.basemaxhealth;
  self.maxhealth = self.basemaxhealth;

  if(!owner.var_f6ce3f6c3c2ead86.bundle.var_f50b3b23de04975a) {
    return;
  }

  self.health = owner.var_f6ce3f6c3c2ead86.bundle.var_f50b3b23de04975a;
  self.maxhealth = self.health;
}

function private function_42b8ffb39222aa83(fromdeath, attacker) {
  if(self.var_5f2e8944b4640169) {
    thread ob_ally_guild_bot::destroy();
  }

  thread function_3aae145ae636a2de();
}

function private function_3aae145ae636a2de() {
  self waittill(#"hash_baf3d7fbb356c375");
  agent_utils::function_e677ab9f3cd1927e(&function_943d8dd3946c8611);
  agent_utils::function_def5273cfe3c9109(&function_943d8dd3946c8611);
  self.var_1a7d1b6efaad038f = arrayremove(self.var_1a7d1b6efaad038f, &function_aa9126731a497a96);
  damage::set_post_mod_damage_callback("veh_guild_sentry_turret", undefined);
  self.var_5f2e8944b4640169 = undefined;
}

function private function_943d8dd3946c8611(var_fbf1df48ead5af97) {
  if(function_88b0a5370ebd10c4()) {
    return 0;
  }

  attacker = var_fbf1df48ead5af97.eattacker;
  guild_bot = var_fbf1df48ead5af97.einflictor;

  if(function_5dca60c2526aa657(var_fbf1df48ead5af97)) {
    guild_bot = attacker.var_1edc10c8f3e1a548;
  } else if(!function_1942fae7cd5d63c(var_fbf1df48ead5af97)) {
    return var_fbf1df48ead5af97.idamage;
  }

  assert(guild_bot.owner, "<dev string:xac>");
  var_5454f57201136c19 = function_9cab093b7664c852(var_fbf1df48ead5af97, guild_bot);
  var_70361a507e61400e = guild_bot.owner function_6ae208851e863c0e(var_5454f57201136c19);
  final_damage = guild_bot.owner function_dd72a7dfd8f65657(var_70361a507e61400e);
  ob_ally_guild_bot::function_943d8dd3946c8611(var_fbf1df48ead5af97, guild_bot);
  return final_damage;
}

function private function_88b0a5370ebd10c4() {
  return self.immune || self.var_76c036f3ce39e20c;
}

function private function_1942fae7cd5d63c(var_fbf1df48ead5af97) {
  return var_fbf1df48ead5af97.eattacker.var_5f2e8944b4640169 && var_fbf1df48ead5af97.einflictor == var_fbf1df48ead5af97.eattacker.var_5f2e8944b4640169;
}

function private function_5dca60c2526aa657(var_fbf1df48ead5af97) {
  return var_fbf1df48ead5af97.smeansofdeath == "MOD_EXPLOSIVE" && isDefined(var_fbf1df48ead5af97.eattacker.var_1edc10c8f3e1a548);
}

function private function_6ae208851e863c0e(var_5454f57201136c19) {
  var_5ac151199d389748 = var_5454f57201136c19;

  if(self.var_f6ce3f6c3c2ead86.bundle.var_97937c6b3cd7aea0) {
    var_5ac151199d389748 = var_5454f57201136c19 * self.var_f6ce3f6c3c2ead86.bundle.var_97937c6b3cd7aea0;
  }

  var_da9202af0e5007b4 = utility::callsharedfunc("super_guild_bot", #"hash_ffc1151316e7ea15");

  if(var_da9202af0e5007b4) {
    var_5ac151199d389748 *= var_da9202af0e5007b4;
  }

  return var_5ac151199d389748;
}

function private function_dd72a7dfd8f65657(damage) {
  multiplier = level.var_bb86f77304f193c4.var_54fe9ffb47ebdeb4;

  if(multiplier) {
    return (damage * multiplier);
  }

  return damage;
}

function private function_9cab093b7664c852(var_fbf1df48ead5af97, guild_bot) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_guild_bot");

  if(function_5dca60c2526aa657(var_fbf1df48ead5af97)) {
    return bundle.var_d33494bc0a84d856;
  }

  if(var_fbf1df48ead5af97.smeansofdeath == "MOD_PROJECTILE_SPLASH") {
    return guild_bot.var_521ed6bcb7ebcbb0.var_5e481a9aec869f8a;
  } else if(var_fbf1df48ead5af97.smeansofdeath == "MOD_MELEE") {
    return bundle.var_e646a3aef075ba88;
  } else if(self.type == "human") {
    return bundle.var_74d29b8224d0090a;
  } else if(self.type == "zombie") {
    return bundle.var_49358201922cabb7;
  }

  return var_fbf1df48ead5af97.idamage;
}

function private function_a01af1696c6592e3() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_guild_bot");
  var_521ed6bcb7ebcbb0 = {
    #var_a0e3497b50010602: bundle.var_db7c79f5aadb68c1, #var_22056020fa2f5751: level._effect["ally_guild_bot_swarm_attack"], #var_c23d4e1ed4973bda: bundle.var_9a19b3057f4074c, #var_d4a6f3298c9a4e6a: bundle.var_dafa242562655f18, #var_cf032c972bb45fc9: bundle.var_9dec5b8c99bb47ff, #var_5e481a9aec869f8a: bundle.var_76a41be6d2db364c, #var_8798ee0eb1388ac1: bundle.var_90e1692624984c2e, #var_258b7dc6c1bbbd92: bundle.var_64ead5d4605f4b57
  };
  return var_521ed6bcb7ebcbb0;
}

function private function_aa9126731a497a96(dmg_struct) {
  if(!function_14e99bab1258d8e9(dmg_struct.einflictor, dmg_struct.eattacker)) {
    return dmg_struct.damage;
  }

  owner = dmg_struct.eattacker;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_guild_bot");
  var_352084feb8221e9c = bundle.var_74d29b8224d0090a;
  final_damage = owner function_6ae208851e863c0e(var_352084feb8221e9c);
  return final_damage;
}

function private function_a03877fcbd187e7c(dmg_struct) {
  if(!function_14e99bab1258d8e9(dmg_struct.inflictor, dmg_struct.attacker)) {
    return true;
  }

  owner = dmg_struct.attacker;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_guild_bot");
  var_352084feb8221e9c = bundle.var_890f9f122bf45ce4;
  dmg_struct.damage = owner function_6ae208851e863c0e(var_352084feb8221e9c);
  return true;
}

function private function_14e99bab1258d8e9(inflictor, attacker) {
  if(attacker.var_5f2e8944b4640169) {
    guild_bot = attacker.var_5f2e8944b4640169;

    if(guild_bot.owner == attacker && inflictor == guild_bot) {
      return true;
    }
  }

  return false;
}