/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24545cef68dd8013.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_7b1e082b2533e255;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\utility;
#using scripts\mp\ent_manager;
#using scripts\mp\weapons;

#namespace namespace_e3c051efe258f10b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"war_machine_upgrade", &init);
  weapons::registerusedcallback("sat_ks_warmachine", &function_7eb86a1ba9984a06);
}

function init() {
  utility::registersharedfunc(#"war_machine_upgrade", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"war_machine_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"war_machine_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_4c7b931e26f4ec76) {
    var_337abaf6a67108d0.var_1fbcd338ab03b496 = var_337abaf6a67108d0.var_4c7b931e26f4ec76 * 1000;
  }

  if(var_337abaf6a67108d0.var_47a752ac7203a359) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_47a752ac7203a359);
    fx_id = "war_machine_upgrade_fx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_a35fb0fbd9c01e9c = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_c342b52b1536500e) {
    assert(var_337abaf6a67108d0.var_33e407df3c09439b, "<dev string:x24>");
    assert(var_337abaf6a67108d0.var_4bea8eeab1dabe55, "<dev string:x6e>");
    assert(var_337abaf6a67108d0.var_f5e6c1afe75922a, "<dev string:xba>");
    assert(var_337abaf6a67108d0.var_1fbcd338ab03b496, "<dev string:x104>");
    assert(var_337abaf6a67108d0.var_7314d1d2dd9e05cc, "<dev string:x14d>");
    assert(var_337abaf6a67108d0.var_594a09df674dec2, "<dev string:x196>");
    assert(var_337abaf6a67108d0.var_d1e919b8d20a3f63, "<dev string:x1e0>");
    assert(var_337abaf6a67108d0.var_ee46d65b7c807b67, "<dev string:x222>");
    assert(var_337abaf6a67108d0.var_7de39c3ab96bf09, "<dev string:x26d>");
    assert(var_337abaf6a67108d0.var_490232d242b636f1, "<dev string:x2b8>");
  }

  self.var_d5c5b2a36bc0a41b = {
    #var_6ad250aee8649e99: undefined, #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_df1e3bbddb2e096");

  foreach(trigger in self.var_d5c5b2a36bc0a41b.var_6ad250aee8649e99) {
    function_e3e0d4008446f25(trigger);
  }

  self.var_d5c5b2a36bc0a41b = undefined;
}

function private function_7eb86a1ba9984a06(grenade) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_df1e3bbddb2e096");
  var_da55798eb12048a0 = self.var_d5c5b2a36bc0a41b;
  bundle = var_da55798eb12048a0.bundle;

  if(!bundle.var_c342b52b1536500e) {
    return;
  }

  grenade waittill(#"explode", impact_position, normal);
  trigger = function_9748b471e20e14d0(impact_position, normal, bundle);

  if(!isDefined(var_da55798eb12048a0.var_6ad250aee8649e99)) {
    var_da55798eb12048a0.var_6ad250aee8649e99 = [];
  }

  var_da55798eb12048a0.var_6ad250aee8649e99[var_da55798eb12048a0.var_6ad250aee8649e99.size] = trigger;
  childthread function_17b073bd4a0fd1f2(trigger, bundle);
  duration = bundle.var_4bea8eeab1dabe55;
  wait duration;
  var_da55798eb12048a0.var_6ad250aee8649e99 = arrayremove(var_da55798eb12048a0.var_6ad250aee8649e99, trigger);
  function_e3e0d4008446f25(trigger);
}

function private function_9748b471e20e14d0(impact_position, normal, bundle) {
  if(!impact_position) {
    return;
  }

  origin = function_b0c4bc1f31d2e63a(impact_position);
  radius = bundle.var_33e407df3c09439b;
  height = bundle.var_f5e6c1afe75922a;
  trigger = spawn("trigger_radius", origin, 0, radius, height);
  trigger ent_manager::registerspawn(1, &function_e3e0d4008446f25);
  trigger.owner = self;
  trigger.impact_position = impact_position;
  trigger.var_674fbcacadd5ad13 = getaiarrayinradius(origin, radius);

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    utility::callsharedfunc(#"game", #"makeenterexittrigger", trigger, &function_a26e7e3a3696a517, &function_c6ad0c69c33adb13);
  }

  function_ac804fb5b6e7f79(trigger, normal, bundle);

  function_23c99d2927e47aae(trigger, bundle.var_4bea8eeab1dabe55, radius, height);

  return trigger;
}

function private function_e3e0d4008446f25(trigger) {
  trigger.var_674fbcacadd5ad13 = [];
  function_a1dfaa1519a73293(trigger);

  if(trigger) {
    trigger delete();
  }
}

