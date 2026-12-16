/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5268c2e3f7d199af.gsc
**********************************************/

#using scripts\mp\common\weapons\underbarrel.gsc;
#using script_4f9ce8d249a99f4a;
#using script_734dce84c468439b;
#using scripts\common\ai;
#using scripts\common\utility;
#using scripts\mp\weapons;

#namespace namespace_398b10acf80508b1;

function autoexec function_db0c4590c7ea28d6() {
  underbarrel::function_ad8d55243cf37b5b("specialty_ub_crossbow", &function_266a4fc1520a6ecb);
}

function function_266a4fc1520a6ecb(glgrenade, isgl, objweapon) {
  self endon(#"disconnect");
  glgrenade endon(#"death");
  stuckdata = spawnStruct();
  childthread function_d164551305416c10(glgrenade, stuckdata);
  glgrenade waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);
  waittillframeend();
  self notify(#"hash_fc421c521b974080");
  glgrenade hide();
  stuckposition = position - normal;
  grenade = weapon::_launchgrenade("t10_ub_crossbow_explosive_bolt_mp", stuckposition, (0, 0, 0));
  weapons::grenadeinitialize(grenade, makeweapon("t10_ub_crossbow_explosive_bolt_mp"));
  grenade.angles = glgrenade.angles;
  grenade.glgrenadeparent = objweapon;
  grenade.var_84944d70bd5e9c2d = 1;
  grenade.stuckdata = stuckdata;

  if(isDefined(stuckto)) {
    if(isPlayer(stuckto) || isagent(stuckto)) {
      if(stuckto player::isreallyalive()) {
        if(isPlayer(stuckto)) {
          weapons::grenadestuckto(grenade, stuckto, 1);
        }

        if(isDefined(stuckpart)) {
          grenade linkTo(stuckto, stuckpart);
        } else {
          grenade linkTo(stuckto, "j_spine4");
        }
      }

      if(isDefined(level.battlechatter) && isagent(stuckto)) {
        addbattlechatternotify(stuckto, undefined, "semtex_stuck");
      }

      if(isagent(stuckto) && !stuckto.var_2f7b28254901f8d6) {
        if(!isDefined(stuckto.var_f424a6135c1dd01f)) {
          stuckto.var_f424a6135c1dd01f = [];
        } else {
          stuckto.var_f424a6135c1dd01f = function_46f9072493651dc9(stuckto.var_f424a6135c1dd01f);
        }

        stuckto.var_f424a6135c1dd01f[stuckto.var_f424a6135c1dd01f.size] = grenade;
        assert(stuckto.health > 0, "<dev string:x24>");
        ai::function_9b5d55d642edff87(grenade, stuckto);
      }
    } else if(isDefined(stuckpart) && stuckto.model != "" && stuckpart != "scriptbrushmodeldummy" && stuckto.classname != "script_brushmodel") {
      grenade linkTo(stuckto, stuckpart);
    } else {
      grenade linkTo(stuckto);
    }

    grenade.stuckdata.stuckto = stuckto;
    grenade thread function_299398447facbe9a(stuckto);
  } else {
    staticlink = utility::spawn_script_origin(stuckposition, normal);
    grenade linkTo(staticlink);
    staticlink thread utility::function_439f7faeb95d2028(3);
  }

  grenade thread function_ce90360a1ed974ba();
  grenade thread function_b03adef181897f38();

  if(grenade isscriptable() && grenade getscriptableparthasstate("state", "warning")) {
    grenade setscriptablepartstate("state", "warning");
  }

  utility::function_969f9f5596dba07a(grenade, &function_9103a94f2840a06);
  glgrenade delete();
}

function private function_9103a94f2840a06() {
  self delete();
}

function private function_d164551305416c10(glgrenade, stuckdata) {
  self endon(#"hash_fc421c521b974080");
  glgrenade waittill(#"hash_c167e145cfc24a47", var_e36555dded012686);
  stuckdata.var_4ca36b89aa230d40 = var_e36555dded012686;
}

function private function_ce90360a1ed974ba() {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");
  self waittill(#"hash_3d838154ca19d458");

  if(self islinked()) {
    self unlink();
  }
}

function private function_299398447facbe9a(stuckto) {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");

  while(isDefined(stuckto)) {
    waitframe();
  }

  self notify(#"hash_3d838154ca19d458");
}

function private function_b03adef181897f38() {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");

  if(isDefined(self.stuckdata) && isDefined(self.stuckdata.var_4ca36b89aa230d40) && self.stuckdata.var_4ca36b89aa230d40 scriptableisdoor()) {
    var_5e216732175e8f7d = self.stuckdata.var_4ca36b89aa230d40 scriptabledoorangle();

    while(true) {
      wait 0.1;

      if(!isDefined(self.stuckdata.var_4ca36b89aa230d40)) {
        break;
      }

      doordegrees = self.stuckdata.var_4ca36b89aa230d40 scriptabledoorangle();

      if(doordegrees != var_5e216732175e8f7d) {
        break;
      }
    }

    self notify(#"hash_3d838154ca19d458");
  }
}