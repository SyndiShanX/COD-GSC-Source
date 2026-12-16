/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\puzzles\connection_puzzle.gsc
********************************************************/

#using script_24f7ed44210ca8cc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace connection_puzzle;

function private autoexec __init__system__() {
  system::register(#"connection_puzzle", undefined, &function_f6fcff145d209ffa, undefined);
}

function private function_f6fcff145d209ffa() {
  level thread function_3829c02def27e2e0();

  if(!isDefined(level.connection_puzzle)) {
    level.connection_puzzle = {};
  }

  level.connection_puzzle.var_7e94add7de9064b0 = [];
  funcs = [];
  funcs[#"hash_89adc3d6acbad06c"] = &function_8dfadec4c3b8f29f;
  funcs[#"hash_149be57200872be3"] = &function_cb0bb261d16a24f7;
  level.connection_puzzle.var_7e94add7de9064b0[0] = arraycopy(funcs);
  funcs[#"hash_149be57200872be3"] = &function_e26c17ec3aa1d38a;
  level.connection_puzzle.var_7e94add7de9064b0[1] = arraycopy(funcs);
  funcs[#"gettriggers"] = &function_c675a0a09dfc1c78;
  level.connection_puzzle.var_7e94add7de9064b0[2] = arraycopy(funcs);
  funcs[#"hash_89adc3d6acbad06c"] = &function_2c04d4c25e45c246;
  level.connection_puzzle.var_7e94add7de9064b0[3] = arraycopy(funcs);
  funcs[#"hash_f0fd527767ccb544"] = &function_8feb6016702fd56c;
  level.connection_puzzle.var_7e94add7de9064b0[4] = arraycopy(funcs);
}

function private function_666482f3d30f7f6c(var_9cfbdfc2d57e1de8, instance, var_b914a7fbd478da60) {
  utility::flag_wait("scripted_widgets_initialized");

  if(!isDefined(level.connection_puzzle)) {
    level.connection_puzzle = {};
  }

  if(!isDefined(level.connection_puzzle.var_472b854165639a91)) {
    level.connection_puzzle.var_472b854165639a91 = [];
    level.connection_puzzle.var_472b854165639a91[3] = {};
    level.connection_puzzle.var_472b854165639a91[3].standard = [];
    level.connection_puzzle.var_472b854165639a91[3].standard[0] = {
      #col: 0, #row: -1
    };
    level.connection_puzzle.var_472b854165639a91[3].standard[1] = {
      #col: 1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[3].standard[2] = {
      #col: -1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[3].alt = [];
    level.connection_puzzle.var_472b854165639a91[3].alt[0] = {
      #col: 0, #row: 1
    };
    level.connection_puzzle.var_472b854165639a91[3].alt[1] = {
      #col: -1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[3].alt[2] = {
      #col: 1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[4] = {};
    level.connection_puzzle.var_472b854165639a91[4].standard = [];
    level.connection_puzzle.var_472b854165639a91[4].standard[0] = {
      #col: 0, #row: -1
    };
    level.connection_puzzle.var_472b854165639a91[4].standard[1] = {
      #col: 1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[4].standard[2] = {
      #col: 0, #row: 1
    };
    level.connection_puzzle.var_472b854165639a91[4].standard[3] = {
      #col: -1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[6] = {};
    level.connection_puzzle.var_472b854165639a91[6].standard = [];
    level.connection_puzzle.var_472b854165639a91[6].standard[0] = {
      #col: 0, #row: -1
    };
    level.connection_puzzle.var_472b854165639a91[6].standard[1] = {
      #col: 1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[6].standard[2] = {
      #col: 1, #row: 1
    };
    level.connection_puzzle.var_472b854165639a91[6].standard[3] = {
      #col: 0, #row: 1
    };
    level.connection_puzzle.var_472b854165639a91[6].standard[4] = {
      #col: -1, #row: 1
    };
    level.connection_puzzle.var_472b854165639a91[6].standard[5] = {
      #col: -1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[6].alt = [];
    level.connection_puzzle.var_472b854165639a91[6].alt[0] = {
      #col: 0, #row: -1
    };
    level.connection_puzzle.var_472b854165639a91[6].alt[1] = {
      #col: 1, #row: -1
    };
    level.connection_puzzle.var_472b854165639a91[6].alt[2] = {
      #col: 1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[6].alt[3] = {
      #col: 0, #row: 1
    };
    level.connection_puzzle.var_472b854165639a91[6].alt[4] = {
      #col: -1, #row: 0
    };
    level.connection_puzzle.var_472b854165639a91[6].alt[5] = {
      #col: -1, #row: -1
    };
  }

  if(!isDefined(level.connection_puzzle.assets)) {
    level.connection_puzzle.assets = [];
  }

  if(!isDefined(level.connection_puzzle.assets[var_9cfbdfc2d57e1de8])) {
    level.connection_puzzle.assets[var_9cfbdfc2d57e1de8] = {};
  }

  if(!isDefined(level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_9c4a4a66d19adf09)) {
    level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_9c4a4a66d19adf09 = {};
  }

  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_9c4a4a66d19adf09;

  if(!isDefined(var_9c4a4a66d19adf09.widget)) {
    var_9c4a4a66d19adf09.widget = var_9cfbdfc2d57e1de8;
  }

  if(!isDefined(var_9c4a4a66d19adf09.var_eade60994c01269c)) {
    var_9c4a4a66d19adf09.var_eade60994c01269c = var_b914a7fbd478da60;
  }

  if(!isDefined(var_9c4a4a66d19adf09.var_7fe3007232f8a74a)) {
    var_9c4a4a66d19adf09.var_7fe3007232f8a74a = scripted_widgets::function_d0e2238a41650c33(var_9cfbdfc2d57e1de8, "Default", "Tiles");
  }

  if(!isDefined(var_9c4a4a66d19adf09.var_ee7e4762f16f61fd)) {
    var_9c4a4a66d19adf09.var_ee7e4762f16f61fd = scripted_widgets::function_d0e2238a41650c33(var_9cfbdfc2d57e1de8, "Default", "Players");
  }

  if(!isDefined(var_9c4a4a66d19adf09.var_8c51e0668f8930d6)) {
    var_9c4a4a66d19adf09.var_8c51e0668f8930d6 = scripted_widgets::function_a7d795a528e6325(var_9cfbdfc2d57e1de8, #"hash_b73c9408242d4c9e", #"animtime") ?? 0;
  }

  if(!isDefined(var_9c4a4a66d19adf09.omnvars)) {
    var_9c4a4a66d19adf09.omnvars = {};
  }

  if(!isDefined(var_9c4a4a66d19adf09.omnvars.rotation)) {
    var_9c4a4a66d19adf09.omnvars.rotation = scripted_widgets::function_73c35dc22a35edd7(var_9cfbdfc2d57e1de8, "Default", "Tiles", #"rotation");
  }

  if(!isDefined(var_9c4a4a66d19adf09.omnvars.selection)) {
    var_9c4a4a66d19adf09.omnvars.selection = scripted_widgets::function_73c35dc22a35edd7(var_9cfbdfc2d57e1de8, "Default", "Players", #"selection");
  }

  if(!isDefined(var_9c4a4a66d19adf09.omnvars.controller)) {
    var_9c4a4a66d19adf09.omnvars.controller = scripted_widgets::function_73c35dc22a35edd7(var_9cfbdfc2d57e1de8, "Default", "Players", #"controller");
  }

  if(!isDefined(var_9c4a4a66d19adf09.var_c5b0df91e93786f5)) {
    var_a9eb574fbb85b047 = scripted_widgets::function_5391ec4fe37ab5fb(var_9cfbdfc2d57e1de8, "Default", "Tile");
    var_9f588d434b6fcf9d = scripted_widgets::function_734a525a9edf873d(var_a9eb574fbb85b047);
    var_9e06e9b904c0b4c0 = scripted_widgets::function_7ef04d0ba0d36248(var_a9eb574fbb85b047, #"trigger");
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5 = {};
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5.set_num = var_9f588d434b6fcf9d.size;
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5 = scripted_widgets::function_a7d795a528e6325(var_9cfbdfc2d57e1de8, #"puzzledata", #"tilesides");
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_f0a0acfc33c12a23 = var_9c4a4a66d19adf09.var_442708ae9a56e6a5 == 3;
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles = [];
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_50ef73a15ea3de8c = [];
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_143a10870d75492c = scripted_widgets::function_7ef04d0ba0d36248(var_a9eb574fbb85b047, #"connectiontype");
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0 = [];
    var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_4dfec929b4a0bad4 = (scripted_widgets::function_a7d795a528e6325(var_a9eb574fbb85b047, #"hash_9cf7c4beb1ba87a2", #"time") ?? 0) * 1000;

    foreach(param, index in var_9f588d434b6fcf9d) {
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_50ef73a15ea3de8c[param] = index;
      connection_map = scripted_widgets::function_4367fdab654090b4(var_a9eb574fbb85b047, param, "connection_map");
      connection_deadends = scripted_widgets::function_4367fdab654090b4(var_a9eb574fbb85b047, param, "connection_deadends");
      var_14a0f68dc92873e3 = connection_map ? connection_map.flags : [];
      var_f6f931a063df910a = connection_deadends ? connection_deadends.flags : [];
      var_75d3b361272dc9b8 = function_1e9647bec29fab32(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5, var_14a0f68dc92873e3, var_f6f931a063df910a);
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[index] = {};
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[index].name = param;
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[index].connection_map = var_75d3b361272dc9b8.connection_map;
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[index].connection_deadends = var_75d3b361272dc9b8.connection_deadends;
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[index].connections = [];
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[index].selectable = scripted_widgets::function_4367fdab654090b4(var_a9eb574fbb85b047, param, "selectable") ?? 1;
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[index].locked = scripted_widgets::function_4367fdab654090b4(var_a9eb574fbb85b047, param, "locked") ?? 0;
      index++;
    }

    foreach(trigger_name, trigger in var_9e06e9b904c0b4c0) {
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[trigger_name] = {};
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[trigger_name].var_b7ad4c4b44311946 = scripted_widgets::function_a3fb6a4c9d54d830(trigger.data[#"triggernotify"]);
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[trigger_name].var_9771dbda1a6c06e1 = scripted_widgets::function_a3fb6a4c9d54d830(trigger.data[#"hash_5ab70dfe997e3d47"]);
    }
  }

  switch (var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5) {
    case 3:
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_1f810142cf833f2f = &function_96245f34e9f90d3e;
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_2a6c8df0b9a53f82 = &function_72cbb5d7a70b7dad;
      break;
    case 4:
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_1f810142cf833f2f = &function_ff2ecad3350fe6dd;
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_2a6c8df0b9a53f82 = &function_a87d3f87f2f6bd84;
      break;
    case 6:
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_1f810142cf833f2f = &function_f4ccd2009baddc10;
      var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_2a6c8df0b9a53f82 = &function_15bf88634b9ecd23;
      break;
  }
}

function private function_1e9647bec29fab32(sides, var_14a0f68dc92873e3, var_f6f931a063df910a) {
  connection_map = 0;

  for(input = 0; input < sides; input++) {
    for(output = 0; output < sides; output++) {
      if(input == output) {
        continue;
      }

      flag = getxhash("" + input + "_to_" + output);

      if(var_14a0f68dc92873e3[flag] && var_14a0f68dc92873e3[flag].value) {
        shift = input * (sides - 1) + output - input - 1;

        if(output < input) {
          shift += sides;
        }

        connection_map |= 1 << shift;
      }
    }
  }

  connection_deadends = 0;

  if(var_f6f931a063df910a) {
    for(input = 0; input < sides; input++) {
      flag = getxhash("" + input);

      if(var_f6f931a063df910a[flag] && var_f6f931a063df910a[flag].value) {
        connection_deadends |= 1 << input;
      }
    }
  }

  return {
    #connection_deadends: connection_deadends, #connection_map: connection_map
  };
}

function private function_96245f34e9f90d3e(col, row, side) {
  InvalidOpCode(0x5e, int(abs(row % 2)), int(abs(col % 2)));
}

function private function_72cbb5d7a70b7dad(side) {
  return side;
}

function private function_ff2ecad3350fe6dd(col, row, side) {
  return level.connection_puzzle.var_472b854165639a91[4].standard[side];
}

function private function_a87d3f87f2f6bd84(side) {
  return (side + 2) % 4;
}

function private function_f4ccd2009baddc10(col, row, side) {
  if(col % 2) {
    return level.connection_puzzle.var_472b854165639a91[6].alt[side];
  }

  return level.connection_puzzle.var_472b854165639a91[6].standard[side];
}

function private function_15bf88634b9ecd23(side) {
  return (side + 3) % 6;
}

function private function_df06c1b612940b71(asset, var_3519df7d1c2b870f, instance = "Default") {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_c82c1dc67dd64b44.cols = var_3519df7d1c2b870f.cols;
  var_c82c1dc67dd64b44.rows = var_3519df7d1c2b870f.rows;

  var_c82c1dc67dd64b44.var_d137bebf90017d3d = undefined;

  if(!isDefined(var_c82c1dc67dd64b44.var_143a10870d75492c)) {
    var_c82c1dc67dd64b44.var_143a10870d75492c = [];
  }

  if(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_143a10870d75492c) {
    foreach(var_f3dc352df97f52c8, type in var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_143a10870d75492c) {
      var_abeba98dd270da77 = {
        #target: {}, #source: {}
      };

      if(var_3519df7d1c2b870f.connections[var_f3dc352df97f52c8]) {
        var_abeba98dd270da77.source = {
          #type: var_f3dc352df97f52c8, #side: var_3519df7d1c2b870f.connections[var_f3dc352df97f52c8].source.side, #row: var_3519df7d1c2b870f.connections[var_f3dc352df97f52c8].source.row, #col: var_3519df7d1c2b870f.connections[var_f3dc352df97f52c8].source.col
        };
        var_abeba98dd270da77.target = {
          #type: var_f3dc352df97f52c8, #side: var_3519df7d1c2b870f.connections[var_f3dc352df97f52c8].target.side, #row: var_3519df7d1c2b870f.connections[var_f3dc352df97f52c8].target.row, #col: var_3519df7d1c2b870f.connections[var_f3dc352df97f52c8].target.col
        };
      }

      if(!isDefined(var_abeba98dd270da77.source.col) || !isDefined(var_abeba98dd270da77.source.row)) {
        var_abeba98dd270da77.source = undefined;
      }

      if(!isDefined(var_abeba98dd270da77.target.col) || !isDefined(var_abeba98dd270da77.target.row)) {
        var_abeba98dd270da77.target = undefined;
      }

      var_c82c1dc67dd64b44.var_143a10870d75492c[var_f3dc352df97f52c8] = var_abeba98dd270da77;
    }
  }

  col = 0;
  row = 0;

  foreach(tile in var_3519df7d1c2b870f.tiles) {
    assert(isDefined(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_50ef73a15ea3de8c[tile.type]), "<dev string:x24>" + getxhashsourcename(tile.type) + "<dev string:x43>" + getxhashsourcename(scripted_widgets::function_5391ec4fe37ab5fb(asset, "<dev string:x5d>", "<dev string:x65>")) + "<dev string:x6a>");

    if(!isDefined(var_c82c1dc67dd64b44.tiles[row])) {
      var_c82c1dc67dd64b44.tiles[row] = [];
    }

    if(!isDefined(var_c82c1dc67dd64b44.tiles[row][col])) {
      var_c82c1dc67dd64b44.tiles[row][col] = {};
    }

    var_c82c1dc67dd64b44.tiles[row][col].index = var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_50ef73a15ea3de8c[tile.type];
    var_c82c1dc67dd64b44.tiles[row][col].rotation = tile.rotation;
    var_c82c1dc67dd64b44.tiles[row][col].locked = tile.locked;
    var_c82c1dc67dd64b44.tiles[row][col].var_f54f2fa4662436e0 = tile.var_f54f2fa4662436e0;
    var_c82c1dc67dd64b44.tiles[row][col].var_89f82d0c47958d45 = tile.rotation;
    var_c82c1dc67dd64b44.tiles[row][col].triggers = tile.triggers;
    col++;

    if(col >= var_3519df7d1c2b870f.cols) {
      col = 0;
      row++;
    }
  }
}

function private function_cbd23a2cbe20d152(var_9cfbdfc2d57e1de8, layout_name, instance = "Default", mixed_types_allowed, time, var_fb235e1b90660c32) {
  puzzle_layout = scripted_widgets::function_4367fdab654090b4(var_9cfbdfc2d57e1de8, layout_name, "puzzle_layout");
  puzzle_mode = scripted_widgets::function_4367fdab654090b4(var_9cfbdfc2d57e1de8, layout_name, "puzzle_mode");
  var_3519df7d1c2b870f = function_e15502a7f37cae1c(var_9cfbdfc2d57e1de8, puzzle_layout);
  assert(isDefined(var_3519df7d1c2b870f), "<dev string:x6c>" + "<dev string:x81>" + "<dev string:x8f>" + layout_name + "<dev string:xa9>" + getxhashsourcename(var_9cfbdfc2d57e1de8) + "<dev string:xc0>");

  if(!isDefined(var_3519df7d1c2b870f)) {
    return;
  }

  if(!isDefined(var_3519df7d1c2b870f.asset) || getxhashasset(var_3519df7d1c2b870f.asset) != var_9cfbdfc2d57e1de8) {
    println("<dev string:xdf>" + layout_name + "<dev string:x10e>" + getxhashsourcename(var_9cfbdfc2d57e1de8) + "<dev string:x11c>" + getxhashsourcename(var_3519df7d1c2b870f.asset) + "<dev string:x13f>");
  }

  if(!isDefined(level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44)) {
    level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44 = [];
  }

  assert(!isDefined(level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance]) || instance == "<dev string:x15e>", "<dev string:x165>" + instance + "<dev string:x183>" + getxhashsourcename(var_9cfbdfc2d57e1de8) + "<dev string:x6a>");

  if(isDefined(level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance])) {}

  level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance] = {};
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance];
  var_c82c1dc67dd64b44.layout_name = layout_name;
  var_c82c1dc67dd64b44.puzzle_mode = puzzle_mode.key ?? "CONNECTIONS";
  var_c82c1dc67dd64b44.var_e52b183e8359e88a = 0;
  var_c82c1dc67dd64b44.seed = 0;
  var_c82c1dc67dd64b44.cols = var_3519df7d1c2b870f.cols;
  var_c82c1dc67dd64b44.rows = var_3519df7d1c2b870f.rows;

  var_c82c1dc67dd64b44.var_3519df7d1c2b870f = var_3519df7d1c2b870f;

  var_c82c1dc67dd64b44.var_ba9183ba9ff395d3 = var_3519df7d1c2b870f.var_5f964c1be382fdb7 % var_3519df7d1c2b870f.cols;
  var_c82c1dc67dd64b44.var_e0d125ba00481919 = int(floor(var_3519df7d1c2b870f.var_5f964c1be382fdb7 / var_3519df7d1c2b870f.cols));
  var_c82c1dc67dd64b44.mixed_types_allowed = mixed_types_allowed;
  var_c82c1dc67dd64b44.time = time ?? 0;
  var_c82c1dc67dd64b44.var_fb235e1b90660c32 = var_fb235e1b90660c32 ?? 0;
  var_c82c1dc67dd64b44.completed = 0;
  assert(var_9c4a4a66d19adf09.var_7fe3007232f8a74a >= var_c82c1dc67dd64b44.cols * var_c82c1dc67dd64b44.rows, "<dev string:x1a5>" + var_c82c1dc67dd64b44.cols + "<dev string:x1c0>" + var_c82c1dc67dd64b44.rows + "<dev string:x1ce>" + var_9c4a4a66d19adf09.var_7fe3007232f8a74a + "<dev string:x1ff>");
  var_c82c1dc67dd64b44.players = [];

  for(i = 0; i < var_9c4a4a66d19adf09.var_ee7e4762f16f61fd; i++) {
    var_c82c1dc67dd64b44.players[i] = {
      #selection: var_3519df7d1c2b870f.var_5f964c1be382fdb7, #controller: undefined
    };
  }

  function_df06c1b612940b71(var_9cfbdfc2d57e1de8, var_3519df7d1c2b870f, instance);
}

function private function_ce77df7f2ad3c65f(var_9cfbdfc2d57e1de8, instance = "Default") {
  if(!isDefined(level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44)) {
    level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44 = [];
  }

  level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance] = {};
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance];
  var_c82c1dc67dd64b44.var_e52b183e8359e88a = 0;
  var_c82c1dc67dd64b44.seed = 0;
  var_c82c1dc67dd64b44.cols = 1;
  var_c82c1dc67dd64b44.rows = 1;
  var_c82c1dc67dd64b44.var_ba9183ba9ff395d3 = 0;
  var_c82c1dc67dd64b44.var_e0d125ba00481919 = 0;
  var_c82c1dc67dd64b44.mixed_types_allowed = 1;
  var_c82c1dc67dd64b44.time = 0;
  var_c82c1dc67dd64b44.var_fb235e1b90660c32 = 0;
  var_c82c1dc67dd64b44.completed = 0;
  var_c82c1dc67dd64b44.var_5960edc95081923e = 1;
  var_c82c1dc67dd64b44.layout_name = #"hash_644e7822d4d947b3";
  var_c82c1dc67dd64b44.players = [];

  for(i = 0; i < var_9c4a4a66d19adf09.var_ee7e4762f16f61fd; i++) {
    var_c82c1dc67dd64b44.players[i] = {
      #selection: 0, #controller: undefined
    };
  }

  var_c82c1dc67dd64b44.tiles[0] = [];
  var_c82c1dc67dd64b44.tiles[0][0] = {};
  var_c82c1dc67dd64b44.tiles[0][0].index = 0;
  var_c82c1dc67dd64b44.tiles[0][0].rotation = 0;
  var_c82c1dc67dd64b44.tiles[0][0].locked = 0;
  var_c82c1dc67dd64b44.tiles[0][0].var_f54f2fa4662436e0 = 0;
  var_c82c1dc67dd64b44.tiles[0][0].var_89f82d0c47958d45 = 0;

  if(!isDefined(var_c82c1dc67dd64b44.var_143a10870d75492c)) {
    var_c82c1dc67dd64b44.var_143a10870d75492c = [];
  }

  if(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_143a10870d75492c) {
    foreach(var_f3dc352df97f52c8, type in var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_143a10870d75492c) {
      var_c82c1dc67dd64b44.var_143a10870d75492c[var_f3dc352df97f52c8] = {};
    }
  }
}

function function_7f6ba5e6e2365aa9(var_9cfbdfc2d57e1de8, instance = "Default") {
  function_666482f3d30f7f6c(var_9cfbdfc2d57e1de8, instance);
  function_ce77df7f2ad3c65f(var_9cfbdfc2d57e1de8, instance);
}

function function_63faa73f96ef8b00(var_9cfbdfc2d57e1de8, layout_name, instance = "Default", mixed_types_allowed = 0, var_b914a7fbd478da60, time, var_fb235e1b90660c32) {
  if(tolower(layout_name) == "<dev string:x201>") {
    function_7f6ba5e6e2365aa9(var_9cfbdfc2d57e1de8, instance);
    return;
  }

  function_666482f3d30f7f6c(var_9cfbdfc2d57e1de8, instance, var_b914a7fbd478da60);
  function_cbd23a2cbe20d152(var_9cfbdfc2d57e1de8, layout_name, instance, mixed_types_allowed, time, var_fb235e1b90660c32);
}

function function_46ee20148e754361(asset, instance, data) {
  assert(isDefined(level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance]) && isDefined("<dev string:x211>" + getxhashsourcename(asset) + "<dev string:x22b>" + instance + "<dev string:x23c>"));

  if(!isDefined(level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance])) {
    return;
  }

  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_c82c1dc67dd64b44.var_2e3bf03447341ea = data;
}

function open(var_9cfbdfc2d57e1de8, instance = "Default", var_d62f81ad1fb137f4, var_ba9183ba9ff395d3, var_e0d125ba00481919, var_7ab87fa8949e1ddc = 1, var_853514cdb4c68391 = 1, var_1da3c2d0a3f82a67 = undefined) {
  assert(isDefined(level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance]) && isDefined("<dev string:x211>" + getxhashsourcename(var_9cfbdfc2d57e1de8) + "<dev string:x22b>" + instance + "<dev string:x23c>"));

  if(!isDefined(level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance])) {
    self notify(#"ConnectionPuzzleClosed", {
      #instance: instance, #asset: var_9cfbdfc2d57e1de8
    });
    return false;
  }

  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_c82c1dc67dd64b44[instance];

  if(isDefined(var_c82c1dc67dd64b44.var_3519df7d1c2b870f) && !level function_8a2a196908d5cf97(var_9cfbdfc2d57e1de8, instance) && var_c82c1dc67dd64b44.var_d137bebf90017d3d) {
    level function_df06c1b612940b71(var_9cfbdfc2d57e1de8, var_c82c1dc67dd64b44.var_3519df7d1c2b870f, instance);
  }

  assert(!var_d62f81ad1fb137f4 || var_9c4a4a66d19adf09.var_eade60994c01269c, "<dev string:x24f>");

  if(!isDefined(self.connection_puzzle)) {
    self.connection_puzzle = {};
  }

  if(var_d62f81ad1fb137f4) {
    if(!isDefined(var_c82c1dc67dd64b44.spectators)) {
      var_c82c1dc67dd64b44.spectators = [];
    }

    if(!arraycontains(var_c82c1dc67dd64b44.spectators, self)) {
      var_c82c1dc67dd64b44.spectators[var_c82c1dc67dd64b44.spectators.size] = self;
    }

    if(!isDefined(self.connection_puzzle.spectating)) {
      self.connection_puzzle.spectating = [];
    }

    if(!isDefined(self.connection_puzzle.spectating[var_9cfbdfc2d57e1de8])) {
      self.connection_puzzle.spectating[var_9cfbdfc2d57e1de8] = [];
    }

    if(!arraycontains(self.connection_puzzle.spectating[var_9cfbdfc2d57e1de8], instance)) {
      self.connection_puzzle.spectating[var_9cfbdfc2d57e1de8][self.connection_puzzle.spectating[var_9cfbdfc2d57e1de8].size] = instance;
    }
  } else {
    if(!val::get("allow_connection_puzzle")) {
      self notify(#"ConnectionPuzzleClosed", {
        #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #instance: instance, #asset: var_9cfbdfc2d57e1de8
      });
      return false;
    }

    self.connection_puzzle.var_1384637964ef9c21 = {
      #instance: instance, #asset: var_9cfbdfc2d57e1de8
    };

    if(!isDefined(self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4)) {
      foreach(index, player in var_c82c1dc67dd64b44.players) {
        if(!isDefined(player.controller)) {
          player.controller = self;
          self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4 = index + 1;
          break;
        }
      }
    }

    assert(var_c82c1dc67dd64b44.players.size >= self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4);
  }

  if(!isDefined(var_ba9183ba9ff395d3) || !isDefined(var_e0d125ba00481919)) {
    var_ba9183ba9ff395d3 = var_c82c1dc67dd64b44.var_ba9183ba9ff395d3 ?? 0;
    var_e0d125ba00481919 = var_c82c1dc67dd64b44.var_e0d125ba00481919 ?? 0;
  }

  if(!var_d62f81ad1fb137f4) {
    var_f0a67f118414c800 = var_c82c1dc67dd64b44.players[self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4 - 1];
    var_f0a67f118414c800.selection = var_e0d125ba00481919 * var_c82c1dc67dd64b44.cols + var_ba9183ba9ff395d3;
    self.connection_puzzle.var_1384637964ef9c21.var_473a795ccdc4d63b = var_e0d125ba00481919;
    self.connection_puzzle.var_1384637964ef9c21.var_53f6ab5c1cae9231 = var_ba9183ba9ff395d3;
  }

  if(!var_d62f81ad1fb137f4 && getdvarint(@ "hash_381b0cc00993bf9b", 0)) {
    utility::delaythread(1, &success, var_9cfbdfc2d57e1de8, instance);
    return true;
  }

  if(isautopilot(self)) {
    utility::delaythread(1, &success, var_9cfbdfc2d57e1de8, instance);
    return true;
  }

  fields = [];
  fields["seed"] = var_c82c1dc67dd64b44.var_e52b183e8359e88a;
  fields["mixed_types_allowed"] = var_c82c1dc67dd64b44.mixed_types_allowed;
  fields["time"] = int(max(0, floor(var_c82c1dc67dd64b44.end_time ? (var_c82c1dc67dd64b44.end_time - gettime()) / 1000 : var_c82c1dc67dd64b44.time)));

  fields["<dev string:x2bd>"] = getdvarint(@ "hash_d22885815cb38438", 0);

  widget_ref = var_d62f81ad1fb137f4 ? instance + getxhashhexname(var_9cfbdfc2d57e1de8) : "connection_puzzle";

  if(var_7ab87fa8949e1ddc) {
    self endon(#"death_or_disconnect");
  }

  scripted_widgets::create(widget_ref, var_d62f81ad1fb137f4 ? var_9c4a4a66d19adf09.var_eade60994c01269c : var_9c4a4a66d19adf09.widget, {
    #under_hud: 1
  }, var_7ab87fa8949e1ddc, 5);
  scripted_widgets::function_dd7a63eea5bde0dc(widget_ref, fields);

  if(isDefined(var_c82c1dc67dd64b44.end_time) && var_c82c1dc67dd64b44.time > 0) {
    scripted_widgets::function_f8f9d6824872c8e9(widget_ref, var_c82c1dc67dd64b44.end_time - var_c82c1dc67dd64b44.time * 1000);
  }

  if(isDefined(var_c82c1dc67dd64b44.layout_name)) {
    scripted_widgets::function_93b2788e05115648(widget_ref, var_c82c1dc67dd64b44.layout_name);
  }

  for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
    for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
      idx = row * var_c82c1dc67dd64b44.cols + col + 1;
      self setclientomnvar(var_9c4a4a66d19adf09.omnvars.rotation.name + "_" + idx, var_c82c1dc67dd64b44.tiles[row][col].rotation);
    }
  }

  if(var_c82c1dc67dd64b44.players.size > 1) {
    foreach(index, player in var_c82c1dc67dd64b44.players) {
      if(isDefined(player.controller)) {
        if(!var_d62f81ad1fb137f4) {
          player.controller setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name + "_" + self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4, self);
          player.controller setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name + "_" + self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4, player.selection);
        }

        foreach(spectator in var_c82c1dc67dd64b44.spectators) {
          spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name + "_" + player.controller.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4, player.controller);
          spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name + "_" + player.controller.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4, player.selection);
        }
      }

      if(self != player.controller) {
        self setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name + "_" + index + 1, player.controller);
        self setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name + "_" + index + 1, player.selection);
      }
    }
  } else {
    self setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name, self);
    self setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name, var_c82c1dc67dd64b44.players[0].selection);

    foreach(spectator in var_c82c1dc67dd64b44.spectators) {
      spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name, self);
      spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name, var_c82c1dc67dd64b44.players[0].selection);
    }
  }

  if(!var_d62f81ad1fb137f4) {
    val::set_array("allow_connection_puzzle", arrayremove(["allow_equipment_wheel", "allow_spy_cam", "allow_interactive_map", "allow_lockpick", "allow_keypad_puzzle", "allow_frequency_puzzle", "allow_cipher_puzzle", "allow_skill_select", "allow_reward_select", "allow_connection_puzzle"], "allow_connection_puzzle"), 0);
    val::set_array("allow_connection_puzzle", ["freezecontrols_allowlook", "in_interactive_UI"], 1);
    namespace_2e2cfc2d2aa907c8::hide(widget_ref, [#"connectionpuzzle"], 1, 1);
    thread function_3302482d117e56cb();

    thread function_6d824fc2bd3cf1a9();

    if(var_c82c1dc67dd64b44.players.size == 1) {
      level thread function_ed50c9ea7cb175c1(var_9cfbdfc2d57e1de8, instance);
    }

    if(var_853514cdb4c68391) {
      if(!isDefined(var_1da3c2d0a3f82a67)) {
        var_1da3c2d0a3f82a67 = {};
      }

      self enablephysicaldepthoffieldscripting(3);
      self setphysicaldepthoffield(var_1da3c2d0a3f82a67.fstop ?? 1, var_1da3c2d0a3f82a67.focus_distance ?? 0, var_1da3c2d0a3f82a67.focus_speed ?? 10);
      self.connection_puzzle.var_853514cdb4c68391 = var_853514cdb4c68391;
    }

    var_3bad0ffaed35d11a = 0;

    var_3bad0ffaed35d11a = self.connection_puzzle.var_1384637964ef9c21.var_12711432899d43dc != 0;

    if(var_c82c1dc67dd64b44.time > 0 && !isDefined(var_c82c1dc67dd64b44.end_time) && !var_3bad0ffaed35d11a) {
      level thread start_timer(var_9cfbdfc2d57e1de8, instance);
    } else if(var_3bad0ffaed35d11a) {
      scripted_widgets::function_f15c5dfb6c0f57c7(widget_ref, "<dev string:x2cf>", 0);
    }

    thread function_bdb95973daf68a0(widget_ref);
  }

  thread function_c5c617f8273eccbc(widget_ref, var_9cfbdfc2d57e1de8, instance);
  return true;
}

function close(var_44df3af69d9c5d25 = 1) {
  if(var_44df3af69d9c5d25) {
    thread utility::thread_on_notify("ConnectionPuzzleAnimFinished", &scripted_widgets::destroy, undefined, undefined, "scripted_widget_destroyed_" + "connection_puzzle", "connection_puzzle");
    return;
  }

  thread scripted_widgets::destroy("connection_puzzle");
}

function function_73502b96c5f19f68(asset, instance = "Default") {
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  assert(isDefined(var_c82c1dc67dd64b44) && isDefined("<dev string:x211>" + getxhashsourcename(asset) + "<dev string:x22b>" + instance + "<dev string:x23c>"));
  scripted_widgets::destroy(instance + getxhashhexname(asset));

  if(isDefined(var_c82c1dc67dd64b44.spectators)) {
    var_c82c1dc67dd64b44.spectators = arrayremove(var_c82c1dc67dd64b44.spectators, self);
  }
}

function function_8a2a196908d5cf97(asset, instance = "Default", var_387dd5facc38dedf) {
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];

  if(isDefined(var_c82c1dc67dd64b44)) {
    foreach(player in var_c82c1dc67dd64b44.players) {
      if(isDefined(player.controller)) {
        return true;
      }
    }
  }

  if(!var_387dd5facc38dedf && var_c82c1dc67dd64b44.spectators) {
    return (var_c82c1dc67dd64b44.spectators.size > 0);
  }

  return false;
}

function function_f0d5c9bf7a35bc2a(asset, instance = "Default") {
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  return var_c82c1dc67dd64b44.completed ?? 0;
}

function function_7734e172f8439510(asset, instance = "Default") {
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  players = [];

  foreach(player in var_c82c1dc67dd64b44.players) {
    if(isDefined(player.controller)) {
      players[players.size] = player.controller;
    }
  }

  return players;
}

function function_7c45a27af67ae771(asset, instance = "Default") {
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  return var_c82c1dc67dd64b44.spectators ?? [];
}

function function_2ce208f3887b3e60(asset, instance = "Default") {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];

  if(var_c82c1dc67dd64b44.layout_name) {
    for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
      for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
        tile = var_c82c1dc67dd64b44.tiles[row][col];
        tile.rotation = tile.var_89f82d0c47958d45;
        idx = row * var_c82c1dc67dd64b44.cols + col + 1;

        foreach(player in var_c82c1dc67dd64b44.players) {
          if(isDefined(player.controller)) {
            player.controller setclientomnvar(var_9c4a4a66d19adf09.omnvars.rotation.name + "_" + idx, tile.rotation);
          }
        }

        foreach(spectator in var_c82c1dc67dd64b44.spectators) {
          spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.rotation.name + "_" + idx, tile.rotation);
        }
      }
    }

    function_ed50c9ea7cb175c1(asset, instance);
  }
}

