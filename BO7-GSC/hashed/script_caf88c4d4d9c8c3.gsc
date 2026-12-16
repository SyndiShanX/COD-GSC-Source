/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_caf88c4d4d9c8c3.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\crafting_table.gsc;
#using scripts\mp\interaction.gsc;
#using script_2b51dca51198db31;
#using scripts\mp\arsenal.gsc;
#using scripts\mp\perk_machines.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\mp_agent_damage;

#namespace namespace_7ea4bba356fe0a27;

function function_dac9152f7581d586() {
  function_16fd8ec16288553f();

  callback::get_template(self.animsetname) callback::add("out_playable_space", &out_playable_space);
  callback::get_template(self.animsetname) callback::add("in_playable_space", &in_playable_space);
  level callback::add(#"hash_1cdd3a0e6dfd9860", &function_8657ac31bba7764d);
}

function init() {
  self.var_69622555d714cbaf = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_37abd4f32ff35bc1 * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_37abd4f32ff35bc1;
  self.var_6fd7b2aa691cf55b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6dea3e76f5b3e45a / 100;

  if(!isDefined(self.var_b80666b93897c691)) {
    self.var_b80666b93897c691 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b80666b93897c691;
  }

  self.var_4623c359e48932b = int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4623c359e48932b));

  if(!isDefined(self.var_a2755b751509465a)) {
    self.var_a2755b751509465a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a2755b751509465a;
  }

  if(!isDefined(self.var_f25455524d1cc27b)) {
    self.var_f25455524d1cc27b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f25455524d1cc27b;
  }

  if(!isDefined(self.var_8ecd18f1031f8fa9)) {
    self.var_8ecd18f1031f8fa9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d484a895d442738f * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d484a895d442738f;
  }

  thread function_6d638f709dc95800();
  thread function_22b9668debfe7322();
  thread function_59cc3c30610b3f59();
}

function private function_ac399387a70d3830(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e) {
    self function_f2df0257c63f229("disable_content_attack");
    return;
  }

  self function_786bb6aa1b76c7ee("disable_content_attack", 1);
}

function private out_playable_space(params) {
  function_ac399387a70d3830(0);
}

function private in_playable_space(params) {
  function_ac399387a70d3830(1);
}

function function_aef6e1da208dab72(taskid, params) {
  if(self.var_e8402aef253302d6 && !self.var_901385ed57ab7072) {
    self.var_901385ed57ab7072 = self.var_e8402aef253302d6;
    return anim.success;
  }

  return anim.failure;
}

