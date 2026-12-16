/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_vermin\zombie_vermin.gsc
*********************************************************************/

#using scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_medal.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_leap_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_audio.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\common\weapons\weap_manglercannon.gsc;
#using scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\ai\aitypes\zombie_vermin\zombie_vermin_ranged_attack.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vortex;

#namespace zombie_vermin;

function precache(classname, aitypescriptbundle) {
  namespace_4b78c126597f5a81::function_3a2616b882541ba7(aitypescriptbundle);
}

function private function_b6861f92da3ebf0c(params) {
  namespace_a3f4c098b1921a57::function_947c1db13a10cb84();
  zombie_melee::function_7919d25c0559f49a();
  namespace_4dc06653e23a2c4e::function_e048cfb0a8e71467();
  namespace_9919cc6f8619e728::function_114652f806fd9dff();
  namespace_cb76c35e210b080e::function_5b9d1100ed8bd937();
  callback::get_template(self.animsetname) callback::add("zombie_melee", &function_5cb693a6c0ef8a6a);
  callback::get_template(self.animsetname) callback::add("on_zombie_leap_hit", &function_5cb693a6c0ef8a6a);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_b7dd02b2f0d6a2c1);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_corpse_annihilated", &on_corpse_annihilated);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_a4944ca11f0ecb0e);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_d94b1d123774232f);
  callback::get_template(self.animsetname) callback::add("on_vortex_pull_changed", &on_vortex_pull_changed);
  callback::get_template(self.animsetname) callback::add("on_vortex_pull_updated", &on_vortex_pull_updated);
  callback::get_template(self.animsetname) callback::add("on_vortex_pull_ended", &on_vortex_pull_ended);
}

function function_c27b70c619647d79(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_b6861f92da3ebf0c);
  self.allowpain = 0;
  self.var_878a729dd9083870 = "bite_attack_in";
  zombie_melee::function_2cc3729a3cdeadbf("walk", 100);
  zombie_melee::function_2cc3729a3cdeadbf("run", 120);
  self enabletraversals(1, "zombie", "wall");
  self function_d797324a8b0d93b4("script_penalty", 2);
  self function_d65988550260aaca(1);
  self setsafemodel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.arachnophobiaxmodel);
  namespace_a3f4c098b1921a57::function_efcfc14e1b04adba();
  zombie_melee::function_81d434ad7966b6f4();
  namespace_4dc06653e23a2c4e::function_1f500bb4115a98bf();
  namespace_4b78c126597f5a81::function_a4cc770b66ca7fa0();
  namespace_9919cc6f8619e728::function_1acbd612ba056ec7();
  thread initscriptable();
  return anim.success;
}

function function_a3dd2b45bc71cd28(weapon) {
  if(isDefined(weapon) && function_ec5e321fe43d2fc(weapon)) {
    return true;
  }

  if(self.var_65522105f3bdca37 || isDefined(self.var_bd22ba6c600a23a3) || self.forceannihilate || self.var_48960fedb514aedd) {
    return true;
  }

  return false;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_32b24db3127bff40("base", "base_on");
}

function private function_5cb693a6c0ef8a6a(params) {
  if(isDefined(params.var_2d2aab21299551f8) || isDefined(params.var_c146e72268eb8492)) {
    thread function_c97277d9dc4a067d();
  }
}

function private function_c97277d9dc4a067d() {
  self endon(#"death");
  utility::function_32b24db3127bff40("bite", "bite");
  wait 0.5;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("bite", "off");
  }
}

