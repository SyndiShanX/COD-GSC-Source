/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_fb7329659c768f6.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;

#namespace namespace_eef853ad4be91b48;

function init() {
  level.var_16b97e459c9b33b2 = createentitytypemask(["etype_ai", "etype_scriptmover"]);
  level callback::add("killed_body_cloned", &function_7054cbfc2446423c);
  level thread function_13778446559ef08f();
}

function function_e3d2dc1ba03e14e3() {
  self.ztron.var_75857b8238aacff2 = [];
  self.ztron.var_9875ad7305e5384e = undefined;

  if(!isbot(self) && getdvarint(@ "hash_f1b6a73da4c16959", 0)) {
    logstring("<dev string:x24>" + self.name);
  }

  self.ztron.var_4546033d5cbbc00b = {};
  self.ztron.var_4546033d5cbbc00b.var_87b3453045339a3c = [];
  self.ztron.var_4546033d5cbbc00b.var_a8836183392e24d4 = [];
  self.ztron.var_4546033d5cbbc00b.typearray = [];
  self.ztron.var_4546033d5cbbc00b.statearray = [];
  self.ztron.var_4546033d5cbbc00b.var_7df936f73704be24 = [];

  for(i = 0; i < 40; i++) {
    var_d7846182bcf8d1d1 = spawnStruct();
    var_d7846182bcf8d1d1.index = i + 1;
    var_d7846182bcf8d1d1.inuse = 0;
    var_d7846182bcf8d1d1.targetentity = undefined;
    var_d7846182bcf8d1d1.var_72b67234703905c = 0;
    var_d7846182bcf8d1d1.state = 0;
    var_d7846182bcf8d1d1.var_dd450b05ffe139f7 = -1;
    var_d7846182bcf8d1d1.type = 0;
    function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_entity_num_", -1);
    function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_percent_", 0);
    function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_state_", 0);
    function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_corpse_entity_num_", -1);
    function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_type_", 0);
    self.ztron.var_75857b8238aacff2[self.ztron.var_75857b8238aacff2.size] = var_d7846182bcf8d1d1;
  }

  thread function_839ccc6864f6de35();
  thread function_20005c77e96e4bae();
}

function function_7054cbfc2446423c(params) {
  foreach(player in level.players) {
    foreach(var_d7846182bcf8d1d1 in player.ztron.var_75857b8238aacff2) {
      if(var_d7846182bcf8d1d1.targetentity == self) {
        corpse = zombie_utils::function_4e99fb1239980783(params);

        if(isDefined(corpse)) {
          var_dd450b05ffe139f7 = corpse getentitynumber();
          player function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_corpse_entity_num_", var_dd450b05ffe139f7);
          var_d7846182bcf8d1d1.var_dd450b05ffe139f7 = var_dd450b05ffe139f7;
        }

        player thread function_de22954f6b8e1914(var_d7846182bcf8d1d1.index, var_d7846182bcf8d1d1);
      }
    }
  }
}

function function_9388be3599d2c7a9(corpse) {
  foreach(player in level.players) {
    foreach(var_d7846182bcf8d1d1 in player.ztron.var_75857b8238aacff2) {
      if(var_d7846182bcf8d1d1.targetentity == self) {
        if(isDefined(corpse)) {
          var_dd450b05ffe139f7 = corpse getentitynumber();
          player function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_corpse_entity_num_", var_dd450b05ffe139f7);
          var_d7846182bcf8d1d1.var_dd450b05ffe139f7 = var_dd450b05ffe139f7;
        }

        player thread function_de22954f6b8e1914(var_d7846182bcf8d1d1.index, var_d7846182bcf8d1d1);
      }
    }
  }
}

