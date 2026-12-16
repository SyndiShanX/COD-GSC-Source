/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_methone\zombie_methone.gsc
***********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_toxic_gas.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_methone;

function precache(classname, aitypescriptbundle) {
  if(utility::flag("init_" + aitypescriptbundle.subclass)) {
    return;
  }

  utility::flag_set("init_" + aitypescriptbundle.subclass);
  callback::add("on_" + aitypescriptbundle.subclass + "_spawned", &function_20d78c46d08fc1b6);

  if(!callback::exists("on_zombie_ai_killed", &function_9f5dda3117821620)) {
    level callback::add("on_zombie_ai_killed", &function_9f5dda3117821620);
  }
}

function private function_9f5dda3117821620(params) {
  if(!isPlayer(params.eattacker) || params.einflictor.subclass != "zombie_methone") {
    return;
  }

  player = params.eattacker;

  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    player utility::callsharedfunc(#"medal", #"track_rapid_kill", "zombie_methone_kill");

    if(player.rapidkill_data["zombie_methone_kill"].rapidkill_count == 5) {
      player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_c9d6f81ae0904675");
    }
  }
}

function private function_20d78c46d08fc1b6(params) {
  self.var_662258bbac372f4d = &function_ffee992dc57c18b6;
}

function private function_ffee992dc57c18b6(params) {
  body = params.body;

  if(!isDefined(body)) {
    return;
  }

  body endon(#"death");
  body endon(#"hash_11f59b57b3cf7b4f");
  eattacker = params.eattacker;
  var_e4608505a7697681 = 0.5;
  var_8979b52ef877cd78 = 0.1;
  var_2a93af25b33d3147 = 1;
  body utility::function_32b24db3127bff40("base", "base_on");

  if(self.forceannihilate) {
    if(self._blackboard.var_431d45d5a00efc3d && self._blackboard.vortexmode == "blackhole") {
      var_2a93af25b33d3147 = 0;
    }

    var_e4608505a7697681 = level.framedurationseconds;
    body.forceannihilate = 1;
  } else {
    if(isDefined(self.asmname)) {
      statename = self asmgetcurrentstate(self.asmname);
      animid = asm::asm_getanim(self.asmname, statename);
      xanim = asm::asm_getxanim(statename, animid);

      if(isDefined(xanim)) {
        animlength = getanimlength(xanim);

        if(animhasnotetrack(xanim, "zombie_dog_explode")) {
          var_adbcd06227e8326f = getnotetracktimes(xanim, "zombie_dog_explode")[0];
          var_e4608505a7697681 = animlength * var_adbcd06227e8326f;
        }
      }
    }

    var_e4608505a7697681 = self.var_adc9e26b1e85aa72 ?? var_e4608505a7697681;
  }

  body.var_d6894f01a36b4ff3 = self.var_d6894f01a36b4ff3;
  body.var_e72fb3905a881007 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a9eba73b4db0aec2;
  body.var_f8c9d15c3944d9e6 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_534e039a3993efd5;
  body.var_c0420d1e94a99058 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9a69d405c47f8b4d;
  body.duration = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.flameduration;
  body.round_number = zombie_utils::function_4bf8f8029470b1a();
  body.subclass = self.subclass;
  body.var_7d1e526fec068901 = self.var_fe048a2106d8ef00[#"hash_61dfeccf44ff46dc"] ?? 1;
  body.var_ff7e45f3eaf68ef1 = self.var_fe048a2106d8ef00[#"hash_85b9f88a87622341"] ?? 1;
  body.allowfriendlyfire = 1;
  body.var_a6599ef275f97079 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6e1759bb096ae708 ?? 1;
  body function_dd258a3da9a2b4a1(body.duration + var_e4608505a7697681 + var_8979b52ef877cd78);
  results = body utility::function_61754ffd8e0a4959(var_e4608505a7697681, "corpse_thrown_explode");
  body utility::function_32b24db3127bff40("death", "explode_on");

  if(body.forceannihilate) {
    body utility::function_32b24db3127bff40("death_annihilate", "death_annihilate");
    body callback::callback("on_annihilated");
  }

  if(results["message"] == "corpse_thrown_explode" && results[0]) {
    var_b7b609abde6844aa = results[0];
  } else {
    var_b7b609abde6844aa = body gettagorigin("j_spine2", 1) ?? body.origin;
  }

  var_b7b609abde6844aa = utility::groundpos(var_b7b609abde6844aa);
  body thread function_5c56e2d2591ca372(var_b7b609abde6844aa, eattacker);

  if(var_2a93af25b33d3147) {
    toxic_gas = body namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(body, var_b7b609abde6844aa, (0, 0, 0), "from_zombie_methone", body.duration, 64, 64, undefined, 1, body);
    toxic_gas.var_e81103e2661fcffb = eattacker;
    toxic_gas.var_9722f23c01877fa2 = body.var_a6599ef275f97079;
  }

  wait var_8979b52ef877cd78;
  body hide();
  wait body.duration;
  body delete();
}

function private function_5c56e2d2591ca372(origin, owner) {
  level endon(#"game_ended");
  radius = self.var_d6894f01a36b4ff3.explosionradius;
  potential_targets = getplayersandaiarrayinradius(origin, radius);
  var_ab98a896c3190bf9 = self.var_d6894f01a36b4ff3.explosiondamage;
  var_dc30d84b7d6d2c93 = self.var_7d1e526fec068901;
  var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", self.round_number);

  foreach(target in potential_targets) {
    if(!isalive(target)) {
      continue;
    }

    if(isPlayer(target)) {
      if(target.team == self.team) {
        continue;
      }

      target namespace_9d8e359c3b1041e5::shellshocksharedfunc(self.var_d6894f01a36b4ff3.explosionshock, #"damage", 0.35);
      var_65c55325765f1984 = int(var_ab98a896c3190bf9 * var_dc30d84b7d6d2c93);
    } else {
      if(target zombie_utils::function_33a24849a0dfd13b()) {
        continue;
      }

      if(target.subclass == self.subclass) {
        continue;
      }

      if(target.aicategory == "normal" && !issubstr(target.subclass, "zombie_base_armored") && !target zombie_knockdown::function_19d6107cb6bdff5c()) {
        target zombie_knockdown::function_6fc167d4a3590991(origin);
      }

      if(target.aicategory == "normal") {
        var_3b7c760575ea3a46 = 0.3;
      } else if(target.aicategory == "special") {
        var_3b7c760575ea3a46 = 0.1;
      } else {
        var_3b7c760575ea3a46 = 0.05;
      }

      var_65c55325765f1984 = int(var_bf311a89c929edce * var_3b7c760575ea3a46);
    }

    target dodamage(var_65c55325765f1984, origin, owner ?? self, self, "MOD_EXPLOSIVE", "<explicitweaponnone>", "torso_lower", undefined, 65536);
  }
}