function function_d4f160937f1fdc0d(asset, instance = "Default") {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];

  for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
    for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
      tile = var_c82c1dc67dd64b44.tiles[row][col];

      if(!tile.locked && !var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].locked) {
        tile.rotation = randomintrange(0, var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5);
        idx = row * var_c82c1dc67dd64b44.cols + col + 1;

        foreach(player in var_c82c1dc67dd64b44.players) {
          if(isDefined(player.controller)) {
            player.controller setclientomnvar(var_9c4a4a66d19adf09.omnvars.rotation.name + "_" + idx, tile.rotation);
          }
        }

        foreach(spectator in var_c82c1dc67dd64b44.spectators) {
          spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.rotation.name + "_" + idx, tile.rotation);
        }
      }
    }
  }

  function_ed50c9ea7cb175c1(asset, instance);
}

function function_86ee3fd2c8137278(asset, seed, instance = "Default") {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  assert(isDefined(var_c82c1dc67dd64b44) && isDefined("<dev string:x211>" + getxhashsourcename(asset) + "<dev string:x22b>" + instance + "<dev string:x23c>"));

  if(function_8a2a196908d5cf97(asset, instance)) {
    assertmsg("<dev string:x2d4>");
    return;
  }

  if(!isDefined(seed)) {
    seed = randomintrange(0, 32767);
  }

  var_c82c1dc67dd64b44.var_e52b183e8359e88a = seed;
  var_c82c1dc67dd64b44.seed = seed;
  var_c82c1dc67dd64b44.completed = 0;

  for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
    for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
      tile = var_c82c1dc67dd64b44.tiles[row][col];

      if(!tile.locked && !var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].locked) {
        var_53d2644e232ad813 = function_8bad209c1dd9cd6(var_c82c1dc67dd64b44.seed, 0, var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5);
        var_c82c1dc67dd64b44.tiles[row][col].rotation = var_53d2644e232ad813.value;
        var_c82c1dc67dd64b44.seed = var_53d2644e232ad813.seed;
      }

      if(getdvarint(@ "hash_7e14b6bc411d70a3", 0)) {
        println("<dev string:x314>" + col + "<dev string:x32f>" + row + "<dev string:x332>" + var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[var_c82c1dc67dd64b44.tiles[row][col].index].name + "<dev string:x33c>" + var_c82c1dc67dd64b44.tiles[row][col].rotation + "<dev string:x349>" + var_c82c1dc67dd64b44.seed);
      }
    }
  }
}

