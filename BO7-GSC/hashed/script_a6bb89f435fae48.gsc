/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a6bb89f435fae48.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_loom\zombie_loom_web.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace namespace_6ef28793ae1f2382;

function function_dac9152f7581d586() {
  damage::function_53c615e576394a8e(&function_a8069d32df25cbe9);
  level zombie_utils::function_dfae6a5bd222c586(&function_d93b292d05ce36df);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_19749c791e00b9c5);
}

function init() {
  self.var_df48eb4a7a89040e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_febbbaa00d05ba10 * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_febbbaa00d05ba10;
  self.var_32bc9f9fe42b8b86 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_32bc9f9fe42b8b86;
  self.var_3ece61417224ddf1 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3ece61417224ddf1;
  self.var_340a0698ab4acfb0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_340a0698ab4acfb0;
  self.var_697a0762533cf0dc = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_697a0762533cf0dc));
  self.var_1f020bae64a95ff7 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1f020bae64a95ff7 / 100;
  self.var_ad475a91b42f4984 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ad475a91b42f4984;
  self.var_813b86c0b6e0d26a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_813b86c0b6e0d26a;
  self.var_954c124eabff5788 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_954c124eabff5788;
  self.var_96e97fbe3ea3e89a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_96e97fbe3ea3e89a;
  self.var_bd5f23704b45a25f = cos(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f14ea59ae00e45b7);
  self function_786bb6aa1b76c7ee("in_webbed_chase", 0);
  self.var_a33ddc0b50b44729 = 0;
  thread function_52f998c396025e4d();
  thread function_c4c9733c9303c883();
  thread function_efb6176e1d82f687();
}

function private function_a8069d32df25cbe9(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, psoffsettime) {
  if(namespace_c6084db90b8ef4fd::function_15c14c3d0d22aac2(self) && eattacker.animsetname == #"zombie_loom") {
    idamage += eattacker.var_340a0698ab4acfb0;
    return idamage;
  }
}

function private function_d93b292d05ce36df(params) {
  idamage = params.idamage;

  if(namespace_c6084db90b8ef4fd::function_15c14c3d0d22aac2(self) && params.eattacker.animsetname == #"zombie_loom") {
    idamage = params.idamage + params.eattacker.var_340a0698ab4acfb0;
  }

  return idamage;
}

