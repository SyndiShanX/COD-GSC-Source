/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_338ec3ea121b70eb.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_159e69834267c720;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_1c638c54a5ece5f7;
#using script_2cd07641bf71242a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_5fbb037f63a7a8a1;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_74153a8beab672ef;

function private function_12f8d2f18225b37d() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["spawn_portal"] = "spawn_portal";
  level.scr_anim[self.animname]["ejection"] = "ejection";
  namespace_fa9d8e53d222e3e5::function_b3d11f85f69caa0b();
  namespace_e60d35adb067df4c::function_1a271bc94d1bf3be();
  namespace_e60d35adb067df4c::function_40dbc87214673ab();
}

function function_cdb80ad3ac21b02a(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_12f8d2f18225b37d);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_fa9d8e53d222e3e5::function_ee2521196e492b54();
  namespace_e60d35adb067df4c::function_a887d53ac5484b73();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  namespace_b82486f9cd0a65e8::function_3d8cd69a5c5394a0(300);
  thread namespace_a50d654301397324::wander_listener();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function function_78cd6de62f87cb3a() {
  if(!zombie_stun::is_stunned() && !self isintraverse() && isalive(self) && val::get("special_pain")) {
    asm::function_7256f5ba459c840b("special_pain_in");
  }
}

function function_f4c760c077b38754(asmname, statename, params) {
  return istrue(self.var_197f810fa9e5a5b0);
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function function_10c4075b75a23233(asmname, statename, tostatename, params) {
  if(isDefined(self.enemy)) {
    self function_ba5334b674dfb9d0(distance(self.enemy.origin, self.origin));
  }

  var_5f82075228416ec5 = self gettagorigin("j_mid_le_1", 1);
  var_8dbbe684326d0226 = anglesToForward(self.angles);
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  foreach(ent in getplayersandaiarrayinradius(var_5f82075228416ec5, 200)) {
    if(self == ent) {
      continue;
    }

    is_player = isPlayer(ent);

    if(is_player && arraycontains(self.var_d36aa86b03c660a0, ent)) {
      continue;
    }

    half_size = ent getboundshalfsize();
    var_f06c3d8143b76949 = ent.origin + (0, 0, half_size[2] * 2);
    var_b3f17b785b06eccf = function_714341c51423832d(ent.origin, var_f06c3d8143b76949, var_5f82075228416ec5);

    if(var_b3f17b785b06eccf < squared(20)) {
      if(is_player) {
        self.var_d36aa86b03c660a0[self.var_d36aa86b03c660a0.size] = ent;

        if(settings.var_aa768b7cb074de54 > 0) {
          if(settings.var_f7aab855a6ca2dbc > 0) {
            var_23ddb31f5260dafb = vectorcross(var_8dbbe684326d0226, (0, 0, 1));
            knockback_direction = rotatepointaroundvector(var_23ddb31f5260dafb, var_8dbbe684326d0226, settings.var_f7aab855a6ca2dbc);
            var_d3727c0cb806dee = 1;
          } else {
            knockback_direction = var_8dbbe684326d0226;
            var_d3727c0cb806dee = 0;
          }

          ent knockback(knockback_direction, settings.var_aa768b7cb074de54, var_d3727c0cb806dee);
        }

        if(settings.var_3d70017645d2e857 > 0 && settings.var_d9087f26dc45861f > 0) {
          ent earthquakeforplayer(settings.var_3d70017645d2e857, settings.var_d9087f26dc45861f, ent.origin, 1000);
          ent playRumbleOnEntity(settings.var_3d70017645d2e857 > 0.5 ? "heavy_1s" : "light_1s");
        }

        if(settings.rocketpunchdamage > 0) {
          var_37649023d9e630d7 = settings.rocketpunchdamage;

          if(isDefined(self.var_fe048a2106d8ef00[#"rocket_punch"])) {
            var_37649023d9e630d7 *= self.var_fe048a2106d8ef00[#"rocket_punch"];
          }

          ent dodamage(var_37649023d9e630d7, var_5f82075228416ec5, self, self, "MOD_MELEE", self.weapon);
        }

        continue;
      }

      if((!isDefined(ent.aicategory) || ent.aicategory == "normal") && !ent zombie_knockdown::function_19d6107cb6bdff5c()) {
        ent zombie_knockdown::function_6fc167d4a3590991(var_5f82075228416ec5);
      }
    }
  }

  return false;
}