function function_24bc47a077976162(asset, time, instance = "Default") {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  assert(isDefined(var_c82c1dc67dd64b44) && isDefined("<dev string:x211>" + getxhashsourcename(asset) + "<dev string:x22b>" + instance + "<dev string:x23c>"));
  var_c82c1dc67dd64b44.time = time;
  players = function_7734e172f8439510(asset, instance);
  spectators = arrayremove(function_7c45a27af67ae771(asset, instance), players);

  foreach(player in players) {
    player scripted_widgets::function_f15c5dfb6c0f57c7("connection_puzzle", "time", time);
  }

  widget_ref = instance + getxhashhexname(asset);

  foreach(spectator in spectators) {
    spectator scripted_widgets::function_f15c5dfb6c0f57c7(widget_ref, "time", time);
  }

  level notify(#"ConnectionPuzzleTimeSet", {
    #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #time: time, #instance: instance, #asset: asset
  });

  if(function_8a2a196908d5cf97(asset, instance, 0) && time > 0) {
    level thread start_timer(asset, instance);
  }
}

function reset_time(asset, instance = "Default") {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  assert(isDefined(var_c82c1dc67dd64b44) && isDefined("<dev string:x211>" + getxhashsourcename(asset) + "<dev string:x22b>" + instance + "<dev string:x23c>"));

  if(isDefined(var_c82c1dc67dd64b44.time)) {
    players = function_7734e172f8439510(asset, instance);
    spectators = arrayremove(function_7c45a27af67ae771(asset, instance), players);
    widget_ref = instance + getxhashhexname(asset);
    start_time = gettime();

    foreach(player in players) {
      player scripted_widgets::function_f8f9d6824872c8e9("connection_puzzle", start_time);
    }

    foreach(spectator in spectators) {
      spectator scripted_widgets::function_f8f9d6824872c8e9("connection_puzzle", start_time);
    }

    level notify(#"ConnectionPuzzleTimeSet", {
      #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #time: var_c82c1dc67dd64b44.time, #instance: instance, #asset: asset
    });

    if(function_8a2a196908d5cf97(asset, instance, 0) && var_c82c1dc67dd64b44.time > 0) {
      level thread start_timer(asset, instance);
    }
  }
}

function private start_timer(asset, instance) {
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_c82c1dc67dd64b44.end_time = gettime() + var_c82c1dc67dd64b44.time * 1000;

  while(isDefined(var_c82c1dc67dd64b44.end_time) && var_c82c1dc67dd64b44.end_time - gettime() > 0) {
    ret = level utility::function_61754ffd8e0a4959((var_c82c1dc67dd64b44.end_time - gettime()) / 1000, "ConnectionPuzzleCompleted", "ConnectionPuzzleFailed", "ConnectionPuzzleTimeSet", "ConnectionPuzzleTimeReset");

    if(ret[0].asset == asset && ret[0].instance == instance && ret["message"] != "timeout") {
      return;
    }
  }

  var_c82c1dc67dd64b44.end_time = undefined;

  foreach(player in var_c82c1dc67dd64b44.players) {
    if(isDefined(player.controller)) {
      player notify(#"ConnectionPuzzleFailed", {
        #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #reason: "ConnectionPuzzleTimeExpired", #instance: instance, #asset: asset
      });
    }
  }

  level notify(#"ConnectionPuzzleFailed", {
    #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #reason: "ConnectionPuzzleTimeExpired", #instance: instance, #asset: asset
  });

  if(getdvarint(@ "hash_7e14b6bc411d70a3", 0)) {
    iprintln("<dev string:x35b>");
  }
}

function private function_bdb95973daf68a0(widget_ref) {
  self notify(#"hash_fdc3f3b5303f9b10");
  self endon(#"hash_fdc3f3b5303f9b10");
  self endon(#"hash_1245b5245db703a9", widget_ref);
  utility::waittill_any("death", "last_stand_enter");

  if(isPlayer(self)) {
    thread close(0);
  }
}

function private function_c5c617f8273eccbc(widget_ref, asset, instance) {
  self endon(#"death_or_disconnect");
  self notify(#"hash_c376c2cb3dfbbb02", widget_ref);
  self endon(#"hash_1245b5245db703a9", widget_ref);
  self waittill("scripted_widget_destroyed_" + widget_ref);
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];

  if(self.connection_puzzle.var_1384637964ef9c21.asset == asset && self.connection_puzzle.var_1384637964ef9c21.instance == instance) {
    if(var_c82c1dc67dd64b44.players.size > 1) {
      foreach(player in var_c82c1dc67dd64b44.players) {
        if(isDefined(player.controller)) {
          player.controller setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name + "_" + self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4, undefined);
          player.controller setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name + "_" + self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4, 0);
        }
      }

      foreach(spectator in var_c82c1dc67dd64b44.spectators) {
        spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name + "_" + self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4, undefined);
        spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name + "_" + self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4, 0);
      }
    } else {
      self setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name, undefined);
      self setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name, 0);

      foreach(spectator in var_c82c1dc67dd64b44.spectators) {
        spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.controller.name, undefined);
        spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name, 0);
      }
    }

    var_c82c1dc67dd64b44.players[self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4 - 1].controller = undefined;
    var_c82c1dc67dd64b44.players[self.connection_puzzle.var_1384637964ef9c21.var_6787895101874fb4 - 1].selection = 0;
    self.connection_puzzle.var_1384637964ef9c21 = undefined;

    if(self.connection_puzzle.var_853514cdb4c68391) {
      self disablephysicaldepthoffieldscripting();
      self.connection_puzzle.var_853514cdb4c68391 = undefined;
    }

    val::reset_all("allow_connection_puzzle");
    namespace_2e2cfc2d2aa907c8::reset(widget_ref);
    self notify(#"ConnectionPuzzleClosed", {
      #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #instance: instance, #asset: asset
    });
    level notify(#"ConnectionPuzzleClosed", {
      #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #player: self, #instance: instance, #asset: asset
    });

    if(var_c82c1dc67dd64b44.var_fb235e1b90660c32 && function_7734e172f8439510().size == 0) {
      var_c82c1dc67dd64b44.end_time = undefined;
      level notify(#"ConnectionPuzzleTimeReset", {
        #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #instance: instance, #asset: asset
      });
    }
  }
}