function private function_52f998c396025e4d() {
  self endon(#"death");
  waitframe();

  while(isalive(self)) {
    if(!isDefined(self.var_faf222187d896b76) && !self getaiblackboarddynamic("in_teleport_attack")) {
      targets = self function_f017e352a29a57a1(self.origin, self.var_32bc9f9fe42b8b86);
      var_28af1b57e8958345 = 0;

      foreach(target in targets) {
        if(isalive(target) && namespace_c6084db90b8ef4fd::function_15c14c3d0d22aac2(target)) {
          if(distancesquared(target.origin, self.origin) < self.var_df48eb4a7a89040e) {
            self function_786bb6aa1b76c7ee("has_teleport_attack_target", 0);
            function_d415e268cb4f42f3(target);
          } else {
            self.var_a8ddd3811307cf26 = target;
            self function_786bb6aa1b76c7ee("has_teleport_attack_target", 1);
          }

          var_28af1b57e8958345 = 1;
          break;
        }
      }

      if(!var_28af1b57e8958345) {
        self function_786bb6aa1b76c7ee("has_teleport_attack_target", 0);
      }
    }

    wait 0.2;
  }
}

function private function_c4c9733c9303c883() {
  self endon(#"death");

  while(true) {
    self waittill(#"teleport_attack_requested");
    self.var_a33ddc0b50b44729 = self.maxhealth * self.var_1f020bae64a95ff7;
    self function_786bb6aa1b76c7ee("teleport_canceled", 0);
    asm::function_7256f5ba459c840b("teleport_in");
    self function_786bb6aa1b76c7ee("teleport_attack_time", gettime() + self.var_697a0762533cf0dc);
  }
}

function private function_efb6176e1d82f687() {
  self endon(#"death");

  while(true) {
    msg = utility::waittill_any_return("loom_teleport", "cancel_camo", "reset_eyeglow");

    if(self) {
      if(msg == "loom_teleport") {
        thread function_7924577776811974(self.var_a8ddd3811307cf26);
        continue;
      }

      if(msg == "reset_eyeglow") {
        if(self getaiblackboarddynamic("in_webbed_chase")) {
          utility::function_32b24db3127bff40("eye_glow", "target");
        } else {
          utility::function_32b24db3127bff40("eye_glow", "default");
        }

        continue;
      }

      utility::function_32b24db3127bff40("camouflage", "off");
    }
  }
}

function private function_19749c791e00b9c5(params) {
  if(self.var_a33ddc0b50b44729 > 0) {
    self.var_a33ddc0b50b44729 -= params.idamage;

    if(self.var_a33ddc0b50b44729 <= 0) {
      self function_786bb6aa1b76c7ee("in_teleport_pain", 1);
    }
  }
}

function private function_7924577776811974(target) {
  if(!isDefined(target)) {
    return;
  }

  teleportpos = function_99af90565a34c9f5(target);

  if(!isDefined(teleportpos)) {
    return;
  }

  var_c46f60cc58e90a7d = vectortoangles(target.origin - teleportpos);
  self forceteleport(teleportpos, var_c46f60cc58e90a7d);
  self.var_a33ddc0b50b44729 = 0;
  function_6f587dca92bf5c9f(teleportpos);
  function_d415e268cb4f42f3(target);
}

function private function_99af90565a34c9f5(target) {
  targetorigin = target.origin;
  targetyaw = target.angles[1];
  var_b65e3f5795a7d236 = targetyaw - 60;
  max_yaw = targetyaw + 60;
  points = getrandomnavpoints(targetorigin, self.var_ad475a91b42f4984, 6, self, 0, 0, var_b65e3f5795a7d236, max_yaw, self.var_813b86c0b6e0d26a, "stairs");

  if(!isDefined(points)) {
    points = getrandomnavpoints(targetorigin, self.var_ad475a91b42f4984, 6, self, 0, 0, undefined, undefined, self.var_813b86c0b6e0d26a, "stairs");
  }

  point = undefined;
  var_b4c85519ad600fe0 = undefined;

  foreach(p in points) {
    if(p) {
      if(isPlayer(target)) {
        forward = anglesToForward(target.angles);
        topoint = vectorNormalize(p - target.origin);

        if(vectordot(forward, topoint) > self.var_bd5f23704b45a25f) {
          point = p;
          break;
        } else {
          var_b4c85519ad600fe0 = p;
        }

        continue;
      }

      point = p;
      break;
    }
  }

  if(!point && var_b4c85519ad600fe0) {
    point = var_b4c85519ad600fe0;
  }

  return point;
}

function private function_6f587dca92bf5c9f(origin) {
  nearbyai = getaiarrayinradius(origin, self.var_954c124eabff5788);

  foreach(ai in nearbyai) {
    if(ai == self || !isalive(ai)) {
      continue;
    }

    if(ai zombie_knockdown::function_99b2020a564d9c7e(origin)) {
      ai zombie_knockdown::function_6fc167d4a3590991(origin);
      continue;
    }

    ai namespace_f4f7019540228268::stun("loom_teleport", self.var_96e97fbe3ea3e89a, self);
  }
}

function private function_d415e268cb4f42f3(target) {
  self.var_faf222187d896b76 = target;
  zombie_utils::function_943c4490a2b966c8(target, "web_chase", 3);
  self function_786bb6aa1b76c7ee("in_webbed_chase", 1);
  utility::function_32b24db3127bff40("eye_glow", "target");
  self enableavoidance(0);
  self.collide_with_ai_allies_smaller = 0;
  function_3c9bdcc1675d46a1();
  thread function_193ee888d7a773dc();
  thread function_606b46ecac572602();
}

function private function_3c9bdcc1675d46a1() {
  current = self asmgetcurrentstate(self.asmname);

  if(current == "move_loop") {
    self asmsetstate(self.asmname, "move_in");
  }
}

function private function_f2d52b29efb5f778() {
  self notify(#"hash_c59e324e14dc3eb");
  self.var_faf222187d896b76 = undefined;
  zombie_utils::function_943c4490a2b966c8(undefined, "web_chase", 3);
  self function_786bb6aa1b76c7ee("in_webbed_chase", 0);
  utility::function_32b24db3127bff40("eye_glow", "default");
  self enableavoidance(1);
  self.collide_with_ai_allies_smaller = 1;
  function_3c9bdcc1675d46a1();
}

function private function_193ee888d7a773dc() {
  self endon(#"death");
  self endon(#"hash_c59e324e14dc3eb");
  wait self.var_3ece61417224ddf1;

  if(self) {
    thread function_f2d52b29efb5f778();
  }
}

function private function_606b46ecac572602() {
  self endon(#"death");
  self endon(#"hash_c59e324e14dc3eb");

  while(isalive(self.var_faf222187d896b76)) {
    if(!namespace_c6084db90b8ef4fd::function_15c14c3d0d22aac2(self.var_faf222187d896b76)) {
      break;
    }

    wait 0.2;
  }

  if(self) {
    thread function_f2d52b29efb5f778();
  }
}