function function_20005c77e96e4bae() {
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");

  while(true) {
    if(self.sessionstate != "playing") {
      waitframe();
      continue;
    }

    var_34b6c0a10624c4a5 = 0;

    foreach(var_d7846182bcf8d1d1 in self.ztron.var_75857b8238aacff2) {
      if(var_d7846182bcf8d1d1.inuse) {
        var_9c259d56bebd12bc = var_d7846182bcf8d1d1.var_72b67234703905c;

        if(isDefined(var_d7846182bcf8d1d1.targetentity) && !isPlayer(var_d7846182bcf8d1d1.targetentity)) {
          distance = distance(self.origin, var_d7846182bcf8d1d1.targetentity.origin);

          if(distance > 1000 || var_d7846182bcf8d1d1.targetentity.var_84ad1d867b318609) {
            thread function_de22954f6b8e1914(var_d7846182bcf8d1d1.index, var_d7846182bcf8d1d1);
          } else {
            if(isDefined(var_d7846182bcf8d1d1.targetentity.var_7f36f7ec71efe8b1)) {
              var_d7846182bcf8d1d1.var_72b67234703905c = int(var_d7846182bcf8d1d1.targetentity.var_cce7c67ea2da8902 / var_d7846182bcf8d1d1.targetentity.var_d165d33ad4f00e17 * 10000);
            } else if(var_d7846182bcf8d1d1.targetentity.health == 0) {
              var_d7846182bcf8d1d1.var_72b67234703905c = 0;
            } else {
              var_d7846182bcf8d1d1.var_72b67234703905c = int(var_d7846182bcf8d1d1.targetentity.health / var_d7846182bcf8d1d1.targetentity.maxhealth * 10000);
            }

            if(var_d7846182bcf8d1d1.var_72b67234703905c == 0) {
              thread function_de22954f6b8e1914(var_d7846182bcf8d1d1.index, var_d7846182bcf8d1d1);
            }

            var_d7846182bcf8d1d1.var_72b67234703905c = int(max(var_d7846182bcf8d1d1.var_72b67234703905c, 0));

            if(var_9c259d56bebd12bc != var_d7846182bcf8d1d1.var_72b67234703905c) {
              function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_percent_", var_d7846182bcf8d1d1.var_72b67234703905c);
            }
          }
        } else if(isPlayer(var_d7846182bcf8d1d1.targetentity)) {
          if(isDefined(var_d7846182bcf8d1d1.targetentity.var_7f36f7ec71efe8b1)) {
            var_d7846182bcf8d1d1.var_72b67234703905c = int(var_d7846182bcf8d1d1.targetentity.var_cce7c67ea2da8902 / var_d7846182bcf8d1d1.targetentity.var_d165d33ad4f00e17 * 10000);
          } else if(var_d7846182bcf8d1d1.targetentity.health == 0) {
            var_d7846182bcf8d1d1.var_72b67234703905c = 0;
          } else {
            var_d7846182bcf8d1d1.var_72b67234703905c = int(var_d7846182bcf8d1d1.targetentity.health / var_d7846182bcf8d1d1.targetentity.maxhealth * 10000);
          }

          var_d7846182bcf8d1d1.var_72b67234703905c = int(max(var_d7846182bcf8d1d1.var_72b67234703905c, 0));

          if(var_9c259d56bebd12bc != var_d7846182bcf8d1d1.var_72b67234703905c) {
            function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_percent_", var_d7846182bcf8d1d1.var_72b67234703905c);
          }

          if(var_d7846182bcf8d1d1.targetentity == self) {
            if(var_d7846182bcf8d1d1.targetentity.inlaststand) {
              if(!var_d7846182bcf8d1d1.targetentity.var_b0293dea30f2b97e) {
                var_d7846182bcf8d1d1.targetentity.var_b0293dea30f2b97e = var_d7846182bcf8d1d1.targetentity.inlaststand;
                function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_state_", 3);
                var_d7846182bcf8d1d1.state = 3;
              }
            } else {
              if(var_d7846182bcf8d1d1.targetentity.var_b0293dea30f2b97e) {
                var_d7846182bcf8d1d1.targetentity.var_b0293dea30f2b97e = undefined;
                function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_state_", 2);
                var_d7846182bcf8d1d1.state = 2;
              }

              if(var_d7846182bcf8d1d1.targetentity.ztron.vehicle) {
                if(!var_d7846182bcf8d1d1.targetentity.var_c39a28d0f54f8132) {
                  var_d7846182bcf8d1d1.targetentity.var_c39a28d0f54f8132 = 1;
                  function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_state_", 0);
                  var_d7846182bcf8d1d1.state = 0;
                }
              } else if(var_d7846182bcf8d1d1.targetentity.var_c39a28d0f54f8132) {
                var_d7846182bcf8d1d1.targetentity.var_c39a28d0f54f8132 = undefined;
                function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_state_", 2);
                var_d7846182bcf8d1d1.state = 2;
              }
            }
          } else if(!var_d7846182bcf8d1d1.targetentity.inlaststand) {
            thread function_de22954f6b8e1914(var_d7846182bcf8d1d1.index, var_d7846182bcf8d1d1, 1);
          }
        } else {
          thread function_de22954f6b8e1914(var_d7846182bcf8d1d1.index, var_d7846182bcf8d1d1, 1);
        }

        continue;
      }

      var_34b6c0a10624c4a5 = 1;
    }

    waitframe();

    if(var_34b6c0a10624c4a5) {
      foreach(player in level.players) {
        if(player == self) {
          continue;
        }

        if(player.inlaststand) {
          var_e131ab8e9c69c28b = function_4c96228ea5774dd2(player);

          if(var_e131ab8e9c69c28b) {
            continue;
          }

          var_d7846182bcf8d1d1 = function_5ef67c8ef04d1dc();

          if(!isDefined(var_d7846182bcf8d1d1)) {
            break;
          }

          function_aa973380aea575e0(var_d7846182bcf8d1d1, player, 3);
        }
      }

      var_7fdb3d6b269c1829 = getentitiesinradiusfrompartitiongrid(self.origin, 1000, level.var_16b97e459c9b33b2, [self]);

      foreach(ent in var_7fdb3d6b269c1829) {
        if(!ent.var_63c94fe1b2260b34) {
          continue;
        }

        var_e131ab8e9c69c28b = function_4c96228ea5774dd2(ent);

        if(var_e131ab8e9c69c28b) {
          continue;
        }

        var_d7846182bcf8d1d1 = function_5ef67c8ef04d1dc();

        if(!isDefined(var_d7846182bcf8d1d1)) {
          break;
        }

        var_f861270ec3e5e54a = 1;

        if(ent.var_36dfdbd7ab796f0f) {
          var_f861270ec3e5e54a = ent.var_36dfdbd7ab796f0f;
        }

        function_aa973380aea575e0(var_d7846182bcf8d1d1, ent, var_f861270ec3e5e54a);
      }
    }
  }
}

