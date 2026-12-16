/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\art.gsc
**************************************/

#using scripts\common\utility;

#namespace art;

function main() {
  if(getdvarint(@ "nodebug", 0) >= 1) {
    return;
  }

  setdevdvarifuninitialized(@ "scr_art_tweak", 0);
  thread tweakart();
  tess_init();

  if(!isDefined(level.script)) {
    level.script = tolower(getDvar(@ "g_mapname"));
  }
}

function inittweaks() {
  setdevdvar(@ "r_artusetweaks", 1);

  if(!isDefined(level.buttons)) {
    level.buttons = [];
  }

  level._clearalltextafterhudelem = 0;
  iprintlnbold("<dev string:x24>");
  hud_init();
}

function tweakart() {
  if(!isDefined(level.tweakfile)) {
    level.tweakfile = 0;
  }

  setdevdvar(@ "scr_fog_fraction", "<dev string:x36>");
  setdevdvar(@ "scr_art_dump", "<dev string:x3a>");
  printed = 0;

  for(;;) {
    while(getdvarint(@ "scr_art_tweak", 0) == 0) {
      wait 0.05;
    }

    if(!printed) {
      printed = 1;
      inittweaks();
    }

    dumpsettings();
    wait 0.05;
  }
}

function tess_init() {
  using_tessellation = getdvarint(@ "r_tessellation");

  if(using_tessellation == 0) {
    return;
  }

  level.tess = spawnStruct();
  level.tess.cutoff_distance_current = 635;
  level.tess.cutoff_distance_goal = level.tess.cutoff_distance_current;
  level.tess.cutoff_falloff_current = 587;
  level.tess.cutoff_falloff_goal = level.tess.cutoff_falloff_current;
  level.tess.time_remaining = 0;
  setDvar(@ "r_tessellationcutoffdistance", level.tess.cutoff_distance_current);
  setDvar(@ "r_tessellationcutofffalloff", level.tess.cutoff_falloff_current);
  thread tess_update();
}

function tess_set_goal(cutoff_distance, cutoff_falloff, blend_time) {
  level.tess.cutoff_distance_goal = cutoff_distance;
  level.tess.cutoff_falloff_goal = cutoff_falloff;
  level.tess.time_remaining = blend_time;
}

function tess_update() {
  while(true) {
    var_1808ebd26a0d7895 = level.tess.cutoff_distance_current;
    cutoff_falloff_old = level.tess.cutoff_falloff_current;
    waitframe();

    if(level.tess.time_remaining > 0) {
      frames = level.tess.time_remaining * 20;
      distance_increment = (level.tess.cutoff_distance_goal - level.tess.cutoff_distance_current) / frames;
      falloff_increment = (level.tess.cutoff_falloff_goal - level.tess.cutoff_falloff_current) / frames;
      level.tess.cutoff_distance_current += distance_increment;
      level.tess.cutoff_falloff_current += falloff_increment;
      level.tess.time_remaining -= level.framedurationseconds;
    } else {
      level.tess.cutoff_distance_current = level.tess.cutoff_distance_goal;
      level.tess.cutoff_falloff_current = level.tess.cutoff_falloff_goal;
    }

    if(var_1808ebd26a0d7895 != level.tess.cutoff_distance_current) {
      setDvar(@ "r_tessellationcutoffdistance", level.tess.cutoff_distance_current);
    }

    if(cutoff_falloff_old != level.tess.cutoff_falloff_current) {
      setDvar(@ "r_tessellationcutofffalloff", level.tess.cutoff_falloff_current);
    }
  }
}

function dumpsettings() {
  if(getdvarint(@ "scr_art_dump") == 0) {
    return 0;
  }

  setdevdvar(@ "scr_art_dump", "<dev string:x3a>");
  utility:: fileprint_launcher_start_file();
    utility:: fileprint_launcher( "<dev string:x3c>" );
    utility:: fileprint_launcher( "<dev string:x8f>" );
    utility:: fileprint_launcher( "<dev string:x96>" );
    utility:: fileprint_launcher( "<dev string:x98>" );
    utility:: fileprint_launcher( "<dev string:xb1>" );

    if(!utility:: fileprint_launcher_end_file( "<dev string:xb3>" + level.script + "<dev string:xd3>", 1 ) )
      {
        return;
      }

      iprintlnbold("<dev string:xdc>"); println("<dev string:xed>");
    }

  function button_down(btn, btn2) {
    pressed = level.players[0] buttonPressed(btn);

    if(!pressed) {
      pressed = level.players[0] buttonPressed(btn2);
    }

    if(!isDefined(level.buttons[btn])) {
      level.buttons[btn] = 0;
    }

    if(gettime() < level.buttons[btn]) {
      return 0;
    }

    level.buttons[btn] = gettime() + 400;
    return pressed;
  }

  function hud_init() {
    listsize = 7;
    hudelems = [];
    spacer = 15;
    div = int(listsize / 2);
    org = 240 - div * spacer;
    alphainc = 0.5 / div;
    alpha = alphainc;

    for(i = 0; i < listsize; i++) {
      hudelems[i] = _newhudelem();
      hudelems[i].location = 0;
      hudelems[i].alignx = "<dev string:x10a>";
      hudelems[i].aligny = "<dev string:x10f>";
      hudelems[i].foreground = 1;
      hudelems[i].fontscale = 2;
      hudelems[i].sort = 20;

      if(i == div) {
        hudelems[i].alpha = 1;
      } else {
        hudelems[i].alpha = alpha;
      }

      hudelems[i].x = 20;
      hudelems[i].y = org;
      hudelems[i] _settext("<dev string:x116>");

      if(i == div) {
        alphainc *= -1;
      }

      alpha += alphainc;
      org += spacer;
    }

    level.spam_group_hudelems = hudelems;
  }

  function _newhudelem() {
    if(!isDefined(level.scripted_elems)) {
      level.scripted_elems = [];
    }

    elem = newhudelem();
    level.scripted_elems[level.scripted_elems.size] = elem;
    return elem;
  }

  function _settext(text) {
    self.realtext = text;
    self setdevtext("<dev string:x118>");
    thread _clearalltextafterhudelem();
    var_a8d7a4ace4c18132 = 0;

    foreach(elem in level.scripted_elems) {
      if(isDefined(elem.realtext)) {
        var_a8d7a4ace4c18132 += elem.realtext.size;
        elem setdevtext(elem.realtext);
      }
    }

    println("<dev string:x11a>" + var_a8d7a4ace4c18132);
  }

  function _clearalltextafterhudelem() {
    if(level._clearalltextafterhudelem) {
      return;
    }

    level._clearalltextafterhudelem = 1;
    self clearalltextafterhudelem();
    wait 0.05;
    level._clearalltextafterhudelem = 0;
  }

  function reset_cmds() {
    setdevdvar(@ "hash_de86d29dde73df", 0);
    setdevdvar(@ "hash_cc21f65bade3fb07", 0);
  }

  # /