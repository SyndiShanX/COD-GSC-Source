/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_deathworm\zombie_deathworm.gsc
***************************************************************************/

#using script_1187904f70bad0ea;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using script_19fcb7d85fdc7f0f;
#using script_200c1cd00f9ab885;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\ai\aitypes\zombie_deathworm\zombie_deathworm_metabones;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_deathworm;

function precache(classname, aitypescriptbundle) {
  namespace_153c278125d34c42::function_46a4e367482479b4(aitypescriptbundle);
  function_1e7b97dd052505ac(aitypescriptbundle);
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings) && isDefined(settings.var_6c45690b19bc070f)) {
    utility::add_fx("deathworm_weakpoint_hit_vfx", settings.var_6c45690b19bc070f);
  }
}

function private function_5dcf3bb8aa3149be(params) {
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_dc190a42f74d9fd1);
  namespace_44acfd2c9666404b::function_2f6d38d0a0c29f62();
}

function function_e87e7eda93105917(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_5dcf3bb8aa3149be);
  init_metabones();
  function_b99d9c9e039f92b0();
  zombie_utils::function_dfae6a5bd222c586(&function_630fcd45503541d8);
  self.var_33d9fb83f023e633 = 1;
  self.allowfriendlyfire = 1;
  self.var_bfbdd882fff3fed0 = 1;
  utility::ent_flag_set("snapshot_immunity");
  self.var_24610c747736231e = &function_3a175c6c4a431ffe;
  self.var_3c8a8a999d3d0d2e = &function_b0b1528111da4e4e;
  self.var_6005157a6615b97f = function_3a175c6c4a431ffe();
  self.var_422619980dd723b3 = function_7dde906adbe06b22();
  self.var_1c230b2a7133601f = gettime();
  val::set("deathworm_no_instakill", "damageshield", 1);
  self.var_60d920f687db580a = self.subclass == "zombie_deathworm_boss";
  thread initscriptable();

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.bosshealthbar != "") {
    thread function_17154f5277276d42();
  }

  namespace_44acfd2c9666404b::function_72a2a4830f0feb2c();
  return anim.success;
}

function private function_17154f5277276d42() {
  self endon(#"death");
  wait 4;

  while(self.health > 0) {
    foreach(player in level.players) {
      if(isalive(player)) {
        if(distance2dsquared(self.origin, player.origin) < 256000000) {
          if(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.bosshealthbar)) {
            player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.bosshealthbar, self);
          }
        } else {
          player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
        }

        continue;
      }

      player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
    }

    wait 2;
  }
}

function private function_dc190a42f74d9fd1(sparams) {
  if(!isDefined(self.var_7b08611efca506f7)) {
    self.var_7b08611efca506f7 = [];
  }

  var_e31c53eb403a02dd = undefined;

  foreach(struct in self.var_7b08611efca506f7) {
    if(isDefined(struct) && struct.player == self) {
      var_e31c53eb403a02dd = struct;
      break;
    }
  }

  if(!isDefined(var_e31c53eb403a02dd)) {
    var_e31c53eb403a02dd = {
      #damage: 0, #player: self
    };
    self.var_7b08611efca506f7[self.var_7b08611efca506f7.size] = var_e31c53eb403a02dd;
  }

  var_e31c53eb403a02dd.damage += sparams.idamage;

  if(self.health <= 10) {
    val::reset_all("deathworm_no_instakill");
  }

  if(sparams.biscritical) {
    utility::function_7c10ea82c1e305b8(sparams.metabonename + "_impact", "weakpoint_impact");
  }
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_32b24db3127bff40("base", "base_on");
}

function private function_7967b606bd03ebf0(params) {
  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }

  if(!isPlayer(params.eattacker) || params.idamage > self.maxhealth * 0.5) {
    weaponname = isDefined(params.sweapon) ? params.sweapon.basename : "";
    damage = isDefined(params.idamage) ? string(params.idamage) : "";
    entitynum = isDefined(params.eattacker) ? string(params.eattacker getentitynumber()) : "";
    classname = isDefined(params.eattacker) && isDefined(params.eattacker.classname) ? params.eattacker.classname : "";
    error_msg = "Deathworm slain incorrectly. Weapon: " + weaponname + " - Damage: " + damage + " - EntNum: " + entitynum + " - class: " + classname;
    assertmsg(error_msg);
    logstring(error_msg);
  }

  if(isDefined(params.body)) {
    params.body utility::function_32b24db3127bff40("base", "off");
    function_40598c4a26d847b9(params.body);
    params.body forcenetfieldhighlod(1);
    params.body function_dd258a3da9a2b4a1(10);
    params.body waittill(#"death_hide");
    params.body utility::function_32b24db3127bff40("death_reveal", "death_reveal");
    params.body setscriptablepartstate("ambient_audio", "off");
    wait 5;

    if(isDefined(params.body)) {
      params.body delete();
    }
  }
}