function private function_fbfa08db8470ab01(var_c82c1dc67dd64b44) {
  while(true) {
    self waittill(#"connection_puzzle_nav_up", count);

    if(var_c82c1dc67dd64b44.completed) {
      return;
    }

    function_4e5a160676aaf61e({
      #y: -1, #x: 0
    });
  }
}

function private function_5056ddff40d78b08(var_c82c1dc67dd64b44) {
  while(true) {
    self waittill(#"connection_puzzle_nav_down", count);

    if(var_c82c1dc67dd64b44.completed) {
      return;
    }

    function_4e5a160676aaf61e({
      #y: 1, #x: 0
    });
  }
}

function private function_64975f3c6157044d(var_c82c1dc67dd64b44) {
  while(true) {
    self waittill(#"connection_puzzle_nav_left", count);

    if(var_c82c1dc67dd64b44.completed) {
      return;
    }

    function_4e5a160676aaf61e({
      #y: 0, #x: -1
    });
  }
}

function private function_2d701b595da44646(var_c82c1dc67dd64b44) {
  while(true) {
    self waittill(#"connection_puzzle_nav_right", count);

    if(var_c82c1dc67dd64b44.completed) {
      return;
    }

    function_4e5a160676aaf61e({
      #y: 0, #x: 1
    });
  }
}

function private function_314edf8430ce83bc(var_f0a67f118414c800, var_c82c1dc67dd64b44) {
  while(true) {
    self waittill(#"connection_puzzle_rotate_clockwise", count);

    if(var_c82c1dc67dd64b44.completed) {
      return;
    }

    function_3d7b661b166d5096(var_f0a67f118414c800.var_473a795ccdc4d63b, var_f0a67f118414c800.var_53f6ab5c1cae9231, -1);
  }
}

function private function_ab61bb5ba46053f3(var_f0a67f118414c800, var_c82c1dc67dd64b44) {
  while(true) {
    self waittill(#"connection_puzzle_rotate_counter_clockwise", count);

    if(var_c82c1dc67dd64b44.completed) {
      return;
    }

    function_3d7b661b166d5096(var_f0a67f118414c800.var_473a795ccdc4d63b, var_f0a67f118414c800.var_53f6ab5c1cae9231, 1);
  }
}

function private function_1e6e079bd69997df(var_c82c1dc67dd64b44) {
  while(true) {
    self waittill(#"connection_puzzle_select_tile", tiles);

    if(var_c82c1dc67dd64b44.completed) {
      return;
    }

    foreach(var_e2b3a5c2a13dacb5 in tiles) {
      new_col = var_e2b3a5c2a13dacb5 % var_c82c1dc67dd64b44.cols;
      new_row = int(floor(var_e2b3a5c2a13dacb5 / var_c82c1dc67dd64b44.cols));
      tile = var_c82c1dc67dd64b44.tiles[new_row][new_col];
      function_ac975f233399c5bf(new_row, new_col);
    }
  }
}

function private exit() {
  self waittill(#"connection_puzzle_exit");
  thread close(0);
}

function private function_3302482d117e56cb() {
  self endon(#"death_or_disconnect");
  self endon("scripted_widget_destroyed_" + "connection_puzzle");
  val::set_array("allow_connection_puzzle", ["allow_movement", "weapon", "offhand_weapons", "reload", "usability"]);
  wait 0.5;
  var_f0a67f118414c800 = self.connection_puzzle.var_1384637964ef9c21;
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_c82c1dc67dd64b44[var_f0a67f118414c800.instance];
  childthread function_fbfa08db8470ab01(var_c82c1dc67dd64b44);
  childthread function_5056ddff40d78b08(var_c82c1dc67dd64b44);
  childthread function_64975f3c6157044d(var_c82c1dc67dd64b44);
  childthread function_2d701b595da44646(var_c82c1dc67dd64b44);
  childthread function_314edf8430ce83bc(var_f0a67f118414c800, var_c82c1dc67dd64b44);
  childthread function_ab61bb5ba46053f3(var_f0a67f118414c800, var_c82c1dc67dd64b44);
  childthread function_1e6e079bd69997df(var_c82c1dc67dd64b44);
  childthread exit();

  while(true) {
    command = utility::waittill_any("connection_puzzle_nav_up", "connection_puzzle_nav_down", "connection_puzzle_nav_left", "connection_puzzle_nav_right", "connection_puzzle_rotate_clockwise", "connection_puzzle_rotate_counter_clockwise", "connection_puzzle_select_tile", "connection_puzzle_exit");
    callback::callback(#"hash_6b9543d4417040a");
  }
}

function private function_ac975f233399c5bf(new_row, new_col) {
  var_f0a67f118414c800 = self.connection_puzzle.var_1384637964ef9c21;
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_c82c1dc67dd64b44[var_f0a67f118414c800.instance];
  tile = var_c82c1dc67dd64b44.tiles[new_row][new_col];
  selectable = !tile.var_f54f2fa4662436e0 && var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].selectable;

  selectable |= var_f0a67f118414c800.var_12711432899d43dc;

  if(selectable) {
    var_f0a67f118414c800.var_53f6ab5c1cae9231 = new_col;
    var_f0a67f118414c800.var_473a795ccdc4d63b = new_row;
    selection = var_f0a67f118414c800.var_473a795ccdc4d63b * var_c82c1dc67dd64b44.cols + var_f0a67f118414c800.var_53f6ab5c1cae9231;
    var_c82c1dc67dd64b44.players[var_f0a67f118414c800.var_6787895101874fb4 - 1].selection = selection;

    if(var_c82c1dc67dd64b44.players.size > 1) {
      foreach(player in var_c82c1dc67dd64b44.players) {
        if(isDefined(player.controller)) {
          player.controller setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name + "_" + var_f0a67f118414c800.var_6787895101874fb4, selection);
        }
      }

      foreach(spectator in var_c82c1dc67dd64b44.spectators) {
        spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name + "_" + var_f0a67f118414c800.var_6787895101874fb4, selection);
      }

      return;
    }

    self setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name, selection);

    foreach(spectator in var_c82c1dc67dd64b44.spectators) {
      spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.selection.name, selection);
    }
  }
}

function private function_4e5a160676aaf61e(var_20ff50888772bf61) {
  var_f0a67f118414c800 = self.connection_puzzle.var_1384637964ef9c21;
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_c82c1dc67dd64b44[var_f0a67f118414c800.instance];

  if(var_20ff50888772bf61.x != 0 || var_20ff50888772bf61.y != 0) {
    new_col = int(clamp(var_f0a67f118414c800.var_53f6ab5c1cae9231 + var_20ff50888772bf61.x, 0, var_c82c1dc67dd64b44.cols - 1));
    new_row = int(clamp(var_f0a67f118414c800.var_473a795ccdc4d63b + var_20ff50888772bf61.y, 0, var_c82c1dc67dd64b44.rows - 1));
    tile = var_c82c1dc67dd64b44.tiles[new_row][new_col];
    selectable = !tile.var_f54f2fa4662436e0 && var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].selectable;

    selectable |= var_f0a67f118414c800.var_12711432899d43dc;

    if(!selectable) {
      while(var_20ff50888772bf61.x != 0) {
        vertical = -1;

        while(vertical < 2 && !selectable) {
          new_row = var_f0a67f118414c800.var_473a795ccdc4d63b + vertical;

          if(new_row >= 0 && new_row < var_c82c1dc67dd64b44.rows) {
            tile = var_c82c1dc67dd64b44.tiles[new_row][var_f0a67f118414c800.var_53f6ab5c1cae9231];
            selectable = !tile.var_f54f2fa4662436e0 && var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].selectable;

            if(selectable) {
              tile = var_c82c1dc67dd64b44.tiles[new_row][new_col];
              selectable = !tile.var_f54f2fa4662436e0 && var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].selectable;
            }
          }

          vertical += 2;
        }

        var_20ff50888772bf61.x -= var_20ff50888772bf61.x > 0 ? 1 : -1;
      }

      while(var_20ff50888772bf61.y != 0) {
        var_600a65086e0514fd = -1;

        while(var_600a65086e0514fd < 2 && !selectable) {
          new_col = var_f0a67f118414c800.var_53f6ab5c1cae9231 + var_600a65086e0514fd;

          if(new_col >= 0 && new_col < var_c82c1dc67dd64b44.cols) {
            tile = var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][new_col];
            selectable = !tile.var_f54f2fa4662436e0 && var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].selectable;

            if(selectable) {
              tile = var_c82c1dc67dd64b44.tiles[new_row][new_col];
              selectable = !tile.var_f54f2fa4662436e0 && var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].selectable;
            }
          }

          var_600a65086e0514fd += 2;
        }

        var_20ff50888772bf61.y -= var_20ff50888772bf61.y > 0 ? 1 : -1;
      }
    }

    function_ac975f233399c5bf(new_row, new_col);
  }
}

function private function_3d7b661b166d5096(new_row, new_col, rotation) {
  var_f0a67f118414c800 = self.connection_puzzle.var_1384637964ef9c21;
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_c82c1dc67dd64b44[var_f0a67f118414c800.instance];
  tile = var_c82c1dc67dd64b44.tiles[new_row][new_col];
  locked = tile.locked || var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].locked;

  locked &= !var_f0a67f118414c800.var_12711432899d43dc;

  if(!locked) {
    if(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_4dfec929b4a0bad4 > 0) {
      if(tile.var_4dfec929b4a0bad4 > gettime()) {
        return;
      }

      tile.var_4dfec929b4a0bad4 = gettime() + var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_4dfec929b4a0bad4;
    }

    tile.rotation = int(mod(tile.rotation + rotation, var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5));

    if(tile.rotation < 0) {
      tile.rotation += var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5;
    }

    idx = new_row * var_c82c1dc67dd64b44.cols + new_col + 1;

    foreach(player in var_c82c1dc67dd64b44.players) {
      if(isDefined(player.controller)) {
        player.controller setclientomnvar(var_9c4a4a66d19adf09.omnvars.rotation.name + "_" + idx, tile.rotation);
      }
    }

    foreach(spectator in var_c82c1dc67dd64b44.spectators) {
      spectator setclientomnvar(var_9c4a4a66d19adf09.omnvars.rotation.name + "_" + idx, tile.rotation);
    }

    level thread function_ed50c9ea7cb175c1(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance);
  }
}

function private function_bf409f2bf4b35b94() {
  self.connection_puzzle.var_1384637964ef9c21.var_12711432899d43dc = getdvarint(@ "hash_d22885815cb38438", 0);

  while(true) {
    wait 0.5;
    cur_value = getdvarint(@ "hash_d22885815cb38438", 0);

    if(isDefined(self.connection_puzzle.var_1384637964ef9c21.var_12711432899d43dc) && self.connection_puzzle.var_1384637964ef9c21.var_12711432899d43dc != cur_value) {
      self.connection_puzzle.var_1384637964ef9c21.var_12711432899d43dc = cur_value;
      scripted_widgets::function_f15c5dfb6c0f57c7("<dev string:x37d>", "<dev string:x2bd>", cur_value);
      asset = self.connection_puzzle.var_1384637964ef9c21.asset;
      instance = self.connection_puzzle.var_1384637964ef9c21.instance;

      if(cur_value) {
        var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
        prev_time = var_c82c1dc67dd64b44.time;
        level function_24bc47a077976162(asset, 0, instance);
        var_c82c1dc67dd64b44.time = prev_time;
        continue;
      }

      level reset_time(asset, instance);
    }
  }
}

