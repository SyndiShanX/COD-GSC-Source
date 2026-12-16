/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_63647a1499c0ba49.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\zombie_disciple\zombie_disciple_passive_spawn.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_f2cf5f122ca519c4;

function function_d4599956e62b3c9a(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("disciple_force_evolution_beam_fx", settings.var_cdb0f23b0f89e407);
    utility::add_fx("disciple_weakpoint_hand_impact_fx", settings.var_93c6b96128e313b3);
    utility::add_fx("disciple_weakpoint_hand_fx", settings.var_dc690bf3c93745cd);
  }
}

function function_b1296c984f82ea69() {
  if(self getaiblackboarddynamic("can_force_evolution")) {
    callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_4d469c26d93c15f2);
    callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_bf731e5c7eae0684);
  }
}

function function_bbf58926498fae95() {
  self.var_1629dcb960803248 = [];

  if(self getaiblackboarddynamic("can_force_evolution")) {
    self function_786bb6aa1b76c7ee("in_force_evolution", 0);
    self function_786bb6aa1b76c7ee("request_force_evolution", 0);
    self.var_930cf4b998cc4969 = 0;
    self.force_evolution_cooldown = 0;
    self.var_c0c4ed0aff693bab = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_bfd03828bccd983e;
    self.var_292b3ce87d7d232 = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f7ca6563aaca4510));
    self.var_cf6313babcaf8d46 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e359a580ed8ed7a8;
    self.var_4fe3ba41cade6434 = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7fe6f0250cdbcd63));
    function_4d076e1aa34b2e31(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb);
  }
}

function function_4d076e1aa34b2e31(settings) {
  if(!isDefined(self.var_dd6a08ac4ca2bb2e)) {
    self.var_dd6a08ac4ca2bb2e = [];
  }

  foreach(entry in settings.var_5374684049e51c59) {
    self.var_dd6a08ac4ca2bb2e[entry.var_96afce4056adb08b] = entry.var_dacdf9590f8b08ce;
  }
}

function function_2daa67da290fa701(index, target) {
  if(target.var_a744a5aa7cd23766) {
    return true;
  }

  return false;
}

function function_b8c0ff578e3412() {
  if(!isDefined(self.enemy)) {
    return;
  }

  if(!isPlayer(self.enemy)) {
    return;
  }

  if(!isDefined(level.var_756be0fd3192fc53) || gettime() > level.var_756be0fd3192fc53) {
    if(!isarray(level.var_297fd5d473fd6986) || level.var_297fd5d473fd6986.size <= 0) {
      var_39cdf7a20f9242df = getaiarrayinradius(self.enemy.origin, self.var_cf6313babcaf8d46, self.team);
      var_39cdf7a20f9242df = function_46f9072493651dc9(var_39cdf7a20f9242df);
      var_39cdf7a20f9242df = arrayremove(var_39cdf7a20f9242df, self);
      var_39cdf7a20f9242df = utility::function_6ed29b1b786df49a(var_39cdf7a20f9242df, &function_2daa67da290fa701);

      if(var_39cdf7a20f9242df.size > 0) {
        var_39cdf7a20f9242df = function_34985a52ad28ac98(var_39cdf7a20f9242df);
        level.var_756be0fd3192fc53 = gettime() + self.var_4fe3ba41cade6434;
      }

      level.var_fdd955b6aa4e3e8e = var_39cdf7a20f9242df;
    }
  }

  foreach(candidate in level.var_fdd955b6aa4e3e8e) {
    if(!candidate[1].var_a983686954b241f5) {
      best_target = candidate;
    }
  }

  if(!isDefined(best_target)) {
    return;
  }

  return best_target[1];
}