function private function_b0c4bc1f31d2e63a(impact_position) {
  trigger_origin = utility::drop_to_ground(impact_position);

  if(utility::ispointinwater(trigger_origin)) {
    var_d337d8bcdaf1b971 = getwaterheightatlocation(trigger_origin);
    trigger_origin = (trigger_origin[0], trigger_origin[1], var_d337d8bcdaf1b971);
  }

  return trigger_origin;
}

function private function_a26e7e3a3696a517(enemy, trigger) {
  if(!arraycontains(trigger.var_674fbcacadd5ad13, enemy)) {
    trigger.var_674fbcacadd5ad13[trigger.var_674fbcacadd5ad13.size] = enemy;
  }
}

function private function_c6ad0c69c33adb13(enemy, trigger) {
  if(arraycontains(trigger.var_674fbcacadd5ad13, enemy)) {
    trigger.var_674fbcacadd5ad13 = arrayremove(trigger.var_674fbcacadd5ad13, enemy);
  }
}

function private function_ac804fb5b6e7f79(trigger, normal, bundle) {
  trigger.var_40b90d7c38b8d2a2 = utility::spawn_tag_origin(trigger.impact_position);
  trigger.effect_id = utility::getfx(bundle.var_a35fb0fbd9c01e9c);
  trigger.var_40b90d7c38b8d2a2 show();
  playFXOnTag(trigger.effect_id, trigger.var_40b90d7c38b8d2a2, "tag_origin");
  up = normal;
  forward = vectorNormalize(vectorcross(up, anglestoright(self getgunangles())));
  right = vectorcross(forward, up);
  angles = axistoangles(forward, right, up);
  trigger.scriptable = spawnscriptable(bundle.var_ee46d65b7c807b67, trigger.impact_position, angles);
  trigger.scriptable setscriptablepartstate(bundle.var_7de39c3ab96bf09, bundle.var_490232d242b636f1, 0);
}

function private function_a1dfaa1519a73293(trigger) {
  if(trigger.var_40b90d7c38b8d2a2) {
    killfxontag(trigger.effect_id, trigger.var_40b90d7c38b8d2a2, "tag_origin");
    trigger.var_40b90d7c38b8d2a2 delete();
    trigger.var_40b90d7c38b8d2a2 = undefined;
    trigger.effect_id = undefined;
  }

  if(trigger.scriptable) {
    trigger.scriptable freescriptable();
    trigger.scriptable = undefined;
  }
}

function private function_17b073bd4a0fd1f2(trigger, bundle) {
  while(trigger) {
    waitframe();

    foreach(enemy in trigger.var_674fbcacadd5ad13) {
      if(!function_4e5e4ad857cce86f(enemy, bundle)) {
        continue;
      }

      function_6d275d5c576d3cec(enemy, trigger, bundle);
    }
  }
}

function private function_4e5e4ad857cce86f(enemy, bundle) {
  if(!isalive(enemy) || player_utility::isfriendly(enemy.team ?? enemy.agentteam, self)) {
    return false;
  }

  current_time = gettime();

  if(enemy.var_553ae45c1a5786fb && current_time - enemy.var_553ae45c1a5786fb < bundle.var_1fbcd338ab03b496) {
    return false;
  }

  enemy.var_553ae45c1a5786fb = current_time;
  return true;
}

function private function_6d275d5c576d3cec(enemy, trigger, bundle) {
  if(enemy.type == "zombie") {
    enemy dodamage(bundle.var_7314d1d2dd9e05cc, enemy.origin, self, self, "MOD_FIRE", bundle.var_d1e919b8d20a3f63, "torso_upper");
    return;
  }

  if(enemy.type == "human") {
    function_615b80e36345a810(enemy, trigger, bundle);
  }
}

function private function_615b80e36345a810(enemy, trigger, bundle) {
  enemy.burningdirection = undefined;
  right = anglestoright(enemy.angles);
  var_41b92667211d327f = vectorNormalize(trigger.origin - enemy.origin);

  if(vectordot(right, var_41b92667211d327f) > 0) {
    enemy.burningdirection = "right";
  } else {
    enemy.burningdirection = "left";
  }

  duration = bundle.var_4c7b931e26f4ec76;
  damage = bundle.var_594a09df674dec2;
  enemy effect_burn::burn(duration, damage, duration, self, undefined, undefined, self, "fire", undefined, undefined, undefined, 0);
}

function private function_23c99d2927e47aae(trigger, duration, radius, height) {
  draw_version = getdvarint(@ "hash_c9bcce956aee39ee", 0);

  if(draw_version) {
    cylinder(trigger.origin, trigger.origin + (0, 0, height), radius, (1, 0, 0), 0, int(duration / level.framedurationseconds));
  }
}

# /