/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d5690421d14cda9.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_disciple\zombie_disciple;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_5b988172ec655354;

function function_6a5cc184e886746a(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("disciple_lifedrain_beam_fx", settings.var_e05fbdf5ec96877b);
    utility::add_fx("disciple_weakpoint_hand_impact_fx", settings.var_93c6b96128e313b3);
    utility::add_fx("disciple_weakpoint_hand_fx", settings.var_d2ffa27cf04114a1);
    utility::add_fx("disciple_lifedrain_screen_fx", settings.var_bd77ea5d7624975a);
    utility::add_fx("disciple_lifedrain_kill_fx", settings.var_a74a036d1a8e9a1a);
  }
}

function function_9461e7d5fe219c8f() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_c37e98b3183b1aa);

  function_e21a347a6b989723();
}

function function_8259331ba61c24d7() {
  if(self getaiblackboarddynamic("can_life_drain")) {
    self.var_61029d4328f2556a = 0;
    self.var_9953d14d418ab7c0 = 0;
    self.var_da0e147b996fa9a2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_481b810da5d0436;
    self.var_3b08c5be9549d68e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.lifedraindamage;
    self.var_bcf6b77fea633545 = squared(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.lifedraindistance);
    self.var_da0e147b996fa9a2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_481b810da5d0436;
    self.var_3b08c5be9549d68e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.lifedraindamage;
    self.var_bcf6b77fea633545 = squared(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.lifedraindistance);
    self.var_d33b790bd599b284 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.lifedraindistance;
    self.var_c92a51a0fcf5352c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_44fbc4a4dc632dc3;
    self.var_e1b9a90f16d4dcdb = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.lifedraincooldown * 1000;
    self.var_73eba89c3643ce9c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_565c748dfe7fffc3 * 1000;
    self.var_755291e9e5c5f134 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d068a01a9a74f65;
    self.var_febe5ec41bf415e0 = undefined;
    self.var_b03794d45a7439ec = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c3f8f2a9c0939ae7;
    self.var_da0e147b996fa9a2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_481b810da5d0436;
    self.var_3b08c5be9549d68e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.lifedraindamage;
    self.var_bcf6b77fea633545 = squared(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.lifedraindistance);
    self.var_32017d5dcb01fe57 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_32017d5dcb01fe57;
    self.var_4b3eae72f75f0ed1 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4b3eae72f75f0ed1;
    thread function_b231c30f260c4a5c();
  }
}

function private function_c37e98b3183b1aa(params) {
  if(self getaiblackboarddynamic("in_life_drain")) {
    if(isDefined(self.var_20a4a655261f6172)) {
      self.var_20a4a655261f6172 += params.idamage;
    }

    if(function_e0d51d7e32e0b873(params)) {
      self.var_61029d4328f2556a += params.idamage;
      self.var_1b073de8b71968f0 = params.eattacker;
      playFXOnTag(utility::getfx("disciple_weakpoint_hand_impact_fx"), self, "tag_fx_hand_ri_palm");

      if(!self.var_e3ff6b5a34e23c16 && self.var_61029d4328f2556a > self.var_da0e147b996fa9a2 * self.maxhealth) {
        self function_786bb6aa1b76c7ee("life_drain_cooldown", self.var_e1b9a90f16d4dcdb + gettime());
        self function_786bb6aa1b76c7ee("in_life_drain_pain", 1);
      }
    }
  }
}

function private function_1ba922360367af15(params) {
  if(self.var_82684d0bd77016cc && isDefined(params.body) && params.body tagexists("j_spine4")) {
    playFXOnTag(utility::getfx("disciple_lifedrain_kill_fx"), params.body, "j_spine4");
  }
}