function private function_6d824fc2bd3cf1a9() {
  self endon(#"death_or_disconnect");
  self endon("<dev string:x38f>" + "<dev string:x37d>");
  childthread function_bf409f2bf4b35b94();
  var_f0a67f118414c800 = self.connection_puzzle.var_1384637964ef9c21;
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[var_f0a67f118414c800.asset].var_c82c1dc67dd64b44[var_f0a67f118414c800.instance];

  while(true) {
    command = utility::waittill_any_return("<dev string:x3aa>", "<dev string:x3c7>", "<dev string:x3e7>", "<dev string:x401>", "<dev string:x41e>", "<dev string:x43f>", "<dev string:x460>", "<dev string:x480>", "<dev string:x4a4>", "<dev string:x4d1>", "<dev string:x501>", "<dev string:x52e>", "<dev string:x55e>", "<dev string:x587>");

    if(var_f0a67f118414c800.var_12711432899d43dc || var_c82c1dc67dd64b44.var_5960edc95081923e) {
      switch (command) {
        case #"hash_76db3adf3289ef14":
          var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][var_f0a67f118414c800.var_53f6ab5c1cae9231].index++;

          if(var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][var_f0a67f118414c800.var_53f6ab5c1cae9231].index >= var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles.size) {
            var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][var_f0a67f118414c800.var_53f6ab5c1cae9231].index = 0;
          }

          break;
        case #"hash_e8c7748746ea8230":
          var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][var_f0a67f118414c800.var_53f6ab5c1cae9231].index--;

          if(var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][var_f0a67f118414c800.var_53f6ab5c1cae9231].index < 0) {
            var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][var_f0a67f118414c800.var_53f6ab5c1cae9231].index = var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles.size - 1;
          }

          break;
        case #"hash_3bf3976d307d011e":
          tile = var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][var_f0a67f118414c800.var_53f6ab5c1cae9231];
          tile.locked = !tile.locked;
          break;
        case #"hash_91d9543d1e456888":
          tile = var_c82c1dc67dd64b44.tiles[var_f0a67f118414c800.var_473a795ccdc4d63b][var_f0a67f118414c800.var_53f6ab5c1cae9231];
          tile.var_f54f2fa4662436e0 = !tile.var_f54f2fa4662436e0;
          break;
        case #"hash_6f57bdbd613d3741":
          if((var_c82c1dc67dd64b44.cols + 1) * var_c82c1dc67dd64b44.rows <= var_9c4a4a66d19adf09.var_7fe3007232f8a74a) {
            if(getdvarint(@ "hash_cc20ecf42c5c23f5", 0)) {
              foreach(connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
                if(isDefined(connection.source.col) && connection.source.col > 0) {
                  connection.source.col++;
                }

                if(isDefined(connection.target.col) && connection.target.col > 0) {
                  connection.target.col++;
                }
              }
            }

            var_af7c515e12b4d349 = getdvarint(@ "hash_50a9d28f1a1206d4", -1);

            if(getdvarint(@ "hash_510d670935e36bc3", 0)) {
              for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
                for(col = var_c82c1dc67dd64b44.cols; col >= var_f0a67f118414c800.var_53f6ab5c1cae9231; col--) {
                  var_c82c1dc67dd64b44.tiles = function_273653d21b86a856(var_c82c1dc67dd64b44.tiles, row, col, row, col - 1);
                }

                function_57257b3f1823837e(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance, row, var_f0a67f118414c800.var_53f6ab5c1cae9231);
              }
            } else {
              for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
                function_57257b3f1823837e(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance, row, var_c82c1dc67dd64b44.cols);
              }
            }

            var_c82c1dc67dd64b44.cols++;
            function_7227ef37be5d33c3(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance);
          }

          break;
        case #"hash_460efdd296b0069a":
          if(var_c82c1dc67dd64b44.cols > 1) {
            if(getdvarint(@ "hash_cc20ecf42c5c23f5", 0)) {
              foreach(connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
                if(isDefined(connection.source.col) && connection.source.col > 0) {
                  connection.source.col--;
                }

                if(isDefined(connection.target.col) && connection.target.col > 0) {
                  connection.target.col--;
                }
              }
            } else {
              foreach(connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
                if(isDefined(connection.source.col) && connection.source.col >= var_c82c1dc67dd64b44.cols - 1) {
                  connection.source.col--;
                }

                if(isDefined(connection.target.col) && connection.target.col >= var_c82c1dc67dd64b44.cols - 1) {
                  connection.target.col--;
                }
              }
            }

            if(getdvarint(@ "hash_510d670935e36bc3", 0)) {
              for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
                for(col = var_f0a67f118414c800.var_53f6ab5c1cae9231; col < var_c82c1dc67dd64b44.cols - 1; col++) {
                  var_c82c1dc67dd64b44.tiles = function_273653d21b86a856(var_c82c1dc67dd64b44.tiles, row, col, row, col + 1);
                }
              }
            }

            for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
              var_c82c1dc67dd64b44.tiles[row][var_c82c1dc67dd64b44.cols] = undefined;
            }

            var_c82c1dc67dd64b44.cols--;

            if(var_f0a67f118414c800.var_53f6ab5c1cae9231 >= var_c82c1dc67dd64b44.cols) {
              var_f0a67f118414c800.var_53f6ab5c1cae9231--;
            }

            function_7227ef37be5d33c3(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance);
          }

          break;
        case #"hash_2ed5a1d322179fa1":
          if((var_c82c1dc67dd64b44.rows + 1) * var_c82c1dc67dd64b44.cols <= var_9c4a4a66d19adf09.var_7fe3007232f8a74a) {
            if(getdvarint(@ "hash_cc20ecf42c5c23f5", 0)) {
              foreach(connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
                if(isDefined(connection.source.row) && connection.source.row > 0) {
                  connection.source.row++;
                }

                if(isDefined(connection.target.row) && connection.target.row > 0) {
                  connection.target.row++;
                }
              }
            }

            var_af7c515e12b4d349 = getdvarint(@ "hash_50a9d28f1a1206d4", -1);

            if(getdvarint(@ "hash_510d670935e36bc3", 0)) {
              for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
                for(row = var_c82c1dc67dd64b44.rows; row > var_f0a67f118414c800.var_473a795ccdc4d63b; row--) {
                  var_c82c1dc67dd64b44.tiles = function_273653d21b86a856(var_c82c1dc67dd64b44.tiles, row, col, row - 1, col);
                }

                function_57257b3f1823837e(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance, var_f0a67f118414c800.var_473a795ccdc4d63b, col);
              }
            } else {
              for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
                function_57257b3f1823837e(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance, var_c82c1dc67dd64b44.rows, col);
              }
            }

            var_c82c1dc67dd64b44.rows++;
            function_7227ef37be5d33c3(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance);
          }

          break;
        case #"hash_281d2cc9a2912ed4":
          if(var_c82c1dc67dd64b44.rows > 1) {
            if(getdvarint(@ "hash_cc20ecf42c5c23f5", 0)) {
              foreach(connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
                if(isDefined(connection.source.row) && connection.source.row > 0) {
                  connection.source.row--;
                }

                if(isDefined(connection.target.row) && connection.target.row > 0) {
                  connection.target.row--;
                }
              }
            } else {
              foreach(connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
                if(isDefined(connection.source.row) && connection.source.row >= var_c82c1dc67dd64b44.rows - 1) {
                  connection.source.row--;
                }

                if(isDefined(connection.target.row) && connection.target.row >= var_c82c1dc67dd64b44.rows - 1) {
                  connection.target.row--;
                }
              }
            }

            if(getdvarint(@ "hash_510d670935e36bc3", 0)) {
              for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
                for(row = var_f0a67f118414c800.var_473a795ccdc4d63b; row < var_c82c1dc67dd64b44.rows - 1; row++) {
                  var_c82c1dc67dd64b44.tiles = function_273653d21b86a856(var_c82c1dc67dd64b44.tiles, row, col, row + 1, col);
                }
              }
            }

            var_c82c1dc67dd64b44.rows--;

            if(var_f0a67f118414c800.var_473a795ccdc4d63b >= var_c82c1dc67dd64b44.rows) {
              var_f0a67f118414c800.var_473a795ccdc4d63b--;
            }

            for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
              var_c82c1dc67dd64b44.tiles[var_c82c1dc67dd64b44.rows][col] = undefined;
            }

            function_7227ef37be5d33c3(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance);
          }

          break;
        case #"hash_73d6389f652ed32c":
          foreach(type, var_abeba98dd270da77 in var_c82c1dc67dd64b44.var_143a10870d75492c) {
            if(!var_abeba98dd270da77.source) {
              var_abeba98dd270da77.source = {
                #type: type, #side: 0, #row: var_f0a67f118414c800.var_473a795ccdc4d63b, #col: var_f0a67f118414c800.var_53f6ab5c1cae9231
              };
              break;
            }
          }

          break;
        case #"hash_cf16486f3856f74b":
          foreach(connection_type in var_c82c1dc67dd64b44.var_143a10870d75492c) {
            if(connection_type.source && connection_type.source.col == var_f0a67f118414c800.var_53f6ab5c1cae9231 && connection_type.source.row == var_f0a67f118414c800.var_473a795ccdc4d63b) {
              connection_type.source = undefined;
              break;
            }
          }

          break;
        case #"hash_1889171a8e83f604":
          foreach(type, var_abeba98dd270da77 in var_c82c1dc67dd64b44.var_143a10870d75492c) {
            if(!var_abeba98dd270da77.target) {
              var_abeba98dd270da77.target = {
                #type: type, #side: 0, #row: var_f0a67f118414c800.var_473a795ccdc4d63b, #col: var_f0a67f118414c800.var_53f6ab5c1cae9231
              };
              break;
            }
          }

          break;
        case #"hash_2956480911217c57":
          foreach(connection_type in var_c82c1dc67dd64b44.var_143a10870d75492c) {
            if(connection_type.target && connection_type.target.col == var_f0a67f118414c800.var_53f6ab5c1cae9231 && connection_type.target.row == var_f0a67f118414c800.var_473a795ccdc4d63b) {
              connection_type.target = undefined;
              break;
            }
          }

          break;
        case #"hash_4edd1f5c56e40f69":
          foreach(connection_type in var_c82c1dc67dd64b44.var_143a10870d75492c) {
            if(connection_type.source && connection_type.source.col == var_f0a67f118414c800.var_53f6ab5c1cae9231 && connection_type.source.row == var_f0a67f118414c800.var_473a795ccdc4d63b) {
              connection_type.source.side++;

              if(connection_type.source.side >= var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5) {
                connection_type.source.side = 0;
              }
            }

            if(connection_type.target && connection_type.target.col == var_f0a67f118414c800.var_53f6ab5c1cae9231 && connection_type.target.row == var_f0a67f118414c800.var_473a795ccdc4d63b) {
              connection_type.target.side++;

              if(connection_type.target.side >= var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5) {
                connection_type.target.side = 0;
              }
            }
          }

          break;
        case #"hash_4d77ad033e0d5609":
          function_7227ef37be5d33c3(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance);
          function_fd984ea8096e2150(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance);
          break;
      }

      var_c82c1dc67dd64b44.var_d137bebf90017d3d = 1;
      level thread function_ed50c9ea7cb175c1(var_f0a67f118414c800.asset, var_f0a67f118414c800.instance);
    }
  }
}

function private function_273653d21b86a856(tiles, var_bb6b9cbbcf680d64, var_e1ac1ebb2fbe7d4a, var_89417e1f594031f0, var_80ea30200f2a2e66) {
  if(!isDefined(tiles[var_bb6b9cbbcf680d64])) {
    tiles[var_bb6b9cbbcf680d64] = [];
  }

  if(!isDefined(tiles[var_bb6b9cbbcf680d64][var_e1ac1ebb2fbe7d4a])) {
    tiles[var_bb6b9cbbcf680d64][var_e1ac1ebb2fbe7d4a] = {};
  }

  target = tiles[var_bb6b9cbbcf680d64][var_e1ac1ebb2fbe7d4a];
  source = tiles[var_89417e1f594031f0][var_80ea30200f2a2e66];
  target.index = source.index;
  target.rotation = source.rotation;
  target.var_89f82d0c47958d45 = source.var_89f82d0c47958d45;
  return tiles;
}

function private function_57257b3f1823837e(asset, instance, row, col) {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_af7c515e12b4d349 = getdvarint(@ "hash_50a9d28f1a1206d4", -1);
  var_53d2644e232ad813 = function_8bad209c1dd9cd6(var_c82c1dc67dd64b44.seed, 0, var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5);
  var_c82c1dc67dd64b44.seed = var_53d2644e232ad813.seed;
  var_c82c1dc67dd64b44.tiles[row][col] = {};
  var_c82c1dc67dd64b44.tiles[row][col].index = var_af7c515e12b4d349 > -1 ? var_af7c515e12b4d349 : function_c0b6d6bdffbcddf1(asset, instance);
  var_c82c1dc67dd64b44.tiles[row][col].rotation = var_53d2644e232ad813.value;
  var_c82c1dc67dd64b44.tiles[row][col].var_89f82d0c47958d45 = var_c82c1dc67dd64b44.tiles[row][col].rotation;
}

function private function_c0b6d6bdffbcddf1(asset, instance) {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_53d2644e232ad813 = function_8bad209c1dd9cd6(var_c82c1dc67dd64b44.seed, 0, var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles.size);
  var_c82c1dc67dd64b44.seed = var_53d2644e232ad813.seed;
  return var_53d2644e232ad813.value;
}

function private function_1191b2b6988c2c84(asset, instance, col, row, side, type) {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_2d7a8c53a6c69937 = var_c82c1dc67dd64b44.tiles[row][col];

  if(!isDefined(var_2d7a8c53a6c69937.inputs)) {
    var_2d7a8c53a6c69937.inputs = [];
  }

  if(!isDefined(var_2d7a8c53a6c69937.var_8ed222d5ef45dd5c)) {
    var_2d7a8c53a6c69937.var_8ed222d5ef45dd5c = [];
  }

  if(isDefined(var_2d7a8c53a6c69937.inputs[side])) {
    return (var_2d7a8c53a6c69937.inputs[side] == type || var_c82c1dc67dd64b44.mixed_types_allowed);
  }

  var_2d7a8c53a6c69937.inputs[side] = type;

  if(var_2d7a8c53a6c69937.triggers) {
    foreach(trigger in var_2d7a8c53a6c69937.triggers) {
      var_e9b6f5014493c183 = (side + var_2d7a8c53a6c69937.rotation) % var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5;

      if(var_e9b6f5014493c183 == trigger.side) {
        if(!isDefined(var_c82c1dc67dd64b44.var_ef25fd52a199891b[trigger.type])) {
          var_c82c1dc67dd64b44.var_ef25fd52a199891b[trigger.type] = [];
        }

        var_bc60eff5ce267db3 = {
          #input: 1, #connection_type: type, #side: trigger.side, #var_dece6391406d0dc7: col, #var_d6781591f6593d3d: row
        };
        var_c82c1dc67dd64b44.var_ef25fd52a199891b[trigger.type][var_c82c1dc67dd64b44.var_ef25fd52a199891b[trigger.type].size] = var_bc60eff5ce267db3;
      }
    }
  }

  if(isDefined(var_2d7a8c53a6c69937.var_8ed222d5ef45dd5c[side])) {
    if(var_2d7a8c53a6c69937.inputs[side] == var_2d7a8c53a6c69937.var_8ed222d5ef45dd5c[side]) {
      if(getdvarint(@ "hash_7e14b6bc411d70a3", 0)) {
        println("<dev string:x314>" + col + "<dev string:x32f>" + row + "<dev string:x5ae>" + getxhashsourcename(type) + "<dev string:x5d0>" + side);
      }

      return 1;
    } else {
      if(getdvarint(@ "hash_7e14b6bc411d70a3", 0)) {
        println("<dev string:x314>" + col + "<dev string:x32f>" + row + "<dev string:x5da>" + getxhashsourcename(type) + "<dev string:x5e7>" + getxhashsourcename(var_2d7a8c53a6c69937.var_8ed222d5ef45dd5c[side]) + "<dev string:x5d0>" + side);
      }

      return var_c82c1dc67dd64b44.mixed_types_allowed;
    }
  } else {
    var_226a0207f0499e92 = (side + var_2d7a8c53a6c69937.rotation) % var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5;
    shift = var_226a0207f0499e92 * (var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5 - 1);
    connection_map = var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[var_2d7a8c53a6c69937.index].connection_map;

    for(i = 0; i < var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5 - 1; i++) {
      if(connection_map & 1 << shift + i) {
        var_5e7c72491db15483 = (side + i + 1) % var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5;
        var_2d7a8c53a6c69937.var_8ed222d5ef45dd5c[var_5e7c72491db15483] = type;
        var_5d4373a7e72bd458 = [[var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_1f810142cf833f2f]](col, row, var_5e7c72491db15483);
        var_7b4ce7c6a4378fbe = {
          #col: col + var_5d4373a7e72bd458.col, #row: row + var_5d4373a7e72bd458.row
        };

        if(var_7b4ce7c6a4378fbe.row >= 0 && var_7b4ce7c6a4378fbe.row < var_c82c1dc67dd64b44.rows && var_7b4ce7c6a4378fbe.col >= 0 && var_7b4ce7c6a4378fbe.col < var_c82c1dc67dd64b44.cols) {
          var_7b4ce7c6a4378fbe.type = type;
          var_7b4ce7c6a4378fbe.side = [[var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_2a6c8df0b9a53f82]](var_5e7c72491db15483);
          var_c82c1dc67dd64b44.var_61b186db26313fd7[var_c82c1dc67dd64b44.var_61b186db26313fd7.size] = var_7b4ce7c6a4378fbe;

          if(getdvarint(@ "hash_7e14b6bc411d70a3", 0)) {
            println("<dev string:x314>" + col + "<dev string:x32f>" + row + "<dev string:x5f4>" + var_7b4ce7c6a4378fbe.col + "<dev string:x32f>" + var_7b4ce7c6a4378fbe.row + "<dev string:x600>" + side + "<dev string:x60d>" + var_7b4ce7c6a4378fbe.side + "<dev string:x617>" + getxhashsourcename(type));
          }
        }

        if(var_2d7a8c53a6c69937.triggers) {
          foreach(trigger in var_2d7a8c53a6c69937.triggers) {
            var_e9b6f5014493c183 = (var_5e7c72491db15483 + var_2d7a8c53a6c69937.rotation) % var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5;

            if(var_e9b6f5014493c183 == trigger.side) {
              if(!isDefined(var_c82c1dc67dd64b44.var_ef25fd52a199891b[trigger.type])) {
                var_c82c1dc67dd64b44.var_ef25fd52a199891b[trigger.type] = [];
              }

              var_bc60eff5ce267db3 = {
                #output: 1, #connection_type: type, #side: trigger.side, #var_dece6391406d0dc7: col, #var_d6781591f6593d3d: row
              };
              var_c82c1dc67dd64b44.var_ef25fd52a199891b[trigger.type][var_c82c1dc67dd64b44.var_ef25fd52a199891b[trigger.type].size] = var_bc60eff5ce267db3;
            }
          }
        }
      }
    }
  }

  return 1;
}