function can_force_evolution() {
  if(getdvarint(@ "hash_f7eadc246751461d", 0)) {
    return false;
  }

  if(self._blackboard.var_ea5eb773cb969ee1) {
    return false;
  }

  if(isDefined(self.var_a45189ff1e34f63c) && !self.var_a45189ff1e34f63c) {
    return false;
  }

  if(!isDefined(self.var_91ad9fe5fbf8a649)) {
    return false;
  }

  if(!isalive(self.var_91ad9fe5fbf8a649)) {
    return false;
  }

  if(isDefined(self getaiblackboarddynamic("force_evolution_cooldown")) && self getaiblackboarddynamic("force_evolution_cooldown") > gettime()) {
    return false;
  }

  if(self getaiblackboarddynamic("request_force_evolution") || self getaiblackboarddynamic("in_force_evolution")) {
    return false;
  }

  if(self.var_91ad9fe5fbf8a649.var_287ea4c2debf2264 > gettime()) {
    return false;
  }

  if(!trace::ray_trace_passed(self getcentroid(), self.var_91ad9fe5fbf8a649 getcentroid(), undefined, trace::create_default_contents(1))) {
    self.var_782ca4f832080896 = gettime() + 250;
    return false;
  }

  return true;
}

function function_b2b1a6b340f26e77() {
  level endon(#"game_ended");

  if(!isalive(self.var_91ad9fe5fbf8a649)) {
    self.var_91ad9fe5fbf8a649 = undefined;
    self function_786bb6aa1b76c7ee("in_force_evolution", 0);
    return;
  }

  self notify(#"hash_bc5cf67a08651478");
  target_ent = self.var_91ad9fe5fbf8a649;
  self.force_evolution_cooldown = function_d278eee6f7d49ea0(target_ent.subclass);
  var_8f645c02de95609 = function_c3400bc71d5c2524(target_ent.subclass);

  if(!isDefined(var_8f645c02de95609) || !isDefined(self.force_evolution_cooldown)) {
    if(!isDefined(self.force_evolution_cooldown)) {
      self.force_evolution_cooldown = 0;
    }

    self.var_91ad9fe5fbf8a649 = undefined;
    self function_786bb6aa1b76c7ee("in_force_evolution", 0);
    return;
  }

  self function_786bb6aa1b76c7ee("in_force_evolution", 1);
  self function_786bb6aa1b76c7ee("in_force_evolution_pain", 0);
  self.var_930cf4b998cc4969 = 0;
  metabone::function_169ab69956ed127("hand", 1);
  playFXOnTag(utility::getfx("disciple_weakpoint_hand_fx"), self, "tag_fx_hand_ri_palm");
  self setscriptablepartstate("drain_audio", "on");
  target_ent zombie_stun::stun_ai(var_8f645c02de95609 * 0.001 + 1);
  target_ent utility::ent_flag_set("disciple_skoll_forcing");

  if(target_ent isscriptable()) {
    target_ent setscriptablepartstate("force_evo_audio", "on", 0);
  }

  self.var_c5c9b03d0d4a5389 = utility::spawn_model("tag_origin", self gettagorigin("tag_fx_hand_ri_palm"));
  self.var_c5c9b03d0d4a5389 linkTo(self, "tag_fx_hand_ri_palm");
  self.var_1ea224fdc9924a45 = playfxontagsbetweenclients(utility::getfx("disciple_force_evolution_beam_fx"), target_ent, "j_spine4", self.var_c5c9b03d0d4a5389, "tag_origin");

  if(isDefined(self.var_1ea224fdc9924a45)) {
    self.var_1ea224fdc9924a45 namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
  }

  var_87534c89abc1c0a9 = var_8f645c02de95609 + gettime();
  var_91d8686231739e80 = gettime() + 250;

  while(isalive(self) && isalive(target_ent) && gettime() < var_87534c89abc1c0a9) {
    if(self getaiblackboarddynamic("in_force_evolution") == 0) {
      break;
    }

    if(var_91d8686231739e80 < gettime()) {
      var_91d8686231739e80 = gettime() + 250;

      if(!trace::ray_trace_passed(self getcentroid(), target_ent getcentroid(), undefined, trace::create_default_contents(1))) {
        var_65d4051fb26ee4ad = 1;
        break;
      }
    }

    if(issubstr(target_ent.subclass, "zombie_ghoul") && utility::issharedfuncdefined(target_ent.subclass, #"hash_88bce97e9df03b00") && !target_ent utility::ent_flag("ghoul_evolve_forced") && gettime() >= var_87534c89abc1c0a9 - utility::function_4b74c15943231980(3)) {
      target_ent zombie_stun::function_d738299157923d28();
      target_ent.disciple_parent = self;
      var_b3098453ac2fee44 = spawnStruct();
      var_b3098453ac2fee44.disciple_parent = self;
      var_b3098453ac2fee44.var_b3e176999aae46d7 = &function_a0cbe641bc76022a;
      var_b3098453ac2fee44.var_9ad7cc5d07653ebc = target_ent.var_9ad7cc5d07653ebc;
      target_ent utility::callsharedfunc(target_ent.subclass, #"hash_88bce97e9df03b00", "disciple_parent", var_b3098453ac2fee44);
      target_ent utility::ent_flag_set("ghoul_evolve_skip_anim");
      target_ent utility::ent_flag_set("ghoul_evolve_forced");
    }

    waitframe();
  }

  if(isalive(self)) {
    if(isDefined(self.var_c5c9b03d0d4a5389)) {
      self.var_c5c9b03d0d4a5389 delete();
      self.var_c5c9b03d0d4a5389 = undefined;
    }

    if(isDefined(self.var_1ea224fdc9924a45)) {
      self.var_1ea224fdc9924a45 delete();
      self.var_1ea224fdc9924a45 = undefined;
    }

    self.var_930cf4b998cc4969 = 0;
    self function_786bb6aa1b76c7ee("in_force_evolution", 0);
    self.var_91ad9fe5fbf8a649 = undefined;

    if(!var_65d4051fb26ee4ad) {
      ai::function_b60d6069848011a2("force_evolution_cooldown", self.force_evolution_cooldown);
    } else {
      ai::function_b60d6069848011a2("force_evolution_cooldown", 1500);
    }

    stopFXOnTag(utility::getfx("disciple_weakpoint_hand_fx"), self, "tag_fx_hand_ri_palm");
    self setscriptablepartstate("drain_audio", "stop");
    self setscriptablepartstate("sound_vo", "force_evo_success");
    metabone::function_169ab69956ed127("hand", 0);
  }

  if(isalive(target_ent)) {
    target_ent.var_a983686954b241f5 = undefined;
    target_ent setscriptablepartstate("force_evo_audio", "off", 0);
    target_ent zombie_stun::function_d738299157923d28();

    if(isalive(self) && !self._blackboard.zombieinpain && !var_65d4051fb26ee4ad) {
      target_ent.disciple_parent = self;
      var_b3098453ac2fee44 = spawnStruct();
      var_b3098453ac2fee44.disciple_parent = self;
      var_b3098453ac2fee44.var_b3e176999aae46d7 = &function_a0cbe641bc76022a;

      if(isDefined(self.var_7b40098f6851862a) && arraycontains(self.var_7b40098f6851862a, target_ent)) {
        var_b3098453ac2fee44.var_9ad7cc5d07653ebc = 1;
      }

      if(issubstr(target_ent.subclass, "zombie_parasite")) {
        if(utility::issharedfuncdefined(target_ent.subclass, #"hash_88bce97e9df03b00")) {
          target_ent utility::callsharedfunc(target_ent.subclass, #"hash_88bce97e9df03b00", "disciple_parent", var_b3098453ac2fee44);
          target_ent.var_f08b69f0eea75d13 = 1;
        }
      } else if(!issubstr(target_ent.subclass, "zombie_ghoul") && target_ent._blackboard.var_7ee6e625fa8c93d3 == 0) {
        if(target_ent._blackboard.var_a7ac06c0829177ee) {
          target_ent namespace_659599414270bd0a::function_80623a2279a4d888();
        }

        target_ent.var_d2bf06613fb462fa = 10;
        target_ent.var_a2382de1a0db3a3b = 15;
        target_ent.var_93ceea3a043c8451 = 3;
        target_ent namespace_659599414270bd0a::function_2cc7b958a83d151b("disciple_parent", var_b3098453ac2fee44);
        target_ent thread function_2ab7c66a94ef4d3b();
      } else {
        target_ent namespace_659599414270bd0a::function_2cc7b958a83d151b("disciple_parent", var_b3098453ac2fee44);
        target_ent namespace_659599414270bd0a::function_be219a31cf6b00e1(1);
      }

      self.var_767be00663f05e7c = 1;
      return;
    }

    target_ent utility::ent_flag_clear("disciple_skoll_forcing");

    if(issubstr(target_ent.subclass, "zombie_ghoul")) {
      target_ent notify(#"evolve_fail");
      return;
    }

    if(isDefined(target_ent.evolution) && isDefined(target_ent.evolution.var_99ae42a93a5efa08) && issubstr(target_ent.subclass, "zombie_parasite")) {
      target_ent.evolution.var_813abb7710d169e3 = gettime() + target_ent.evolution.var_99ae42a93a5efa08;
    }
  }
}

function private function_4d469c26d93c15f2(params) {
  if(self getaiblackboarddynamic("in_force_evolution") && function_e0d51d7e32e0b873(params)) {
    self.var_930cf4b998cc4969 += params.idamage;
    self.var_742f6b5735abcec3 = params.eattacker;
    playFXOnTag(utility::getfx("disciple_weakpoint_hand_impact_fx"), self, "tag_fx_hand_ri_palm");

    if(!self.var_e3ff6b5a34e23c16 && self.var_930cf4b998cc4969 > self.var_c0c4ed0aff693bab * self.maxhealth) {
      self function_786bb6aa1b76c7ee("in_force_evolution_pain", 1);
    }
  }
}

function function_3914130f2e186410() {
  return isDefined(self.var_91ad9fe5fbf8a649);
}

function function_e0d51d7e32e0b873(params) {
  return params.metabonename == "hand";
}

function function_34985a52ad28ac98(var_b6e07679b5385b9d) {
  if(!isDefined(var_b6e07679b5385b9d)) {
    return;
  }

  if(!isarray(var_b6e07679b5385b9d)) {
    return;
  }

  var_f445f44c40db94b4 = [];

  foreach(candidate in var_b6e07679b5385b9d) {
    if(candidate == self) {
      continue;
    }

    if(candidate.var_a983686954b241f5) {
      continue;
    }

    if(!issubstr(candidate.subclass, "zombie_vermin") && !issubstr(candidate.subclass, "zombie_parasite") && !issubstr(candidate.subclass, "zombie_ghoul")) {
      continue;
    }

    if(issubstr(candidate.subclass, "_hvt")) {
      continue;
    }

    if(candidate._blackboard.var_ea5eb773cb969ee1) {
      continue;
    }

    if(candidate.var_287ea4c2debf2264 > gettime()) {
      continue;
    }

    if(candidate utility::ent_flag("spawn_animating")) {
      continue;
    }

    if(candidate.var_66f3cbed3259b86f) {
      continue;
    }

    if(candidate utility::ent_flag("disciple_skoll_forcing")) {
      continue;
    }

    if(candidate.var_c85fec368aa94f80 > gettime()) {
      continue;
    }

    if(candidate.var_fadea7cb564eab83 > gettime()) {
      continue;
    }

    if(isDefined(function_b80af5aa706e525a(candidate.subclass)) && self.var_bb237890238f94c5 < gettime()) {
      continue;
    }

    var_b684292693247b8a = function_cdc50697768f5b45(candidate);

    if(isDefined(var_b684292693247b8a) && !var_b684292693247b8a) {
      continue;
    }

    var_a5024d693d0008c6 = getdvarint(@ "hash_bb40d24806f9d8b8", -1);

    if(var_a5024d693d0008c6 > -1 && issubstr(candidate.subclass, "zombie_vermin") && level.var_29cbaf753d01265a >= var_a5024d693d0008c6) {
      continue;
    }

    var_b2672400d6152998 = self getboundshalfsize();
    var_40652dacdf737161 = candidate getboundshalfsize();
    var_813ada6cfab0c0bc = length(var_b2672400d6152998);
    var_450970c14fff3bc3 = length(var_40652dacdf737161);

    if(distancesquared(candidate.origin, self.origin) <= squared(var_813ada6cfab0c0bc + var_450970c14fff3bc3 + 15)) {
      continue;
    }

    if(issubstr(candidate.subclass, "zombie_parasite")) {
      if(isalive(self.evolution.host)) {
        continue;
      }

      if(candidate getaiblackboarddynamic("can_evolve") != 1) {
        continue;
      }

      if(!utility::issharedfuncdefined(candidate.subclass, #"hash_6ace5c7a2f86f75") || !isDefined(candidate utility::callsharedfunc(candidate.subclass, #"hash_6ace5c7a2f86f75"))) {
        continue;
      }
    }

    score = function_52ee3b783fb8599c(candidate.subclass);
    distsq = distancesquared(self.origin, candidate.origin);

    if(distsq == 0) {
      distsq = 1;
    }

    score += 1 / distsq;
    var_f445f44c40db94b4[var_f445f44c40db94b4.size] = [score, candidate];
  }

  return arraysort(var_f445f44c40db94b4, undefined, &function_c3c96ff06f82d9a6);
}

function function_cdc50697768f5b45(var_14237e6ca9a63fef) {
  if(utility::issharedfuncdefined(var_14237e6ca9a63fef.subclass, #"hash_41aeb3f5f201459")) {
    return var_14237e6ca9a63fef utility::callsharedfunc(var_14237e6ca9a63fef.subclass, #"hash_41aeb3f5f201459");
  }
}

function function_dff4ebc6aa2b8e37(host) {
  if(host namespace_659599414270bd0a::function_6a07eec097405176()) {
    var_ebbd87c9405fdca2 = host function_f398d739dc0cd5c3();

    if(isarray(var_ebbd87c9405fdca2) && var_ebbd87c9405fdca2.size > 0) {
      return var_ebbd87c9405fdca2[0];
    }
  }

  if(issubstr(host.subclass, "zombie_parasite")) {
    return self.evolution.var_f51428c81207fc3c;
  }

  if(issubstr(host.subclass, "zombie_ghoul")) {
    return self.evolution.var_8dd703ea5686c692;
  }
}

function function_c3c96ff06f82d9a6(var_23e831cf545ac9ba, var_23e830cf545ac787) {
  if(!isDefined(var_23e831cf545ac9ba)) {
    return false;
  }

  if(!isDefined(var_23e830cf545ac787)) {
    return false;
  }

  var_425a5471db2fa287 = var_23e831cf545ac9ba[0];
  var_425a5571db2fa4ba = var_23e830cf545ac787[0];
  return var_425a5471db2fa287 > var_425a5571db2fa4ba;
}

function function_c3400bc71d5c2524(subclass) {
  foreach(entry in self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ed51c6228d701796) {
    if(issubstr(subclass, entry.var_3d8507b3905bbf10)) {
      return int(utility::function_4b74c15943231980(entry.var_9592ca7d5b04ed97));
    }
  }

  assertmsg("<dev string:x24>" + subclass + "<dev string:x57>");
}

function function_d278eee6f7d49ea0(subclass) {
  foreach(entry in self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ed51c6228d701796) {
    if(issubstr(subclass, entry.var_3d8507b3905bbf10)) {
      return int(utility::function_4b74c15943231980(entry.var_ba70e8255866a141));
    }
  }

  assertmsg("<dev string:x24>" + subclass + "<dev string:xa8>");
}

function function_52ee3b783fb8599c(subclass) {
  foreach(entry in self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ed51c6228d701796) {
    if(!issubstr(subclass, entry.var_3d8507b3905bbf10)) {
      return entry.var_125eeca818e3d8a8;
    }
  }

  return 0;
}

function function_b80af5aa706e525a(subclass) {
  var_472f95fe21373fc4 = getarraykeys(self.var_dd6a08ac4ca2bb2e);

  foreach(var_dfb53047e29cb5f in var_472f95fe21373fc4) {
    if(issubstr(subclass, var_dfb53047e29cb5f)) {
      return int(utility::function_4b74c15943231980(self.var_dd6a08ac4ca2bb2e[var_dfb53047e29cb5f]));
    }
  }
}

function function_1f91b659661972d5() {
  if(isalive(self.var_91ad9fe5fbf8a649)) {
    self orientmode("face point", self.var_91ad9fe5fbf8a649.origin);
  }
}

function private function_2ab7c66a94ef4d3b() {
  self endon(#"death");
  self endon(#"hash_fc4bce251466c30f");
  utility::function_32b24db3127bff40("transform", "transform_tell");

  if(utility::function_9f2c41c1dcc8c94("injected", "injected_on")) {
    utility::function_7c10ea82c1e305b8("injected", "injected_off");
    utility::function_32b24db3127bff40("eyes", "injected_on");
  }

  wait self.var_93ceea3a043c8451;
  namespace_659599414270bd0a::function_341313cbbc642e59(1);
  namespace_659599414270bd0a::function_be219a31cf6b00e1(1);
  self._blackboard.var_5f2c4e295aea3c41 = 1;

  if(self._blackboard.onTheWall) {
    self._blackboard.var_89af3e0b1e21175 = 1;
  }

  self.var_a13bed1ac47e1b2c = 1;
  self.noragdoll = 1;
  self kill();
}

function private function_bf731e5c7eae0684(params) {
  if(isent(self.var_c5c9b03d0d4a5389)) {
    self.var_c5c9b03d0d4a5389 delete();
    self.var_c5c9b03d0d4a5389 = undefined;
  }

  if(isent(self.var_1ea224fdc9924a45)) {
    self.var_1ea224fdc9924a45 delete();
    self.var_1ea224fdc9924a45 = undefined;
  }

  stopFXOnTag(utility::getfx("disciple_weakpoint_hand_fx"), self, "tag_fx_hand_ri_palm");
  self setscriptablepartstate("drain_audio", "stop");

  if(isalive(self.var_91ad9fe5fbf8a649)) {
    self.var_91ad9fe5fbf8a649 zombie_stun::function_d738299157923d28();
    self.var_91ad9fe5fbf8a649 utility::ent_flag_clear("disciple_skoll_forcing");
    self.var_91ad9fe5fbf8a649.var_a983686954b241f5 = undefined;
  }
}

function private function_780ec1fdaeda90d3(params) {
  if(isalive(self.disciple_parent) && isarray(self.disciple_parent.var_1629dcb960803248)) {
    var_dfb53047e29cb5f = self.disciple_parent function_b80af5aa706e525a(self.subclass);

    if(isDefined(var_dfb53047e29cb5f)) {
      self.disciple_parent.var_bb237890238f94c5 = gettime() + var_dfb53047e29cb5f;
    }

    self.disciple_parent.var_1629dcb960803248 = arrayremove(self.disciple_parent.var_1629dcb960803248, self);
  }
}

function function_a0cbe641bc76022a(disciple_parent, var_9ad7cc5d07653ebc) {
  assert(isDefined(disciple_parent));
  disciple_parent endon(#"death");

  if(isalive(disciple_parent)) {
    self.disciple_parent = disciple_parent;

    if(isarray(disciple_parent.var_1629dcb960803248)) {
      disciple_parent.var_1629dcb960803248[disciple_parent.var_1629dcb960803248.size] = self;
      callback::add("on_zombie_ai_killed", &function_780ec1fdaeda90d3);
      utility::function_32b24db3127bff40("injected", "injected_on");

      if(issubstr(self.subclass, "zombie_vermin")) {
        utility::function_32b24db3127bff40("eyes", "injected_on");
      }

      if(self.aicategory != "special" && self.aicategory != "elite" && self.aicategory != "hvt") {
        self.var_5d3022108c155ed4 = #"hash_b5393e6bcc451e49";
      }

      if(var_9ad7cc5d07653ebc) {
        self.disciple_parent.var_7b40098f6851862a[self.disciple_parent.var_7b40098f6851862a.size] = self;
        self.var_9ad7cc5d07653ebc = 1;
        callback::add("on_zombie_ai_killed", &namespace_81011b553af20788::function_ee0d10cbd1ffeb7b);
      }
    }
  }
}