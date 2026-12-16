/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7729cb692e91498a.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_a081b0c1b6e9c2c7;

function function_d57a6a86c7458019(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("disciple_scream_concussion_fx", settings.var_d2889c9b376d001e);
    utility::add_fx("disciple_scream_wave_fx", settings.var_e375a3968755e24f);
  }
}

function function_426986ab805951c8() {
  if(self getaiblackboarddynamic("can_scream_attack")) {
    callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_ca3be1986b98aafb);
  }
}

function function_a838a889f5a2fe3e() {
  if(self getaiblackboarddynamic("can_scream_attack") == 1) {
    self.var_44dd540ac97d2aa9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f98aa3df95b91183;
    self.scream_attack_cooldown = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_daadbe01a9d6eb26));
    self.var_b1bbdb3c61d74e97 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9f76ee3a7387df29;
    self.var_5e09b9d5b2dd1d3e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_dd3c663706b0647c;
    self.var_2217f34b3bcf8bad = squared(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6fd798fbcdc03c99);
    self.var_512eb59c5f3e26c5 = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9cbc084c4731a98));
    self.var_1535e57d188f3e00 = function_6c7ae035b8bf2609(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.screamattackdamage);
    self.var_f2c6f80f142fc452 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b3c63d61cc617f1f;
    self.var_e5c6c9aca9e76bf3 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d2889c9b376d001e;
    thread function_d3a8d611029d8b35();
  }
}

function function_85013a23e58697b9() {
  self notify(#"hash_33e4857d23eaf6d");
  self endon(#"hash_33e4857d23eaf6d");
  self endon(#"death");
  level endon(#"game_ended");
  self function_786bb6aa1b76c7ee("scream_attack_interrupted", 0);
  thread function_fda8c859cf80cbe9();

  while(self getaiblackboarddynamic("in_scream_attack")) {
    if(zombie_stun::is_stunned()) {
      self function_786bb6aa1b76c7ee("scream_attack_interrupted", 1);
    }

    if(isDefined(self.enemy) && distancesquared(self.enemy.origin, self.origin) > self.var_2217f34b3bcf8bad) {
      self function_786bb6aa1b76c7ee("scream_attack_interrupted", 1);
      function_ba0ec2b5ad483cbe();
    }

    waitframe();
  }

  self notify(#"scream_attack_done");
}

function function_fda8c859cf80cbe9() {
  self notify(#"hash_6c79ecbd4423383a");
  self endon(#"hash_6c79ecbd4423383a");
  self endon(#"death");
  self endon(#"scream_attack_done");
  level endon(#"game_ended");
  self waittill(#"hash_929016c302152e7f");
  self function_786bb6aa1b76c7ee("scream_attack_interrupted", 1);
}

function function_d3a8d611029d8b35() {
  self endon(#"death");

  while(true) {
    self waittill(#"scream_attack_start");
    self orientmode("face enemy");
    thread function_6054fdbce28d718d();
  }
}

function function_6054fdbce28d718d() {
  self endon(#"death");
  thread function_85013a23e58697b9();

  if(isDefined(self.enemy) && distancesquared(self.origin, self.enemy.origin) <= squared(self.var_44dd540ac97d2aa9)) {
    self.var_9817e4a0466bf3c4 = 0;
    var_8fd2b48c98dffddd = 1.5;
    statename = self asmgetcurrentstate(self.asmname);
    animid = asm::asm_getanim(self.asmname, statename);
    xanim = asm::asm_getxanim(statename, animid);
    anim_length = getanimlength(xanim);

    if(animhasnotetrack(xanim, "scream_start_fx")) {
      var_7b55e13a84a03464 = getnotetracktimes(xanim, "scream_start_fx")[0];
      var_8fd2b48c98dffddd = anim_length * var_7b55e13a84a03464;
    }

    wait var_8fd2b48c98dffddd;
    var_db0a709adfaf6d74 = playFXOnTag(utility::getfx("disciple_scream_wave_fx"), self, "tag_fx_head_weakspot");

    if(isalive(self.enemy)) {
      self.enemy dodamage(self.var_1535e57d188f3e00, self.enemy.origin, self, self, "MOD_PROJECTILE", undefined, "torso_upper");
    }

    nearby_players = getplayersinradius(self.origin, self.var_b1bbdb3c61d74e97);

    foreach(player in nearby_players) {
      if(player val::get("damage") && !player.var_e39ecdb6e8092826 && player function_3d18e780bb2b451(self gettagorigin("tag_fx_head_weakspot"), anglesToForward(self.angles), self.var_5e09b9d5b2dd1d3e, self.var_b1bbdb3c61d74e97)) {
        player shellshock(self.var_e5c6c9aca9e76bf3, self.var_f2c6f80f142fc452);
      }
    }

    function_ba0ec2b5ad483cbe();
  }
}

function can_scream_attack() {
  if(self.var_66f3cbed3259b86f) {
    return false;
  }

  if(!utility::ent_flag("ai_init_complete")) {
    return false;
  }

  if(isDefined(self getaiblackboarddynamic("scream_attack_cooldown")) && self getaiblackboarddynamic("scream_attack_cooldown") > gettime()) {
    return false;
  }

  if(!isDefined(self.enemy)) {
    return false;
  }

  if(distancesquared(self.origin, self.enemy.origin) > squared(self.var_44dd540ac97d2aa9) || abs(self.enemy.origin[2] - self.origin[2]) > 50) {
    return false;
  }

  return true;
}

function function_6c7ae035b8bf2609(var_5454f57201136c19) {
  return var_5454f57201136c19 * (self.var_fe048a2106d8ef00[#"scream_attack"] ?? 1);
}

function private function_ca3be1986b98aafb(params) {
  if(isDefined(self.var_9817e4a0466bf3c4)) {
    self.var_9817e4a0466bf3c4 += params.idamage;
  }

  if(!self.var_e3ff6b5a34e23c16 && self.var_9817e4a0466bf3c4 > self.var_f9c90a73b7d774 * self.maxhealth) {
    zombie_stun::stun_ai(1);
    function_ba0ec2b5ad483cbe();
    self.var_9817e4a0466bf3c4 = undefined;
    self function_786bb6aa1b76c7ee("scream_attack_interrupted", 1);
  }
}

function function_ba0ec2b5ad483cbe() {
  var_7c489d5c2d117376 = getdvarint(@ "hash_c87e92f15034e9ba", -1);

  if(var_7c489d5c2d117376 > -1) {
    ai::function_b60d6069848011a2("scream_attack_cooldown", var_7c489d5c2d117376);
    return;
  }

  ai::function_b60d6069848011a2("scream_attack_cooldown", self.var_512eb59c5f3e26c5);
}

function function_8eae05addfac334a() {
  self.var_ac57ec603e3c0cec = undefined;
  self.scream_attack_cooldown = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_daadbe01a9d6eb26));
}

function function_ac57ec603e3c0cec(var_b7fcd34ec01f8e84) {
  self.var_ac57ec603e3c0cec = 1;

  if(isDefined(var_b7fcd34ec01f8e84)) {
    self.scream_attack_cooldown = int(utility::function_4b74c15943231980(var_b7fcd34ec01f8e84));
  }
}