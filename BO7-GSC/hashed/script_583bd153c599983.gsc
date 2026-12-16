/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_583bd153c599983.gsc
*********************************************/

#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\common\active_env\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\weapons;

#namespace semtex;

function private autoexec function_2e156f7b4a6033d3() {
  level callback::add("init_grenade", &init);
}

function private init(params) {
  weapons::registerusedcallback("semtex", &semtex_used);
  weapons::function_2cd25260a11d5e40("semtex", &semtex_pullback);
}

function semtex_used(grenade) {
  self endon(#"disconnect");
  grenade endon(#"death");
  bundle = weapon::getequipmenttableinfo("equip_semtex").bundle;

  if(bundle.var_e36b84555e7df1d3 && grenade.weapon_object hasattachmenthash(bundle.var_e36b84555e7df1d3)) {
    foreach(ent in self.var_e23d1c0d0e07a617) {
      if(ent getlinkedparent() == self) {
        ent unlink();
        ent linkTo(grenade, "tag_origin", (0, 0, 0), (0, 0, 0));
        grenade.soundent = ent;
        grenade thread function_84ce07fc48f059();
        break;
      }
    }

    grenade setscriptablepartstate(#"state", #"warning_without_sound", 0);
  }

  grenade.bundle = equipment_mp::getequipmentbundlefromweaponname(grenade.weapon_name);
  grenade thread weapons::delayshow(0.05);
  stuckinfo = grenade weapons::function_f38c6bdea2fb97f3(1, grenade.bundle.var_21c82f0c7a81799c);

  if(stuckinfo) {
    if(stuckinfo.msg == "missile_stuck") {
      stuckto = stuckinfo.param1;
      callbackparams = {
        #stuckto: stuckto, #equipmentref: "equip_semtex", #attacker: self
      };
      callback::callback(#"equipment_stuck", callbackparams);
    }
  }

  if(!(bundle.var_e36b84555e7df1d3 && grenade.weapon_object hasattachmenthash(bundle.var_e36b84555e7df1d3))) {
    grenade setscriptablepartstate(#"state", #"warning", 0);
  }

  if(isPlayer(stuckto) || isagent(stuckto)) {
    thread gamelogic_mp::threadedsetweaponstatbyname(grenade.weapon_object, 1, "special_hits");

    if(isPlayer(stuckto) && hasomnvar(o "ui_grenade_stuck_notify")) {
      stuckto setclientomnvar(o "ui_grenade_stuck_notify", gettime());
    }

    var_7f3fdce4d25dd061 = weapon_utility::function_7f3fdce4d25dd061(grenade);

    if(!(bundle.var_e36b84555e7df1d3 && grenade.weapon_object hasattachmenthash(bundle.var_e36b84555e7df1d3))) {
      stuckto playlocalsound(grenade.bundle.var_a65332982b86adce ?? #"hash_d0bafe992c88665d");
    }

    weapons::grenadestuckto(grenade, stuckto, 0, var_7f3fdce4d25dd061);

    if(isagent(stuckto)) {
      if(level.battlechatter) {
        addbattlechatternotify(stuckto, undefined, "semtex_stuck");
      } else {
        stuckto setbattlechatterflag("semtex_stuck", 1, 3);
      }
    }

    if(isagent(stuckto) && !stuckto.var_2f7b28254901f8d6) {
      if(!stuckto.var_f424a6135c1dd01f) {
        stuckto.var_f424a6135c1dd01f = [];
      } else {
        stuckto.var_f424a6135c1dd01f = function_46f9072493651dc9(stuckto.var_f424a6135c1dd01f);
      }

      stuckto.var_f424a6135c1dd01f[stuckto.var_f424a6135c1dd01f.size] = grenade;
      assert(stuckto.health > 0, "<dev string:x24>");
      ai::function_9b5d55d642edff87(grenade, stuckto);
    }
  }

  level thread utility::function_f6d2b1924fca249(grenade);
}

function private function_84ce07fc48f059() {
  self notify(#"hash_9d2e84809285637f");
  self endon(#"hash_9d2e84809285637f");
  level endon(#"game_ended");
  utility::waittill_any("death", "explode");

  if(self.soundent) {
    self.soundent thread function_7d673aebc25b92b3();
  }
}

function semtex_pullback(params) {
  bundle = weapon::getequipmenttableinfo("equip_semtex").bundle;

  if(bundle.var_e36b84555e7df1d3 && equipment_mp::function_e6b75548c2c3c6cf("equip_semtex", bundle.var_e36b84555e7df1d3)) {
    if(!isDefined(self.var_e23d1c0d0e07a617)) {
      self.var_e23d1c0d0e07a617 = [];
    }

    semtexsoundent = spawn("script_model", self.origin);
    semtexsoundent.owner = self;
    semtexsoundent linkTo(self, "tag_weapon_right", (0, 0, 0), (0, 0, 0));
    self.var_e23d1c0d0e07a617[semtexsoundent.entnum ?? utility::get_entity_number(semtexsoundent)] = semtexsoundent;
    thread function_85734e18b130499(semtexsoundent);
    wait 1.5;

    if(self && player::isreallyalive(self)) {
      if(semtexsoundent) {
        soundalias = bundle.var_a65332982b86adce ?? #"hash_d0bafe992c88665d";
        semtexsoundent playsoundonmovingent(soundalias);
        semtexsoundent thread function_7d673aebc25b92b3((lookupsoundlength(soundalias) ?? 1000) * 0.001);
      }

      return;
    }

    if(semtexsoundent) {
      semtexsoundent thread function_7d673aebc25b92b3();
    }
  }
}

function private function_85734e18b130499(soundent) {
  level endon(#"game_ended");
  self endon(#"grenade_fire", #"offhand_fired");
  self waittill(#"offhand_end");
  soundent thread function_7d673aebc25b92b3();
}

function private function_7d673aebc25b92b3(time) {
  self notify(#"hash_23573921a36ecb47");
  self endon(#"hash_23573921a36ecb47");

  if(time) {
    wait time;
  }

  if(self) {
    self stopsounds();
    waitframe();

    if(self) {
      if(self.owner) {
        self.owner.var_e23d1c0d0e07a617[self.entnum ?? utility::get_entity_number(self)] = undefined;
      }

      self delete();
    }
  }
}