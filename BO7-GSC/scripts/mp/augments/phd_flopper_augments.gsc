/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\augments\phd_flopper_augments.gsc
********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\common\perks\zombie\perk_phd_flopper.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_4aba393c6a2de91a;

function private autoexec __init__system__() {
  system::register(#"hash_6783dbc34ad6f511", undefined, &function_d51f12eec1cf3f89, &function_57de451ad8725344);
}

function function_d51f12eec1cf3f89() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add("zm_perk_obtained", &function_288f120db5b6defb);
  callback::add("zm_perk_lost", &function_9e09844df6bf44c7);
  callback::add(#"hash_9456270bf9577eb1", &function_be36a6b010766d3a);
  callback::add(#"wall_jump_begin", &function_39466ee5279c9439);
}

function function_57de451ad8725344() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  if(isDefined(level.zombie_augments[#"phdflopper_shove"])) {
    var_6fef00faeb0d9ad9 = level.zombie_augments[#"phdflopper_shove"].var_9c428a695fb1a65c;

    if(isDefined(var_6fef00faeb0d9ad9)) {
      level._effect["flopper_shove_fx"] = loadfxasset(var_6fef00faeb0d9ad9);
    }
  }
}

function function_288f120db5b6defb(params) {
  if(params.var_ffc1674def575bfa == "specialty_phd_flopper") {
    var_b680893ff7e468a6 = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_slide_boost"));
    var_f503044807d43f34 = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_slider"));

    if(var_b680893ff7e468a6 || var_f503044807d43f34) {
      var_12905f37d92d8d76 = level.zombie_augments[#"phdflopper_slide_boost"].var_2f19837e10c104ad ?? 1.5;
      var_94bd0e8be0848b21 = level.zombie_augments[#"phdflopper_slider"].phdsliderradius ?? 48;
      thread function_bebc6e950882b053(var_12905f37d92d8d76, var_94bd0e8be0848b21, var_b680893ff7e468a6, var_f503044807d43f34);
    }

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"phdflopper_shove")) {
      var_bbd16dba9672f89d = level.zombie_augments[#"phdflopper_shove"].var_d8e745b1f21e3e05 ?? 48;
      thread function_90b124f5d853be08(var_bbd16dba9672f89d);
    }
  }
}

function function_9e09844df6bf44c7(params) {
  if(params.var_ffc1674def575bfa == "specialty_phd_flopper") {
    utility::function_32b24db3127bff40("phd_slider_fx", "phd_slide_exit");
    self notify(#"hash_14518d7376e2ef28");
    self notify(#"hash_4933fef8025ad301");
  }
}

function private function_90b124f5d853be08(radius = 48) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_4933fef8025ad301");
  var_91fb80672a95f52e = [];
  var_79cbfd1742557292 = 0;
  self.var_82ae0f2d2815f80b = 0;
  self.var_5ba130aa79ed7221 = 0;
  self.var_308e6684816777e2 = 0;

  while(true) {
    if(level.gamemodebundle.var_2d09ffdf1e6a201b) {
      if(!self.var_82ae0f2d2815f80b && self.var_5ba130aa79ed7221 && !isDefined(self.perks["specialty_supersprint"])) {
        if(gettime() - self.var_308e6684816777e2 >= 3000) {
          self.var_82ae0f2d2815f80b = 1;
          self.var_308e6684816777e2 = gettime();
        }
      }

      if(!self issupersprinting()) {
        if(isDefined(self.perks["specialty_supersprint"])) {
          var_79cbfd1742557292 = 0;
          waitframe();
          continue;
        } else if(self.var_82ae0f2d2815f80b) {
          if(gettime() - self.var_308e6684816777e2 < 3000) {
            var_79cbfd1742557292 = 0;
            waitframe();
            continue;
          } else {
            self.var_82ae0f2d2815f80b = 0;
            self.var_5ba130aa79ed7221 = 0;
          }
        } else if(!self issprinting()) {
          var_79cbfd1742557292 = 0;
          waitframe();
          continue;
        }
      }
    } else if(!self issupersprinting()) {
      var_79cbfd1742557292 = 0;
      waitframe();
      continue;
    }

    if(!var_79cbfd1742557292) {
      var_91fb80672a95f52e = [];
      var_79cbfd1742557292 = 1;
    }

    currentpos = self.origin;
    forward = anglesToForward(self.angles);
    right = anglestoright(self.angles);
    potential_targets = [];
    potential_targets = getplayersandaiarrayinradius(currentpos, radius);
    var_a5d700a05e77292d = 0;
    var_375c3e35770652f = 0;
    var_1f43a1a5ec69808 = 5000;

    foreach(target in potential_targets) {
      if(!isalive(target)) {
        continue;
      }

      if(target.team == self.team) {
        continue;
      }

      if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
        if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self, target)) {
          continue;
        }
      }

      var_ee6433c31961982d = vectorNormalize((target.origin[0], target.origin[1], 0) - (currentpos[0], currentpos[1], 0));
      dot = vectordot(forward, var_ee6433c31961982d);

      if(dot < 0.71) {
        continue;
      }

      if(arraycontains(var_91fb80672a95f52e, target)) {
        continue;
      }

      var_91fb80672a95f52e[var_91fb80672a95f52e.size] = target;
      var_a5d700a05e77292d = 1;

      if(isalive(target)) {
        if(!isDefined(target.aicategory) || target.aicategory == "normal") {
          current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(target.origin);
          var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", current_round) ?? target.maxhealth;
          var_8d2325a3c1b80415 = level.zombie_augments[#"phdflopper_shove"].var_a36f4b39cc98766f ?? 0.1;
          damage = int(var_bf311a89c929edce * var_8d2325a3c1b80415) ?? 13;

          if(!target zombie_knockdown::function_19d6107cb6bdff5c()) {
            self playRumbleOnEntity("grenade_rumble");
            self earthquakeforplayer(0.35, 0.5, self.origin, 200);
            var_c6b2bec0f355cd1e = level.zombie_augments[#"phdflopper_shove"].var_68630ec38c3d6766 ?? "t10_ges_sprint_door_impact";
            currentweapon = self getcurrentweapon();

            if(!isnullweapon(currentweapon)) {
              self playgestureviewmodel(var_c6b2bec0f355cd1e);
            }

            if(isDefined(level._effect["flopper_shove_fx"])) {
              fxorigin = (target.origin[0], target.origin[1], target.origin[2] + 48);
              playFX(utility::getfx("flopper_shove_fx"), fxorigin);
            }

            target playsoundevent(%"sndevent_ai_shove_knockdown_imp");
            target.var_d0b858d417b2fc81 = 1;
            target dodamage(damage, target.origin, self, self, "MOD_UNKNOWN", "<explicitweaponnone>", "none", undefined, 1073807360);
            self.var_5ba130aa79ed7221 = 1;
            self.var_308e6684816777e2 = gettime();

            if(!isalive(target) && !target.var_33df89471a965163) {
              v_dir = vectorNormalize(target.origin - self.origin);
              target.var_33df89471a965163 = 1;
              var_24ed309d808c077a = target getcorpseentity();
              params = spawnStruct();
              params.player = self;
              params.var_208308e2c81ad9ac = #"phdflopper_shove";
              target callback::callback("phd_flopper_killed", params);

              if(var_375c3e35770652f < 5) {
                if(isDefined(var_24ed309d808c077a)) {
                  var_12bed86b076c8833 = clamp(v_dir[0] * var_1f43a1a5ec69808, -5000, 5000);
                  var_12bed76b076c8600 = clamp(v_dir[1] * var_1f43a1a5ec69808, -5000, 5000);
                  var_12beda6b076c8c99 = clamp((v_dir[2] + 150) * var_1f43a1a5ec69808, 0, 5000);
                  v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
                  var_24ed309d808c077a startragdollfromimpact("torso_lower", v_launch);
                  var_375c3e35770652f++;
                }
              }
            } else if(isagent(target)) {
              target zombie_knockdown::function_6fc167d4a3590991(currentpos);
            }

            if(isalive(target)) {
              target.var_d0b858d417b2fc81 = undefined;
            }
          }
        }
      }
    }

    if(var_a5d700a05e77292d) {
      level thread function_5b7d0a03eb846e2c(self);
    }

    waitframe();
  }
}

function private function_5b7d0a03eb846e2c(player) {
  if(!isDefined(player.var_1242add814c91d87) || gettime() > player.var_1242add814c91d87) {
    var_4fdac44e2c8cefd9 = 1;
    player.var_1242add814c91d87 = gettime() + var_4fdac44e2c8cefd9 * 1000;
    player playRumbleOnEntity("damage_light");
    player earthquakeforplayer(0.2, var_4fdac44e2c8cefd9, player.origin, 100);
  }
}

function function_bebc6e950882b053(var_12905f37d92d8d76 = 0, var_94bd0e8be0848b21 = 32, var_b680893ff7e468a6 = 0, var_f503044807d43f34 = 0) {
  self endon(#"hash_14518d7376e2ef28");
  childthread function_ba18f0bad6c5c091(var_12905f37d92d8d76, var_b680893ff7e468a6);
  childthread function_d53625a8f54f6017(undefined, var_94bd0e8be0848b21, var_f503044807d43f34);
}

function function_ba18f0bad6c5c091(var_12905f37d92d8d76 = 0, var_b680893ff7e468a6 = 0) {
  self endon(#"hash_bca1a98427c3107e");
  self endon(#"death_or_disconnect");
  self.var_592ca8d463ed39eb = gettime();

  while(true) {
    if(self issprintsliding() || self isactiverolling()) {
      var_b5dc6164c06a63a2 = gettime() - self.var_592ca8d463ed39eb;
      var_e2a9ed9c5a0acca5 = val::get("slide_boost");

      if(!self.var_915720b33c4a8b37 && var_b680893ff7e468a6 && var_e2a9ed9c5a0acca5 && (var_b5dc6164c06a63a2 == 0 || var_b5dc6164c06a63a2 >= 3000)) {
        self.var_915720b33c4a8b37 = 1;
        var_88d00a565ab1cb5a = self getvelocity();
        var_1d38eac419590601 = clamp(var_88d00a565ab1cb5a[0] * var_12905f37d92d8d76, -1800, 1800);
        var_8c48e7f3e107e820 = clamp(var_88d00a565ab1cb5a[1] * var_12905f37d92d8d76, -1800, 1800);
        var_88d00a565ab1cb5a = (var_1d38eac419590601, var_8c48e7f3e107e820, var_88d00a565ab1cb5a[2]);
        self.var_592ca8d463ed39eb = gettime();
        self setvelocity(var_88d00a565ab1cb5a);
      }
    } else {
      self.var_915720b33c4a8b37 = undefined;
    }

    waitframe();
  }
}

function function_d53625a8f54f6017(params, var_94bd0e8be0848b21 = 32, var_f503044807d43f34 = 0) {
  self endon(#"hash_1dff27af656b725c");
  self endon(#"death_or_disconnect");
  var_544c5e47480f03dc = params.var_bc686430db369fde ?? "phd_slider_fx";
  var_277c7a22b46d295e = params.var_fb6431738ed4a2bc ?? "phd_slide_on";
  var_9d85178f2f279e73 = params.var_92ec0b4f80daded1 ?? "phd_slide_exit";
  var_d0f00e01d89f9464 = params.var_2564757d5f235f12 ?? "phd_roll_on";
  var_91fb80672a95f52e = [];
  var_79cbfd1742557292 = 0;
  var_9c067ec753e2ebf0 = 0;

  while(true) {
    if(self issprintsliding() || self isactiverolling()) {
      if(var_f503044807d43f34 && !var_9c067ec753e2ebf0) {
        if(self isactiverolling()) {
          utility::function_32b24db3127bff40(var_544c5e47480f03dc, var_d0f00e01d89f9464);
        } else {
          utility::function_32b24db3127bff40(var_544c5e47480f03dc, var_277c7a22b46d295e);
        }

        if(!var_79cbfd1742557292) {
          var_91fb80672a95f52e = [];
          var_79cbfd1742557292 = 1;
        }

        currentpos = self.origin;
        var_32b2fe976b711cd2 = self getvelocity();
        var_32b2fe976b711cd2 = vectorNormalize(var_32b2fe976b711cd2);
        potential_targets = [];
        potential_targets = getplayersandaiarrayinradius(currentpos, var_94bd0e8be0848b21);
        var_b51801f26520c56b = getaiarrayinradius(currentpos, var_94bd0e8be0848b21 * 2);

        foreach(var_1f16a3089de86f57 in var_b51801f26520c56b) {
          if(var_1f16a3089de86f57.aicategory == "elite") {
            var_5c3f67df62d7d541 = vectorNormalize(var_1f16a3089de86f57.origin - currentpos);
            dot = vectordot(var_5c3f67df62d7d541, var_32b2fe976b711cd2);

            if(dot >= 0) {
              potential_targets[potential_targets.size] = var_1f16a3089de86f57;
            }
          }
        }

        var_a5d700a05e77292d = 0;

        foreach(target in potential_targets) {
          if(!isalive(target)) {
            continue;
          }

          if(target zombie_utils::function_bf1464d09f4e4b40()) {
            continue;
          }

          if(target.team == self.team) {
            continue;
          }

          var_ee6433c31961982d = vectorNormalize(target.origin - currentpos);

          if(arraycontains(var_91fb80672a95f52e, target)) {
            continue;
          }

          dot = vectordot(var_ee6433c31961982d, var_32b2fe976b711cd2);

          if(isalive(target) && dot >= 0) {
            var_a5d700a05e77292d = 1;
            var_91fb80672a95f52e[var_91fb80672a95f52e.size] = target;
            var_9c067ec753e2ebf0 = 1;

            if(!isDefined(self.var_9c79f2f01b89f2d1)) {
              self.var_9c79f2f01b89f2d1 = self.origin;
            }

            distancetraveled = distance2d(self.var_9c79f2f01b89f2d1, self.origin);
            var_208308e2c81ad9ac = #"phdflopper_slider";
            perk_phd_flopper::function_e01b371de259b8bc(self, distancetraveled, var_208308e2c81ad9ac, params);
          }
        }

        if(var_a5d700a05e77292d) {
          level thread function_5b7d0a03eb846e2c(self);
        }

        function_d442aa33e9d708f4(params, var_94bd0e8be0848b21, var_91fb80672a95f52e);
      }
    } else {
      if(var_79cbfd1742557292) {
        utility::function_32b24db3127bff40(var_544c5e47480f03dc, var_9d85178f2f279e73);
      }

      var_9c067ec753e2ebf0 = 0;
      var_79cbfd1742557292 = 0;
      self.var_9c79f2f01b89f2d1 = self.origin;
    }

    waitframe();
  }
}

function function_be36a6b010766d3a(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_5bc9b66d3cb47dfe")) {
    if(!isDefined(self.var_ca90c871a197c33)) {
      self.var_ca90c871a197c33 = gettime();
    }

    cooldowntime = level.zombie_augments[#"hash_5bc9b66d3cb47dfe"].var_27edd21280401f23 ?? 60;
    cooldowntime *= 1000;
    timepassed = gettime() - self.var_ca90c871a197c33;

    if(timepassed == 0 || timepassed >= cooldowntime) {
      if(utility::issharedfuncdefined(#"zombie", #"hash_8bd9ed022653701d")) {
        self.var_ca90c871a197c33 = gettime();
        duration = level.zombie_augments[#"hash_5bc9b66d3cb47dfe"].var_af55a6275e5691e ?? 5;
        self.var_2de028ea974579b5[#"hash_5bc9b66d3cb47dfe"] = 1;
        thread utility::callsharedfunc(#"zombie", #"hash_8bd9ed022653701d", duration, #"hash_5bc9b66d3cb47dfe", "ashes");
      }
    }
  }
}

function private function_d442aa33e9d708f4(params, var_94bd0e8be0848b21, var_91fb80672a95f52e) {
  if(!params.var_b1efbe8423eff7e) {
    return;
  }

  var_39d723349679a97b = utility::callsharedfunc("specialty_phd_flopper", #"hash_6740cbe62b8dfc98", self.origin, var_94bd0e8be0848b21);

  foreach(var_551a793df8743ea in var_39d723349679a97b) {
    if(arraycontains(var_91fb80672a95f52e, var_551a793df8743ea)) {
      continue;
    }

    if(isent(var_551a793df8743ea)) {
      var_551a793df8743ea dodamage(params.var_b1efbe8423eff7e, var_551a793df8743ea.origin, self, self, "MOD_EXPLOSIVE", "<explicitweaponnone>");
      var_91fb80672a95f52e[var_91fb80672a95f52e.size] = var_551a793df8743ea;
      continue;
    }

    if(var_551a793df8743ea.classname == "scriptable") {
      var_551a793df8743ea scriptabledodamage(params.var_b1efbe8423eff7e, self, self, undefined, undefined);
      var_91fb80672a95f52e[var_91fb80672a95f52e.size] = var_551a793df8743ea;
    }
  }
}

function private function_39466ee5279c9439(sparams) {
  if(isPlayer(self) && utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_wall_flopper")) {
    var_51ef870503967f06 = 96;
    var_622931df2c9b536 = 1;
    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
    var_3b0370610aa91472 = 0;
    var_ec9ab0b29c0db98b = var_1a1c333cb875e7e1;
    params = {};

    if(isDefined(self.var_ebab2b0c839a157)) {
      var_3b0370610aa91472 = gettime() - self.var_ebab2b0c839a157;

      if(var_3b0370610aa91472 <= 2000) {
        var_622931df2c9b536 = 0.1;
        var_d8090d993befb27c = "MOD_UNKNOWN";
      } else if(var_3b0370610aa91472 <= 4000 && var_3b0370610aa91472 > 2000) {
        var_622931df2c9b536 = 0.5;
        var_d8090d993befb27c = "MOD_UNKNOWN";
      } else if(var_3b0370610aa91472 >= 6000) {
        var_622931df2c9b536 = 1;
        var_d8090d993befb27c = "MOD_EXPLOSIVE";
      }

      var_ec9ab0b29c0db98b = var_1a1c333cb875e7e1 * var_622931df2c9b536;
    }

    params.smeansofdeath = var_d8090d993befb27c;
    params.var_ec9ab0b29c0db98b = var_ec9ab0b29c0db98b;
    params.var_e212c834d0f0a34e = 300;
    params.var_da2505a8cf14a513 = 1;
    self.var_ebab2b0c839a157 = gettime();
    var_208308e2c81ad9ac = #"phdflopper_wall_flopper";
    perk_phd_flopper::function_e01b371de259b8bc(self, var_51ef870503967f06, var_208308e2c81ad9ac, params);
  }
}