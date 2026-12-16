/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3047310ffabb66fc.gsc
**********************************************/

#using script_456cc4da5869140b;
#using script_46a67238111daff0;
#using script_489951dd86bc3532;
#using script_4f9ce8d249a99f4a;
#using script_764cab28b23ab290;
#using scripts\common\system;

#namespace namespace_1b24e33cf7e1bb64;

function private autoexec __init__system__() {
  system::register(#"hash_b985260cd5eea425", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"dragonhead", #"create", &function_8f80fc5b1a48cb85);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"dragonhead", #"hash_8cebbcca8d2f6a77", &function_add48b392897b0f7);
}

function function_add48b392897b0f7() {
  level.ztron.var_68e0142638093d41 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("dragonhead");

  foreach(trap in traps) {
    function_8f80fc5b1a48cb85(trap);
  }
}

function function_8f80fc5b1a48cb85(trap, page = 0) {
  if(page) {
    level.ztron.var_68e0142638093d41[level.ztron.var_68e0142638093d41.size] = trap;
    return;
  }

  function_d87988141d82d604(trap);
}

function function_d87988141d82d604(trap, var_d8cb42de70d3ce43 = 0) {
  trap.scriptable_name = "ztron_dragonhead";
  trap.minwait = 3;
  trap.maxwait = 3;
  trap.minduration = 4;
  trap.maxduration = 7;

  if(isDefined(trap.script_parameters)) {
    args = strtok(trap.script_parameters, ";");

    if(args.size > 0) {
      trap.scriptable_name = args[0];
    }

    if(args.size > 1) {
      trap.minwait = float(args[1]);
    }

    if(args.size > 2) {
      trap.maxwait = float(args[2]);
    }

    if(args.size > 3) {
      trap.minduration = float(args[3]);
    }

    if(args.size > 4) {
      trap.maxduration = float(args[4]);
    }
  }

  var_4d080f710fb8349e = spawnscriptable(trap.scriptable_name, trap.origin, trap.angles);
  var_4d080f710fb8349e.var_2195964c8e7ab55e = "dragonhead";
  trap.scriptable = var_4d080f710fb8349e;
  trap.damage = 50;
  trap.tickrate = 1;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  trap thread function_3fe3d0af0e0f7155();
  return trap;
}

function private function_3fe3d0af0e0f7155() {
  self notify(#"hash_5239a9e0cbde6f21");
  self endon(#"hash_5239a9e0cbde6f21");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  thread function_39ec2ecdeae1bea();
  wait randomfloatrange(0.1, 3);

  if(!isDefined(self.trigger)) {
    self.trigger = spawn("trigger_radius", self.origin, 0, 60, 150);
    self.trigger.owner = self;

    self.trigger thread function_80b13d141782a067();
  }

  while(true) {
    self.scriptable setscriptablepartstate(#"body", #"idle");
    self.trigger triggerdisable();
    wait randomfloatrange(self.minwait, self.maxwait);
    var_46dd94ad4f47a7ff = rotatepointaroundvector((0, 0, 1), function_98d6491fd31c90dd(self), self.angles[1] - 90);
    self.trigger.origin = self.origin + var_46dd94ad4f47a7ff;
    self.trigger thread function_c81067b325ad27e4(self);
    self.scriptable setscriptablepartstate(#"body", #"hash_8f08f401adb7b395");
    wait 2;
    self.scriptable setscriptablepartstate(#"body", #"active");
    self.trigger triggerenable();
    count = randomfloatrange(self.minduration, self.maxduration);

    while(count > 0) {
      count -= 0.25;
      wait 0.25;
    }
  }
}

function private function_c81067b325ad27e4(trap) {
  self notify(#"hash_d0a8fd66470301c8");
  self endon(#"hash_d0a8fd66470301c8");
  self endon(#"death");
  tickrate = (trap.tickrate ?? 1) * 1000;

  while(isDefined(self)) {
    self waittill(#"trigger", guy);

    if(!isDefined(guy)) {
      continue;
    }

    if(isPlayer(guy && player::isinlaststand(guy))) {
      continue;
    }

    if(!isalive(guy)) {
      continue;
    }

    if(guy.var_3729e99427f12e73 || guy.ztron.boss) {
      continue;
    }

    time = gettime();

    if(!isDefined(guy.var_e88a2a8920311baf)) {
      guy.var_e88a2a8920311baf = 0;
    }

    if(guy.var_e88a2a8920311baf > gettime()) {
      continue;
    }

    guy.var_e88a2a8920311baf = time + tickrate;

    if(isPlayer(guy)) {
      guy dodamage(trap.damage ?? guy.health + 100, guy.origin, self, self, "MOD_ELEMENTAL_FIRE");
      guy playRumbleOnEntity("damage_med");
      guy namespace_b477ed59276103f8::burn();

      if(isDefined(trap.var_eb9751756d62c36e) && guy.birthtime != gettime()) {}

      continue;
    }

    if(isai(guy)) {
      guy namespace_b477ed59276103f8::burn();
    }

    guy thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomfloatrange(0.5, 2.2), undefined, "MOD_ELEMENTAL_FIRE", 0);
  }
}

function function_39ec2ecdeae1bea() {
  self notify(#"hash_585505a0e5cf59da");
  self endon(#"hash_585505a0e5cf59da");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");

  if(self.var_d8cb42de70d3ce43) {
    level.ztron.var_68e0142638093d41 = arrayremove(level.ztron.var_68e0142638093d41, self);
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
  }

  self.trigger = undefined;
  self.scriptable = undefined;
  self.damage = undefined;
  self.tickrate = undefined;
  self.var_eb9751756d62c36e = undefined;
  self.var_d8cb42de70d3ce43 = undefined;
}

function private function_98d6491fd31c90dd(trap) {
  switch (trap.scriptable_name) {
    case #"hash_4dc2f5b22b2c8d76":
      return (0, 170, -150);
    case #"hash_fbe2ef28bc6853ca":
      return (0, 80, -100);
    default:
      return (0, 0, 0);
  }
}

function function_80b13d141782a067() {
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      if(self function_b0b72d20769d0233()) {
        drawtrigger(self, (1, 0, 0), 0, 1, 0, (1, 0, 0));
      }
    }

    waitframe();
  }
}

# /