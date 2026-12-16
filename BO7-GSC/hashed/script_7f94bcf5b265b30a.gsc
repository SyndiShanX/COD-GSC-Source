/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f94bcf5b265b30a.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\zm\systems\zm_quest;
#using scripts\zm\zm_utility;

#namespace namespace_8a6b6b859e6fcad;

function init() {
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
    foreach(check_volume in level.var_dcdf2aa7cb419ad4) {
      if(self istouching(check_volume) && !self isnoclip() && !self isufo()) {
        if(utility::callsharedfunc(#"bgb", #"hash_e47d9b7a1bc28040")) {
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
            zm_utility::teleport_player(teleport_pos.origin, teleport_pos.angles, "teleport_out_of_map", 0, 0.5);
            function_c8b5c790334752c6();
          } else {
            function_530dd8c997a5c843();
            var_2ce3dc2482e72cc9 = utility::getStructArray(level.var_1552925d1fc3e4aa.target, "targetname");
            teleport_pos = var_2ce3dc2482e72cc9[self getentitynumber()];
            zm_utility::teleport_player(teleport_pos.origin, teleport_pos.angles, "teleport_out_of_map", 0, 0.5);
            function_c8b5c790334752c6();
          }

          thread function_4073c42f3bfa3cde();
        }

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
  wait 0.05;
  self setscriptablepartstate("oob_teleport_sfx", "in", 0);
  playFX(level._effect["teleport_splash_3p"], self.origin);
}

function function_530dd8c997a5c843() {
  self setscriptablepartstate("oob_teleport_sfx", "out", 0);
}

function function_c8b5c790334752c6(deal_damage = 1) {
  thread function_a7464203b6956dd7();
  level thread zm_quest::function_835556fe63cd2edd(self.origin, 256);

  if(deal_damage) {
    function_3c2be87f2b55e5c4();
  }
}

function function_3c2be87f2b55e5c4() {
  damage = self.health / 2;
  damage = clamp(damage, 1, self.maxhealth);

  if(damage > 1) {
    if(!isDefined(level.var_a43ba61f9fd6349f)) {
      function_9cebbcdad9237b7d();
    }

    self dodamage(damage, self.origin, level.var_a43ba61f9fd6349f);
  }
}

function private function_9cebbcdad9237b7d() {
  level.var_a43ba61f9fd6349f = utility::spawn_tag_origin((0, 0, 0), (0, 0, 0));
  level.var_a43ba61f9fd6349f show();
}