/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d250c1a364843aa.gsc
**********************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\playerhealth;

#namespace namespace_8a6b6b859e6fcad;

function init() {
  level utility::flag_wait("scriptables_ready");
  level.var_dcdf2aa7cb419ad4 = getEntArray("teleport_back_trigger", #targetname);
  teleport_back_pos = utility::getStruct("teleport_back_pos", "targetname");
  level.var_1552925d1fc3e4aa = utility::getStructArray(teleport_back_pos.target, "targetname");
  assert(isDefined(level.var_dcdf2aa7cb419ad4) && level.var_dcdf2aa7cb419ad4.size != 0, "<dev string:x24>");
  assert(isDefined(level.var_1552925d1fc3e4aa) && level.var_1552925d1fc3e4aa.size != 0, "<dev string:x53>");
  function_9cebbcdad9237b7d();
  level callback::add(#"player_connect", &on_player_connect);
  level._effect["teleport_splash_3p"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb_3p");
}

function on_player_connect(params) {
  thread function_4cfdad6809bf200d();
  thread function_da39b2e320704c34();
}

function function_4cfdad6809bf200d() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    if(self isnoclip() || self isufo() || self.sessionstate == "spectator" || self.var_b591aaffe204ef9b) {
      waitframe();
      continue;
    }

    if(utility::issharedfuncdefined(#"bgb", #"hash_e47d9b7a1bc28040") && !utility::callsharedfunc(#"bgb", #"hash_e47d9b7a1bc28040")) {
      waitframe();
      continue;
    }

    foreach(check_volume in level.var_dcdf2aa7cb419ad4) {
      if(self istouching(check_volume)) {
        if(self.var_b8f7685b92948edf && isarray(self.var_b8f7685b92948edf) && self.var_b8f7685b92948edf.size > 0) {
          foreach(var_b2908b55947c7307 in self.var_b8f7685b92948edf) {
            if(!isfunction(var_b2908b55947c7307)) {
              continue;
            }

            self[[var_b2908b55947c7307]](check_volume);
          }
        }

        if(isDefined(self.var_5b28480c7d2cbeff)) {
          function_530dd8c997a5c843();
          var_2ce3dc2482e72cc9 = utility::getStructArray(self.var_5b28480c7d2cbeff.target, "targetname");
          teleport_pos = var_2ce3dc2482e72cc9[self getentitynumber()];
          self setadditionalstreamposuntilcleared(teleport_pos.origin);
          callback::callback(#"hash_1a475dbe27e5bdde", {
            #teleport_pos: teleport_pos, #volume: check_volume
          });
          zm_utility::teleport_player(teleport_pos.origin, teleport_pos.angles, "teleport_out_of_map", 0, 0.25, 0, 0.25);
          damage_dealt = function_c8b5c790334752c6();
          self clearadditionalstreampos();
          callback::callback(#"hash_6391eced0d5aa525", {
            #damage_dealt: damage_dealt, #teleport_pos: teleport_pos, #volume: check_volume
          });
        } else {
          function_530dd8c997a5c843();
          var_2ce3dc2482e72cc9 = utility::getStructArray(level.var_1552925d1fc3e4aa.target, "targetname");
          teleport_pos = var_2ce3dc2482e72cc9[self getentitynumber()];
          self setadditionalstreamposuntilcleared(teleport_pos.origin);
          callback::callback(#"hash_1a475dbe27e5bdde", {
            #teleport_pos: teleport_pos, #volume: check_volume
          });
          zm_utility::teleport_player(teleport_pos.origin, teleport_pos.angles, "teleport_out_of_map", 0, 0.25, 0, 0.25);
          damage_dealt = function_c8b5c790334752c6();
          self clearadditionalstreampos();
          callback::callback(#"hash_6391eced0d5aa525", {
            #damage_dealt: damage_dealt, #teleport_pos: teleport_pos, #volume: check_volume
          });
        }

        thread function_4073c42f3bfa3cde();
        break;
      }
    }

    waitframe();
  }
}

function function_9626e363f2363aad() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"hash_917b12e90f695a53");
  self endon(#"hash_917b12e90f695a53");
  wait 3;
  val::reset("warp_back", "ignoreme");
}

function function_da39b2e320704c34() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    if(ispointonnavmesh(self.origin, self)) {
      [self.var_5b28480c7d2cbeff] = sortbydistance(level.var_1552925d1fc3e4aa, self.origin);
    }

    wait 1;
  }
}

function function_4073c42f3bfa3cde() {
  if(isDefined(level.var_c89ffb0ce61b7bf4)) {
    [[level.var_c89ffb0ce61b7bf4]](self);
  }
}

function function_a7464203b6956dd7() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  waitframe();
  self setscriptablepartstate("oob_teleport_sfx", "in", 0);
  playFX(level._effect["teleport_splash_3p"], self.origin);

  if(level.var_82a2ecb4e88e12b) {
    utility::function_7c10ea82c1e305b8("timetravel_fx", "timetravel");

    if(self function_41360f0bcfc012aa() || self function_1984b449042336ef()) {
      self function_5c764e554642cf04();
    }

    self modifybasefov(getdvarfloat(@ "cg_targetbasefov", 65) * 1.5, 0.125);
    wait 0.125;
    utility::function_32b24db3127bff40("timetravel_fx", "off");

    if(self function_41360f0bcfc012aa() || self function_1984b449042336ef()) {
      self function_5c764e554642cf04();
    }

    self modifybasefov(getdvarfloat(@ "cg_targetbasefov", 65), 0.25);
  }
}

function function_530dd8c997a5c843() {
  self setscriptablepartstate("oob_teleport_sfx", "out", 0);

  if(level.var_82a2ecb4e88e12b) {
    if(self function_41360f0bcfc012aa() || self function_1984b449042336ef()) {
      self function_5c764e554642cf04();
    }

    self modifybasefov(getdvarfloat(@ "cg_targetbasefov", 65) * 0.7, 0.125);
    utility::function_7c10ea82c1e305b8("timetravel_fx", "warm_up");
    wait 0.25;
  }
}

function function_c8b5c790334752c6(deal_damage = 1) {
  thread function_a7464203b6956dd7();
  level thread zm_quest::function_835556fe63cd2edd(self.origin, 256, level.var_e04fc4037b04adbd);
  damage_dealt = 0;

  if(deal_damage) {
    damage_dealt = function_3c2be87f2b55e5c4();

    if(damage_dealt == 0) {
      thread function_7e309777fa560cd3();
    }
  }

  return damage_dealt;
}

function function_3c2be87f2b55e5c4() {
  damage = self.health / 2;
  damage = clamp(damage, 1, self.maxhealth);

  if(damage > 1) {
    if(!isDefined(level.var_a43ba61f9fd6349f)) {
      function_9cebbcdad9237b7d();
    }

    self dodamage(damage, self.origin, level.var_a43ba61f9fd6349f);
  } else {
    return 0;
  }

  return damage;
}

function function_7e309777fa560cd3() {
  self endon(#"death");
  wait 4;
  waitframe();
  playerhealth::forcehealthregen(self, 1);
}

function private function_9cebbcdad9237b7d() {
  level.var_a43ba61f9fd6349f = utility::spawn_tag_origin((0, 0, 0), (0, 0, 0));
  level.var_a43ba61f9fd6349f show();
}