/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10f3b8f677944c5f.gsc
**********************************************/

#using script_4e231e48fec8b913;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\dialog;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\team_utility;
#using scripts\mp\utility\weapon;
#using scripts\mp\utility\weapon_utility;

#namespace namespace_7c7c26a41abe0a1f;

function autoexec main() {
  utility::registersharedfunc(#"mutant_injection", #"init", &init);
}

function private init() {
  utility::registersharedfunc(#"mutant_injection", #"hash_4835b3d8a19d1fd5", &function_20f3890e6cfc0e4);
  utility::registersharedfunc(#"mutant_injection", #"hash_f752c690ca79f0ea", &function_5146ce3fa9d3d5c1);
  utility::registersharedfunc(#"mutant_injection", #"hash_e6ac4e1cf74f15eb", &function_a0db5a69b95b2fa6);
  utility::registersharedfunc(#"mutant_injection", #"hash_17c91ce4dce6bbaa", &function_81fc8ad4da036927);
  utility::registersharedfunc(#"mutant_injection", #"hash_5eae82035c6d6076", &function_f52477aade327e95);
  utility::registersharedfunc(#"mutant_injection", #"hash_63554db87d064a6b", &function_a3f71ecb6eb404cc);
  utility::registersharedfunc(#"mutant_injection", #"hash_d2f6004b101d75ea", &function_c059fcb8b93ffa03);
  utility::registersharedfunc(#"mutant_injection", #"hash_5047adbf014f5cdb", &function_419ec7c2a362abc0);
  utility::registersharedfunc(#"mutant_injection", #"hash_2f590838fdf8226f", &function_99c9f95e96f25130);

  function_747263780094d57();
}

function private function_20f3890e6cfc0e4() {
  bundle = level.streakglobals.streakbundles["zm_minj"];
  config = {};
  config.maxhealth = bundle.mutantinjectiondata.manglerhealth ?? 800;
  config.startinghealth = config.maxhealth;
  config.var_a99c9a329817f326 = bundle.mutantinjectiondata.var_590518420b744bcc ?? % "t10_la_mangler_cannon_mp";
  config.var_bf95338539967227 = 1;
  config.var_573b7ef5186ac8c6 = 1;
  return config;
}

function private function_5146ce3fa9d3d5c1(config, streakinfo) {
  bundle = self.var_601e02a7a3cf108f.bundle;

  if(bundle.mutantinjectiondata.var_a75ca531128dbabf) {
    self.var_601e02a7a3cf108f.partshealth = [];
    self.var_601e02a7a3cf108f.partshealth["j_gun"] = bundle.mutantinjectiondata.var_f015b4445f08c489 ?? 100;
  }

  if(bundle.mutantinjectiondata.var_a788fb2aed1e877e) {
    self.var_601e02a7a3cf108f.removeondeath = 1;
  }

  self.var_601e02a7a3cf108f.prevhealth = self.health;
  self.var_601e02a7a3cf108f.prevmaxhealth = self.maxhealth;
}

function private function_81fc8ad4da036927() {
  self setscriptablepartstate("j_gun", "off");
  self sethidenameplate(1);
  function_952d1de8c8e3f698("sat_ui_waypoint_mangler_target");
  self.var_9eeaac8d4724dcd0 = &function_9eeaac8d4724dcd0;

  if(self.var_601e02a7a3cf108f.removeondeath) {
    self.var_53fc5e1e26ae990f = &namespace_72e1451c3da970dd::function_2b562b60a3d69e6f;
  }

  function_965b9d0fd3b6ecfc();
}

function private function_f52477aade327e95(radius) {
  currentpos = self.origin;
  var_cd7fbd135a81723f = self.var_601e02a7a3cf108f.var_cd7fbd135a81723f;
  var_f4cfb89f123543d9 = self.var_601e02a7a3cf108f.var_f4cfb89f123543d9;

  if(var_cd7fbd135a81723f && var_f4cfb89f123543d9) {
    potentialtargets = getplayersandaiarrayinradius(currentpos, radius) ?? [];
  } else if(var_cd7fbd135a81723f) {
    potentialtargets = getaiarrayinradius(currentpos, radius) ?? [];
  } else if(var_f4cfb89f123543d9) {
    potentialtargets = getplayersinradius(currentpos, radius) ?? [];
  }

  return potentialtargets;
}

function private function_a3f71ecb6eb404cc(target) {
  if(isPlayer(target) && player_utility::isenemy(target)) {
    return true;
  }

  if(isagent(target)) {
    return true;
  }

  return false;
}

function private function_c059fcb8b93ffa03(target, damagescale = 3) {
  maxhealth = target.maxhealth;
  return maxhealth * damagescale;
}

function private function_419ec7c2a362abc0() {
  self.maxhealth = self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.maxhealth;
  self.health = self.var_601e02a7a3cf108f.var_74cd5ddd2ae148ba.startinghealth;
  self function_ec04263fa4f47f78(1);
  dialog::statusdialog("mangler_friendly", self.team, "survivorWarning", [self]);
  dialog::statusdialog("mangler_enemy", team_utility::getotherteam(self.team));
  thread watchforgameend();
  thread function_ec0cd0893c714743();
}

function private function_b471db09ad68ec2e() {
  if(!isDefined(self)) {
    return;
  }

  self.maxhealth = self.var_601e02a7a3cf108f.prevmaxhealth;
  self.health = self.var_601e02a7a3cf108f.prevhealth;
}

function private watchforgameend() {
  self endon(#"death_or_disconnect");
  self endon(#"mutantinjection_end");
  level waittill(#"game_ended");

  if(isDefined(self.var_601e02a7a3cf108f)) {
    thread namespace_72e1451c3da970dd::function_2b562b60a3d69e6f(0, 1);
  }
}

function private function_ec0cd0893c714743() {
  level endon(#"game_ended");
  self endon(#"mutantinjection_end");
  self waittill(#"death_or_disconnect");

  if(isDefined(self.var_601e02a7a3cf108f)) {
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: self.var_601e02a7a3cf108f.streakinfo
    });
    thread namespace_72e1451c3da970dd::function_2b562b60a3d69e6f(0, 1);
  }
}

function private function_a0db5a69b95b2fa6(var_9c59d77c78951729, var_5db1c89714d236fd) {
  self.var_9eeaac8d4724dcd0 = undefined;
  self function_ec04263fa4f47f78(0);
  self sethidenameplate(0);
  function_8244743e1d93edd();

  if(self.var_601e02a7a3cf108f.removeondeath) {
    self.var_601e02a7a3cf108f.removeondeath = undefined;
  }

  if(player::isreallyalive(self)) {
    function_b471db09ad68ec2e();
  }
}

function private function_9eeaac8d4724dcd0(damage, hitloc, smeansofdeath, attacker) {
  var_e628984c7b8aa67f = function_94b2f980f884bac3(hitloc, smeansofdeath, attacker);

  if(!isDefined(var_e628984c7b8aa67f)) {
    return;
  }

  function_cec743f91935a6e6(var_e628984c7b8aa67f, damage);
}

function private function_94b2f980f884bac3(hitloc, smeansofdeath, attacker) {
  var_e628984c7b8aa67f = undefined;

  if(damage_utility::istorsoshot(hitloc, smeansofdeath, attacker)) {
    var_e628984c7b8aa67f = "j_gun";
  }

  if(isDefined(hitloc) && hitloc != "<dev string:x24>" && isPlayer(attacker)) {
    attacker iprintlnbold("<dev string:x29>" + hitloc);
  }

  return var_e628984c7b8aa67f;
}

function private function_5cdda63f595bfcbc() {
  var_601e02a7a3cf108f = self.var_601e02a7a3cf108f;
  var_74cd5ddd2ae148ba = var_601e02a7a3cf108f.var_74cd5ddd2ae148ba;
  self notify(#"hash_3d677b7e1c78cd10");

  if(var_74cd5ddd2ae148ba.infiniteammo) {
    weapon::stopinfiniteammothread();
  }

  var_a441f49e346e0bd7 = var_74cd5ddd2ae148ba.var_a99c9a329817f326;
  var_1c4fc5ee34bd1aef = weapon_utility::function_d2c8356dc369d9ce(var_a441f49e346e0bd7);
  assert(isDefined(var_1c4fc5ee34bd1aef), "<dev string:x46>");
  self giveweapon(var_1c4fc5ee34bd1aef);
  droppedgun = self dropitem(var_1c4fc5ee34bd1aef);

  if(!isDefined(droppedgun)) {
    self takeallweapons();
    return;
  }

  droppedgun.objweapon = var_1c4fc5ee34bd1aef;
  droppedgun.targetname = "dropped_weapon";
  waitframe();
  self takeallweapons();
  inventory_utility::_giveweapon(level.defaultfist);
  inventory_utility::_switchtoweaponimmediate(level.defaultfist);
  weapon::fixupplayerweapons(self, level.defaultfist);
  self.var_601e02a7a3cf108f.partshealth["j_gun"] = undefined;
  self setscriptablepartstate("j_gun", "destroyed_loot");
}

function private function_cec743f91935a6e6(part, damage) {
  if(isDefined(self.var_601e02a7a3cf108f.partshealth[part])) {
    self.var_601e02a7a3cf108f.partshealth[part] -= damage;
    self setscriptablepartstate("cannon_weakpoint", "hit");
    self setscriptablepartstate("cannon_weakpoint", "default");

    if(self.var_601e02a7a3cf108f.partshealth[part] <= 0) {
      self.var_601e02a7a3cf108f.partshealth[part] = undefined;
      thread function_5cdda63f595bfcbc();
    }
  }
}

function private function_965b9d0fd3b6ecfc() {
  bundle = self.var_601e02a7a3cf108f.bundle ?? level.streakglobals.streakbundles["zm_minj"];
  self.var_a84311e2c57646de = &function_2517d13792310bd8;

  if(!level.var_1b9830ec53186383) {
    level.var_1b9830ec53186383 = 1;
    function_fcf5976652be830(1, bundle.mutantinjectiondata.var_e4091068e46d716f ?? 0, undefined, undefined, 1);
  }
}

function function_fcf5976652be830(var_d648d1dbc51f0b0f, var_624226eb48c0ff8c, aicategory, means_of_death, var_f89e75bfc3059069) {
  if(!isDefined(var_d648d1dbc51f0b0f) || !isDefined(var_624226eb48c0ff8c)) {
    return;
  }

  if(!isDefined(level.var_a417b33646ddb4b3)) {
    level.var_a417b33646ddb4b3 = [];
  }

  level.var_a417b33646ddb4b3[level.var_a417b33646ddb4b3.size] = {
    #var_f89e75bfc3059069: var_f89e75bfc3059069, #means_of_death: means_of_death, #aicategory: aicategory, #var_624226eb48c0ff8c: var_624226eb48c0ff8c, #var_d648d1dbc51f0b0f: var_d648d1dbc51f0b0f
  };
}

function private function_2517d13792310bd8(params) {
  if(params.eattacker != self && isPlayer(params.eattacker) && !player_utility::isenemy(params.eattacker)) {
    return;
  }

  if(!isPlayer(params.eattacker) && !isagent(params.eattacker) && params.idamage >= self.health) {
    if(params.smeansofdeath == "MOD_CRUSH" || params.smeansofdeath == "MOD_FALLING" || params.smeansofdeath == "MOD_TRIGGER_HURT") {
      self kill();
    }
  }

  if(params.eattacker && self.var_e39ecdb6e8092826) {
    foreach(data in level.var_a417b33646ddb4b3) {
      if(params.idamage >= data.var_d648d1dbc51f0b0f) {
        if(isDefined(data.aicategory) && isagent(params.eattacker) && params.eattacker.aicategory != data.aicategory) {
          continue;
        }

        if(isDefined(data.means_of_death) && params.smeansofdeath != data.means_of_death) {
          continue;
        }

        if(params.eattacker.var_c4ad96ba9582dfec) {
          continue;
        }

        if(self.var_d0ad45ee045f5167 && data.var_d648d1dbc51f0b0f > 0) {
          var_624226eb48c0ff8c = int(data.var_f89e75bfc3059069 ? data.var_624226eb48c0ff8c * params.idamage / data.var_d648d1dbc51f0b0f : data.var_624226eb48c0ff8c);
          namespace_72e1451c3da970dd::function_4860a77f84a3ed4d(var_624226eb48c0ff8c * -1);
        }

        if(isPlayer(params.eattacker)) {
          if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback")) {
            params.eattacker[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]]("standard", 0, 0, undefined);
          }
        }
      }
    }
  }
}

function function_952d1de8c8e3f698(objicon) {
  objid = objidpoolmanager::requestobjectiveid(1);

  if(objid < 0) {
    return;
  }

  self.var_601e02a7a3cf108f.objidnum = objid;
  objective_icon(objid, objicon);
  objective_setbackground(objid, 0);
  objective_state(objid, "current");
  objective_setplayintro(objid, 0);
  objective_setownerteam(objid, self.team);
  function_2b8e3d3ae2a6414a(objid, 1);
  objective_removeallfrommask(objid);

  foreach(p in level.players) {
    if(player_utility::isenemy(p)) {
      objective_addclienttomask(objid, p);
    }
  }

  objective_showtoplayersinmask(objid);
  objective_onentity(objid, self);
  objective_setzoffset(objid, 95);
}

function function_8244743e1d93edd() {
  if(self.var_601e02a7a3cf108f.objidnum) {
    objidpoolmanager::returnobjectiveid(self.var_601e02a7a3cf108f.objidnum);
    self.var_601e02a7a3cf108f.objidnum = undefined;
  }
}

function function_99c9f95e96f25130() {}

function private function_747263780094d57() {
  devgui::function_9082edeb5db93280("<dev string:x6d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x82>", "<dev string:x9a>", &namespace_72e1451c3da970dd::function_50daa7ab3c558bab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb8>", "<dev string:xce>", &namespace_72e1451c3da970dd::function_663e93cb28525637);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe9>", "<dev string:x100>", &namespace_72e1451c3da970dd::function_f7772824238349df);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x119>", "<dev string:x12c>", &namespace_72e1451c3da970dd::function_30d6debfc33678ce);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14c>", "<dev string:x163>", &function_f1e980787689edd3);
  devgui::function_77df7fe7dd273e10();
}

function function_f1e980787689edd3() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(isDefined(player.var_601e02a7a3cf108f)) {
      player function_5cdda63f595bfcbc();
    }
  }
}

# /