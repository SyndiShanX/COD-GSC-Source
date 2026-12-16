/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75753577a55139f3.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\shellshock_utility;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_11bfef4f5e98b9a1;

function function_401e01e15c94ef0() {
  level callback::add(#"player_laststand_exit", &function_40bb45faade3cf8a);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_99c318ec735167a1);

  function_fc5a73e2330e41f5();
}

function function_55e7322e9409d6cc(hittarget, impactpoint, impactangles, explosionradius, meansofdeath, var_517a63573e636ddc, var_1e4b1025354f2e03, var_f9422841f9453c75, var_aa1bd3e3ba83c8da, explosiontype, var_9a29482565cdec6a, var_eaa02316dd97d1fa, var_2436194f6877f6e7, var_711b6ed01a83e79c, earthquakeradius, earthquakescale, earthquakeduration, var_c4dc08f9e1142ae) {
  var_86e55fb678d98536 = getdvarfloat(@ "hash_b596a28f19b65f39", 35);
  var_ee282694c7c4ed9b = getdvarfloat(@ "hash_792056f7346068af", 420);
  var_8fb3da75f662707c = getdvarfloat(@ "hash_327eec585f3b1ea", 450);
  var_a85e18f6e2a76eef = 30;
  var_c31dc26c108992f8 = 45;
  var_f0057641911a379a = 300;
  var_d76388e2199bd98f = 500;
  var_e49500098088a667 = 50;
  var_da71431f87bd7a56 = 5;
  var_35556401666852b0 = 15;
  var_6a350cca75460d59 = 175;
  var_88a6a955eda89a58 = 350;
  var_a8d59ae0a2db7d04 = 30;
  var_b562de77c086803 = 5;
  var_8cb4153b0750204 = 150;
  var_628b4763ac0cd5aa = 0.05;
  var_3d21eec29b566ffb = (0, 0, 1);

  self.var_922d3c5790f8469d = spawnStruct();
  self.var_922d3c5790f8469d.var_e5049d59fedd8c2f = impactpoint;
  self.var_922d3c5790f8469d.explosionradius = explosionradius;

  if(!explosionradius) {
    explosionradius = 0;
  }

  nearbytargets = getplayersandaiarrayinradius(impactpoint, explosionradius);

  if(nearbytargets.size > 0) {
    self.var_922d3c5790f8469d.var_fd7d82e053f417e4 = [];

    foreach(potentialtarget in nearbytargets) {
      if(potentialtarget == self || !isalive(potentialtarget)) {
        continue;
      }

      var_67240c25b30c7645 = spawnStruct();
      var_67240c25b30c7645.entity = potentialtarget;

      var_c46f6b19ec86ff50 = distance(impactpoint, potentialtarget.origin);
      var_a9e6352b74faa839 = math::lerp_fraction(0, explosionradius, var_c46f6b19ec86ff50);

      if(isPlayer(potentialtarget) && !potentialtarget.var_f468cf5c9e75db1) {
        if(!potentialtarget.inlaststand) {
          potentialtarget function_aff9e3318887c1fb(self, impactpoint, var_a9e6352b74faa839, var_86e55fb678d98536, var_ee282694c7c4ed9b, var_8fb3da75f662707c, var_711b6ed01a83e79c);
        }

        if(!potentialtarget.var_ecbd75d8039c11ed) {
          var_bbf445ae8f4290ea = math::lerp(var_1e4b1025354f2e03, var_517a63573e636ddc, var_a9e6352b74faa839);

          if(isDefined(var_c4dc08f9e1142ae)) {
            var_a2c35c2988b870fc = self.var_bd1805e45701eeb1;
            self.var_bd1805e45701eeb1 = var_c4dc08f9e1142ae;
          }

          potentialtarget dodamage(var_bbf445ae8f4290ea, self.origin, self, self, meansofdeath, undefined, "torso_upper");
          potentialtarget callback::callback("on_hornet_boss_projectile_vo");

          if(isDefined(var_c4dc08f9e1142ae)) {
            self.var_bd1805e45701eeb1 = var_a2c35c2988b870fc;
          }
        }

        potentialtarget function_b831ea031f82655b(var_aa1bd3e3ba83c8da);

        var_67240c25b30c7645.damagedone = var_bbf445ae8f4290ea;
      } else if(isai(potentialtarget) && !isbot(potentialtarget)) {
        if(var_a9e6352b74faa839 && potentialtarget.aicategory && potentialtarget.maxhealth) {
          var_9e35ed77c5c0c663 = function_f7069e78106a2f3b(var_a9e6352b74faa839, potentialtarget.aicategory, potentialtarget.maxhealth);
        } else {
          var_9e35ed77c5c0c663 = 0;
        }

        if(var_9e35ed77c5c0c663 < potentialtarget.health) {
          if(self.subclass == "zombie_diana_assault_rounds") {
            var_ef80cc2f15de82de = math::lerp(var_88a6a955eda89a58, var_6a350cca75460d59, var_a9e6352b74faa839);
            var_f186e7fac7ca9a06 = var_35556401666852b0;

            if(var_711b6ed01a83e79c) {
              var_ef80cc2f15de82de += var_a8d59ae0a2db7d04;
              var_f186e7fac7ca9a06 += var_b562de77c086803;
            }

            if(self.var_4827856486127f11 && distancesquared(self.var_4827856486127f11.var_8b6823e8677d5878, potentialtarget.origin) > squared(self.var_4827856486127f11.tetherradius - var_8cb4153b0750204)) {
              var_ef80cc2f15de82de *= var_628b4763ac0cd5aa;
            }

            if(impactpoint && var_ef80cc2f15de82de) {
              potentialtarget zombie_knockdown::function_6fc167d4a3590991(impactpoint, var_ef80cc2f15de82de, var_f186e7fac7ca9a06);
            } else {
              potentialtarget zombie_knockdown::function_6fc167d4a3590991(potentialtarget.origin);
            }
          } else {
            var_ef80cc2f15de82de = math::lerp(var_d76388e2199bd98f, var_f0057641911a379a, var_a9e6352b74faa839);
            var_f186e7fac7ca9a06 = var_a85e18f6e2a76eef;

            if(var_711b6ed01a83e79c) {
              var_ef80cc2f15de82de += var_e49500098088a667;
              var_f186e7fac7ca9a06 += var_da71431f87bd7a56;
            }

            if(impactpoint && var_ef80cc2f15de82de) {
              potentialtarget zombie_knockdown::function_6fc167d4a3590991(impactpoint, var_ef80cc2f15de82de, var_f186e7fac7ca9a06);
            } else {
              potentialtarget zombie_knockdown::function_6fc167d4a3590991(potentialtarget.origin);
            }
          }
        } else if(!potentialtarget.noragdoll && !potentialtarget.script_noragdoll) {
          var_4875c4a245b82147 = vectornormalize2(potentialtarget.origin - impactpoint);
          var_49942a609994af62 = vectorcross(var_4875c4a245b82147, var_3d21eec29b566ffb);
          var_62c54acda6801066 = function_c0755281820f7124(var_a9e6352b74faa839, var_c31dc26c108992f8, potentialtarget.subclass, var_711b6ed01a83e79c);

          if(isDefined(var_62c54acda6801066)) {
            var_e404e8a66729064f = rotatepointaroundvector(var_49942a609994af62, var_4875c4a245b82147, var_62c54acda6801066.var_f186e7fac7ca9a06);
            var_e404e8a66729064f = var_62c54acda6801066.var_ef80cc2f15de82de * var_e404e8a66729064f;
            potentialtarget.ragdollimpactvector = var_e404e8a66729064f;
            potentialtarget.ragdollhitloc = "torso_lower";
            potentialtarget.forceragdollimmediate = 1;
          }
        }

        potentialtarget dodamage(var_9e35ed77c5c0c663, self.origin, self, self, meansofdeath, undefined, "torso_upper");

        var_67240c25b30c7645.damagedone = var_9e35ed77c5c0c663;
      }

      self.var_922d3c5790f8469d.var_fd7d82e053f417e4[self.var_922d3c5790f8469d.var_fd7d82e053f417e4.size] = var_67240c25b30c7645;
    }
  }

  level thread function_c0001d9e02173a78(hittarget, impactpoint, impactangles, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_efca959570021c0a, explosiontype, var_9a29482565cdec6a, self.var_4549eefb0b9e7f5c);
  function_83c63afddd94519f(impactpoint, earthquakeradius, earthquakescale, earthquakeduration);
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_4b78bb9842671b61 = impactpoint;

  if(hittarget) {
    var_4b78bb9842671b61 = function_ab45d1bf401cb4f2(hittarget);
  }

  if(var_4b78bb9842671b61 && var_f9422841f9453c75 > 0) {
    level thread function_3b9d49a506783a2f(self, var_4b78bb9842671b61, explosionradius, getdvarfloat(@ "hash_85eb3f72ec0bd3be", var_f9422841f9453c75), settings.var_f2f81c951c3ddcf6, self.var_3738d1332f70b824, var_eaa02316dd97d1fa, impactangles, var_2436194f6877f6e7);
  }

  self notify(#"hash_becec4717328ba85");
}

function function_3b9d49a506783a2f(var_50ae732bcc047b35, impactpoint, var_4833c61a1a75526, var_f9422841f9453c75, var_282c03785d72c987, var_4fee331561efd94f, var_eaa02316dd97d1fa, impactangles, var_2436194f6877f6e7) {
  self endon(#"death");
  var_50ae732bcc047b35 endon(#"hash_989656d7c033290e");
  var_d10a5443946cf033 = (0, 0, 32);

  if(!utility::ispointinwater(impactpoint - var_d10a5443946cf033)) {
    thread function_8f6867f85e55f73c(var_50ae732bcc047b35, impactpoint, var_4833c61a1a75526, var_f9422841f9453c75, var_282c03785d72c987, var_4fee331561efd94f, var_2436194f6877f6e7);

    if(var_eaa02316dd97d1fa) {
      var_28782852d25ee675 = spawnscriptable("scirptable_zombie_diana_necrotic_explosion_aoe", impactpoint, (0, impactangles[1], 0));
      var_28782852d25ee675 thread function_15095f833ad21fc5(var_f9422841f9453c75);

      if(!isDefined(var_50ae732bcc047b35.var_58b19f9c88d4dce1)) {
        var_50ae732bcc047b35.var_58b19f9c88d4dce1 = [];
      }

      var_50ae732bcc047b35.var_58b19f9c88d4dce1[var_50ae732bcc047b35.var_58b19f9c88d4dce1.size] = var_28782852d25ee675;
    }
  }
}

function function_2add19745029c412(percentage) {
  self.var_d0b6b73dcf7b927 = percentage;
}

function private function_aff9e3318887c1fb(var_50ae732bcc047b35, impactpoint, var_a9e6352b74faa839, var_2a9889351e7486b5, var_79e488ac9a42aeef, var_5934bd19e6961256, var_711b6ed01a83e79c) {
  var_4aeeb9d84997af60 = 5;
  var_1afc394f179cf912 = 5;
  var_7303ea7d32dbe7d8 = getdvarfloat(@ "hash_14059beed293da67", 10);
  var_4875c4a245b82147 = vectornormalize2(self.origin - impactpoint);

  if(length(var_4875c4a245b82147) <= var_4aeeb9d84997af60) {
    var_4875c4a245b82147 = vectornormalize2(self.origin - var_50ae732bcc047b35.origin);
  }

  var_49942a609994af62 = vectorcross(var_4875c4a245b82147, (0, 0, 1));
  var_d750b8a81b34edc6 = math::lerp(var_5934bd19e6961256, var_79e488ac9a42aeef, var_a9e6352b74faa839);
  var_f186e7fac7ca9a06 = var_79e488ac9a42aeef;
  var_ef80cc2f15de82de = var_d750b8a81b34edc6;

  if(var_711b6ed01a83e79c) {
    var_f186e7fac7ca9a06 += var_1afc394f179cf912;
    var_ef80cc2f15de82de += var_7303ea7d32dbe7d8;
  }

  var_f186e7fac7ca9a06 = getdvarfloat(@ "hash_21bfc2f5f654ff20", var_f186e7fac7ca9a06);
  var_ef80cc2f15de82de = getdvarfloat(@ "hash_63a5c8451997935d", var_ef80cc2f15de82de);
  var_e404e8a66729064f = rotatepointaroundvector(var_49942a609994af62, var_4875c4a245b82147, var_f186e7fac7ca9a06);
  self knockback(var_e404e8a66729064f, var_ef80cc2f15de82de, 1);
  thread function_fd8e17b0f00a4575(var_50ae732bcc047b35);
}

function private function_fd8e17b0f00a4575(var_50ae732bcc047b35) {
  self endon(#"death");
  var_f07ec2e26d68259f = 0.3;
  wait var_f07ec2e26d68259f;

  if(isalive(self)) {
    while(!self isonground()) {
      waitframe();
    }
  }

  if(isalive(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 notify(#"stop_current_movement_prediction");
  }
}

function private function_b831ea031f82655b(var_aa1bd3e3ba83c8da) {
  if(var_aa1bd3e3ba83c8da) {
    var_62e858c45bbf3f11 = utility::getfx(var_aa1bd3e3ba83c8da);

    if(var_62e858c45bbf3f11) {
      playfxontagforclients(var_62e858c45bbf3f11, self, "j_head", self);
    }
  }

  shellshock_utility::_shellshock(%"hash_3e853b61f7d7058a", #"damage", 1.5);
}

function private function_83c63afddd94519f(earthquakeorigin, earthquakeradius = 2500, earthquakescale = 0.32, earthquakeduration = 1) {
  playrumbleonposition("zombie_diana_impact_rumble", earthquakeorigin);
  earthquakeadvanced(earthquakescale, earthquakescale / 2, earthquakescale / 4, earthquakeduration, earthquakeorigin, earthquakeradius / 4, earthquakeradius / 2, earthquakeradius);
}

function private function_ab45d1bf401cb4f2(hittarget) {
  var_19f299b8d961af85 = 100;
  var_efca959570021c0a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_efca959570021c0a;

  if(hittarget.type == var_efca959570021c0a) {
    return;
  }

  groundtrace = trace::ray_trace(hittarget.origin + (0, 0, var_19f299b8d961af85 * 2), hittarget.origin + (0, 0, var_19f299b8d961af85 * -2), [hittarget], trace::create_solid_ai_contents(1));

  if(groundtrace["hittype"] != "hittype_none") {
    groundpos = groundtrace["position"];
  }

  if(isDefined(groundpos) && distancesquared(hittarget.origin, groundpos) <= squared(var_19f299b8d961af85)) {
    return groundpos;
  }
}

function private function_f7069e78106a2f3b(var_a9e6352b74faa839, aicategory, var_27e3db4454b3fcc4) {
  var_3d062c4caeee83f5 = 0;
  var_4464483d28d5ab28 = 0;
  var_cd3dffb0a85a0ccb = 0;
  var_f16d1c92848e00d6 = 0;
  var_d360b362e9076b1f = 0;
  var_b8a3a4c15af00b5a = 0;

  switch (aicategory) {
    case #"hash_84fcf5e68d7230b2":
      var_3a5935d846b2c9d1 = math::lerp(var_4464483d28d5ab28, var_3d062c4caeee83f5, var_a9e6352b74faa839);
      break;
    case #"hash_8c089e813083e510":
      var_3a5935d846b2c9d1 = math::lerp(var_f16d1c92848e00d6, var_cd3dffb0a85a0ccb, var_a9e6352b74faa839);
      break;
    case #"hash_7b0e2f2ed84f34":
    case #"hash_4e47eb6c32f5b165":
      var_3a5935d846b2c9d1 = math::lerp(var_b8a3a4c15af00b5a, var_d360b362e9076b1f, var_a9e6352b74faa839);
      break;
    default:
      return 0;
  }

  return var_27e3db4454b3fcc4 * var_3a5935d846b2c9d1;
}

function private function_fadf8488fad97088(aicategory, var_27e3db4454b3fcc4, var_5aa28923521af5ac, var_d2fde9b1448a54a2, var_cf516deeb52595c6) {
  switch (aicategory) {
    case #"hash_84fcf5e68d7230b2":
      var_3a5935d846b2c9d1 = var_5aa28923521af5ac;
      break;
    case #"hash_8c089e813083e510":
      var_3a5935d846b2c9d1 = var_d2fde9b1448a54a2;
      break;
    case #"hash_7b0e2f2ed84f34":
    case #"hash_4e47eb6c32f5b165":
      var_3a5935d846b2c9d1 = var_cf516deeb52595c6;
      break;
    default:
      return 0;
  }

  return var_27e3db4454b3fcc4 * var_3a5935d846b2c9d1;
}

function private function_c0755281820f7124(var_a9e6352b74faa839, var_eefc1cd958515a1, aisubclass, var_711b6ed01a83e79c) {
  var_c5840a3cd0857b27 = 5500;
  var_d5d9af64d7c392cc = 7000;
  var_1afc394f179cf912 = 5;
  var_2406eace4709b932 = 1.1;
  var_7f5385afb166673e = spawnStruct();
  var_7f5385afb166673e.var_f186e7fac7ca9a06 = var_eefc1cd958515a1;
  var_7f5385afb166673e.var_ef80cc2f15de82de = math::lerp(var_d5d9af64d7c392cc, var_c5840a3cd0857b27, var_a9e6352b74faa839);

  if(var_711b6ed01a83e79c) {
    var_7f5385afb166673e.var_f186e7fac7ca9a06 += var_1afc394f179cf912;
    var_7f5385afb166673e.var_ef80cc2f15de82de *= var_2406eace4709b932;
  }

  var_7f5385afb166673e.var_f186e7fac7ca9a06 = getdvarfloat(@ "hash_2ff20a2014bfce26", var_7f5385afb166673e.var_f186e7fac7ca9a06);
  var_7f5385afb166673e.var_ef80cc2f15de82de = getdvarfloat(@ "hash_568e1d9cfb85f06f", var_7f5385afb166673e.var_ef80cc2f15de82de);
  return var_7f5385afb166673e;
}

function private function_8f6867f85e55f73c(var_50ae732bcc047b35, impactpoint, var_4833c61a1a75526, var_f9422841f9453c75, var_282c03785d72c987, var_4fee331561efd94f, var_2436194f6877f6e7) {
  self endon(#"death");
  var_50ae732bcc047b35 endon(#"hash_989656d7c033290e");
  var_d524d7d2c0bf4a0e = 3;
  var_601a117a58005cbf = 0;
  var_ca66f99fa07a0092 = [];
  var_602da605170591d4 = var_50ae732bcc047b35.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_5aa28923521af5ac = var_602da605170591d4.var_97245944ff32d5de;
  var_d2fde9b1448a54a2 = var_602da605170591d4.var_4e984270e54d0112;
  var_cf516deeb52595c6 = var_602da605170591d4.var_b951c324fc575266;
  var_4fee331561efd94f += var_50ae732bcc047b35.var_d0b6b73dcf7b927 ?? 0;

  if(var_2436194f6877f6e7) {
    wait var_2436194f6877f6e7;
  }

  while(var_601a117a58005cbf <= var_f9422841f9453c75) {
    wait var_282c03785d72c987;
    var_bf2f73af3187e876 = getplayersandaiarrayinradius(impactpoint, var_4833c61a1a75526);

    if(var_bf2f73af3187e876.size > 0) {
      foreach(var_6cc560bdec891bc1 in var_bf2f73af3187e876) {
        if(var_6cc560bdec891bc1 == self || var_6cc560bdec891bc1 == var_50ae732bcc047b35 || !isalive(var_6cc560bdec891bc1) || var_6cc560bdec891bc1.var_78e2a20b23c8c44b || var_6cc560bdec891bc1.var_f468cf5c9e75db1) {
          continue;
        }

        if(isPlayer(var_6cc560bdec891bc1) && var_6cc560bdec891bc1 function_4d2b71be6a8edbcd(var_d524d7d2c0bf4a0e)) {
          continue;
        }

        if(isai(var_6cc560bdec891bc1) && var_6cc560bdec891bc1.subclass == "zombie_base_armored_agni") {
          continue;
        }

        var_6cc560bdec891bc1.var_78e2a20b23c8c44b = 1;
        var_6cc560bdec891bc1 thread function_e6ac0fa6e210aa66(var_50ae732bcc047b35, var_ca66f99fa07a0092, impactpoint, var_4833c61a1a75526, var_282c03785d72c987, var_4fee331561efd94f, var_5aa28923521af5ac, var_d2fde9b1448a54a2, var_cf516deeb52595c6);
        var_ca66f99fa07a0092 = arraycombineunique(var_ca66f99fa07a0092, [var_6cc560bdec891bc1]);
      }
    }

    var_601a117a58005cbf += var_282c03785d72c987;
  }

  var_ca66f99fa07a0092 = function_5713d46873b29625(var_ca66f99fa07a0092);

  foreach(var_4a3a98fe3a71633f in var_ca66f99fa07a0092) {
    var_4a3a98fe3a71633f.var_78e2a20b23c8c44b = undefined;
    var_4a3a98fe3a71633f notify(#"hash_9cd0cb8b09665c77");
  }
}

function private function_40bb45faade3cf8a(params) {
  if(self) {
    self.var_d038f47bb6f52e3d = gettime();
  }
}

function private function_4d2b71be6a8edbcd(seconds) {
  if(player::isinlaststand(self)) {
    return true;
  }

  if(!self.var_d038f47bb6f52e3d) {
    return false;
  }

  return gettime() - self.var_d038f47bb6f52e3d <= utility::function_4b74c15943231980(seconds);
}

function private function_99c318ec735167a1(params) {
  level callback::remove(#"player_laststand_exit", &function_40bb45faade3cf8a);

  foreach(player in level.players) {
    player.var_d038f47bb6f52e3d = undefined;
  }
}

function private function_e6ac0fa6e210aa66(var_50ae732bcc047b35, var_ca66f99fa07a0092, impactpoint, var_4833c61a1a75526, var_282c03785d72c987, var_4fee331561efd94f, var_5aa28923521af5ac, var_d2fde9b1448a54a2, var_cf516deeb52595c6) {
  self notify(#"hash_acbd4dec84c210ad");
  self endon(#"hash_acbd4dec84c210ad");
  self endon(#"death");
  self endon(#"hash_9cd0cb8b09665c77");
  var_50ae732bcc047b35 endon(#"hash_989656d7c033290e");
  var_51283d41fa0e955f = 1.5;
  targetisplayer = isPlayer(self);

  while(isalive(self)) {
    if(player::isinlaststand(self) || distance(self.origin, impactpoint) > var_4833c61a1a75526) {
      self.var_78e2a20b23c8c44b = 0;
      var_ca66f99fa07a0092 = arrayremove(var_ca66f99fa07a0092, self);
      return;
    }

    if(targetisplayer) {
      var_83f09e90ed5be5d0 = utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_phd_flopper", #"phdflopper_safe_slide") && self issprintsliding();

      if(!var_83f09e90ed5be5d0) {
        thread damage_effects::enableburnfxfortime(var_51283d41fa0e955f);
        var_7c58356b77ac7472 = self.maxhealth * var_4fee331561efd94f * 0.01;
      } else {
        var_7c58356b77ac7472 = 0;
      }
    } else if(isai(self) && self.type == "zombie") {
      callback::callback("burned");
      var_7c58356b77ac7472 = function_fadf8488fad97088(self.aicategory, self.maxhealth, var_5aa28923521af5ac, var_d2fde9b1448a54a2, var_cf516deeb52595c6);
    }

    if(var_7c58356b77ac7472) {
      var_50ae732bcc047b35.var_2a10eeffc2e8566e = 1;
      self dodamage(var_7c58356b77ac7472, impactpoint, var_50ae732bcc047b35, var_50ae732bcc047b35, "MOD_EXPLOSIVE", undefined, "torso_upper");
      var_50ae732bcc047b35.var_2a10eeffc2e8566e = 0;
    }

    wait var_282c03785d72c987;
  }
}

function private function_15095f833ad21fc5(var_f9422841f9453c75) {
  self endon(#"death");
  var_28782852d25ee675 = self;
  var_28782852d25ee675 utility::function_32b24db3127bff40("impact", "impact");
  wait var_f9422841f9453c75;
  var_28782852d25ee675 freescriptable();
}

function private function_c0001d9e02173a78(hittarget, impactpos, impactangles, var_efca959570021c0a, explosiontype, var_9a29482565cdec6a, var_4549eefb0b9e7f5c) {
  if(hittarget.type != var_efca959570021c0a) {
    if(explosiontype) {
      switch (explosiontype) {
        case #"hash_5d0c21623119c1e8":
          var_7f798aa3f9992ebf = spawnscriptable("scriptable_zombie_diana_necrotic_beam_post_explosion_ground_impact", impactpos, (0, impactangles[1], 0));
          break;
        case #"hash_ef2aa4f3e976b684":
          var_7f798aa3f9992ebf = spawnscriptable("scriptable_zombie_diana_necrotic_projectile_ground_impact", impactpos, (0, impactangles[1], 0));
          break;
      }
    } else if(var_9a29482565cdec6a) {
      var_7f798aa3f9992ebf = spawnscriptable("scriptable_zombie_diana_summon_agni_zombies_ground_impact", impactpos, (0, impactangles[1], 0));

      if(var_4549eefb0b9e7f5c) {
        var_7f798aa3f9992ebf setscriptablepartstate("vfx", "impact_decal", 0);
      } else {
        var_7f798aa3f9992ebf setscriptablepartstate("vfx", "impact", 0);
      }
    }

    wait 3;

    if(isDefined(var_7f798aa3f9992ebf)) {
      var_7f798aa3f9992ebf freescriptable();
    }
  }
}

function function_fc5a73e2330e41f5() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b>", "<dev string:x61>", &function_dd2974f255303631, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_dd2974f255303631() {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x87>");

  if(isDefined(var_50ae732bcc047b35)) {
    assert(isDefined(var_50ae732bcc047b35.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x94>");

    while(true) {
      if(!isalive(var_50ae732bcc047b35)) {
        return;
      }

      var_50ae732bcc047b35 waittill(#"hash_becec4717328ba85");

      if(isDefined(var_50ae732bcc047b35.var_922d3c5790f8469d)) {
        print3d(var_50ae732bcc047b35.var_922d3c5790f8469d.var_e5049d59fedd8c2f + (0, 0, 1) * 60, "<dev string:x108>", (0, 0, 1), 1, 1, 100, 1);
        utility::draw_circle(var_50ae732bcc047b35.var_922d3c5790f8469d.var_e5049d59fedd8c2f, var_50ae732bcc047b35.var_922d3c5790f8469d.explosionradius, (0, 0, 1), 5, 0, 100);

        if(isDefined(var_50ae732bcc047b35.var_922d3c5790f8469d.var_fd7d82e053f417e4)) {
          foreach(hitent in var_50ae732bcc047b35.var_922d3c5790f8469d.var_fd7d82e053f417e4) {
            print3d(hitent.entity.origin + (0, 0, 1) * 60, "<dev string:x119>" + hitent.damagedone, (1, 0, 0), 1, 1, 100, 1);

            if(isPlayer(hitent)) {
              print3d(hitent.entity.origin + (0, 0, 1) * 30, "<dev string:x136>" + hitent.var_9becdbd871b2e3d5, (1, 1, 0), 1, 1, 100, 1);
            }
          }
        }
      }
    }
  }
}

# /