function private function_b231c30f260c4a5c() {
  self endon(#"death");

  while(true) {
    self waittill(#"life_drain_loop_start");
    utility::ent_flag_set("playing_life_drain_anim");
    thread function_3b648dc2aec48e02();
    self waittill(#"life_drain_loop_end");
    utility::ent_flag_clear("playing_life_drain_anim");
    self function_786bb6aa1b76c7ee("in_life_drain", 0);
  }
}

function private function_3b648dc2aec48e02() {
  level endon(#"game_ended");
  target_ent = self.enemy;

  if(isDefined(self.var_febe5ec41bf415e0)) {
    target_ent = self.var_febe5ec41bf415e0;
  }

  if(!isDefined(target_ent) || target_ent.var_82684d0bd77016cc) {
    self function_786bb6aa1b76c7ee("in_life_drain", 0);
    return;
  }

  target_ent.var_82684d0bd77016cc = 1;
  self.var_20a4a655261f6172 = 0;
  self.var_61029d4328f2556a = 0;
  metabone::function_169ab69956ed127("hand", 1);
  playFXOnTag(utility::getfx("disciple_weakpoint_hand_fx"), self, "tag_fx_hand_ri_palm");
  self setscriptablepartstate("drain_audio", "on");
  n_damage = 0;

  if(isPlayer(target_ent)) {
    if(!utility::issharedfuncdefined(#"disciple", #"hash_ddbc0720466b1c3e") || target_ent utility::callsharedfunc(#"disciple", #"hash_ddbc0720466b1c3e")) {
      playfxontagforclients(utility::getfx("disciple_lifedrain_screen_fx"), target_ent, "j_head", target_ent);
    }

    n_damage = self.var_3b08c5be9549d68e;
  } else if(isDefined(target_ent.maxhealth)) {
    target_ent callback::add("killed_body_cloned", &function_1ba922360367af15);

    if(target_ent.aicategory == "special" || target_ent.aicategory == "hvt" || target_ent.aicategory == "elite") {
      n_damage = int(min(max(self.maxhealth * 0.05, target_ent.maxhealth * 0.05), self.maxhealth));
    } else {
      n_damage = int(min(max(self.maxhealth * 0.2, target_ent.maxhealth * 0.2), self.maxhealth));
    }
  }

  var_54f877d904866396 = utility::spawn_model("tag_origin", self gettagorigin("tag_fx_hand_ri_palm"));
  var_54f877d904866396 linkTo(self, "tag_fx_hand_ri_palm");
  var_7eaf3a68a339924b = playfxontagsbetweenclients(utility::getfx("disciple_lifedrain_beam_fx"), var_54f877d904866396, "tag_origin", target_ent, "j_spine4");

  if(isDefined(var_7eaf3a68a339924b)) {
    var_7eaf3a68a339924b namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
  }

  n_frames = 0;
  var_3bedb22cda20613f = gettime() + 3000;

  while(isalive(self) && isalive(target_ent) && !target_ent.inlaststand) {
    if(!self.var_755291e9e5c5f134 && self.enemy != target_ent) {
      break;
    }

    dist_sq = distancesquared(target_ent.origin, self.origin);

    if(dist_sq > self.var_bcf6b77fea633545 && gettime() > var_3bedb22cda20613f) {
      break;
    }

    if(dist_sq > self.var_bcf6b77fea633545 * 3) {
      break;
    }

    if(!self.var_755291e9e5c5f134 && target_ent.team == self.team) {
      break;
    }

    if(!self getaiblackboarddynamic("in_life_drain")) {
      break;
    }

    if(!trace::ray_trace_passed(self getcentroid(), target_ent getcentroid(), undefined, trace::create_default_contents(1))) {
      break;
    }

    n_frames++;

    if(n_frames == 10) {
      var_128a3c05d79e22c2 = 1 - self.health / self.maxhealth;
      var_ffa1e59664c2dd48 = self.var_32017d5dcb01fe57 * self.maxhealth;
      var_ee4c2b6acc728afe = 1 + var_128a3c05d79e22c2 * self.var_4b3eae72f75f0ed1;
      var_cc8d6439ddd2a313 = var_ffa1e59664c2dd48 * var_ee4c2b6acc728afe;
      var_cc8d6439ddd2a313 += self.var_20a4a655261f6172 * self.var_c92a51a0fcf5352c;
      self.var_20a4a655261f6172 = 0;
      var_b5072128ac703398 = zombie_disciple::function_13b9c2ec5ae3c0ab(self);
      var_cc8d6439ddd2a313 = int(min(var_cc8d6439ddd2a313, max(var_b5072128ac703398 * self.maxhealth - self.health, 0)));
      var_1c601fd30d83455 = self.maxhealth;
      self.health += var_cc8d6439ddd2a313;
      self.maxhealth = var_1c601fd30d83455;
      self.var_9953d14d418ab7c0 += var_cc8d6439ddd2a313;

      if(isagent(target_ent) && n_damage >= target_ent.health) {
        target_ent.do_immediate_ragdoll = 1;
      }

      target_ent dodamage(n_damage, target_ent.origin, self, self, "MOD_PROJECTILE", undefined, "torso_upper");
      n_frames = 0;
    }

    wait 0.05;
  }

  var_54f877d904866396 delete();
  var_7eaf3a68a339924b delete();

  if(isalive(self) && isDefined(self.var_20a4a655261f6172)) {
    self.var_61029d4328f2556a = 0;
    self.var_20a4a655261f6172 = undefined;
    self function_786bb6aa1b76c7ee("in_life_drain", 0);

    if(!self getaiblackboarddynamic("in_life_drain_pain")) {
      self function_786bb6aa1b76c7ee("life_drain_cooldown", self.var_73eba89c3643ce9c + gettime());
    }

    stopFXOnTag(utility::getfx("disciple_weakpoint_hand_fx"), self, "tag_fx_hand_ri_palm");
    self setscriptablepartstate("drain_audio", "stop");
    metabone::function_169ab69956ed127("hand", 0);
  }

  if(isDefined(target_ent)) {
    target_ent.var_82684d0bd77016cc = undefined;

    if(isPlayer(target_ent)) {
      stopFXOnTag(utility::getfx("disciple_lifedrain_screen_fx"), target_ent, "j_head");
      return;
    }

    target_ent callback::remove("killed_body_cloned", &function_1ba922360367af15);
  }
}

function function_67205a7e25fe2273(entity) {
  return istrue(entity getaiblackboarddynamic("in_life_drain"));
}

function function_e0d51d7e32e0b873(params) {
  return params.metabonename == "hand";
}

function private function_e21a347a6b989723() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x4f>", &function_40ef4c259118b539);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x60>", "<dev string:x71>", &function_50b2151f5907cc6c);
  devgui::function_77df7fe7dd273e10();
}

function private function_40ef4c259118b539() {
  Disciple = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x82>");

  if(isDefined(Disciple)) {
    Disciple function_786bb6aa1b76c7ee("<dev string:x92>", 1);
  }
}

function private function_50b2151f5907cc6c() {
  devgui::function_3f8a26ec96988e80("<dev string:xa0>", @ "hash_5ea28fb57e748699");
}

function private function_ee8cef6d00747625(text, pos) {
  if(getdvarint(@ "hash_5ea28fb57e748699", 0)) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:xba>" + text, (1, 0, 0));
  }
}

# /