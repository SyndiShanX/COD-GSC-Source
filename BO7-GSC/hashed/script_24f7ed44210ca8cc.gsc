/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24f7ed44210ca8cc.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_2e2cfc2d2aa907c8;

function private event_handler[event_2edad73f7f06ca63] function_7c413ee8cd42172() {
  if(!isDefined(level.var_2e2cfc2d2aa907c8)) {
    level.var_2e2cfc2d2aa907c8 = {};
  }

  init();
}

function private init() {
  game_mode_bundle = getgamemodescriptbundle();

  if(!isDefined(level.var_2e2cfc2d2aa907c8)) {
    level.var_2e2cfc2d2aa907c8 = {};
  }

  data = level.var_2e2cfc2d2aa907c8;
  data.omnvar = game_mode_bundle.var_1fff3d4cd3896d04;
  data.widgetsets = [];

  if(isDefined(game_mode_bundle.hidewidgets)) {
    hide_widgets = getscriptbundle(game_mode_bundle.hidewidgets);

    if(isDefined(hide_widgets) && isDefined(hide_widgets.widgetsets)) {
      foreach(index, widgetset in hide_widgets.widgetsets) {
        if(isDefined(widgetset.name) && widgetset.name != #"") {
          data.widgetsets[widgetset.name] = index;
        }
      }
    }
  }

  level utility::flag_set("widgets_visibility_initialized");
}

function hide(ref, widgetsets, shouldhide = 1, suppressasserts) {
  self notify("widget_visibility_hide_" + ref);

  if(!level utility::flag("widgets_visibility_initialized")) {
    self endon("widget_visibility_hide_" + ref);
    self endon("widget_visibility_reset_" + ref);
    self endon(#"death_or_disconnect");
    level utility::flag_wait("widgets_visibility_initialized");
  }

  if(!suppressasserts) {
    assert(isDefined(level.var_2e2cfc2d2aa907c8), "<dev string:x24>");
    assert(isDefined(level.var_2e2cfc2d2aa907c8.widgetsets), "<dev string:x24>");
    assert(isDefined(level.var_2e2cfc2d2aa907c8.omnvar), "<dev string:x70>");
  } else if(!isDefined(level.var_2e2cfc2d2aa907c8.omnvar)) {
    return;
  }

  data = level.var_2e2cfc2d2aa907c8;

  if(!isarray(widgetsets)) {
    widgetsets = [widgetsets];
  }

  foreach(widgetset in widgetsets) {
    if(!isxhash(widgetset)) {
      widgetset = getxhash(widgetset);
    }

    if(suppressasserts) {
      if(!isDefined(data.widgetsets[widgetset])) {
        continue;
      }
    } else {
      assert(isDefined(data.widgetsets[widgetset]), "<dev string:xd3>" + getxhashsourcename(widgetset) + "<dev string:xf5>");
    }

    shouldhide = function_8dec2bc5e2c89a05(ref, widgetset, shouldhide);
    self function_47457b9ec007482e(data.omnvar, data.widgetsets[widgetset], 1, shouldhide);
  }
}

function reset(ref) {
  self notify("widget_visibility_reset_" + ref);

  if(isDefined(self.var_78d2053a29ba2040)) {
    data = level.var_2e2cfc2d2aa907c8;
    keys = getarraykeys(self.var_78d2053a29ba2040);

    foreach(widgetsetkey in keys) {
      if(isDefined(self.var_78d2053a29ba2040[widgetsetkey][ref])) {
        self.var_78d2053a29ba2040[widgetsetkey][ref] = undefined;

        if(self.var_78d2053a29ba2040[widgetsetkey].size == 0) {
          self.var_78d2053a29ba2040[widgetsetkey] = undefined;
          self function_47457b9ec007482e(data.omnvar, data.widgetsets[widgetsetkey], 1, 0);
        }
      }
    }
  }
}

function private function_8dec2bc5e2c89a05(ref, widgetset, shouldhide) {
  if(!isDefined(self.var_78d2053a29ba2040)) {
    self.var_78d2053a29ba2040 = [];
  }

  if(!isDefined(self.var_78d2053a29ba2040[widgetset])) {
    self.var_78d2053a29ba2040[widgetset] = [];
  }

  if(shouldhide) {
    self.var_78d2053a29ba2040[widgetset][ref] = 1;
  } else {
    self.var_78d2053a29ba2040[widgetset][ref] = undefined;
  }

  return self.var_78d2053a29ba2040[widgetset].size > 0;
}