function function_839ccc6864f6de35() {
  self endon(#"disconnect");

  while(true) {
    self.ztron.var_4546033d5cbbc00b.var_87b3453045339a3c = function_a2d84ae974b76edc(self.ztron.var_4546033d5cbbc00b.var_87b3453045339a3c, "ui_ztron_health_bar_entity_num_");
    self.ztron.var_4546033d5cbbc00b.var_a8836183392e24d4 = function_a2d84ae974b76edc(self.ztron.var_4546033d5cbbc00b.var_a8836183392e24d4, "ui_ztron_health_bar_corpse_entity_num_");
    self.ztron.var_4546033d5cbbc00b.typearray = function_a2d84ae974b76edc(self.ztron.var_4546033d5cbbc00b.typearray, "ui_ztron_health_bar_type_");
    self.ztron.var_4546033d5cbbc00b.statearray = function_a2d84ae974b76edc(self.ztron.var_4546033d5cbbc00b.statearray, "ui_ztron_health_bar_state_");
    self.ztron.var_4546033d5cbbc00b.var_7df936f73704be24 = function_a2d84ae974b76edc(self.ztron.var_4546033d5cbbc00b.var_7df936f73704be24, "ui_ztron_health_bar_percent_");
    waitframe();
  }
}

function function_a2d84ae974b76edc(array, omnvarname) {
  if(!self isconnected()) {
    return array;
  }

  var_548878713ac37a09 = [];

  for(i = 0; i < 5; i++) {
    if(i >= array.size) {
      break;
    }

    _info = array[i];
    var_8f03b58983fedc00 = i + 1;
    var_7a817348b08335f = omnvarname + var_8f03b58983fedc00;
    var_da2d39ec3e03f885 = self getclientomnvar(var_7a817348b08335f);
    var_444830535c8fa86b = int(mod(mod(var_da2d39ec3e03f885, 10) + 1, 10));
    var_444830535c8fa86b = (var_444830535c8fa86b + 10) % 10;
    var_97ce77173c9068ab = _info.value * 1000 + _info.index * 10 + var_444830535c8fa86b;

    if(!isbot(self) && getdvarint(@ "hash_f1b6a73da4c16959", 0)) {
      logstring("<dev string:x58>" + self.name + "<dev string:x87>" + var_7a817348b08335f + "<dev string:x95>" + var_97ce77173c9068ab + "<dev string:xa4>" + _info.value + "<dev string:xb2>" + _info.index + "<dev string:xc0>" + var_444830535c8fa86b + "<dev string:xd5>" + var_da2d39ec3e03f885);
    }

    self setclientomnvar(var_7a817348b08335f, var_97ce77173c9068ab);
    var_548878713ac37a09[var_548878713ac37a09.size] = _info;
  }

  array = arrayremove(array, var_548878713ac37a09);
  return array;
}

function function_381204d14efffd6f() {
  foreach(var_d7846182bcf8d1d1 in self.ztron.var_75857b8238aacff2) {
    if(var_d7846182bcf8d1d1.inuse) {
      function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_entity_num_", var_d7846182bcf8d1d1.targetentity getentitynumber());
      function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_percent_", var_d7846182bcf8d1d1.var_72b67234703905c);
      function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_state_", var_d7846182bcf8d1d1.state);
      function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_corpse_entity_num_", var_d7846182bcf8d1d1.var_dd450b05ffe139f7);
      function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_type_", var_d7846182bcf8d1d1.type);
    }
  }
}

function function_4c96228ea5774dd2(targetent) {
  var_e131ab8e9c69c28b = 0;

  foreach(var_d7846182bcf8d1d1 in self.ztron.var_75857b8238aacff2) {
    if(var_d7846182bcf8d1d1.inuse && var_d7846182bcf8d1d1.targetentity == targetent) {
      var_e131ab8e9c69c28b = 1;
      break;
    }
  }

  return var_e131ab8e9c69c28b;
}

function function_5ef67c8ef04d1dc() {
  foreach(var_d7846182bcf8d1d1 in self.ztron.var_75857b8238aacff2) {
    if(var_d7846182bcf8d1d1.inuse == 0) {
      return var_d7846182bcf8d1d1;
    }
  }
}

function function_de22954f6b8e1914(index, var_d7846182bcf8d1d1, immediately = 0) {
  self endon(#"disconnect");
  var_d7846182bcf8d1d1.targetentity = undefined;
  var_d7846182bcf8d1d1.var_72b67234703905c = 0;
  var_d7846182bcf8d1d1.state = 0;
  var_d7846182bcf8d1d1.var_dd450b05ffe139f7 = -1;
  var_d7846182bcf8d1d1.type = 0;
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_percent_", 0);

  if(!isbot(self) && getdvarint(@ "hash_f1b6a73da4c16959", 0)) {
    logstring("<dev string:xe5>" + self.name + "<dev string:x119>" + index);
  }

  if(!immediately) {
    wait 4;
  }

  if(!isbot(self) && getdvarint(@ "hash_f1b6a73da4c16959", 0)) {
    logstring("<dev string:x121>" + self.name + "<dev string:x119>" + index);
  }

  if(self.ztron.var_9875ad7305e5384e == var_d7846182bcf8d1d1) {
    self.ztron.var_9875ad7305e5384e = undefined;
  }

  function_934fa6a7581740c1(index, "ui_ztron_health_bar_entity_num_", -1);
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_state_", 0);
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_type_", 0);
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_corpse_entity_num_", -1);
  wait 0.1;
  var_d7846182bcf8d1d1.inuse = 0;
}

function function_aa973380aea575e0(var_d7846182bcf8d1d1, targetentity, state) {
  var_d7846182bcf8d1d1.targetentity = targetentity;

  if(targetentity.var_7f36f7ec71efe8b1) {
    var_d7846182bcf8d1d1.var_72b67234703905c = int(targetentity.var_cce7c67ea2da8902 / targetentity.var_d165d33ad4f00e17 * 10000);
  } else {
    var_d7846182bcf8d1d1.var_72b67234703905c = int(targetentity.health / targetentity.maxhealth * 10000);
  }

  var_d7846182bcf8d1d1.var_72b67234703905c = int(max(var_d7846182bcf8d1d1.var_72b67234703905c, 0));
  var_d7846182bcf8d1d1.inuse = 1;
  targetentity.var_b0293dea30f2b97e = undefined;
  var_f861270ec3e5e54a = 1;

  if(isDefined(state)) {
    var_f861270ec3e5e54a = state;
  }

  if(!isbot(self) && getdvarint(@ "hash_f1b6a73da4c16959", 0)) {
    logstring("<dev string:x155>" + self.name + "<dev string:x119>" + var_d7846182bcf8d1d1.index + "<dev string:x184>" + targetentity getentitynumber() + "<dev string:x194>" + var_d7846182bcf8d1d1.var_72b67234703905c);
  }

  function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_entity_num_", targetentity getentitynumber());
  function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_percent_", var_d7846182bcf8d1d1.var_72b67234703905c);
  function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_state_", var_f861270ec3e5e54a);
  var_d7846182bcf8d1d1.state = var_f861270ec3e5e54a;
  type = 0;

  if(isDefined(targetentity.var_818c06f9a89fb0ba)) {
    type = targetentity.var_818c06f9a89fb0ba;
  }

  function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_type_", type);
  var_d7846182bcf8d1d1.type = type;
}

function function_934fa6a7581740c1(index, omnvarname, value) {
  if(omnvarname == "ui_ztron_health_bar_entity_num_") {
    self.ztron.var_4546033d5cbbc00b.var_87b3453045339a3c = function_93250914575761f1(self.ztron.var_4546033d5cbbc00b.var_87b3453045339a3c, index, omnvarname, value);
    return;
  }

  if(omnvarname == "ui_ztron_health_bar_percent_") {
    self.ztron.var_4546033d5cbbc00b.var_7df936f73704be24 = function_93250914575761f1(self.ztron.var_4546033d5cbbc00b.var_7df936f73704be24, index, omnvarname, value);
    return;
  }

  if(omnvarname == "ui_ztron_health_bar_state_") {
    self.ztron.var_4546033d5cbbc00b.statearray = function_93250914575761f1(self.ztron.var_4546033d5cbbc00b.statearray, index, omnvarname, value);
    return;
  }

  if(omnvarname == "ui_ztron_health_bar_corpse_entity_num_") {
    self.ztron.var_4546033d5cbbc00b.var_a8836183392e24d4 = function_93250914575761f1(self.ztron.var_4546033d5cbbc00b.var_a8836183392e24d4, index, omnvarname, value);
    return;
  }

  if(omnvarname == "ui_ztron_health_bar_type_") {
    self.ztron.var_4546033d5cbbc00b.typearray = function_93250914575761f1(self.ztron.var_4546033d5cbbc00b.typearray, index, omnvarname, value);
  }
}

function function_93250914575761f1(array, index, omnvarname, value) {
  var_c8407d76a0b8cc0 = 0;

  foreach(_info in array) {
    if(_info.index == index) {
      _info.value = value;
      var_c8407d76a0b8cc0 = 1;
    }
  }

  if(!var_c8407d76a0b8cc0) {
    _info = {};
    _info.index = index;
    _info.omnvarname = omnvarname;
    _info.value = value;
    array[array.size] = _info;
  }

  return array;
}

function function_1ebb7cfeb9967ff6() {
  if(isDefined(self.ztron.var_9875ad7305e5384e)) {
    return;
  }

  var_d7846182bcf8d1d1 = function_5ef67c8ef04d1dc();

  if(!isDefined(var_d7846182bcf8d1d1)) {
    if(!isbot(self) && getdvarint(@ "hash_f1b6a73da4c16959", 0)) {
      logstring("<dev string:x1a3>" + self.name);
    }

    return;
  }

  self.ztron.var_9875ad7305e5384e = var_d7846182bcf8d1d1;
  function_aa973380aea575e0(var_d7846182bcf8d1d1, self, 2);
}

function function_4e0e7c982c895f29() {
  if(!isDefined(self.ztron.var_9875ad7305e5384e)) {
    return;
  }

  self.ztron.var_9875ad7305e5384e.targetentity = undefined;
  self.ztron.var_9875ad7305e5384e.var_72b67234703905c = 0;
  self.ztron.var_9875ad7305e5384e.state = 0;
  self.ztron.var_9875ad7305e5384e.var_dd450b05ffe139f7 = -1;
  self.ztron.var_9875ad7305e5384e.type = 0;
  self.ztron.var_9875ad7305e5384e.inuse = 0;
  index = self.ztron.var_9875ad7305e5384e.index;
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_percent_", 0);
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_entity_num_", -1);
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_state_", 0);
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_type_", 0);
  function_934fa6a7581740c1(index, "ui_ztron_health_bar_corpse_entity_num_", -1);
  self.ztron.var_9875ad7305e5384e = undefined;
}

function function_13778446559ef08f() {
  level endon(#"ztron_game_is_over");
  level waittill(#"start_game_ended");

  foreach(player in level.players) {
    player function_4e0e7c982c895f29();

    foreach(var_d7846182bcf8d1d1 in player.ztron.var_75857b8238aacff2) {
      player function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_percent_", 0);
      player function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_entity_num_", -1);
      player function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_state_", 0);
      player function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_type_", 0);
      player function_934fa6a7581740c1(var_d7846182bcf8d1d1.index, "ui_ztron_health_bar_corpse_entity_num_", -1);
    }
  }
}