/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\zm\systems\zm_interaction.gsc
*************************************************/

#using script_2693dc72a65ba196;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zm_interaction;

function function_f575e8a9ce7d5b58() {
  return isDefined(self.var_a0de55e36be21b7a) && self.var_a0de55e36be21b7a Interactionholding::is_open(self);
}

function function_307c21197e0798d4(var_ed466fad37317edc, var_cd4667836c1fcc24) {
  if(!isDefined(self.var_a0de55e36be21b7a)) {
    self.var_a0de55e36be21b7a = Interactionholding::register();
  }

  if(!self.var_a0de55e36be21b7a Interactionholding::is_open(self)) {
    self.var_a0de55e36be21b7a Interactionholding::open(self);
  }

  function_45e51da251cd5e3a(0);

  if(!isDefined(var_ed466fad37317edc)) {
    var_ed466fad37317edc = &"";
  }

  self.var_a0de55e36be21b7a Interactionholding::function_900a06b5d5d6964f(self, var_ed466fad37317edc);

  if(!isDefined(var_cd4667836c1fcc24)) {
    var_cd4667836c1fcc24 = &"";
  }

  self.var_a0de55e36be21b7a Interactionholding::function_d2769dac1e096b1b(self, var_cd4667836c1fcc24);
}

function function_45e51da251cd5e3a(frac) {
  assert(isDefined(self.var_a0de55e36be21b7a), "<dev string:x24>");
  self notify(#"hash_b2c8a65bb4eb6893", frac);
  self.var_a0de55e36be21b7a Interactionholding::function_b754cc9be4272a5c(self, frac * 360);
}

function function_7c7ed762cd4d0333() {
  assert(isDefined(self.var_a0de55e36be21b7a), "<dev string:x24>");
  callback::remove(#"player_laststand", &function_31bdb221a1e771cb);
  function_45e51da251cd5e3a(0);
  waitframe();

  if(self.var_a0de55e36be21b7a Interactionholding::is_open(self)) {
    self.var_a0de55e36be21b7a Interactionholding::close(self);
  }
}

function function_df340931f1a0fe6e(hold_time, var_4eb7bbc8eb7cea79, radius, var_72e52350a5016ee6, var_7db86d9b3e6952c5, var_f0d87f75743a9881, var_68b32a8bafee7061) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"hash_38101be0adc9a0bf");
  self endon(#"blackhole_teleporting");

  if(var_68b32a8bafee7061) {
    self endon(var_68b32a8bafee7061);
  }

  var_7161dc5d09bfd375 = 0;
  start_time = gettime();
  result = 0;
  waitframe();

  if(!isDefined(hold_time)) {
    hold_time = 3;
  }

  if(!isDefined(self.var_83cebc8cbb76e120)) {
    self.var_83cebc8cbb76e120 = 0;
  }

  if(!isDefined(var_f0d87f75743a9881)) {
    var_f0d87f75743a9881 = 0;
  }

  if(var_72e52350a5016ee6) {
    if(var_f0d87f75743a9881) {
      if(!isDefined(self.var_6d238ed5f0bf5c99)) {
        self.var_6d238ed5f0bf5c99 = [];
      }

      if(isDefined(var_7db86d9b3e6952c5.var_83cebc8cbb76e120) && arraycontains(self.var_6d238ed5f0bf5c99, var_7db86d9b3e6952c5)) {
        self.var_83cebc8cbb76e120 = var_7db86d9b3e6952c5.var_83cebc8cbb76e120;
      } else {
        self.var_6d238ed5f0bf5c99[self.var_6d238ed5f0bf5c99.size] = var_7db86d9b3e6952c5;
        self.var_83cebc8cbb76e120 = 0;
      }
    } else if(self.var_79d4743aaada7261 != var_7db86d9b3e6952c5) {
      self notify(#"hash_e4dfcf56c4fe219d", self.var_83cebc8cbb76e120);
      self.var_83cebc8cbb76e120 = 0;
    }
  } else {
    self.var_83cebc8cbb76e120 = 0;
  }

  callback::add(#"player_laststand", &function_31bdb221a1e771cb);
  var_be1921f48fc3ec1 = self getcurrentusereloadconfig();
  var_b69d7072ddcca9ea = var_be1921f48fc3ec1 > 0;

  while(true) {
    if(isDefined(var_4eb7bbc8eb7cea79) && isDefined(radius)) {
      if(self useButtonPressed() && distance2d(self.origin, var_4eb7bbc8eb7cea79.origin) <= radius) {
        var_7161dc5d09bfd375 = utility::function_6f5d2e1f1ff70482(gettime() - start_time + self.var_83cebc8cbb76e120) / hold_time;

        if(var_7161dc5d09bfd375 <= 1) {
          if(self.inlaststand) {
            return;
          }

          iprintlnbold(var_7161dc5d09bfd375);

          function_45e51da251cd5e3a(var_7161dc5d09bfd375);
        } else {
          result = 1;
          break;
        }
      } else {
        result = 0;
        break;
      }
    } else if(self useButtonPressed() || var_b69d7072ddcca9ea) {
      var_7161dc5d09bfd375 = utility::function_6f5d2e1f1ff70482(gettime() - start_time + self.var_83cebc8cbb76e120) / hold_time;

      if(var_7161dc5d09bfd375 <= 1) {
        if(self.inlaststand) {
          return;
        }

        iprintlnbold(var_7161dc5d09bfd375);

        function_45e51da251cd5e3a(var_7161dc5d09bfd375);
      } else {
        result = 1;
        break;
      }
    } else {
      result = 0;
      break;
    }

    waitframe();
  }

  function_7c7ed762cd4d0333();
  wait 0.05;

  if(var_72e52350a5016ee6) {
    self.var_83cebc8cbb76e120 = self.var_83cebc8cbb76e120 + gettime() - start_time;
    self.var_79d4743aaada7261 = var_7db86d9b3e6952c5;

    if(isDefined(var_7db86d9b3e6952c5) && var_f0d87f75743a9881) {
      var_7db86d9b3e6952c5.var_83cebc8cbb76e120 = self.var_83cebc8cbb76e120;
    }
  }

  return result;
}

function function_31bdb221a1e771cb(params) {
  self notify(#"hash_38101be0adc9a0bf");
  function_7c7ed762cd4d0333();
}

function function_54d885543db575f3(player, var_7db86d9b3e6952c5) {
  if(isPlayer(player)) {
    player.var_83cebc8cbb76e120 = 0;
  } else {
    foreach(player in level.players) {
      if(isDefined(player.var_83cebc8cbb76e120)) {
        player.var_83cebc8cbb76e120 = 0;
      }
    }
  }

  if(isDefined(var_7db86d9b3e6952c5)) {
    var_7db86d9b3e6952c5.var_83cebc8cbb76e120 = 0;
  }
}