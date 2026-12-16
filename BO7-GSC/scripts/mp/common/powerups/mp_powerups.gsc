/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\mp_powerups.gsc
******************************************************/

#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\mp\common\powerups\powerups;

#namespace mp_powerups;

function autoexec main() {
  if(getdvarint(@ "hash_6be34413424a77f8", 1) && isDefined(level.gametypebundle.powerup_list)) {
    level thread init();
  }
}

function init() {
  namespace_567218689409ed7a::init(&function_3ee3b5dc0ba61dc4, &function_4aa1d175b03e7bb2, 1);
  bundle = powerups::function_7b1dd8e8c5ce76a0();
  level.powerups_root.var_6e722124536aa109 = bundle.var_1f33ff37e7838dbc;
  level.powerups_root.var_641661c7073dd003 = bundle.var_3d01bdd4221215e2;
  level.powerups_root.var_6cd2e2a3fe7ea414 = bundle.var_3a8d076dd0f5523c;
  utility::registersharedfunc(#"powerups", #"droppowerup", &function_4febbb5b04d93548);
  init_callbacks();
}

function init_callbacks() {
  if(level.powerups_root.var_641661c7073dd003 > 0) {
    level callback::add(#"player_death", &function_625e1d9b49386338);
  }

  if(level.powerups_root.var_6cd2e2a3fe7ea414 > 0 && level.gametypebundle.var_f2fc76ef473d1a0a) {
    level callback::add("on_zombie_ai_killed", &function_625e1d9b49386338);
  }
}

function function_625e1d9b49386338(params) {
  powerups::function_b6d20332b27fa42e();
  attacker = params.attacker ?? params.eattacker;
  function_103a4fbd20025747(attacker);
}

function function_103a4fbd20025747(attacker) {
  if(attacker == self || !isPlayer(attacker) || attacker.team == self.team) {
    return;
  }

  roll = randomfloatrange(0, 1);

  if(getDvar(@ "hash_33bb76bce736065a")) {
    roll = 0;
  }

  var_dcef9be67174ef20 = function_808b62dd5b58405b(self);

  if(roll > var_dcef9be67174ef20) {
    return;
  }

  offset = (0, 0, powerups::function_c6d79568fefa1f13("drop_height_offset"));
  location = self getdroptofloorposition(self.origin) ?? self.origin;
  level thread function_e00e17d205000f16(location + offset, self, attacker);
}

function function_808b62dd5b58405b(victim) {
  if(victim.var_bfca74c4f1a0032e) {
    return victim.var_bfca74c4f1a0032e;
  }

  if(isPlayer(victim)) {
    return level.powerups_root.var_641661c7073dd003;
  }

  return level.powerups_root.var_6cd2e2a3fe7ea414;
}

function function_e00e17d205000f16(location, victim, attacker) {
  powerup = function_cfbe3f182330d463(attacker);

  if(powerup != "none") {
    function_4febbb5b04d93548(powerup, location, undefined, victim);
  }
}

function function_cfbe3f182330d463(attacker) {
  root = powerups::function_8ee77fc699f9d8c3();
  ranges = [];
  sum = 0;

  foreach(powerup_ref in root.var_cdd9ffb88ab17460) {
    info = powerups::function_f8915bbacc690486(powerup_ref);
    iszombie = attacker.team == "axis";

    if(istrue(info.var_ea83f93d1d359224) != iszombie) {
      continue;
    }

    chance = info.var_3d01bdd4221215e2 ?? 0;
    chance = getdvarfloat(hashcat(@ "hash_c5ce2570868e9b80", powerup_ref), chance);

    if(chance <= 0) {
      continue;
    }

    range = int(100 * chance);
    ranges[powerup_ref] = range;
    sum += range;
  }

  if(sum < 100) {
    ranges["none"] = 100 - sum;
    sum = 100;
  }

  var_ddf24b010015c8af = randomintrange(0, sum);
  var_c4f08400c4885fc5 = "none";

  foreach(powerup_ref, range in ranges) {
    var_ddf24b010015c8af -= range;

    if(var_ddf24b010015c8af < 0) {
      var_c4f08400c4885fc5 = powerup_ref;
      break;
    }
  }

  return var_c4f08400c4885fc5;
}

function function_4febbb5b04d93548(powerup_ref, spawn_pos, var_54e3619c650b5218, victim) {
  if(isDefined(level.sharedfuncs[#"powerups"][#"hash_8d90986f51e1d851"])) {
    shoulddrop = utility::callsharedfunc(#"powerups", #"hash_8d90986f51e1d851", powerup_ref, victim);

    if(!shoulddrop) {
      return;
    }
  }

  powerups::powerup_drop(powerup_ref, spawn_pos, var_54e3619c650b5218);
}

function function_3ee3b5dc0ba61dc4(eventstring, points, victim) {
  if(!isPlayer(self) || player::isinlaststand(self)) {
    return;
  }

  points::doscoreevent(eventstring, undefined, points, undefined, victim, undefined, undefined, undefined, undefined, 1);
}

function function_4aa1d175b03e7bb2(value) {
  assert(isPlayer(self), "<dev string:x24>");
  self.point_scalar = value;
}