function private function_61b5d1cb7c619ce9(asset, instance) {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];

  if(!isDefined(var_c82c1dc67dd64b44.var_b82461d6e8bf9295)) {
    var_c82c1dc67dd64b44.var_b82461d6e8bf9295 = [];
  }

  foreach(var_ad3a1d6717a73833, var_ef25fd52a199891b in var_c82c1dc67dd64b44.var_ef25fd52a199891b) {
    foreach(var_85712f8ab1cc977 in var_ef25fd52a199891b) {
      found = 0;

      foreach(var_b8ea07600fb7e071 in var_c82c1dc67dd64b44.var_b82461d6e8bf9295[var_ad3a1d6717a73833]) {
        if(var_b8ea07600fb7e071.var_d6781591f6593d3d == var_85712f8ab1cc977.var_d6781591f6593d3d && var_b8ea07600fb7e071.var_dece6391406d0dc7 == var_85712f8ab1cc977.var_dece6391406d0dc7 && var_b8ea07600fb7e071.side == var_85712f8ab1cc977.side && var_b8ea07600fb7e071.connection_type == var_85712f8ab1cc977.connection_type && istrue(var_b8ea07600fb7e071.input) == istrue(var_85712f8ab1cc977.input) && istrue(var_b8ea07600fb7e071.output) == istrue(var_85712f8ab1cc977.output)) {
          found = 1;
          break;
        }
      }

      if(!found && isDefined(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[var_ad3a1d6717a73833].var_b7ad4c4b44311946)) {
        var_bc60eff5ce267db3 = {
          #var_bc60eff5ce267db3: var_85712f8ab1cc977, #instance: instance, #asset: asset
        };
        level notify(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[var_ad3a1d6717a73833].var_b7ad4c4b44311946, var_bc60eff5ce267db3);

        if(getdvarint(@ "hash_7e14b6bc411d70a3", 0) && !getdvarint(@ "hash_d22885815cb38438", 0)) {
          iprintln("<dev string:x621>" + getxhashsourcename(var_ad3a1d6717a73833) + "<dev string:x63f>" + var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[var_ad3a1d6717a73833].var_b7ad4c4b44311946);
        }
      }
    }
  }

  foreach(var_ad3a1d6717a73833, var_b82461d6e8bf9295 in var_c82c1dc67dd64b44.var_b82461d6e8bf9295) {
    foreach(var_b8ea07600fb7e071 in var_b82461d6e8bf9295) {
      found = 0;

      foreach(var_85712f8ab1cc977 in var_c82c1dc67dd64b44.var_ef25fd52a199891b[var_ad3a1d6717a73833]) {
        if(var_b8ea07600fb7e071.var_d6781591f6593d3d == var_85712f8ab1cc977.var_d6781591f6593d3d && var_b8ea07600fb7e071.var_dece6391406d0dc7 == var_85712f8ab1cc977.var_dece6391406d0dc7 && var_b8ea07600fb7e071.side == var_85712f8ab1cc977.side && var_b8ea07600fb7e071.connection_type == var_85712f8ab1cc977.connection_type && istrue(var_b8ea07600fb7e071.input) == istrue(var_85712f8ab1cc977.input) && istrue(var_b8ea07600fb7e071.output) == istrue(var_85712f8ab1cc977.output)) {
          found = 1;
          break;
        }
      }

      if(!found && isDefined(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[var_ad3a1d6717a73833].var_9771dbda1a6c06e1)) {
        var_bc60eff5ce267db3 = {
          #var_bc60eff5ce267db3: var_85712f8ab1cc977, #instance: instance, #asset: asset
        };
        level notify(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[var_ad3a1d6717a73833].var_9771dbda1a6c06e1, var_bc60eff5ce267db3);

        if(getdvarint(@ "hash_7e14b6bc411d70a3", 0) && !getdvarint(@ "hash_d22885815cb38438", 0)) {
          iprintln("<dev string:x644>" + getxhashsourcename(var_ad3a1d6717a73833) + "<dev string:x63f>" + var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_9e06e9b904c0b4c0[var_ad3a1d6717a73833].var_9771dbda1a6c06e1);
        }
      }
    }
  }

  var_c82c1dc67dd64b44.var_b82461d6e8bf9295 = var_c82c1dc67dd64b44.var_ef25fd52a199891b;
}

function private function_914807c14c6d6bad(asset, instance) {
  function_c363b515e1868b43(asset, instance);
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_c82c1dc67dd64b44.var_61b186db26313fd7 = [];
  var_c82c1dc67dd64b44.var_ef25fd52a199891b = [];

  foreach(type, connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
    var_c82c1dc67dd64b44.var_61b186db26313fd7[type] = connection.source;
  }

  var_f0d15163d4d7c26c = 1;

  while(var_c82c1dc67dd64b44.var_61b186db26313fd7.size > 0) {
    var_127c78b5811cef7d = var_c82c1dc67dd64b44.var_61b186db26313fd7;
    var_c82c1dc67dd64b44.var_61b186db26313fd7 = [];

    foreach(input in var_127c78b5811cef7d) {
      if(isDefined(input.col) && isDefined(input.row)) {
        var_f0d15163d4d7c26c &= function_1191b2b6988c2c84(asset, instance, input.col, input.row, input.side, input.type);
      }
    }
  }

  function_61b5d1cb7c619ce9(asset, instance);
  var_74a427047eadf342 = var_f0d15163d4d7c26c;
  var_da9fcdbd79750bf = 0;

  if(var_74a427047eadf342) {
    foreach(type, connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
      var_da9fcdbd79750bf |= isDefined(connection.target);

      if(connection.target && var_c82c1dc67dd64b44.tiles[connection.target.row][connection.target.col].var_8ed222d5ef45dd5c[connection.target.side] != type) {
        var_74a427047eadf342 = 0;
        break;
      }
    }
  }

  if(getdvarint(@ "hash_d22885815cb38438", 0)) {
    var_74a427047eadf342 = 0;
  }

  if(var_74a427047eadf342 && var_da9fcdbd79750bf) {
    thread success(asset, instance);
    return;
  }

  if(getdvarint(@ "hash_7e14b6bc411d70a3", 0) && !getdvarint(@ "hash_d22885815cb38438", 0)) {
    iprintln("<dev string:x664>");
  }
}

function private function_69f4df2974a10ac9(var_9c4a4a66d19adf09, var_c82c1dc67dd64b44, row, col, side) {
  tile = var_c82c1dc67dd64b44.tiles[row][col];
  var_e2b3a5c2a13dacb5 = row * var_c82c1dc67dd64b44.cols + col;
  connection_map = var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].connection_map;
  connection_deadends = var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].connection_deadends;
  var_e9b6f5014493c183 = undefined;
  shift = undefined;

  if(isDefined(side)) {
    var_e9b6f5014493c183 = (side + tile.rotation) % var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5;
    shift = var_e9b6f5014493c183 * (var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5 - 1);
  }

  return {
    #shift: shift, #var_e9b6f5014493c183: var_e9b6f5014493c183, #connection_deadends: connection_deadends, #connection_map: connection_map, #var_e2b3a5c2a13dacb5: var_e2b3a5c2a13dacb5, #tile: tile
  };
}

function private function_9d692ee405d79568(var_9c4a4a66d19adf09, var_c82c1dc67dd64b44, var_e2b3a5c2a13dacb5, parent_index, visited, var_8816ac7cc717e84e) {
  var_d6781591f6593d3d = int(var_e2b3a5c2a13dacb5 / var_c82c1dc67dd64b44.cols);
  var_dece6391406d0dc7 = var_e2b3a5c2a13dacb5 % var_c82c1dc67dd64b44.cols;
  mask = (1 << var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5 - 1) - 1;
  visited[var_e2b3a5c2a13dacb5] = 1;
  var_8816ac7cc717e84e[var_e2b3a5c2a13dacb5] = 1;

  for(side = 0; side < var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5; side++) {
    var_2d7a8c53a6c69937 = function_69f4df2974a10ac9(var_9c4a4a66d19adf09, var_c82c1dc67dd64b44, var_d6781591f6593d3d, var_dece6391406d0dc7, side);

    if(var_2d7a8c53a6c69937.connection_map &mask << var_2d7a8c53a6c69937.shift || var_2d7a8c53a6c69937.connection_deadends & 1 << var_2d7a8c53a6c69937.var_e9b6f5014493c183) {
      var_5d4373a7e72bd458 = [[var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_1f810142cf833f2f]](var_dece6391406d0dc7, var_d6781591f6593d3d, side);
      var_d5c3b9a7d2470781 = var_dece6391406d0dc7 + var_5d4373a7e72bd458.col;
      var_fc0347a7329b5ecb = var_d6781591f6593d3d + var_5d4373a7e72bd458.row;

      if(var_fc0347a7329b5ecb >= 0 && var_fc0347a7329b5ecb < var_c82c1dc67dd64b44.rows && var_d5c3b9a7d2470781 >= 0 && var_d5c3b9a7d2470781 < var_c82c1dc67dd64b44.cols) {
        neighbor = function_69f4df2974a10ac9(var_9c4a4a66d19adf09, var_c82c1dc67dd64b44, var_fc0347a7329b5ecb, var_d5c3b9a7d2470781, [[var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_2a6c8df0b9a53f82]](side));

        if(neighbor.connection_map &mask << neighbor.shift || neighbor.connection_deadends & 1 << neighbor.var_e9b6f5014493c183) {
          if(neighbor.var_e2b3a5c2a13dacb5 == parent_index) {
            continue;
          }

          if(var_8816ac7cc717e84e[neighbor.var_e2b3a5c2a13dacb5]) {
            return true;
          }

          if(!visited[neighbor.var_e2b3a5c2a13dacb5] && function_9d692ee405d79568(var_9c4a4a66d19adf09, var_c82c1dc67dd64b44, neighbor.var_e2b3a5c2a13dacb5, var_e2b3a5c2a13dacb5, visited, var_8816ac7cc717e84e)) {
            return true;
          }
        }
      }
    }
  }

  var_8816ac7cc717e84e[var_e2b3a5c2a13dacb5] = 0;
  return false;
}

function private function_2cbf28c334d856d9(asset, instance) {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  mask = (1 << var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5 - 1) - 1;

  for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
    for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
      for(side = 0; side < var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_442708ae9a56e6a5; side++) {
        var_2d7a8c53a6c69937 = function_69f4df2974a10ac9(var_9c4a4a66d19adf09, var_c82c1dc67dd64b44, row, col, side);

        if(var_2d7a8c53a6c69937.connection_map &mask << var_2d7a8c53a6c69937.shift || var_2d7a8c53a6c69937.connection_deadends & 1 << var_2d7a8c53a6c69937.var_e9b6f5014493c183) {
          var_5d4373a7e72bd458 = [[var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_1f810142cf833f2f]](col, row, side);
          var_d5c3b9a7d2470781 = col + var_5d4373a7e72bd458.col;
          var_fc0347a7329b5ecb = row + var_5d4373a7e72bd458.row;

          if(var_fc0347a7329b5ecb < 0 || var_fc0347a7329b5ecb >= var_c82c1dc67dd64b44.rows || var_d5c3b9a7d2470781 < 0 || var_d5c3b9a7d2470781 >= var_c82c1dc67dd64b44.cols) {
            return;
          }

          neighbor = function_69f4df2974a10ac9(var_9c4a4a66d19adf09, var_c82c1dc67dd64b44, var_fc0347a7329b5ecb, var_d5c3b9a7d2470781, [[var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_2a6c8df0b9a53f82]](side));

          if(!(neighbor.connection_map &mask << neighbor.shift || neighbor.connection_deadends & 1 << neighbor.var_e9b6f5014493c183)) {
            return;
          }
        }
      }
    }
  }

  if(!var_c82c1dc67dd64b44.mixed_types_allowed) {
    visited = [];
    var_8816ac7cc717e84e = [];

    for(var_e2b3a5c2a13dacb5 = 0; var_e2b3a5c2a13dacb5 < var_c82c1dc67dd64b44.rows * var_c82c1dc67dd64b44.cols; var_e2b3a5c2a13dacb5++) {
      if(visited[var_e2b3a5c2a13dacb5]) {
        continue;
      }

      if(function_9d692ee405d79568(var_9c4a4a66d19adf09, var_c82c1dc67dd64b44, var_e2b3a5c2a13dacb5, undefined, visited, var_8816ac7cc717e84e)) {
        return;
      }
    }
  }

  thread success(asset, instance);
}

