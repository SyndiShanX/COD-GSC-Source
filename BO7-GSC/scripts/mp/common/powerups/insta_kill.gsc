/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\insta_kill.gsc
*****************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\common\values;

#namespace insta_kill;

function autoexec main() {
  function_2c2e9256085e1561();
}

function function_2c2e9256085e1561() {
  powerups::register_powerup("insta_kill", &function_c4c3e5fe227ea6bd);
  zombie_utils::function_dfae6a5bd222c586(&function_8e8b9036e138ae34);
  agent_utils::function_168d65b5587f8d40(&function_8e8b9036e138ae34);

  if(level.gametypebundle.var_607a73bd5b5baaa5) {
    level.modifyplayerdamage = &function_fafd59130a575894;
  }
}

function function_c4c3e5fe227ea6bd(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  root = powerups::function_8ee77fc699f9d8c3();
  n_lifetime = root.powerups["insta_kill"].var_3f03b937c69044df;

  if(isDefined(level.powerup_timeout_override)) {
    n_lifetime = self[[level.powerup_timeout_override]](n_lifetime);
  }

  foreach(player in a_players) {
    player thread function_c0b3c8e27d133ef(n_lifetime, root);
  }

  if(level.gametypebundle.var_67b864b1d6e73c7e) {
    var_13873fdda09a9241 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

    if(isDefined(var_13873fdda09a9241)) {
      level thread[[var_13873fdda09a9241]]("callout_powerup_insta_kill", self);
    }
  }

  level notify(#"hash_58daede90999d166");
}

function function_c0b3c8e27d133ef(n_lifetime, root) {
  self notify(#"hash_2051a89eff20c42b");
  self endon(#"hash_2051a89eff20c42b");
  utility::ent_flag_set("powerup_insta_kill_active");
  thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("insta_kill", n_lifetime);

  if(isDefined(level.var_3c27ca91f07da4e1)) {
    self[[level.var_3c27ca91f07da4e1]](n_lifetime, "end_insta_kill");
  } else {
    utility::waittill_any_timeout(n_lifetime, "end_insta_kill");
  }

  if(isDefined(self)) {
    utility::ent_flag_clear("powerup_insta_kill_active");
    params = {
      #ref: "insta_kill"};
    callback::callback("powerup_insta_kill_end", params);
  }
}

function function_8e8b9036e138ae34(params) {
  if(isDefined(params.eattacker) && params.eattacker function_4973a0d86adad049()) {
    if(self._blackboard.var_1499c965638cbfd7) {
      self._blackboard.var_1499c965638cbfd7 = 0;
    }

    return function_50c7330ee7bf603e(params.idamage, params.eattacker, params.smeansofdeath, params.shitloc, params.sweapon);
  }

  return -1;
}

function function_4973a0d86adad049() {
  if(isPlayer(self) && utility::ent_flag("powerup_insta_kill_active")) {
    return true;
  }

  if(isPlayer(self.owner) && self.owner utility::ent_flag("powerup_insta_kill_active")) {
    return true;
  }

  return false;
}

function function_50c7330ee7bf603e(idamage, eattacker, smeansofdeath, shitloc, sweapon) {
  if(level.var_9179ea35632372c && !("head" == shitloc || "helmet" == shitloc || "neck" == shitloc)) {
    return -1;
  }

  if(val::get("ignore_instakill_powerup")) {
    return -1;
  }

  if(isDefined(eattacker)) {
    damage = self.health;

    if(isDefined(self.aicategory)) {
      if(self.aicategory == "special") {
        damage = idamage * powerups::function_f8915bbacc690486("insta_kill").var_671ac0d1fe46529e;
      } else if(self.aicategory == "elite" || self.aicategory == "hvt") {
        damage = idamage * powerups::function_f8915bbacc690486("insta_kill").var_fc9ad6805689bcfa;
      } else if(self.aicategory == "boss") {
        damage = idamage * powerups::function_f8915bbacc690486("insta_kill").var_a32268be2724adb6;
      }
    }

    if(!val::get("damage")) {
      return -1;
    }

    if(isDefined(self.var_be089c77e1eaac30)) {
      var_66071b7285da1614 = self[[self.var_be089c77e1eaac30]](eattacker, smeansofdeath, shitloc);

      if(var_66071b7285da1614) {
        return -1;
      }
    }

    if(self.type == "zombie" && isDefined(sweapon) && sweapon.basenamehash == % "t10_ar_p19_dg2_mp") {
      return -1;
    }

    if(damage == self.health) {
      val::set("insta_kill", "kill_on_damage", 1);
    }

    return damage;
  }

  return -1;
}

function function_fafd59130a575894(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  attacker = eattacker;

  if(!isPlayer(eattacker)) {
    attacker = eattacker.owner;
  }

  areenemies = player_utility::playersareenemies(victim, attacker);

  if(isPlayer(attacker) && victim != attacker && areenemies && eattacker function_4973a0d86adad049()) {
    return function_50c7330ee7bf603e(idamage, eattacker, smeansofdeath, shitloc, objweapon);
  }

  return idamage;
}