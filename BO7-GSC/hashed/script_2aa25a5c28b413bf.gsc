/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2aa25a5c28b413bf.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\supers\supers.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\supers;
#using scripts\mp\utility\disconnect_event_aggregator;
#using scripts\mp\utility\player_utility;

#namespace namespace_b9c617d62a00dc6c;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  var_1987c7099916574e = supers::function_5ffd3dfa9cc1e8de("super_flame_blast");

  if(!var_1987c7099916574e) {
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_flame_blast", undefined, undefined, &begin_use, &function_42b8ffb39222aa83);
  disconnect_event_aggregator::function_f460203966e88ab0(&function_afb772a4db682a6c);

  if(utility::issharedfuncdefined(#"zombie_utils", #"registerdamagecallback")) {
    utility::callsharedfunc(#"zombie_utils", #"registerdamagecallback", &function_17fdfda41f9aa95a);
  }

  agent_utils::function_168d65b5587f8d40(&function_17fdfda41f9aa95a);
}

function private function_afb772a4db682a6c(player) {
  if(player.var_2c0e1a1cb9b58a4a) {
    player function_42b8ffb39222aa83(1, undefined);
  }
}

function private begin_use() {
  if(!function_41c8d34fadc925fc()) {
    function_9b0065d6803f0742(self, &"hash_1ca56e292c03f694");
    return false;
  }

  var_1987c7099916574e = supers::function_5ffd3dfa9cc1e8de("super_flame_blast");
  assert(isDefined(var_1987c7099916574e), "<dev string:x24>");

  if(var_1987c7099916574e.var_8b9eade13fbfb044) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  function_b7dee0546f8e82f2(var_1987c7099916574e);
  function_bdb50900034e7660(var_1987c7099916574e);
  radius = var_1987c7099916574e.flameblastradius ?? 200;
  height = var_1987c7099916574e.flameblastheight;
  assert(height, "<dev string:x7f>");
  thread function_57caefa77cc537cd(var_1987c7099916574e, self.origin, radius, height);
  thread function_b907d8e405b3b980(var_1987c7099916574e, self.origin, radius, height);
  thread function_fb4fed778e9ab57b(var_1987c7099916574e, self.origin, radius, height);
  thread function_d53614a7ed34f82f(var_1987c7099916574e);

  if(callback::exists_any(#"hash_327a67cb6dd97f77")) {
    callback::callback(#"hash_327a67cb6dd97f77");
  }

  self.var_2c0e1a1cb9b58a4a = 1;
  return true;
}

function private function_41c8d34fadc925fc() {
  if(!self isonground() || self isjumping()) {
    return false;
  }

  return true;
}

function private function_42b8ffb39222aa83(fromdeath, attacker) {
  level notify(#"hash_64efbc61177ee2c7");
  var_1987c7099916574e = supers::function_5ffd3dfa9cc1e8de("super_flame_blast");

  if(var_1987c7099916574e.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }

  foreach(enemy in self.var_1b5b2111ae751c19) {
    enemy function_de4d91eee52329da();
  }

  self.var_2c0e1a1cb9b58a4a = undefined;
}

function private cancel(params) {
  self notify(#"hash_9bb95b41365d7ce2");
  function_da940360fdfd99bb(0);
  supers_mp::reducesuperusepercent(1);
}

function private function_fb4fed778e9ab57b(var_1987c7099916574e, origin, radius, height) {
  level endon(#"hash_64efbc61177ee2c7");
  var_852a62ff0d718cc2 = var_1987c7099916574e.var_288ad51eba7047cd ?? 0.5;
  self.var_1b5b2111ae751c19 = [];
  var_d0001bcf8f86189b = self getEye();

  while(true) {
    enemies = function_b5d9218c7ae7c683(var_1987c7099916574e, origin, radius, height, var_d0001bcf8f86189b, {
      #duration: var_852a62ff0d718cc2, #color: (1, 1, 0)
    });

    foreach(enemy in enemies) {
      self.var_1b5b2111ae751c19[enemy getentitynumber()] = enemy;
    }

    function_e7ab43c2d4148ebe(var_1987c7099916574e, origin, enemies);
    function_ff6c3cd4c74f2cf1(var_1987c7099916574e, origin, radius);
    wait var_852a62ff0d718cc2;
  }
}

function private function_b5d9218c7ae7c683(var_1987c7099916574e, origin, radius, height, var_d0001bcf8f86189b, debugdata) {
  nearby_ai = [];
  closeenemies = utility::function_f754506ecfae9afb(origin, radius, self, height, 1);

  if(getdvarint(@ "hash_8954426906d32a44", 0)) {
    color = debugdata.color ?? (0.9, 0.7, 0.6);
    duration = int((debugdata.duration ?? 1) / level.framedurationseconds);
    cylinder(origin + (0, 0, height * -1), origin + (0, 0, height), radius, color, 0, duration);
  }

  foreach(enemy in closeenemies) {
    var_faf041b958fa769f = issentient(enemy) ? enemy getEye() : enemy.origin;
    var_617f2876f4b4344e = [enemy, self];
    contents = trace::create_default_contents(1) - trace::function_bbd81e56529ef225();
    var_f2716b310a97eb1d = function_ed493f19c9f2846c(enemy);

    if(var_f2716b310a97eb1d.size != 0) {
      var_617f2876f4b4344e = arraycombine(var_617f2876f4b4344e, var_f2716b310a97eb1d);
    }

    if(isalive(enemy) && player_utility::playersareenemies(self, enemy)) {
      trace_data = trace::ray_trace(var_d0001bcf8f86189b, var_faf041b958fa769f, var_617f2876f4b4344e, contents, 0, 1, 0, undefined, self.team);

      if(trace_data["fraction"] == 1) {
        nearby_ai[nearby_ai.size] = enemy;
      }

      if(getdvarint(@ "hash_5ca31b0f9ce65421", 0)) {
        if(trace_data["<dev string:xb5>"] != 1) {
          color = debugdata.color ?? (0.9, 0.7, 0.6);
          duration = int((debugdata.duration ?? 1) / level.framedurationseconds);
          debugstar(trace_data["<dev string:xbe>"], color, duration, "<dev string:xc7>");
          debugstar(var_faf041b958fa769f, color, duration, "<dev string:xd1>");
          debugstar(var_d0001bcf8f86189b, color, duration, "<dev string:xe0>");
          line(var_d0001bcf8f86189b, var_faf041b958fa769f, color, 1, 0, duration);
        }
      }

    }
  }

  return nearby_ai;
}

function private function_407685630f91fa62(entity) {
  return entity && entity.subclass == #"dawg";
}

function private function_ed493f19c9f2846c(target_entity) {
  var_f2716b310a97eb1d = [];

  if(function_407685630f91fa62(target_entity)) {
    turret = target_entity.turret;

    if(turret) {
      var_f2716b310a97eb1d = arraycombineunique(var_f2716b310a97eb1d, [turret]);
    }
  }

  return var_f2716b310a97eb1d;
}

function private function_e7ab43c2d4148ebe(var_1987c7099916574e, origin, enemies) {
  foreach(enemy in enemies) {
    enemy function_f70e161fdf33dc56(var_1987c7099916574e, origin, self);
  }
}

function private function_f70e161fdf33dc56(var_1987c7099916574e, origin, superowner) {
  self.var_1e4e4f652a252568 = superowner;
  damage_amount = function_c3a70d235b81f22c(var_1987c7099916574e, self);

  if(!damage_amount) {
    return;
  }

  if(isagent(self)) {
    function_d3915d5eb8720d78(origin);
  } else {
    function_ce757323bcb000d9();
  }

  function_6af0d331e4851880(var_1987c7099916574e, damage_amount, superowner);
}

function private function_3a168063a82c5163(weaponname) {
  sweapon = "none";

  if(isDefined(level.weaponmetadata[weaponname])) {
    if(!isDefined(level.weaponmetadata[weaponname].weaponobj)) {
      sweapon = makeweapon(level.weaponmetadata[weaponname].weapon);
      level.weaponmetadata[weaponname].weaponobj = sweapon;
    } else {
      sweapon = level.weaponmetadata[weaponname].weaponobj;
    }
  }

  return sweapon;
}

function private function_d3915d5eb8720d78(origin) {
  self._blackboard.isburning = 1;
  self.var_5fa407fa65e88ddc = 1;
  self.var_553ae45c1a5786fb = gettime();
  self.burningdirection = undefined;
  right = anglestoright(self.angles);
  var_41b92667211d327f = vectorNormalize(origin - self.origin);

  if(vectordot(right, var_41b92667211d327f) > 0) {
    self.burningdirection = "right";
    return;
  }

  self.burningdirection = "left";
}

function private function_af1feabe896eff01() {
  return self.type == "zombie";
}

function private function_de4d91eee52329da() {
  if(!isalive(self)) {
    return;
  }

  if(isagent(self)) {
    self._blackboard.isburning = 0;
    self.burningdirection = "none";
  }

  self.var_1e4e4f652a252568 = undefined;
  self.var_5fa407fa65e88ddc = undefined;
}

function private function_c3a70d235b81f22c(var_1987c7099916574e, entity) {
  if(isagent(self)) {
    if(function_af1feabe896eff01()) {
      return (var_1987c7099916574e.var_84fe22cbfdc61d91 ?? 0);
    }

    return (var_1987c7099916574e.var_29765bd1f039ab28 ?? 0);
  }

  return var_1987c7099916574e.var_1f781c927b99e0b2 ?? 0;
}

function private function_17fdfda41f9aa95a(params) {
  idamage = params.idamage;
  eattacker = params.eattacker;
  var_1987c7099916574e = supers::function_5ffd3dfa9cc1e8de("super_flame_blast");

  if(idamage >= self.health && isDefined(self.var_1e4e4f652a252568)) {
    var_4d636d17c868faa4 = var_1987c7099916574e.var_df65658c763e5070;

    if(isDefined(var_4d636d17c868faa4)) {
      if(self.var_1e4e4f652a252568 != eattacker) {
        self.var_1e4e4f652a252568 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_4d636d17c868faa4);
      }
    }
  }

  return idamage;
}

function private function_b7dee0546f8e82f2(var_1987c7099916574e) {
  part = var_1987c7099916574e.var_46b65a752548b0e3;
  state = var_1987c7099916574e.var_55aff9c7df6a0947;

  if(part && state) {
    utility::function_32b24db3127bff40(part, state);
  }
}

function private function_bdb50900034e7660(var_1987c7099916574e) {
  scriptablename = var_1987c7099916574e.flameblastfx;
  part = var_1987c7099916574e.var_fb88104c534631fa;
  state = var_1987c7099916574e.var_5ede313e527384e8;

  if(isDefined(scriptablename) && isDefined(part) && isDefined(state)) {
    position = utility::drop_to_ground(self.origin);

    if(utility::ispointinwater(position)) {
      waterheight = getwaterheightatlocation(position);
      position = (position[0], position[1], waterheight);
      scriptablename = var_1987c7099916574e.var_c934bec2e717fc41;
    }

    self.var_642607667625066a = spawnscriptable(scriptablename, position, (0, 0, 0));
    self.var_642607667625066a setscriptablepartstate(part, state, 0);
    thread function_da940360fdfd99bb(var_1987c7099916574e.usetime);
  }
}

function private function_da940360fdfd99bb(time) {
  self endon(#"hash_9bb95b41365d7ce2");
  wait time;

  if(self.var_642607667625066a) {
    self.var_642607667625066a freescriptable();
    self.var_642607667625066a = undefined;
  }
}

function private function_ce757323bcb000d9() {
  thread damage_effects::enableburnfxfortime(0.5, undefined, undefined, undefined);
}

function private function_57caefa77cc537cd(var_1987c7099916574e, origin, radius, height) {
  var_c7fa44315d610df6 = var_1987c7099916574e.var_12a5ebc568d8a1e3;

  if(var_c7fa44315d610df6 > 0) {
    self radiusdamage(self.origin, radius, var_c7fa44315d610df6, var_c7fa44315d610df6, self, "MOD_EXPLOSIVE", undefined, 1);
  }

  var_d0001bcf8f86189b = self getEye();
  closeenemies = function_b5d9218c7ae7c683(var_1987c7099916574e, origin, radius, height, var_d0001bcf8f86189b, {
    #duration: 3, #color: (1, 0, 0)
  });

  foreach(enemy in closeenemies) {
    enemy.var_1e4e4f652a252568 = self;
    var_b20ad3d70f5f7a15 = enemy function_890830d18c82b3c8(var_1987c7099916574e);

    if(var_b20ad3d70f5f7a15 > 0) {
      enemy function_6af0d331e4851880(var_1987c7099916574e, var_b20ad3d70f5f7a15, self);
    }
  }
}

function private function_b907d8e405b3b980(var_1987c7099916574e, origin, radius, height) {
  var_982b0e08e3eef27c = utility::callsharedfunc(#"flame_blast_upgrade", #"hash_64e64b094ad00886") ?? var_1987c7099916574e.var_4a4198efc40ccb7a;
  var_d0001bcf8f86189b = self getEye();
  closeenemies = function_b5d9218c7ae7c683(var_1987c7099916574e, origin, radius, height, var_d0001bcf8f86189b, {
    #duration: var_982b0e08e3eef27c, #color: (0, 1, 1)
  });

  foreach(enemy in closeenemies) {
    enemy.var_1e4e4f652a252568 = self;
    enemy thread function_dba3cd0abc732f58(var_1987c7099916574e, origin, self, var_982b0e08e3eef27c);
  }
}

function private function_890830d18c82b3c8(var_1987c7099916574e) {
  if(isagent(self)) {
    if(function_af1feabe896eff01()) {
      return var_1987c7099916574e.var_3d965efbb33b49a7;
    }

    return var_1987c7099916574e.var_9632ef6b9b2d61a2;
  }

  return var_1987c7099916574e.var_aaa8db827459c6a8;
}

function private function_ff6c3cd4c74f2cf1(var_1987c7099916574e, origin, radius) {
  var_790d7b6f2ff395 = utility::callsharedfunc(#"gamemode", #"hash_c263cfe56b50336d", origin, radius);
  assert(var_790d7b6f2ff395, "<dev string:xef>");
  damageamount = var_1987c7099916574e.var_dc3d95114a37a92d ?? 0;

  foreach(target in var_790d7b6f2ff395) {
    target function_6af0d331e4851880(var_1987c7099916574e, damageamount, self);
  }
}

function private function_6af0d331e4851880(var_1987c7099916574e, amount, inflictor) {
  if(isent(self) && !isalive(self)) {
    return;
  }

  var_4167ba834c277ab6 = getxhashasset(var_1987c7099916574e.offhandweapon);
  weapon = function_3a168063a82c5163(var_4167ba834c277ab6);

  if(isent(self)) {
    var_4ff2d51debdd3547 = self.origin;

    if(self tagexists("j_spine4")) {
      var_4ff2d51debdd3547 = self gettagorigin("j_spine4");
    }

    self dodamage(amount, var_4ff2d51debdd3547, inflictor, inflictor, "MOD_FIRE", weapon, "none", undefined);
    return;
  }

  if(self.classname == "scriptable") {
    self scriptabledodamage(amount, inflictor, inflictor, undefined, undefined, "MOD_FIRE", weapon);
    return;
  }

  assertmsg("<dev string:x134>");
}

function private function_dba3cd0abc732f58(var_1987c7099916574e, origin, inflictor, var_982b0e08e3eef27c) {
  if(!var_1987c7099916574e.var_3c06577679b43e03) {
    return;
  }

  assert(var_982b0e08e3eef27c, "<dev string:x188>");
  self endon(#"death_or_disconnect");
  duration_ms = var_982b0e08e3eef27c * 1000;
  tick = var_1987c7099916574e.var_af8693704780a883;
  damage = function_211e3a537ce0fee1(var_1987c7099916574e);
  start = gettime();
  var_d27475997d21588a = start + duration_ms;

  while(var_d27475997d21588a >= gettime()) {
    function_6af0d331e4851880(var_1987c7099916574e, damage, inflictor);
    wait tick;
  }
}

function private function_211e3a537ce0fee1(var_1987c7099916574e) {
  if(function_af1feabe896eff01()) {
    return var_1987c7099916574e.var_6dfb53026ca6ffc1;
  }

  return var_1987c7099916574e.var_c3f46f261bc87678;
}

function private function_d53614a7ed34f82f(var_1987c7099916574e) {
  level endon(#"hash_64efbc61177ee2c7");
  data = utility::callsharedfunc(#"flame_blast_upgrade", #"hash_4bed473d5147db4d");

  if(!data) {
    return;
  }

  assert(data.radius, "<dev string:x1c0>");
  assert(data.height, "<dev string:x1f0>");
  assert(data.tick, "<dev string:x220>");

  while(true) {
    var_d0001bcf8f86189b = self getEye();
    enemies = function_b5d9218c7ae7c683(var_1987c7099916574e, self.origin, data.radius, data.height, var_d0001bcf8f86189b, {
      #duration: data.tick, #color: (1, 0, 1)
    });

    foreach(enemy in enemies) {
      self.var_1b5b2111ae751c19[enemy getentitynumber()] = enemy;
    }

    function_e7ab43c2d4148ebe(var_1987c7099916574e, self.origin, enemies);
    wait data.tick;
  }
}