function private function_ed50c9ea7cb175c1(asset, instance) {
  self notify(#"hash_d1fe6f1abcef6952");
  self endon(#"hash_d1fe6f1abcef6952");
  waittillframeend();
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];

  switch (var_c82c1dc67dd64b44.puzzle_mode ?? "CONNECTIONS") {
    case #"hash_1b11bbbafd23c79e":
      thread function_914807c14c6d6bad(asset, instance);
      break;
    case #"hash_d641d1bec7165c02":
      thread function_2cbf28c334d856d9(asset, instance);
      break;
  }
}

function private success(asset, instance) {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_c82c1dc67dd64b44.completed = 1;
  var_c82c1dc67dd64b44.end_time = undefined;
  delay_time = (var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_4dfec929b4a0bad4 > 0 ? var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_4dfec929b4a0bad4 : 0) + (var_9c4a4a66d19adf09.var_8c51e0668f8930d6 ?? 0);

  if(delay_time > 0) {
    wait delay_time / 1000;
  }

  players = [];

  foreach(player in var_c82c1dc67dd64b44.players) {
    if(isDefined(player.controller)) {
      players[players.size] = player.controller;
      player.controller scripted_widgets::set_state("connection_puzzle", "ConnectionSuccess");
      player notify(#"ConnectionPuzzleCompleted", {
        #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #instance: instance, #asset: asset
      });
    }
  }

  level notify(#"ConnectionPuzzleCompleted", {
    #data: var_c82c1dc67dd64b44.var_2e3bf03447341ea, #players: players, #instance: instance, #asset: asset
  });

  if(getdvarint(@ "hash_7e14b6bc411d70a3", 0)) {
    iprintln("<dev string:x681>");
  }
}

function private function_c363b515e1868b43(asset, instance) {
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_c82c1dc67dd64b44.completed = 0;

  for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
    for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
      var_c82c1dc67dd64b44.tiles[row][col].inputs = undefined;
      var_c82c1dc67dd64b44.tiles[row][col].var_8ed222d5ef45dd5c = undefined;
    }
  }
}

function private function_3fb92bd16a23fa38(var_58feb250bfc251b3) {
  data = {};

  if(tableexists(var_58feb250bfc251b3)) {
    col = 0;
    data.asset = tablelookupbyrow(var_58feb250bfc251b3, 0, col);
    col++;
    data.cols = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
    col++;
    data.rows = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
    col++;
    data.var_61999d41dcd4d94f = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
    col++;
    data.connections = [];

    for(i = 0; i < data.var_61999d41dcd4d94f; i++) {
      type = getxhash("Type" + i);
      data.connections[type] = {
        #target: {}, #source: {}
      };
      var_af3f060dd48785bf = tablelookupbyrow(var_58feb250bfc251b3, 0, col);

      if(var_af3f060dd48785bf != "") {
        data.connections[type].source.side = int(var_af3f060dd48785bf);
        col++;
        data.connections[type].source.col = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
        col++;
        data.connections[type].source.row = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
        col++;
      } else {
        col += 3;
      }

      var_b634ac2559b1f80b = tablelookupbyrow(var_58feb250bfc251b3, 0, col);

      if(var_b634ac2559b1f80b != "") {
        data.connections[type].target.side = int(var_b634ac2559b1f80b);
        col++;
        data.connections[type].target.col = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
        col++;
        data.connections[type].target.row = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
        col++;
        continue;
      }

      col += 3;
    }

    data.var_e6a9ac8a93961ab8 = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
    col++;
    data.tiles = [];

    for(i = 0; i < data.var_e6a9ac8a93961ab8; i++) {
      data.tiles[i] = {};
      data.tiles[i].type = getxhash(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
      col++;
      data.tiles[i].rotation = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
      col++;
      data.tiles[i].col = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
      col++;
      data.tiles[i].row = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col));
      col++;
    }

    data.var_5f964c1be382fdb7 = int(tablelookupbyrow(var_58feb250bfc251b3, 0, col) ?? 0);
  }

  return data;
}

function private function_8dfadec4c3b8f29f(data) {
  assert(isDefined(data.type));
  return getxhash("Type" + int(data.type));
}

function private function_cb0bb261d16a24f7(var_58feb250bfc251b3, data) {
  assert(isDefined(data.row) && isDefined(data.col));
  tile = {};
  tile.type = getxhash(tablelookupbyrow(var_58feb250bfc251b3, data.row, data.col * 2));
  tile.rotation = int(tablelookupbyrow(var_58feb250bfc251b3, data.row, data.col * 2 + 1));
  return tile;
}

function private function_e26c17ec3aa1d38a(var_58feb250bfc251b3, data) {
  assert(isDefined(data.row) && isDefined(data.col));
  tile = {};
  tile.type = getxhash(tablelookupbyrow(var_58feb250bfc251b3, data.row, data.col * 4));
  tile.rotation = int(tablelookupbyrow(var_58feb250bfc251b3, data.row, data.col * 4 + 1));
  tile.locked = int(tablelookupbyrow(var_58feb250bfc251b3, data.row, data.col * 4 + 2)) != 0;
  tile.var_f54f2fa4662436e0 = int(tablelookupbyrow(var_58feb250bfc251b3, data.row, data.col * 4 + 3)) != 0;
  return tile;
}

function private function_c675a0a09dfc1c78(var_58feb250bfc251b3, data) {
  assert(isDefined(data.row));
  assert(isDefined(data.tiles));
  var_5031b338bf7686d7 = data.row;
  var_3ab8c4d4f5ff0646 = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 0) ?? 0);
  var_5031b338bf7686d7++;

  for(i = 0; i < var_3ab8c4d4f5ff0646; i++) {
    var_e2b3a5c2a13dacb5 = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 0) ?? 0);

    if(!isDefined(data.tiles[var_e2b3a5c2a13dacb5].triggers)) {
      data.tiles[var_e2b3a5c2a13dacb5].triggers = [];
    }

    var_bc60eff5ce267db3 = {
      #side: int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 2)), #type: getxhash(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 1))
    };
    data.tiles[var_e2b3a5c2a13dacb5].triggers[data.tiles[var_e2b3a5c2a13dacb5].triggers.size] = var_bc60eff5ce267db3;
    var_5031b338bf7686d7++;
  }

  return var_5031b338bf7686d7;
}

function private function_2c04d4c25e45c246(data) {
  assert(isDefined(data.type));
  return getxhash(data.type);
}

function private function_8feb6016702fd56c(var_58feb250bfc251b3, data) {
  padding = {};
  padding.top = tablelookupbyrow(var_58feb250bfc251b3, data.row, 0) ?? 0;
  padding.bottom = tablelookupbyrow(var_58feb250bfc251b3, data.row, 1) ?? 0;
  padding.left = tablelookupbyrow(var_58feb250bfc251b3, data.row, 2) ?? 0;
  padding.right = tablelookupbyrow(var_58feb250bfc251b3, data.row, 3) ?? 0;
  return padding;
}

