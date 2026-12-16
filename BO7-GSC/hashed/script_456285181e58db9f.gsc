/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_456285181e58db9f.gsc
**********************************************/

#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_8818f0d84e34e2bb;

function private autoexec function_10e6462b25871cbd() {
  utility::registersharedfunc(#"hash_591d5e7ae6622870", #"init_debug", &init_debug);
  utility::registersharedfunc(#"hash_591d5e7ae6622870", #"hash_3cb77d76691c1485", &function_9b515861da4008e7);
}

function private function_9b515861da4008e7() {
  level thread function_11b44476f516508e();
}

function init_debug() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x43>", &function_6513f4dd475502d3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x65>", "<dev string:x7e>", &function_728420d33d5e4f47);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9c>", "<dev string:xb3>", &function_d6e2a13c6d40e7d0);
  devgui::function_77df7fe7dd273e10();
}

function function_11b44476f516508e() {
  level endon(#"game_ended");
  level.var_8887cc996f44515e = utility::getStructArray("<dev string:xd2>", "<dev string:xde>");
  level.var_478e2a05269c0d46 = getdvarint(@ "hash_3df94caabfcf1e0f", 0);

  if(!level.var_478e2a05269c0d46) {
    return;
  }

  level waittill(#"prematch_over");
  player = level.players[0];
  player waittill(#"hash_fe6807262d8f0a22");
  function_8510a394ddc71353();
}

function function_6513f4dd475502d3() {
  if(level.var_ce8c61b1e73fca09) {
    level.var_ce8c61b1e73fca09 = undefined;
    level notify(#"hash_2b53473cbfa48743");
    printtoscreen2d(400, 300, "<dev string:xf0>", (1, 0, 0), 1, 15);
    return;
  }

  level.var_478e2a05269c0d46 = getdvarint(@ "hash_3df94caabfcf1e0f", 12);
  function_8510a394ddc71353();
}

function function_8510a394ddc71353() {
  level.var_ce8c61b1e73fca09 = 1;
  var_5b2cf4681042f093 = level.var_8887cc996f44515e;

  if(var_5b2cf4681042f093 && var_5b2cf4681042f093.size > 0) {
    player = level.players[0];
    player thread function_23e6caa34b343d91(player, var_5b2cf4681042f093);
  }
}

function function_23e6caa34b343d91(player, var_5b2cf4681042f093) {
  level endon(#"game_ended");
  level endon(#"hash_2b53473cbfa48743");
  player notifyonplayercommand("<dev string:x108>", "<dev string:x119>");
  player notifyonplayercommand("<dev string:x123>", "<dev string:x134>");
  index = level.var_61d0756f81cd345d ?? 0;

  while(true) {
    item = var_5b2cf4681042f093[index];
    groundpos = getgroundposition(item.origin, 25);
    destination = (groundpos ?? item.origin) + (0, 0, 35);
    label = item.script_parameters ?? "<dev string:x13e>";
    player setOrigin(destination);
    printtoscreen2d(400, 300, "<dev string:x156>" + index + 1 + "<dev string:x158>" + var_5b2cf4681042f093.size + "<dev string:x15a>" + label, (1, 1, 1), 1, 15);
    thread function_b57158b4a9ec3002(player, item.origin);
    player notify(#"hash_fc4856e05253cf68");
    thread function_34aa6ee7f6d6e8aa(player);
    input = player utility::waittill_any_return("<dev string:x108>", "<dev string:x123>", "<dev string:x15d>");

    if(input == "<dev string:x123>") {
      index = (index - 1 + var_5b2cf4681042f093.size) % var_5b2cf4681042f093.size;
    } else {
      index = (index + 1) % var_5b2cf4681042f093.size;
    }

    level.var_61d0756f81cd345d = index;
  }
}

function function_34aa6ee7f6d6e8aa(player) {
  level endon(#"game_ended");
  level endon(#"hash_2b53473cbfa48743");
  player endon(#"hash_fc4856e05253cf68");
  wait level.var_478e2a05269c0d46;
  player notify(#"time_elapsed");
}

function function_b57158b4a9ec3002(player, itemorigin) {
  player endon(#"hash_4a83a99ca6755702");
  player endon(#"hash_d05dbb547f23bbd6");
  player endon(#"time_elapsed");
  level endon(#"hash_2b53473cbfa48743");

  while(true) {
    debug::line(player, itemorigin, (1, 0, 0), 0.1);
    waitframe();
  }
}

function function_728420d33d5e4f47() {
  currentweapon = level.players[0] getcurrentweapon();

  if(!isweapon(currentweapon)) {
    return;
  }

  camo = getweaponcamoname(currentweapon) ?? "<dev string:x16a>";
  default_attachments = getweapondefaultattachments(currentweapon);
  var_9dfeb02640d0aaea = currentweapon.basename + "<dev string:x174>" + camo;

  foreach(attachment in currentweapon.attachments) {
    attachmententry = attachment;

    if(arraycontains(default_attachments, attachment)) {
      attachmententry = "<dev string:x176>" + attachmententry;
    }

    var_9dfeb02640d0aaea = var_9dfeb02640d0aaea + "<dev string:x174>" + attachmententry;
  }

  filenum = openfile("<dev string:x17f>", "<dev string:x192>");
  fprintln(filenum, var_9dfeb02640d0aaea);
  closefile(filenum);
}

function function_d6e2a13c6d40e7d0() {
  filenum = openfile("<dev string:x17f>", "<dev string:x199>");
  closefile(filenum);
}

# /