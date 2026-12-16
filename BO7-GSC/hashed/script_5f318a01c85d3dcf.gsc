/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f318a01c85d3dcf.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\mp\utility\player;

#namespace specialty_enemy_ads_awareness;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_enemy_ads_awareness", &function_7e3b4c09ceae411, &function_df1bcd09d983f932, [], &function_27e82ae3479d5013);
  }
}

function function_7e3b4c09ceae411() {
  if(!arraycontains(level.var_686a654fd0e67211, self)) {
    level.var_686a654fd0e67211[level.var_686a654fd0e67211.size] = self;
  }
}

function function_df1bcd09d983f932() {
  if(arraycontains(level.var_686a654fd0e67211, self)) {
    level.var_686a654fd0e67211 = arrayremove(level.var_686a654fd0e67211, self);
  }

  self notify(#"hash_f0f87689f99e4826");
  self setclientomnvar("ui_edge_glow", 0);
  self.var_a092fe8c52d848ba = undefined;
}

function function_27e82ae3479d5013() {
  level.var_686a654fd0e67211 = [];
  thread function_292f0ed5b36e3323();
}

function function_292f0ed5b36e3323() {
  level endon(#"game_ended");

  while(true) {
    foreach(player in level.var_686a654fd0e67211) {
      if(!isDefined(player)) {
        continue;
      }

      player function_ccae2c16772427f7();
    }

    waitframe();
  }
}

function function_ccae2c16772427f7() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_f0f87689f99e4826");
  var_2762c09bfb4abecf = 0;
  var_617571e1319b4db4 = self getplayerssightingme();

  if(var_617571e1319b4db4.size > 0) {
    foreach(var_cda0080a6c762548 in var_617571e1319b4db4) {
      if(!isDefined(var_cda0080a6c762548) || var_cda0080a6c762548.var_36a00ee4342585a9) {
        continue;
      }

      if(var_cda0080a6c762548.team != self.team && var_cda0080a6c762548 player::isplayerads()) {
        playerdistance = distance(var_cda0080a6c762548.origin, self.origin);
        startpos = var_cda0080a6c762548 getEye();
        endpos = startpos + anglesToForward(var_cda0080a6c762548 getplayerangles()) * (playerdistance + 100);
        spherecenter = self.origin + (0, 0, 35);
        sphereradius = 40;

        if(math::segmentvssphere(startpos, endpos, spherecenter, sphereradius)) {
          rtrace = trace::ray_trace(startpos, endpos, [var_cda0080a6c762548]);

          if(rtrace["entity"] == self) {
            var_2762c09bfb4abecf = 1;
            self.var_7c63335769f9511f[var_cda0080a6c762548 getentitynumber()] = gettime();
            break;
          }
        }
      }
    }
  }

  omnvarval = 0;

  if(var_2762c09bfb4abecf) {
    omnvarval = 237;
  }

  self setclientomnvar("ui_edge_glow", omnvarval);
  self.var_a092fe8c52d848ba = var_2762c09bfb4abecf;
}