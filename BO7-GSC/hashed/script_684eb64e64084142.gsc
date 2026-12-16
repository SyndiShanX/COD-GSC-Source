/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_684eb64e64084142.gsc
**********************************************/

#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_253e191bae106636;

function private autoexec __init__system__() {
  system::register(#"hash_da4b359f9a095c13", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"rock_slide", #"create", &function_f31c9ced099a8eba);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"rock_slide", #"hash_8cebbcca8d2f6a77", &function_9b86e9770e8a51f5);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_rock_slide_rolling_lp", "evt_ztron_hazard_rockslide_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_rock_slide_hit", "evt_ztron_hazard_rockslide_impact");
}

function function_9b86e9770e8a51f5() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("rock_slide");

  foreach(hazard in var_20eee2a5921c6537) {
    function_f31c9ced099a8eba(hazard);
  }
}

function function_f31c9ced099a8eba(trap, var_d8cb42de70d3ce43) {
  thread function_afc8d34f6fd12af5(trap);
}

function function_afc8d34f6fd12af5(trap) {
  level endon(#"ztron_game_is_over");
  trap endon(#"destroy_hazard");
  nextpos = utility::getStruct(trap.target, "targetname");
  trap.spawn_interval = 5;
  trap.var_115cacf48a99270 = 2;
  trap.var_1922c60848f99b6c = "lava_explo";

  if(isDefined(trap.script_parameters)) {
    parameters = strtok(trap.script_parameters, ";");

    if(parameters.size > 0) {
      trap.spawn_interval = float(parameters[0]);
    }

    if(parameters.size > 1) {
      trap.var_115cacf48a99270 = float(parameters[1]);
    }

    if(parameters.size > 2) {
      trap.var_1922c60848f99b6c = parameters[2];
    }
  }

  while(true) {
    rock = utility::spawn_model("sat_zm_ztron_props_ball_rock", trap.origin, trap.angles);
    trigger = spawn("trigger_radius", rock.origin + (0, 0, -25), 0, 50, 55);
    trigger.owner = rock;
    rock.trigger = trigger;
    rock.velocity = 220;
    rock.players = [];
    rock.trap = trap;

    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      rock thread function_17302de81528af17(trigger, trap);
    }

    rock thread function_f24df5d21fda2745(trap);
    rock thread function_97ca1aeb571599e(trigger, trap);
    rock thread function_10e6ec62832a8e35(trigger, trap);
    rock thread function_5f33181903b5861b(trap);
    rock thread function_3b8eeff007d3cf9a(nextpos);
    wait trap.spawn_interval;
  }
}

function function_67fba5da19cc4eef() {
  var_c795db181976af48 = spawnscriptable("scriptable_zombie_triton_lava_bomb_aoe", self.origin + (0, 0, 32));

  if(var_c795db181976af48) {
    var_c795db181976af48 thread function_1b1d36bddb2d52f1(4);
    var_c795db181976af48 setscriptablepartstate("impact", "impact");
  }
}

function function_1b1d36bddb2d52f1(delays) {
  wait delays;
  self setscriptablepartstate("impact", "off");
  self freescriptable();
}

function function_f24df5d21fda2745(trap) {
  self endon(#"death");
  trap thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  trap waittill(#"destroy_hazard");

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  if(isDefined(self)) {
    namespace_c6844df2197438db::function_7f6675ec960961b3(self);
    self delete();
  }
}

function function_97ca1aeb571599e(trigger, trap) {
  self endon(#"death");
  trigger endon(#"death");
  trap endon(#"destroy_hazard");

  while(isDefined(self) && isDefined(trigger)) {
    trigger.origin = self.origin + (0, 0, -25);
    waitframe();
  }
}

function function_10e6ec62832a8e35(trigger, trap) {
  self endon(#"death");
  trigger endon(#"death");
  trap endon(#"destroy_hazard");

  while(isDefined(trigger)) {
    trigger waittill(#"trigger", ent);

    if(ent.var_3729e99427f12e73 || ent.ztron.boss) {
      continue;
    }

    if(isPlayer(ent)) {
      if(!arraycontains(self.players, ent)) {
        self.players[self.players.size] = ent;
        dmg = ent.maxhealth / 2;
        var_c317dd212509d1a0 = dmg >= ent.health;

        if(isDefined(self.direction) && !var_c317dd212509d1a0) {
          var_3df44f796978c518 = ent.origin - self.origin;
          anglebias = math::anglebetweenvectors(self.direction, var_3df44f796978c518);

          if(anglebias < 90) {
            ent utility::knockback_flat(var_3df44f796978c518, 1500);
          }
        }

        ent dodamage(dmg, ent.origin, self, trigger, "MOD_IMPACT");
        ent playRumbleOnEntity("damage_heavy");
        namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_rock_slide_hit", ent.origin);
      }

      continue;
    }

    if(ent.team != level.players[0].team) {
      var_3df44f796978c518 = ent.origin - self.origin;
      ent thread namespace_52aba2f352ef9408::function_afa1f6a404783c8a(var_3df44f796978c518, 10000);
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_rock_slide_hit", ent.origin);
    }
  }
}

function function_3b8eeff007d3cf9a(pos) {
  self endon(#"death");
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_rock_slide_rolling_lp", undefined, self);
  function_1cd9131823c9e74a(pos);
  function_4434cf6664f5e60d();
  namespace_c6844df2197438db::function_7f6675ec960961b3(self);

  if(isDefined(self.trap.var_115cacf48a99270)) {
    wait self.trap.var_115cacf48a99270;
  }

  if(self.trap.var_1922c60848f99b6c == "lava_explo") {
    function_67fba5da19cc4eef();
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  if(isDefined(self)) {
    self delete();
  }
}

function function_1cd9131823c9e74a(pos) {
  if(!(isDefined(pos) && isDefined(self))) {
    return;
  }

  time = 2;
  self.direction = pos.origin - self.origin;

  if(self.velocity != 0) {
    time = clamp(distance(pos.origin, self.origin) / self.velocity, 0.25, 2);
  }

  self moveTo(pos.origin, time);
  wait time;

  if(isDefined(pos.target)) {
    nextpos = utility::getStruct(pos.target, "targetname");
    function_1cd9131823c9e74a(nextpos);
  }
}

function function_4434cf6664f5e60d() {
  if(isDefined(self) && isDefined(self.direction)) {
    vec = vectorNormalize(self.direction);
    self physicslaunchserver(self.origin + (0, 0, 10), vec * 800 + (0, 0, -150));
  }
}

function function_5f33181903b5861b(trap) {
  self endon(#"death");
  trap endon(#"destroy_hazard");

  while(isDefined(self)) {
    self rotateroll(90, 0.7);
    waitframe();
  }
}

function private function_17302de81528af17(trigger, trap) {
  level endon(#"ztron_game_is_over");
  trap endon(#"destroy_hazard");

  while(isDefined(trigger)) {
    if(isDefined(self.direction)) {
      line(trigger.origin, trigger.origin + self.direction * 50, (0, 1, 0));
    }

    drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    waitframe();
  }
}

# /