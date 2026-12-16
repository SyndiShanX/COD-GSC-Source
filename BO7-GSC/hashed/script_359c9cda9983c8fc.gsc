/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_359c9cda9983c8fc.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_e6756f0c82737c63;

function function_a680f6c9f2a4f64c(percentage) {
  self.var_4f2a7d74389f9eec = percentage;
}

function function_966d048b40987b44(var_b1d6b55ebe9b5978) {
  if(self.var_ff2326171cc4c2d) {
    [[self.var_ff2326171cc4c2d]](var_b1d6b55ebe9b5978);
    return;
  }

  var_b1d6b55ebe9b5978 endon(#"hash_f9b16b9a03ce09cd");
  var_b1d6b55ebe9b5978 childthread delay_endon("death");
  var_530c5f529d36fbbb = getdvarfloat(@ "hash_be163b21db15ac7f", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a4b9402108e1bf0b);
  var_cc682460b6c05565 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c95d2bb263e931f5;
  var_c3c9f29969d5d817 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f8f70a51a69e2cf4;
  var_4eff8aa729ab67c0 = anglestoright(var_b1d6b55ebe9b5978.angles);
  var_b1d6b55ebe9b5978 waittill(#"explode", origin, var_4cd1a139c1b0c2b7);
  var_99f8e049f2adf735 = utility::waittill_any_timeout(0.1, "hit_player_with_lava_bomb");
  var_7d9f5599d13aef30 = var_99f8e049f2adf735 != "timeout";
  normal = (0, 0, 1);
  var_2ca52b9507adc6a5 = undefined;
  impactangles = undefined;
  var_2ca52b9507adc6a5 = vectorcross(normal, var_4eff8aa729ab67c0);
  impactangles = axistoangles(var_2ca52b9507adc6a5, var_4eff8aa729ab67c0, normal);

  if(!var_7d9f5599d13aef30) {
    thread function_3c5b1cf6c682e83d(origin, impactangles, var_530c5f529d36fbbb, var_cc682460b6c05565, var_c3c9f29969d5d817);
    return;
  }

  if(var_7d9f5599d13aef30 && isDefined(self.var_cee5b607fe94f869)) {
    thread function_3c5b1cf6c682e83d(self.var_cee5b607fe94f869, impactangles, var_530c5f529d36fbbb, var_cc682460b6c05565, var_c3c9f29969d5d817);
    self.var_cee5b607fe94f869 = undefined;
    self.var_2ddadacccfbca872 = undefined;
    return;
  }

  playsoundatpos(origin + (0, 0, 50), #"exp_ai_triton_fireball_main");
}

function function_4205d8c2663ce650() {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  Triton = getmissileowner(self);
  self waittill(#"explode", origin, var_4cd1a139c1b0c2b7);
  nearbyenemies = getplayersandaiarrayinradius(origin, 70, Triton.enemy.team);

  if(nearbyenemies.size > 0 && isalive(nearbyenemies[0])) {
    hitent = nearbyenemies[0];

    if(isPlayer(hitent)) {
      hitent thread damage_effects::enableburnfxfortime(1.5);
    }

    var_19f299b8d961af85 = 100;
    groundtrace = trace::ray_trace(hitent.origin + (0, 0, var_19f299b8d961af85 * 2), hitent.origin + (0, 0, var_19f299b8d961af85 * -2), [Triton], trace::create_solid_ai_contents(1));

    if(groundtrace["hittype"] != "hittype_none") {
      groundpos = groundtrace["position"];
      groundnormal = groundtrace["normal"];
    }

    if(hitent isonground() || isDefined(groundpos) && distancesquared(hitent.origin, groundpos) <= squared(var_19f299b8d961af85)) {
      Triton.var_cee5b607fe94f869 = groundpos;
      Triton.var_2ddadacccfbca872 = groundnormal;
    }

    var_33d5d0fc10470612 = 0.6;
    var_35ec7ff62640ead = Triton.var_4f2a7d74389f9eec ?? var_33d5d0fc10470612;
    var_fc3e8295da03323c = hitent.maxhealth * getdvarfloat(@ "hash_37c06828ee562344", var_35ec7ff62640ead);
    var_55bc4979ee147531 = hitent.origin ?? origin;

    if(isDefined(hitent) && isDefined(var_fc3e8295da03323c) && isDefined(var_55bc4979ee147531) && isDefined(Triton.grenadeweapon)) {
      hitent dodamage(var_fc3e8295da03323c, var_55bc4979ee147531, self, self, "MOD_PROJECTILE", Triton.grenadeweapon, "none", undefined, 65536);
    }

    Triton notify(#"hit_player_with_lava_bomb");
  }
}

function function_f7f5dd74398250bc(var_fde1a84422f2f79f) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");

  if(!isDefined(var_fde1a84422f2f79f)) {
    var_fde1a84422f2f79f = 0.5;
  }

  self setmagicgrenadecollision(0);
  wait var_fde1a84422f2f79f;

  if(isDefined(self) || !isalive(self)) {
    return;
  }

  self setmagicgrenadecollision(1);
}

function function_3c5b1cf6c682e83d(impactorigin, impactangles, var_530c5f529d36fbbb, var_cc682460b6c05565, var_c3c9f29969d5d817, var_841c30a5896ff46) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  var_d13028e6b07f8ebf = spawnscriptable(var_841c30a5896ff46 ?? "scriptable_zombie_triton_lava_bomb_aoe", impactorigin, impactangles);
  var_d13028e6b07f8ebf setscriptablepartstate("impact", "impact");
  thread function_8f6867f85e55f73c(var_c3c9f29969d5d817, var_cc682460b6c05565, impactorigin, var_530c5f529d36fbbb);
  wait var_c3c9f29969d5d817;
  var_d13028e6b07f8ebf setscriptablepartstate("impact", "off");
  var_d13028e6b07f8ebf freescriptable();
}

function private function_8f6867f85e55f73c(var_c3c9f29969d5d817, var_cc682460b6c05565, impactorigin, var_530c5f529d36fbbb) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  var_a4eb0414d8de01db = 0.5;
  var_1a058e9c296b4e09 = var_c3c9f29969d5d817 + var_a4eb0414d8de01db;
  var_601a117a58005cbf = 0;
  var_b2bae9873f67716 = 0.25;
  var_e8db7a4531b48b6c = self.grenadeweapon;

  while(var_601a117a58005cbf < var_1a058e9c296b4e09) {
    var_bf2f73af3187e876 = getplayersandaiarrayinradius(impactorigin, var_530c5f529d36fbbb);

    if(var_bf2f73af3187e876.size > 0) {
      foreach(var_6cc560bdec891bc1 in var_bf2f73af3187e876) {
        if(var_6cc560bdec891bc1 == self || !isalive(var_6cc560bdec891bc1)) {
          continue;
        }

        targetisplayer = isPlayer(var_6cc560bdec891bc1);

        if(isai(var_6cc560bdec891bc1) && var_6cc560bdec891bc1.type == "zombie") {
          var_6cc560bdec891bc1 callback::callback("burned");
          var_6cc560bdec891bc1 dodamage(var_6cc560bdec891bc1.maxhealth * var_cc682460b6c05565 * 0.35 * 0.01, impactorigin, self, self, "MOD_FIRE", var_e8db7a4531b48b6c, "none", undefined, 65536);
          continue;
        }

        if(targetisplayer) {
          var_6cc560bdec891bc1 thread damage_effects::enableburnfxfortime(1.5);
          var_6cc560bdec891bc1 dodamage(var_6cc560bdec891bc1.maxhealth * var_cc682460b6c05565 * 0.01, impactorigin, self, self, "MOD_FIRE", var_e8db7a4531b48b6c, "none", undefined, 65536);
        }
      }
    }

    wait var_b2bae9873f67716;
    var_601a117a58005cbf += var_b2bae9873f67716;
  }
}

function private delay_endon(string) {
  self waittill(string);
  wait 4;
  self notify("delay_" + string);
}