function private function_af0ab05983ed6d27(var_9cfbdfc2d57e1de8, var_58feb250bfc251b3) {
  data = {};
  var_5031b338bf7686d7 = 0;
  version = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 0));
  var_2e9e66f8846e16ee = level.connection_puzzle.var_7e94add7de9064b0[version];
  assert(isDefined(var_2e9e66f8846e16ee[#"hash_89adc3d6acbad06c"]));
  assert(isDefined(var_2e9e66f8846e16ee[#"hash_149be57200872be3"]));

  if(version > 0) {
    var_5031b338bf7686d7++;
  }

  data.asset = hashcat(%"scriptedwidget:", tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 0));
  data.cols = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 1));
  data.rows = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 2));
  var_143a10870d75492c = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 3));
  var_5031b338bf7686d7++;
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[var_9cfbdfc2d57e1de8].var_9c4a4a66d19adf09;
  data.connections = [];

  if(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_143a10870d75492c) {
    foreach(var_f3dc352df97f52c8, type in var_9c4a4a66d19adf09.var_c5b0df91e93786f5.var_143a10870d75492c) {
      data.connections[var_f3dc352df97f52c8] = {
        #target: {}, #source: {}
      };
    }
  }

  for(i = 0; i < var_143a10870d75492c; i++) {
    type = [[var_2e9e66f8846e16ee[#"hash_89adc3d6acbad06c"]]]({
      #type: tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 0)
    });
    assert(isDefined(data.connections[type]), "<dev string:x6a4>" + getxhashsourcename(type) + "<dev string:x6ba>" + getxhashsourcename(var_9cfbdfc2d57e1de8) + "<dev string:x6d6>" + getxhashsourcename(data.asset) + "<dev string:x6fb>");
    var_af3f060dd48785bf = tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 1);

    if(var_af3f060dd48785bf != "-") {
      data.connections[type].source.side = int(var_af3f060dd48785bf);
      data.connections[type].source.col = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 2));
      data.connections[type].source.row = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 3));
    }

    var_b634ac2559b1f80b = tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 4);

    if(var_b634ac2559b1f80b != "-") {
      data.connections[type].target.side = int(var_b634ac2559b1f80b);
      data.connections[type].target.col = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 5));
      data.connections[type].target.row = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 6));
    }

    var_5031b338bf7686d7++;
  }

  data.tiles = [];
  var_e2b3a5c2a13dacb5 = 0;

  for(row = 0; row < data.rows; row++) {
    for(col = 0; col < data.cols; col++) {
      data.tiles[var_e2b3a5c2a13dacb5] = [[var_2e9e66f8846e16ee[#"hash_149be57200872be3"]]](var_58feb250bfc251b3, {
        #col: col, #row: var_5031b338bf7686d7
      });
      var_e2b3a5c2a13dacb5++;
    }

    var_5031b338bf7686d7++;
  }

  if(isDefined(var_2e9e66f8846e16ee[#"gettriggers"])) {
    var_5031b338bf7686d7 = [[var_2e9e66f8846e16ee[#"gettriggers"]]](var_58feb250bfc251b3, {
      #tiles: data.tiles, #row: var_5031b338bf7686d7
    });
  }

  if(isDefined(var_2e9e66f8846e16ee[#"hash_f0fd527767ccb544"])) {
    data.padding = [[var_2e9e66f8846e16ee[#"hash_f0fd527767ccb544"]]](var_58feb250bfc251b3, {
      #row: var_5031b338bf7686d7
    });
    var_5031b338bf7686d7++;
  } else {
    data.padding = {
      #right: 0, #left: 0, #bottom: 0, #top: 0
    };
  }

  data.var_5f964c1be382fdb7 = int(tablelookupbyrow(var_58feb250bfc251b3, var_5031b338bf7686d7, 0) ?? 0);
  return data;
}

function private function_e15502a7f37cae1c(var_9cfbdfc2d57e1de8, var_58feb250bfc251b3) {
  if(isDefined(var_58feb250bfc251b3) && tableexists(var_58feb250bfc251b3)) {
    var_cc48735c9f8faaca = tablelookupgetnumrows(var_58feb250bfc251b3);

    if(var_cc48735c9f8faaca == 1) {
      return function_3fb92bd16a23fa38(var_58feb250bfc251b3);
    }

    return function_af0ab05983ed6d27(var_9cfbdfc2d57e1de8, var_58feb250bfc251b3);
  }

  return {};
}

function private function_920fc16d3334fa94(asset, instance) {
  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  var_519993193a8fe4d6 = getDvar(@ "hash_638803a5cb98272a");
  setdevdvar(@ "hash_638803a5cb98272a", "<dev string:x6fe>");
  setdevdvar(@ "hash_20973a208000269e", 0);

  if(var_519993193a8fe4d6 != "<dev string:x6fe>") {
    index = 0;
    data = strtok(var_519993193a8fe4d6, "<dev string:x6ff>");
    version = int(data[index]);
    assert(version == 4);
    index++;
    assert(asset == data[index]);
    index++;
    var_c82c1dc67dd64b44.cols = int(data[index]);
    index++;
    var_c82c1dc67dd64b44.rows = int(data[index]);
    index++;
    var_143a10870d75492c = int(data[index]);
    index++;

    foreach(connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
      connection = {
        #target: {}, #source: {}
      };
    }

    for(i = 0; i < var_143a10870d75492c; i++) {
      connection_type = getxhash(data[index]);
      index++;
      var_af3f060dd48785bf = data[index];

      if(var_af3f060dd48785bf != "<dev string:x701>") {
        var_c82c1dc67dd64b44.var_143a10870d75492c[connection_type].source.side = int(var_af3f060dd48785bf);
        index++;
        var_c82c1dc67dd64b44.var_143a10870d75492c[connection_type].source.col = int(data[index]);
        index++;
        var_c82c1dc67dd64b44.var_143a10870d75492c[connection_type].source.row = int(data[index]);
        index++;
      } else {
        index += 3;
      }

      var_b634ac2559b1f80b = data[index];

      if(var_b634ac2559b1f80b != "<dev string:x701>") {
        var_c82c1dc67dd64b44.var_143a10870d75492c[connection_type].target.side = int(var_b634ac2559b1f80b);
        index++;
        var_c82c1dc67dd64b44.var_143a10870d75492c[connection_type].target.col = int(data[index]);
        index++;
        var_c82c1dc67dd64b44.var_143a10870d75492c[connection_type].target.row = int(data[index]);
        index++;
        continue;
      }

      index += 3;
    }

    var_c82c1dc67dd64b44.tiles = [];

    for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
      var_c82c1dc67dd64b44.tiles[row] = [];

      for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
        var_c82c1dc67dd64b44.tiles[row][col] = {};
        var_c82c1dc67dd64b44.tiles[row][col].index = int(data[index]);
        index++;
        var_c82c1dc67dd64b44.tiles[row][col].rotation = int(data[index]);
        index++;
        var_c82c1dc67dd64b44.tiles[row][col].locked = int(data[index]);
        index++;
        var_c82c1dc67dd64b44.tiles[row][col].var_f54f2fa4662436e0 = int(data[index]);
        index++;
        var_c82c1dc67dd64b44.tiles[row][col].var_89f82d0c47958d45 = var_c82c1dc67dd64b44.tiles[row][col].rotation;
      }
    }

    var_3ab8c4d4f5ff0646 = int(data[index] ?? 0);
    index++;

    for(i = 0; i < var_3ab8c4d4f5ff0646; i++) {
      var_e2b3a5c2a13dacb5 = int(data[index]);
      index++;
      trigger_name = data[index];
      index++;
      var_f1d064cabf7ccd30 = int(data[index]);
      index++;

      if(isDefined(trigger_name)) {
        col = var_e2b3a5c2a13dacb5 % var_c82c1dc67dd64b44.cols;
        row = int(floor(var_e2b3a5c2a13dacb5 / var_c82c1dc67dd64b44.cols));

        if(!isDefined(var_c82c1dc67dd64b44.tiles[row][col].triggers)) {
          var_c82c1dc67dd64b44.tiles[row][col].triggers = [];
        }

        var_bc60eff5ce267db3 = {
          #side: var_f1d064cabf7ccd30, #type: trigger_name
        };
        var_c82c1dc67dd64b44.tiles[row][col].triggers[var_c82c1dc67dd64b44.tiles[row][col].triggers.size] = var_bc60eff5ce267db3;
      }
    }

    padding = {};
    padding.top = data[index];
    index++;
    padding.bottom = data[index];
    index++;
    padding.left = data[index];
    index++;
    padding.right = data[index];
    index++;
    var_c82c1dc67dd64b44.padding = padding;
    var_c82c1dc67dd64b44.var_5f964c1be382fdb7 = int(data[index] ?? 0);
    iprintlnbold("<dev string:x703>");
  }
}

function private function_fd984ea8096e2150(asset, instance) {
  if(!isDefined(instance)) {
    instance = "<dev string:x5d>";
  }

  var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
  var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];
  function_920fc16d3334fa94(asset, instance);
  file_path = "<dev string:x732>";
  file_name = getDvar(@ "hash_b31524a3ea1baaa5");
  var_e55d33f555f072b8 = "<dev string:x74f>";
  file = file_path + file_name + var_e55d33f555f072b8;
  file_id = undefined;

  if(getdvarint(@ "hash_cee693e3d173cb93", 0)) {
    file_id = openfile(file, "<dev string:x754>");
  } else {
    var_8638cb0aa794c257 = 0;

    while(true) {
      file_id = openfile(file, "<dev string:x75a>");

      if(file_id != -1) {
        var_8638cb0aa794c257++;
        file = file_path + file_name + "<dev string:x75f>" + var_8638cb0aa794c257 + var_e55d33f555f072b8;
        closefile(file_id);
        continue;
      }

      file_name = file_name + "<dev string:x75f>" + var_8638cb0aa794c257;
      file_id = openfile(file, "<dev string:x754>");
      break;
    }
  }

  lines = [];
  lines[0] = "<dev string:x761>";
  lines[1] = "<dev string:x6fe>" + 4;
  lines[2] = "<dev string:x771>";
  var_99ccac2be8580bb4 = 3;
  lines[var_99ccac2be8580bb4] = removesubstr(getxhashsourcename(asset), "<dev string:x793>") + "<dev string:x6ff>" + var_c82c1dc67dd64b44.cols + "<dev string:x6ff>" + var_c82c1dc67dd64b44.rows + "<dev string:x6ff>";
  lines[var_99ccac2be8580bb4 + 1] = "<dev string:x7a3>";
  var_27861a0ea7ec4d0f = var_99ccac2be8580bb4 + 2;
  var_bf07db9deb1a4ae9 = 0;

  foreach(type, connection in var_c82c1dc67dd64b44.var_143a10870d75492c) {
    if(!connection.source && !connection.target) {
      continue;
    }

    lines[var_27861a0ea7ec4d0f] = "<dev string:x6fe>" + getxhashsourcename(type) + "<dev string:x6ff>";

    if(connection.source) {
      lines[var_27861a0ea7ec4d0f] += connection.source.side + "<dev string:x6ff>" + connection.source.col + "<dev string:x6ff>" + connection.source.row + "<dev string:x6ff>";
    } else {
      lines[var_27861a0ea7ec4d0f] += "<dev string:x83a>";
    }

    if(connection.target) {
      lines[var_27861a0ea7ec4d0f] += connection.target.side + "<dev string:x6ff>" + connection.target.col + "<dev string:x6ff>" + connection.target.row + "<dev string:x6ff>";
    } else {
      lines[var_27861a0ea7ec4d0f] += "<dev string:x83a>";
    }

    var_27861a0ea7ec4d0f++;
    var_bf07db9deb1a4ae9++;
  }

  lines[var_99ccac2be8580bb4] += var_bf07db9deb1a4ae9;
  lines[var_27861a0ea7ec4d0f] = "<dev string:x842>";
  var_27861a0ea7ec4d0f++;
  var_3ab8c4d4f5ff0646 = 0;
  triggers = [];

  for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
    lines[var_27861a0ea7ec4d0f] = "<dev string:x6fe>";

    for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
      tile = var_c82c1dc67dd64b44.tiles[row][col];
      lines[var_27861a0ea7ec4d0f] += getxhashsourcename(var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[tile.index].name) + "<dev string:x6ff>";
      lines[var_27861a0ea7ec4d0f] += tile.rotation + "<dev string:x6ff>";
      lines[var_27861a0ea7ec4d0f] += (tile.locked ?? 0) + "<dev string:x6ff>";
      lines[var_27861a0ea7ec4d0f] += (tile.var_f54f2fa4662436e0 ?? 0) + "<dev string:x6ff>";

      if(isarray(tile.triggers) && tile.triggers.size > 0) {
        var_3ab8c4d4f5ff0646 += tile.triggers.size;

        foreach(trigger in tile.triggers) {
          var_bc60eff5ce267db3 = {
            #side: trigger.side, #type: trigger.type, #var_e2b3a5c2a13dacb5: row * var_c82c1dc67dd64b44.cols + col
          };
          triggers[triggers.size] = var_bc60eff5ce267db3;
        }
      }
    }

    var_27861a0ea7ec4d0f++;
  }

  lines[var_27861a0ea7ec4d0f] = "<dev string:x875>";
  var_27861a0ea7ec4d0f++;
  lines[var_27861a0ea7ec4d0f] = "<dev string:x6fe>" + var_3ab8c4d4f5ff0646;
  var_27861a0ea7ec4d0f++;

  foreach(trigger in triggers) {
    lines[var_27861a0ea7ec4d0f] = "<dev string:x6fe>" + trigger.var_e2b3a5c2a13dacb5 + "<dev string:x6ff>" + trigger.type + "<dev string:x6ff>" + trigger.side;
    var_27861a0ea7ec4d0f++;
  }

  lines[var_27861a0ea7ec4d0f] = "<dev string:x8aa>";
  var_27861a0ea7ec4d0f++;
  lines[var_27861a0ea7ec4d0f] = "<dev string:x6fe>" + var_c82c1dc67dd64b44.padding.top + "<dev string:x6ff>" + var_c82c1dc67dd64b44.padding.bottom + "<dev string:x6ff>" + var_c82c1dc67dd64b44.padding.left + "<dev string:x6ff>" + var_c82c1dc67dd64b44.padding.right;
  var_27861a0ea7ec4d0f++;
  lines[var_27861a0ea7ec4d0f] = "<dev string:x8ce>";
  var_27861a0ea7ec4d0f++;

  foreach(player in var_c82c1dc67dd64b44.players) {
    if(player.controller == self) {
      lines[var_27861a0ea7ec4d0f] = "<dev string:x6fe>" + player.selection;
      var_27861a0ea7ec4d0f++;
      break;
    }
  }

  data = "<dev string:x6fe>";

  foreach(line in lines) {
    data += line + "<dev string:x8d9>";
  }

  fprintln(file_id, data);
  closefile(file_id);
  platform = "<dev string:x6fe>";

  if(self ispcplayer()) {
    platform = "<dev string:x8db>";
  } else if(self function_787b88bd6601ec4a()) {
    platform = "<dev string:x8de>";
  } else if(self function_71b99fed77af9be5()) {
    platform = "<dev string:x8e2>";
  }

  iprintlnbold("<dev string:x8e6>" + file_name + "<dev string:x901>" + platform + "<dev string:x916>" + file_path);
  println("<dev string:x8e6>" + file_name + "<dev string:x901>" + platform + "<dev string:x916>" + file_path);

  if(getdvarint(@ "hash_b63e976f8b82405a", 1)) {
    function_4dd02aeebdccd749(file_path);
  }
}

function private function_7227ef37be5d33c3(asset, instance) {
  if(getdvarint(@ "hash_7e14b6bc411d70a3", 0)) {
    var_9c4a4a66d19adf09 = level.connection_puzzle.assets[asset].var_9c4a4a66d19adf09;
    var_c82c1dc67dd64b44 = level.connection_puzzle.assets[asset].var_c82c1dc67dd64b44[instance];

    for(row = 0; row < var_c82c1dc67dd64b44.rows; row++) {
      for(col = 0; col < var_c82c1dc67dd64b44.cols; col++) {
        println("<dev string:x314>" + col + "<dev string:x32f>" + row + "<dev string:x332>" + var_9c4a4a66d19adf09.var_c5b0df91e93786f5.tiles[var_c82c1dc67dd64b44.tiles[row][col].index].name + "<dev string:x33c>" + var_c82c1dc67dd64b44.tiles[row][col].rotation + "<dev string:x928>" + istrue(var_c82c1dc67dd64b44.tiles[row][col].locked) + "<dev string:x933>" + !var_c82c1dc67dd64b44.tiles[row][col].var_f54f2fa4662436e0);
      }
    }
  }
}

function function_3829c02def27e2e0() {
  setdevdvarifuninitialized(@ "hash_381b0cc00993bf9b", 0);
  setdevdvarifuninitialized(@ "hash_b31524a3ea1baaa5", "<dev string:x942>");
  setdevdvarifuninitialized(@ "hash_cee693e3d173cb93", 0);
  setdevdvarifuninitialized(@ "hash_b63e976f8b82405a", 1);
  setdevdvarifuninitialized(@ "hash_d22885815cb38438", 0);
  setdevdvarifuninitialized(@ "hash_cc20ecf42c5c23f5", 1);
  setdevdvarifuninitialized(@ "hash_510d670935e36bc3", 1);
  setdevdvarifuninitialized(@ "hash_50a9d28f1a1206d4", -1);
  setdevdvarifuninitialized(@ "hash_7e14b6bc411d70a3", 0);
  setdevdvarifuninitialized(@ "hash_11092a5c24aff1f5", -1);
  setdevdvarifuninitialized(@ "hash_638803a5cb98272a", "<dev string:x6fe>");
  setdevdvarifuninitialized(@ "hash_20973a208000269e", 0);
  setdevdvarifuninitialized(@ "hash_33d8d60aefa7ce3", 1);
  setdevdvarifuninitialized(@ "hash_625521b424364d64", 0);
  utility::flag_wait("<dev string:x95b>");
  devgui::function_9082edeb5db93280("<dev string:x978>");
  devgui::function_eaac4ba4b3caf621("<dev string:x98b>", @ "hash_381b0cc00993bf9b");
  devgui::function_eaac4ba4b3caf621("<dev string:x997>", @ "hash_d22885815cb38438");
  devgui::function_eaac4ba4b3caf621("<dev string:x9ae>", @ "hash_cee693e3d173cb93");
  devgui::function_eaac4ba4b3caf621("<dev string:x9d7>", @ "hash_b63e976f8b82405a");
  devgui::function_eaac4ba4b3caf621("<dev string:xa00>", @ "hash_510d670935e36bc3");
  devgui::function_eaac4ba4b3caf621("<dev string:xa29>", @ "hash_cc20ecf42c5c23f5");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa52>", "<dev string:xa73>", &function_c31ed1cd948a0a76);
  devgui::function_581b7f2e243b8ae4("<dev string:xa7d>", "<dev string:xa9a>");
  devgui::function_581b7f2e243b8ae4("<dev string:xac1>", "<dev string:xac7>");
  devgui::function_eaac4ba4b3caf621("<dev string:xadf>", @ "hash_7e14b6bc411d70a3");
  devgui::function_eaac4ba4b3caf621("<dev string:xaec>", @ "hash_33d8d60aefa7ce3");
  var_aa9dd8fc367eda26 = getarraykeys(level.scripted_widgets.widget_types);

  foreach(asset in var_aa9dd8fc367eda26) {
    asset_name = getxhashsourcename(asset);

    if(issubstr(asset_name, "<dev string:x37d>") && !issubstr(asset_name, "<dev string:xb05>") && !issubstr(asset_name, "<dev string:xb0a>") && !issubstr(asset_name, "<dev string:xb14>")) {
      asset_name = removesubstr(asset_name, "<dev string:x793>");
      params = scripted_widgets::function_734a525a9edf873d(asset);
      params = arraysort(getarraykeys(params));

      foreach(param_name in params) {
        param_name = getxhashsourcename(param_name);
        devgui::function_cd4e263c1f3018ae("<dev string:xb1d>" + asset_name + "<dev string:xb23>" + param_name + "<dev string:xb25>", "<dev string:xb30>" + asset_name + "<dev string:xb36>" + param_name + "<dev string:xb36>" + 0, &function_53e2c4b65df08d37, 0);
        devgui::function_cd4e263c1f3018ae("<dev string:xb1d>" + asset_name + "<dev string:xb23>" + param_name + "<dev string:xb38>", "<dev string:xb30>" + asset_name + "<dev string:xb36>" + param_name + "<dev string:xb36>" + 1, &function_53e2c4b65df08d37, 0);
      }
    }
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:xb4d>", "<dev string:xb53>", &function_49b194b39d5e5311, 0);
  devgui::function_77df7fe7dd273e10();
}

function private function_c31ed1cd948a0a76() {
  self notify(#"hash_683a4a7fd0f7378f");
  self endon(#"hash_683a4a7fd0f7378f");
  setdevdvar(@ "hash_20973a208000269e", 1);

  while(getDvar(@ "hash_638803a5cb98272a", "<dev string:x6fe>") == "<dev string:x6fe>") {
    waitframe();
  }

  foreach(player in level.players) {
    if(isDefined(player.connection_puzzle.var_1384637964ef9c21)) {
      level thread function_920fc16d3334fa94(player.connection_puzzle.var_1384637964ef9c21.asset, player.connection_puzzle.var_1384637964ef9c21.instance);
    }
  }
}

function private function_53e2c4b65df08d37(params) {
  asset = params[0];
  layout = params[1];
  randomize = int(params[2]);
  instance = "<dev string:x15e>";
  time = getdvarint(@ "hash_11092a5c24aff1f5", -1);
  level function_63faa73f96ef8b00(asset, layout, instance, getdvarint(@ "hash_33d8d60aefa7ce3", 1));

  if(time >= 0) {
    function_24bc47a077976162(asset, time, instance);
  }

  if(randomize) {
    function_d4f160937f1fdc0d(asset, instance);
  }

  foreach(player in level.players) {
    player close(0);
    wait 0.1;
    player thread open(asset, instance, 0);
  }
}

function private function_49b194b39d5e5311(params) {
  foreach(player in level.players) {
    player close(0);
  }
}

# /