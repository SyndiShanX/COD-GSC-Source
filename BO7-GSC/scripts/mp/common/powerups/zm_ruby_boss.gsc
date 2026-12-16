/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\zm_ruby_boss.gsc
*******************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\common\powerups\full_ammo;
#using scripts\mp\equipment;

#namespace zm_ruby_boss;

function autoexec main() {
  function_168bf894a07507cc();
}

function function_168bf894a07507cc() {
  powerups::register_powerup("ruby_boss", &function_254d4d529f3a8048, &function_7360aebb1383d656);
}

function function_254d4d529f3a8048(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  root = powerups::function_8ee77fc699f9d8c3();
  n_lifetime = root.powerups["ruby_boss"].var_3f03b937c69044df;

  if(isDefined(level.powerup_timeout_override)) {
    n_lifetime = self[[level.powerup_timeout_override]](n_lifetime);
  }

  foreach(player in a_players) {
    player utility::callsharedfunc(#"hash_dc9d2aa6d2045cd8", #"hash_14419fea4b7064d5");
    player playsoundtoplayer("evt_ruby_boss_netpune_powerup_pick", player);
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup, n_lifetime);
    player full_ammo::function_cf46f312587658ee();
    var_f7439ea00d6f2057 = isDefined(player.armorhealth) && player.maxarmorhealth > 0;

    if(var_f7439ea00d6f2057 && !player armor::function_58727dc0f7f004f2()) {
      player armor::repair_armor(player.maxarmorhealth);
    }

    if(var_f7439ea00d6f2057) {
      player armor::function_164c824617d7e8d7(player armor::function_db9ebf086f67fe92());
    }

    player thread function_694cf6b4c5738ebe(n_lifetime, root);
  }

  namespace_c0b4f2882c9d100f::function_8c1a12974bd11f01(#"hash_dc7430c4699173ad", #"bc_flavor_player_positive");
}

function function_694cf6b4c5738ebe(n_lifetime, root) {
  callback::add(#"reload", &function_8abdfba39bf44354);
  callback::add(#"equipment_use", &function_78f07fca923420b6);
  utility::waittill_any_timeout(n_lifetime, "end_ruby_boss_powerup", "death");

  if(isDefined(self)) {
    callback::remove(#"reload", &function_8abdfba39bf44354);
    callback::remove(#"equipment_use", &function_78f07fca923420b6);
    utility::callsharedfunc(#"hash_dc9d2aa6d2045cd8", #"hash_19683ecd41c4e13b");
  }
}

function private function_8abdfba39bf44354(params) {
  player_weapon = self getcurrentweapon();
  self setweaponammostock(player_weapon, weaponmaxammo(player_weapon));
}

function private function_78f07fca923420b6(params) {
  if(params.slot == "primary") {
    equipment_mp::setequipmentammo(params.ref, params.weapon_object.maxammo);
  }
}

function function_7360aebb1383d656() {
  return false;
}