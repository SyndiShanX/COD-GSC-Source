/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_gun.gsc
*************************************************/

#using script_734dce84c468439b;
#using scripts\common\weapon;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_personality;

#namespace bots_gametype_gun;

function main() {
  setup_callbacks();
  setup_bot_gun();
  autopilot::initialize(undefined, undefined, ["bot_gun_think", "clear_script_goal_on"]);
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_gun_think;
}

function setup_bot_gun() {
  level.bots_gametype_handles_class_choice = 1;
}

function bot_gun_think() {
  self notify(#"bot_gun_think");
  self endon(#"bot_gun_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  throwknifechance = self botgetdifficultysetting("throwKnifeChance");

  if(throwknifechance < 0.25) {
    self botsetdifficultysetting("throwKnifeChance", 0.25);
  }

  self botsetdifficultysetting("allowGrenades", 1);
  last_weapon_name = "";
  wait 0.1;

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    current_weapon = self getcurrentweapon();

    if(current_weapon.basename != "none" && !weapon::iskillstreakweapon(current_weapon) && current_weapon.basename != last_weapon_name && !weapon::function_e93a21a657377115(current_weapon)) {
      last_weapon_name = current_weapon.basename;

      if(self botgetdifficultysetting("advancedPersonality") && self botgetdifficultysetting("strategyLevel") > 0) {
        bots_personality::function_cc26fb6ecde979dc(1);
      }
    }

    self[[self.personality_update_function]]();
    wait 0.05;
  }
}