function private function_b7dd02b2f0d6a2c1(params) {
  if(self._blackboard.onTheWall) {
    var_eeb7d8ab4b36922e = 6000;
    var_55820ae44cbac8a0 = 1000;
    var_32a0001d27342f5b = (0, 0, 0);

    if(params.smeansofdeath == "MOD_MELEE") {
      var_32a0001d27342f5b = anglestoup(self.angles) * var_eeb7d8ab4b36922e;
    } else {
      var_32a0001d27342f5b = anglestoup(self.angles) * var_55820ae44cbac8a0;
    }

    self.ragdollimpactvector = var_32a0001d27342f5b;
    self.ragdollhitloc = "head";
    return;
  }

  if(self._blackboard.onTheWall) {
    self.ragdollimpactvector = (0, 0, 0);
    self.ragdollhitloc = "head";
  }
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);
  utility::function_32b24db3127bff40("base", "base_off");

  if(isDefined(body) && function_a3dd2b45bc71cd28(params.eattacker.currentprimaryweapon)) {
    body endon(#"corpse_deleted");

    if(self.var_43c8b099cb9651b2) {
      if(isDefined(self.asmname)) {
        var_53c72034d2c5ef25 = "start_annihilate";
        statename = self asmgetcurrentstate(self.asmname);

        if(isDefined(statename)) {
          animid = asm::asm_getanim(self.asmname, statename);

          if(isDefined(animid)) {
            xanim = asm::asm_getxanim(statename, animid);

            if(isanimation(xanim)) {
              animlength = getanimlength(xanim);

              if(animhasnotetrack(xanim, var_53c72034d2c5ef25)) {
                frac = getnotetracktimes(xanim, var_53c72034d2c5ef25)[0];
                annihilate_time = animlength * frac;
              } else {
                annihilate_time = animlength * 0.5;
              }

              wait annihilate_time;
            }
          }
        }
      }
    }

    body callback::callback("on_annihilated");
    body utility::function_32b24db3127bff40("death", "death_annihilate");
    wait 0.08;
    body delete();
    return;
  } else if(isDefined(body) && self._blackboard.var_dd9753fd93ed92d) {
    body endon(#"corpse_deleted");
    body waittill(#"transform_start");
    body utility::function_32b24db3127bff40("transform", "transform");
    wait 0.1;
    body delete();
    return;
  } else {
    body utility::function_32b24db3127bff40("death", "death");
  }

  if(isDefined(self) && isDefined(body)) {
    var_3db5d3a5dd4daa4d = 15;
    var_73b7de7f72e04734 = 12;
    var_37df00f2ca729817 = 0;

    if(self._blackboard.onTheWall) {
      var_37df00f2ca729817 = var_3db5d3a5dd4daa4d;
    } else {
      var_37df00f2ca729817 = var_73b7de7f72e04734;
    }

    upvec = anglestoup(body.angles);
    body.origin += var_37df00f2ca729817 * upvec;

    if(utility::ent_flag("burned")) {
      body utility::function_32b24db3127bff40("burned", "burned_on");
      body thread function_fc12a24729ef4e67();
      return;
    }

    if(utility::ent_flag("napalm_burned")) {
      body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
      body thread function_a67c6606a684a2dd();
      return;
    }

    if(utility::ent_flag("dissolve_purple")) {
      body utility::function_32b24db3127bff40("reveal_death_purple", "reveal_death_purple");
    }
  }
}

function private on_corpse_annihilated(params) {
  level endon(#"game_ended");
  corpse = params.corpse;

  if(isDefined(corpse)) {
    if(isDefined(params.annihilate_time)) {
      wait_time = params.annihilate_time - level.framedurationseconds;

      if(wait_time >= level.framedurationseconds) {
        wait wait_time;
      } else {
        waittillframeend();
      }
    }

    if(isDefined(corpse)) {
      corpse callback::callback("on_annihilated");
      corpse utility::function_32b24db3127bff40("death", "death_annihilate");
    }
  }
}

function private function_a4944ca11f0ecb0e(attacker) {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "turned", 26);
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
}

function private function_91e753b101229a2(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("poisoned", "poisoned_on");
}

function private function_8c2a60ae74d8ce34(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("poisoned");
  utility::function_7c10ea82c1e305b8("poisoned", "poisoned_off");
}

function private function_9a92f215ba32b261(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("wraith_burned", "wraith_burned_on");
}

function private function_c9afe0de75edf987(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("wraith_burned");
  utility::function_7c10ea82c1e305b8("wraith_burned", "wraith_burned_off");
}

function private function_2080c9a8a657bc17(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_7c10ea82c1e305b8("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_fc12a24729ef4e67() {
  self endon(#"corpse_deleted");
  wait 3;
  utility::function_7c10ea82c1e305b8("burned", "burned_off");
}

function private function_2b8879e19ccaeef3(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
}

function private function_aa4be0297708a8fa(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on_thermite");
}

function private function_8b959aabb4069e99(var_33fdfc6a4e62e0b3) {
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}

function private function_a67c6606a684a2dd() {
  self endon(#"corpse_deleted");
  wait 3.7;
  var_80f3576404b5eba0 = utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_dead");

  if(var_80f3576404b5eba0) {
    return;
  }

  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_end");
  wait 3;
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_d94b1d123774232f(params) {
  if(params.idamage >= self.health && isDefined(params.sweapon) && weap_manglercannon::is_mangler_cannon(params.sweapon)) {
    self.forceannihilate = 1;
    self.var_43c8b099cb9651b2 = 1;

    if(zombie_traverse::is_traversing()) {
      self.forceragdollimmediate = 1;
      self.ragdoll_damagelocation_none = "torso_upper";
    }
  }
}

function private on_vortex_pull_changed(params) {
  if(isDefined(self)) {
    self.vortex_pull_angles = undefined;
    vortex::function_cd569249e4f9ac94();
  }
}

function private on_vortex_pull_updated(params) {
  if(isDefined(self)) {
    vortex::function_cd569249e4f9ac94();
  }
}

function private on_vortex_pull_ended(params) {
  if(isDefined(self)) {
    self.vortex_pull_angles = undefined;

    if(self.var_507d3f5433b78f74) {
      navmesh_pos = utility::function_5918594658d3ffba(self.origin, 0, -160);

      if(isDefined(navmesh_pos) && distance2dsquared(self.origin, navmesh_pos) <= 1024) {
        self animmode("gravity_off_nav");
        self.var_507d3f5433b78f74 = 0;
        return;
      }

      self.forceannihilate = 1;
      self.var_a13bed1ac47e1b2c = 1;
      self kill();
    }
  }
}