function private function_6d638f709dc95800() {
  self endon(#"death");

  while(true) {
    self.var_e8402aef253302d6 = function_28ed7094f3f9e6b6();
    wait 1;
  }
}

function private function_22b9668debfe7322() {
  self endon(#"death");

  while(true) {
    self waittill(#"content_attack_requested");
    dir = anglesToForward(self.angles);

    if(self.var_901385ed57ab7072) {
      dir = self.var_901385ed57ab7072.var_6c88feb26ee6e554.origin - self.origin;
    }

    self orientmode("face direction", dir);
    asm::function_7256f5ba459c840b("content_attack_in");
  }
}

function private function_59cc3c30610b3f59() {
  self endon(#"death");

  while(true) {
    self waittill(#"content_attack_launched");
    fire_projectile();
  }
}

function private fire_projectile() {
  if(!isDefined(self)) {
    return;
  }

  startpos = self gettagorigin("tag_spinneret", 1) ?? (0, 0, 0);
  projectile = spawn("script_model", startpos);
  projectile setModel(self.var_80bdd5b7339864bd);
  projectile.owner = self;
  projectile utility::function_32b24db3127bff40("spit", "aerial");
  endpos = self.var_901385ed57ab7072.var_6c88feb26ee6e554.origin;
  distance = distance(startpos, endpos);
  traveltime = distance / 700;
  projectile moveTo(endpos, traveltime);
  utility::delaycall(traveltime, &function_62b9dcbb89405a2f, self.var_901385ed57ab7072);
  utility::delaycall(traveltime, &function_b85c6ab357fe9bb9, projectile);
  self function_786bb6aa1b76c7ee("content_attack_time", gettime() + self.var_4623c359e48932b);
}

function private function_b85c6ab357fe9bb9(projectile) {
  impactvfx = utility::getfx("loom_cocoon_impact");

  if(impactvfx) {
    playFX(impactvfx, projectile.origin);
  }

  projectile delete();
}

function private function_62b9dcbb89405a2f(var_901385ed57ab7072) {
  if(isalive(self)) {
    if(self) {
      self.var_901385ed57ab7072 = undefined;
    }

    function_56f58f59817ab984(1, var_901385ed57ab7072);
    var_901385ed57ab7072.var_6c88feb26ee6e554.var_452e5f2ace1f3b8f = 1;
    self.var_865aafa52f1e6798 = 1;

    while(var_901385ed57ab7072.var_6c88feb26ee6e554.var_452e5f2ace1f3b8f) {
      wait 0.2;
    }

    function_56f58f59817ab984(0, var_901385ed57ab7072);
  }
}

function private function_56f58f59817ab984(enable, var_914cbff71d235b7c) {
  if(enable) {
    if(!isDefined(level.var_30412fa9d34816e6)) {
      level.var_30412fa9d34816e6 = [];
    }

    function_ffc7aa3d8bfaf332(var_914cbff71d235b7c);
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_b80666b93897c691 = self.var_b80666b93897c691;
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_a2755b751509465a = self.var_a2755b751509465a;
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_f25455524d1cc27b = self.var_f25455524d1cc27b;
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_914cbff71d235b7c.var_6c88feb26ee6e554.origin));
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_2b5852f808241817 = self.var_6fd7b2aa691cf55b * zombie_base_health;
    var_914cbff71d235b7c.var_6c88feb26ee6e554.maxhealth = 100000000;
    var_914cbff71d235b7c.var_6c88feb26ee6e554.health = var_914cbff71d235b7c.var_6c88feb26ee6e554.maxhealth;
    var_914cbff71d235b7c.team = self.team;
    damage_utility::function_f03cc5d85cc9cc1d(var_914cbff71d235b7c.var_6c88feb26ee6e554, var_914cbff71d235b7c.team);
    var_914cbff71d235b7c.var_6c88feb26ee6e554 utility::function_32b24db3127bff40("webs", "webbed");
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_b196c5e6da89bfe8 = (0, 0, 32);

    if(var_914cbff71d235b7c.var_6c88feb26ee6e554 isscriptable()) {
      var_914cbff71d235b7c.var_6c88feb26ee6e554.var_1355a2eee0e45cf0 = 1;
      var_914cbff71d235b7c.var_6c88feb26ee6e554 thread function_8bb6f91d3ae16419();
      var_914cbff71d235b7c.var_6c88feb26ee6e554 setCanDamage(1);
    } else if(var_914cbff71d235b7c.var_6c88feb26ee6e554 isscriptableinstance()) {
      var_914cbff71d235b7c.var_6c88feb26ee6e554.var_1355a2eee0e45cf0 = 1;
      var_914cbff71d235b7c.var_6c88feb26ee6e554.var_af70f02bb9462edd = 1;

      if(!isDefined(var_914cbff71d235b7c.var_6c88feb26ee6e554.var_4f006656feac822d)) {
        var_914cbff71d235b7c.var_6c88feb26ee6e554.var_4f006656feac822d = [];
      }

      var_914cbff71d235b7c.var_6c88feb26ee6e554.var_4f006656feac822d[var_914cbff71d235b7c.var_6c88feb26ee6e554.var_4f006656feac822d.size] = &function_9c626cc135abdefd;
    }

    function_cdd68400e0c06242(1, var_914cbff71d235b7c);
    var_914cbff71d235b7c.var_6c88feb26ee6e554 thread function_91f9ab975bf0f360(self);
    level.var_30412fa9d34816e6[level.var_30412fa9d34816e6.size] = var_914cbff71d235b7c;
    return;
  }

  var_914cbff71d235b7c.var_6c88feb26ee6e554 utility::function_32b24db3127bff40("webs", "clear");

  if(isDefined(var_914cbff71d235b7c.var_6c88feb26ee6e554) && var_914cbff71d235b7c.var_6c88feb26ee6e554 isscriptable()) {
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_1355a2eee0e45cf0 = 0;
    var_914cbff71d235b7c.var_6c88feb26ee6e554 setCanDamage(0);
  } else if(isDefined(var_914cbff71d235b7c.var_6c88feb26ee6e554) && var_914cbff71d235b7c.var_6c88feb26ee6e554 isscriptableinstance()) {
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_1355a2eee0e45cf0 = 0;
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_4f006656feac822d = arrayremove(var_914cbff71d235b7c.var_6c88feb26ee6e554.var_4f006656feac822d, &function_9c626cc135abdefd);
    var_914cbff71d235b7c.var_6c88feb26ee6e554.var_af70f02bb9462edd = 0;
  }

  function_cdd68400e0c06242(0, var_914cbff71d235b7c);
  damage_utility::function_b84e11c8ca9801fe(var_914cbff71d235b7c.var_6c88feb26ee6e554, var_914cbff71d235b7c.team);
  var_914cbff71d235b7c.var_6c88feb26ee6e554 notify(#"hash_c1e30ee51a3e4128");
  function_20c29e3f3f6d02e9(var_914cbff71d235b7c);
  level.var_30412fa9d34816e6 = arrayremove(level.var_30412fa9d34816e6, var_914cbff71d235b7c);
}

function private function_ffc7aa3d8bfaf332(var_914cbff71d235b7c) {
  switch (var_914cbff71d235b7c.var_f4cce0e579084363 ?? -1) {
    case 0:
      var_914cbff71d235b7c.var_6c88feb26ee6e554 namespace_34fc1661493f2405::function_9fbcc91de1978444(var_914cbff71d235b7c.interact);
      break;
    case 1:
      namespace_d93dd45d20e1edcf::function_6af83b4b84871d7e(var_914cbff71d235b7c.var_59a640e733fbfba2);
      var_914cbff71d235b7c.interact setscriptablepartstate("usable", "usable");
      break;
    case 2:
      var_914cbff71d235b7c.var_59a640e733fbfba2 ARSENAL::function_182ec13cd5fecb87(1, 1);
      var_914cbff71d235b7c.interact ARSENAL::function_b89fcbc846cfa117(1);
      break;
    default:
      break;
  }
}

function private function_20c29e3f3f6d02e9(var_914cbff71d235b7c) {
  switch (var_914cbff71d235b7c.var_f4cce0e579084363 ?? -1) {
    case 0:
      var_914cbff71d235b7c.var_6c88feb26ee6e554 namespace_34fc1661493f2405::function_d01edb67b9ebbd32(var_914cbff71d235b7c.var_59a640e733fbfba2.script_noteworthy, var_914cbff71d235b7c.interact);
      break;
    case 1:
      namespace_d93dd45d20e1edcf::function_6829250c1915a033(var_914cbff71d235b7c.var_59a640e733fbfba2);
      break;
    case 2:
      var_914cbff71d235b7c.var_59a640e733fbfba2 ARSENAL::function_d4fbd08eea07ad38(1);
      break;
    default:
      break;
  }
}

function private function_8bb6f91d3ae16419() {
  self notify(#"hash_ca9fb313507c2739");
  self endon(#"hash_ca9fb313507c2739");
  self endon(#"hash_c1e30ee51a3e4128");
  self.elementalweakness["fire"] = 1;

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(!isDefined(objweapon)) {
      objweapon = level.weaponnone;
    }

    element = zombie_damage::get_element(objweapon, attacker, meansofdeath);
    dmgstruct = zombie_damage::function_a587aa40426102e2(inflictor, attacker, damage, idflags, meansofdeath, objweapon, point, direction_vec, undefined, undefined, undefined, undefined, objweapon);
    dmgstruct.idamage = damage;
    var_af3132f85e42f52 = utility::callsharedfunc(#"zombie_loom", #"hash_46c84f4e79aa1b36", dmgstruct);
    var_1f9094aa868e0513 = dmgstruct.var_11e45b42fe0bdb00;

    if(var_1f9094aa868e0513) {
      damage = var_af3132f85e42f52;
    }

    if(!var_1f9094aa868e0513) {
      dmgstruct.idamage = zombie_damage::function_881dfa87252ee0ea(dmgstruct);
      damage = zombie_damage::function_cef159ba09a96f98(dmgstruct);

      if(!var_1f9094aa868e0513 && !isDefined(self.var_b80666b93897c691[objweapon.var_25b0062cbe4d9c99]) && element != "fire" && meansofdeath != "MOD_MELEE") {
        damage *= self.var_f25455524d1cc27b;
      }

      if(element == "fire") {
        damage *= self.var_a2755b751509465a;
      }
    }

    self.var_2b5852f808241817 -= int(damage);
    var_c57ed7c52106c0f3 = 0;

    if(self.var_2b5852f808241817 <= 0) {
      var_c57ed7c52106c0f3 = 1;
    }

    if(isPlayer(attacker)) {
      attacker namespace_9d8e359c3b1041e5::updatehitmarker_sharedfunc("standard", var_c57ed7c52106c0f3);

      if(mp_agent_damage::function_e7d118eb7b017fa4()) {
        namespace_9d8e359c3b1041e5::displaydamagenumber_sharedfunc(attacker, self, "none", meansofdeath, objweapon, int(damage), point, 0, element, 0, 0);
      }
    }

    if(var_c57ed7c52106c0f3) {
      self.var_452e5f2ace1f3b8f = 0;
    }
  }
}

function function_9c626cc135abdefd(dmg_struct) {
  self.elementalweakness["fire"] = 1;
  meansofdeath = dmg_struct.smeansofdeath;
  damage = dmg_struct.idamage;
  attacker = dmg_struct.eattacker;
  objweapon = dmg_struct.objweapon;

  if(!isDefined(objweapon)) {
    objweapon = level.weaponnone;
  }

  element = zombie_damage::get_element(objweapon, attacker, meansofdeath);
  damage = dmg_struct.idamage;
  var_af3132f85e42f52 = utility::callsharedfunc(#"zombie_loom", #"hash_46c84f4e79aa1b36", dmg_struct);
  var_1f9094aa868e0513 = dmg_struct.var_11e45b42fe0bdb00;

  if(var_1f9094aa868e0513) {
    damage = var_af3132f85e42f52;
  }

  if(!var_1f9094aa868e0513) {
    dmg_struct.idamage = zombie_damage::function_881dfa87252ee0ea(dmg_struct);
    damage = zombie_damage::function_cef159ba09a96f98(dmg_struct);

    if(!var_1f9094aa868e0513 && !isDefined(self.var_b80666b93897c691[objweapon.var_25b0062cbe4d9c99]) && element != "fire" && meansofdeath != "MOD_MELEE") {
      damage *= self.var_f25455524d1cc27b;
    }

    if(element == "fire") {
      damage *= self.var_a2755b751509465a;
    }
  }

  self.health = 100000000;
  self.var_2b5852f808241817 -= int(damage);
  var_c57ed7c52106c0f3 = 0;

  if(self.var_2b5852f808241817 <= 0) {
    var_c57ed7c52106c0f3 = 1;
  }

  if(var_c57ed7c52106c0f3) {
    self.var_452e5f2ace1f3b8f = 0;
  }

  return damage;
}

function private function_91f9ab975bf0f360(owner) {
  self notify(#"hash_383b1628ecac3af6");
  self endon(#"hash_383b1628ecac3af6");
  self endon(#"hash_c1e30ee51a3e4128");
  var_2ffc92cd0bdd7d8f = owner.var_8ecd18f1031f8fa9;
  owner waittill(#"death");
  pos = owner.origin;

  if(self.origin && pos && distancesquared(self.origin, pos) < var_2ffc92cd0bdd7d8f) {
    self.var_452e5f2ace1f3b8f = 0;
  }
}

function private function_cdd68400e0c06242(enable, var_914cbff71d235b7c) {
  if(enable) {
    var_914cbff71d235b7c.interact.var_fa40ca510ed402a1 = var_914cbff71d235b7c.var_6c88feb26ee6e554;
    var_914cbff71d235b7c.interact.var_12632d3006d93a5d = var_914cbff71d235b7c.interact.var_d8e3b07237845727;
    var_914cbff71d235b7c.interact interaction::function_9dc19595e406d839(&function_45fb14254873925d);
    var_914cbff71d235b7c.interact.var_d816fdcb80928210 = var_914cbff71d235b7c.interact.interact_hint_callback;
    var_914cbff71d235b7c.interact interaction::function_316e9b54139e4683(&function_d4aefa974dd55727);
    return;
  }

  var_914cbff71d235b7c.interact interaction::function_f79442a47b0daabe(var_914cbff71d235b7c.interact.var_12632d3006d93a5d);
  var_914cbff71d235b7c.interact.var_12632d3006d93a5d = undefined;
  var_914cbff71d235b7c.interact interaction::function_316e9b54139e4683(var_914cbff71d235b7c.interact.var_d816fdcb80928210);
  var_914cbff71d235b7c.interact.var_d816fdcb80928210 = undefined;
  var_914cbff71d235b7c.interact.var_fa40ca510ed402a1 = undefined;
}

function private function_45fb14254873925d(player) {}

function private function_d4aefa974dd55727(usable, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_28ed7094f3f9e6b6() {
  if(!isDefined(level.var_41a11694190555a6)) {
    level.var_41a11694190555a6 = [];

    foreach(var_fc4eee4727f2fe1b in level.var_2ad433898c7f6057) {
      if(var_fc4eee4727f2fe1b.var_b69810c6c14b1634) {
        var_c310c68575d7ce40 = {
          #var_59a640e733fbfba2: var_fc4eee4727f2fe1b, #interact: var_fc4eee4727f2fe1b.var_b69810c6c14b1634.interact, #var_6c88feb26ee6e554: var_fc4eee4727f2fe1b.var_b69810c6c14b1634, #var_f4cce0e579084363: 0
        };
        level.var_41a11694190555a6[level.var_41a11694190555a6.size] = var_c310c68575d7ce40;
        continue;
      }

      if(var_fc4eee4727f2fe1b.var_646a6e83c12f8d37) {
        level thread function_cfca140d31b920(var_fc4eee4727f2fe1b);
      }
    }

    foreach(var_3af4366c7b0be84c in level.var_fa3dd255ec3da526) {
      var_c310c68575d7ce40 = {
        #var_59a640e733fbfba2: var_3af4366c7b0be84c, #interact: var_3af4366c7b0be84c.var_7fac639c5e7fd54.interact, #var_6c88feb26ee6e554: var_3af4366c7b0be84c.var_7fac639c5e7fd54, #var_f4cce0e579084363: 1
      };
      level.var_41a11694190555a6[level.var_41a11694190555a6.size] = var_c310c68575d7ce40;
    }

    foreach(var_c6503be711053da6 in level.var_52e94a468e66d601) {
      var_c310c68575d7ce40 = {
        #var_59a640e733fbfba2: var_c6503be711053da6, #interact: var_c6503be711053da6.var_ed56d91af64d44bc.interact, #var_6c88feb26ee6e554: var_c6503be711053da6.var_ed56d91af64d44bc, #var_f4cce0e579084363: 2
      };
      level.var_41a11694190555a6[level.var_41a11694190555a6.size] = var_c310c68575d7ce40;
    }
  }

  foreach(machine in level.var_41a11694190555a6) {
    if(machine.var_6c88feb26ee6e554.origin && self.origin && self.var_69622555d714cbaf > distancesquared(machine.var_6c88feb26ee6e554.origin, self.origin) && !machine.var_6c88feb26ee6e554.var_452e5f2ace1f3b8f && function_3b10792c9d42e91(machine)) {
      result = trace::ray_trace(self getEye(), machine.var_6c88feb26ee6e554.origin, self, undefined, undefined, undefined, 1);

      if(result["fraction"] == 1 || result["scriptable"] == machine.var_6c88feb26ee6e554 || result["entity"] == machine.var_6c88feb26ee6e554) {
        return machine;
      }
    }
  }
}

function private function_cfca140d31b920(var_8da41c3c3720e8bb) {
  self endon(#"game_ended");

  while(!isDefined(var_8da41c3c3720e8bb.var_b69810c6c14b1634)) {
    wait 4;
  }

  var_c310c68575d7ce40 = {
    #var_59a640e733fbfba2: var_8da41c3c3720e8bb, #interact: var_8da41c3c3720e8bb.var_b69810c6c14b1634.interact, #var_6c88feb26ee6e554: var_8da41c3c3720e8bb.var_b69810c6c14b1634, #var_f4cce0e579084363: 0
  };
  level.var_41a11694190555a6[level.var_41a11694190555a6.size] = var_c310c68575d7ce40;
}

function private function_3b10792c9d42e91(var_51d737598c89a670) {
  switch (var_51d737598c89a670.var_f4cce0e579084363 ?? -1) {
    case 0:
      return (var_51d737598c89a670.var_6c88feb26ee6e554 isscriptableinstance() && var_51d737598c89a670.var_6c88feb26ee6e554 getscriptablepartstate("base") == "power_on");
    case 1:
      return (var_51d737598c89a670.var_6c88feb26ee6e554 isscriptable() && var_51d737598c89a670.var_6c88feb26ee6e554 getscriptablepartstate("base") != "disabled");
    case 2:
      return istrue(var_51d737598c89a670.var_59a640e733fbfba2.var_5929513b9515fde7);
    default:
      return 0;
  }
}

function private function_8657ac31bba7764d(params) {
  radius = 40;

  if(params.bundle.var_e49e62c5ddf71be1.triggerradius && params.bundle.var_394db5a246de59ce.triggerradius) {
    radius = params.bundle.var_e49e62c5ddf71be1.triggerradius + params.bundle.var_394db5a246de59ce.triggerradius;
  }

  radius += 64;
  radiussqrd = radius * radius;

  foreach(var_de1d89dcef3c6055 in level.var_30412fa9d34816e6) {
    if(!var_de1d89dcef3c6055.var_6c88feb26ee6e554) {
      continue;
    }

    if(distancesquared(params.grenade.origin, var_de1d89dcef3c6055.var_6c88feb26ee6e554.origin) <= radiussqrd) {
      if(utility::issharedfuncdefined(#"molotov", #"hash_42699d8a779042f6")) {
        var_de1d89dcef3c6055.var_6c88feb26ee6e554.var_68d56cb9e7f0999a = 1;
        var_de1d89dcef3c6055.var_6c88feb26ee6e554.var_3343534bd4a927d8 = 1;
        var_de1d89dcef3c6055.var_6c88feb26ee6e554 thread[[utility::getsharedfunc(#"molotov", #"hash_42699d8a779042f6")]](params.bundle.var_f81d0343e92b24c6 ?? 6, self, params.grenade, params.grenade);
      }
    }
  }
}

function function_16fd8ec16288553f() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x55>", &function_f35ed347a303d49d);
  devgui::function_77df7fe7dd273e10();
}

function private function_f35ed347a303d49d() {
  devgui::function_3f8a26ec96988e80("<dev string:x66>", @ "hash_a45672b00cc5474b");
}

# /