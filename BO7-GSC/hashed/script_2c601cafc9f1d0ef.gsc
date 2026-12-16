/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c601cafc9f1d0ef.gsc
**********************************************/

#using script_ac28d65e8605696;
#using script_e92a9717969a5cd;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\weapons;

#namespace namespace_13ebe86cd479035;

function private autoexec __init__system__() {
  system::register(#"hash_acd7975c0e1b203a", undefined, undefined, &post_main);
}

function post_main() {
  devgui_init();

  callback::add(#"hash_beea74f72e2a35fe", &on_init);
  callback::add(#"europa_activated", &function_c3ad7377964769a7);
}

function private on_init(params) {
  europa::function_f3455f197a2babfe("kazimir", self.aisettings.var_b76e214e68c0b349.var_d956767e63bda0d2);
  thread function_6885f0b949473cad();
  weapon = common_item::function_90c3e0c1fd55d6b6(%"hash_778ccf7c14af604f");
}

function function_c3ad7377964769a7(params) {
  self.europa.grenadeammo = self.aisettings.var_b76e214e68c0b349.var_1dda095119818f16;
}

function function_6a60d15d10bd5883(target) {
  self notify(#"hash_fb4c114c6993f831");
  self endon(#"hash_fb4c114c6993f831");
  level endon(#"game_ended");
  self endon(#"death");
  europa::function_47761cd429bc0244();
  targetpos = target.origin;
  settings = self.aisettings.var_b76e214e68c0b349;
  minrange = getdvarfloat(@ "hash_c9bc8a3f583d2405", settings.var_5085ffe48e09a0e0);
  maxrange = getdvarfloat(@ "hash_f37c5e4da0721527", settings.var_31ed65b81db4012e);
  dir = vectorNormalize(targetpos - self.origin);

  if(distancesquared(self.origin, targetpos) < minrange * minrange) {
    targetpos = self.origin + dir * minrange;
  } else if(distancesquared(self.origin, targetpos) > maxrange * maxrange) {
    targetpos = self.origin + dir * maxrange;
  }

  if(!europa::function_14052c16a2a5aeb(targetpos)) {
    return;
  }

  self.europa.var_d4412a6789c5f934 = 1;
  throwtime = 1.467;
  thread namespace_a68527531b15d998::play_scripted_anim("grenade_throw_short");
  thread namespace_a68527531b15d998::function_13ffc855fe31679f(target, throwtime);
  var_3724d8640f76fb68 = self gettagorigin("tag_accessory_left", 1);
  vecto = targetpos - self.origin;
  var_24824b9b3a3445f2 = self.origin + vecto * 0.5;
  dis = length(vecto);
  var_7168049c2df053c3 = var_24824b9b3a3445f2 + (0, 0, dis * 0.3);
  var_aa8faf732c69e255 = vectorNormalize(var_7168049c2df053c3 - self.origin);
  var_2879ed06f64b22e5 = dis * settings.var_babfbb202da0161b;
  thread europa::play_vo("kazimir");
  wait 0.3;
  bundle = equipment_mp::getequipmentbundlefromweaponname(self.grenadeweapon.basename);
  model = utility::spawn_model(bundle.model);
  model linkTo(self, "tag_accessory_left", (0, 0, 0), (0, 0, 0));
  wait throwtime;
  model unlink();
  model delete();
  grenade = magicgrenademanual(self.grenadeweapon, var_3724d8640f76fb68, var_aa8faf732c69e255 * var_2879ed06f64b22e5);
  grenade.owner = self;
  self notify(#"grenade_fire", grenade, self.grenadeweapon, 0, self);

  if(self.europa.grenadeammo > 0) {
    self.europa.grenadeammo--;
  }

  self.europa.var_d4412a6789c5f934 = 0;
  self notify(#"hash_31e53c779f17ca7f");
  grenade thread function_89d5d27e18461c0f();
  return 1;
}

function private function_89d5d27e18461c0f() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"vortex_implode");
  settings = self.owner.aisettings.var_b76e214e68c0b349;

  while(true) {
    enemies = utility::callsharedfunc(#"zombie", #"hash_7a31792e034a0033");

    if(self.var_be3ddb862deb0056 && enemies && enemies.size <= settings.var_826b4b3342bb784b) {
      utility::callsharedfunc(#"blackhole_bomb", #"end_vortex");
      break;
    }

    wait 0.5;
  }
}

function private function_6885f0b949473cad() {
  self notify(#"hash_bc82661459afa181");
  self endon(#"hash_bc82661459afa181");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"grenade_fire", grenade, objweapon, tickpercent, originalowner);
    weapons::grenadeinitialize(grenade, objweapon, tickpercent, originalowner);
    weapons::grenadeused(grenade);
    europa::function_e746cae7b301ec8f("kazimir");
    europa::function_e746cae7b301ec8f("skill_common");
  }
}

function function_4189b8455e9d7cd0(taskid) {
  if(getdvarint(@ "hash_5505e9a27eb11977")) {
    return anim.failure;
  }

  if(self.europa.grenadeammo <= 0) {
    return anim.failure;
  }

  if(!self.enemy) {
    return anim.failure;
  }

  if(europa::function_530565df45250d79()) {
    return anim.failure;
  }

  if(europa::function_77fe61b379db2fef("kazimir") || europa::function_77fe61b379db2fef("skill_common")) {
    return anim.failure;
  }

  settings = self.aisettings.var_b76e214e68c0b349;
  enemies = utility::callsharedfunc(#"zombie", #"hash_7a31792e034a0033");

  if(enemies) {
    if(enemies.size <= settings.var_fc3b933b47d6d2d7) {
      return anim.failure;
    }
  }

  targets = getaiarrayinradius(self.origin, settings.var_31ed65b81db4012e);
  enemycount = 0;
  distancesq = settings.var_5085ffe48e09a0e0 * settings.var_5085ffe48e09a0e0;
  var_135bd0da57468bfa = -1;

  foreach(target in targets) {
    if(target.team == self.team || !isalive(target) || !target val::get("damage") || !europa::function_14052c16a2a5aeb(target.origin)) {
      continue;
    }

    enemycount++;

    if(distancesquared(self.origin, target.origin) > distancesq) {
      var_3052f02e0351fe19 = distancesquared(self.enemy.origin, target.origin);

      if(var_135bd0da57468bfa == -1 || var_3052f02e0351fe19 < var_135bd0da57468bfa) {
        var_b5b2510ac3d4f4af = target;
      }
    }
  }

  if(!var_b5b2510ac3d4f4af) {
    return anim.failure;
  }

  var_d321f07da41f6f00 = settings.var_d321f07da41f6f00 ?? 5;
  var_d5c161c5e814d9f8 = enemycount > var_d321f07da41f6f00;
  self.var_ea5190c6b9f30f19 = var_d5c161c5e814d9f8;
  self.throwgrenadeatenemyasap = var_d5c161c5e814d9f8;
  self.var_8dbc0d889bc68af5 = var_b5b2510ac3d4f4af;
  return var_d5c161c5e814d9f8 ? anim.success : anim.failure;
}

function function_45d996706418d7f9(taskid) {
  thread function_6a60d15d10bd5883(self.var_8dbc0d889bc68af5);
  return anim.success;
}

function function_2c928847aab649ee(taskid) {
  if(!self.europa.var_d4412a6789c5f934) {
    if(self.europa.var_e574102196c3742f) {
      return anim.success;
    } else {
      return anim.failure;
    }
  }

  return anim.running;
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x4b>", &function_55a9daeb59fceac6);
  devgui::function_77df7fe7dd273e10();
}

function function_55a9daeb59fceac6() {
  tgt = level.europa.enemy ?? level.player;

  if(tgt) {
    level.europa thread function_6a60d15d10bd5883(tgt);
  }
}

# /