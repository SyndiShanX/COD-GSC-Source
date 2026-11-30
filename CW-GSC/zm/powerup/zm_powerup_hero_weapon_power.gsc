/*******************************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: zm\powerup\zm_powerup_hero_weapon_power.gsc
*******************************************************/

#using script_72401f526ba71638;
#using scripts\core_common\clientfield_shared;
#using scripts\core_common\system_shared;
#using scripts\zm_common\zm_powerups;
#using scripts\zm_common\zm_utility;

#namespace zm_powerup_hero_weapon_power;

function private autoexec __init__system__() {
  system::register(#"zm_powerup_hero_weapon_power", &preinit, undefined, undefined, undefined);
}

function private preinit() {
  zm_powerups::register_powerup("hero_weapon_power", &hero_weapon_power);

  if(zm_powerups::function_cc33adc8()) {
    if(zm_utility::function_c200446c()) {
      zm_powerups::add_zombie_powerup("hero_weapon_power", "p8_zm_powerup_full_power", #"zombie/powerup_hero_weapon_power", &function_7e51ac0f, 0, 0, 0);
      return;
    }

    zm_powerups::add_zombie_powerup("hero_weapon_power", "p8_zm_powerup_full_power", #"zombie/powerup_hero_weapon_power", &zm_powerups::func_should_never_drop, 0, 0, 0);
  }
}

function function_7e51ac0f() {
  return level.b_field_upgrade_used;
}

function hero_weapon_power(e_player) {
  foreach(player in function_a1ef346b()) {
    if(isDefined(player) && isPlayer(player) && isDefined(self.hint)) {
      player zm_utility::function_846eb7dd(#"hash_1d757d99eb407952", self.hint);
    }

    if(!isalive(player) || !isDefined(player.inventory.items[12].count) || !isDefined(player.var_c9448182)) {
      continue;
    }

    n_current_count = player.inventory.items[12].count;

    if(n_current_count < player.var_c9448182) {
      player zm_field_upgrades::function_6457e4cd(player.var_87f72f8);
      n_current_count = player.inventory.items[12].count;

      if(n_current_count == player.var_c9448182) {
        player.var_8da24ed0 = player.var_fc8023b4;
        player clientfield::set_player_uimodel("hud_items.ammoCooldowns.fieldUpgrade", 1);
      }

      waitframe(1);
    }
  }
}