function private function_630fcd45503541d8(params) {
  var_80f5046785df08ac = 0.1;

  if(isexplosivedamagemod(params.smeansofdeath)) {
    var_80f5046785df08ac = 0.2;
  }

  val::set("deathworm_no_instakill_but_allow_damage", "damageshield", 0);
  thread function_8bfa3a7a5236a239();
  var_5f22a9e6fc2b6df5 = 0.002;
  var_254881114c351b9c = 0.1;
  params.var_ff33243f5be1fe3b = min(var_254881114c351b9c, params.var_ff33243f5be1fe3b);

  if(function_a943c725a8657266(params)) {
    return (params.idamage * var_80f5046785df08ac);
  }

  damage = params.idamage;

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_175d51dac2e4e6d3 && self.var_6005157a6615b97f > 1) {
    if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
      var_951c89546ec50477 = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

      if(var_951c89546ec50477 >= 3) {
        damage *= 0.6;
      }
    }
  }

  if(self.var_422619980dd723b3 || self.var_60d920f687db580a) {
    if(self.var_6005157a6615b97f < 4) {
      if(!utility::time_has_passed(self.var_1c230b2a7133601f, 180)) {
        damage *= 0.6;
      }
    } else if(!utility::time_has_passed(self.var_1c230b2a7133601f, 300)) {
      if(self.var_6005157a6615b97f >= 4 && self.var_6005157a6615b97f < 7) {
        damage *= 0.4;
      } else if(self.var_6005157a6615b97f >= 7 && self.var_6005157a6615b97f < 13) {
        damage *= 0.3;
      } else if(self.var_6005157a6615b97f >= 13 && self.var_6005157a6615b97f < 19) {
        damage *= 0.2;
      } else if(self.var_6005157a6615b97f >= 19) {
        damage *= 0.15;
      }
    }
  }

  if(damage > self.maxhealth * var_5f22a9e6fc2b6df5) {
    damage = (damage - self.maxhealth * var_5f22a9e6fc2b6df5) * 0.3 + self.maxhealth * var_5f22a9e6fc2b6df5;
  }

  return damage;
}

function private function_8bfa3a7a5236a239() {
  self endon(#"death");
  waittillframeend();
  val::reset_all("deathworm_no_instakill_but_allow_damage");
}

function private function_a943c725a8657266(var_e31c53eb403a02dd) {
  if(!isDefined(var_e31c53eb403a02dd.metabonename)) {
    return true;
  }

  return false;
}

function function_3a175c6c4a431ffe() {
  if(getdvarint(@ "hash_e7da760b9a7ca2c1", -1) > 0) {
    return getdvarint(@ "hash_e7da760b9a7ca2c1", -1);
  }

  nearby_players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(self.origin, 3000);
  var_4912869f02b165bf = nearby_players.size;
  return var_4912869f02b165bf;
}

function function_b0b1528111da4e4e() {
  if(getdvarint(@ "hash_4ed7ea900c346cdb", -1) > 0) {
    return getdvarint(@ "hash_4ed7ea900c346cdb", -1);
  }

  nearby_players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(self.origin, 3000);

  if(nearby_players.size <= 0) {
    return 1;
  }

  alive_count = 0;

  foreach(player in nearby_players) {
    if(isalive(player) && !player.inlaststand) {
      alive_count += 1;
    }
  }

  return alive_count / nearby_players.size;
}

function function_7dde906adbe06b22() {
  foreach(player in level.players) {
    objweapon = player getcurrentprimaryweapon();

    if(utility::issharedfuncdefined(#"zombie", #"get_pap_level")) {
      var_951c89546ec50477 = player namespace_9d8e359c3b1041e5::function_1d4087075103b248(objweapon);

      if(var_951c89546ec50477 >= 3) {
        return true;
      }
    }
  }

  return false;
}