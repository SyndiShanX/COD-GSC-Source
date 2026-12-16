/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5b121f3f88da3bac.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\scripted_widgets;

#namespace ob_reward_select;

function function_4a46360fbf497124(var_7197385f9266378) {
  return scripted_widgets::is_active("ob_reward_select");
}

function function_837da4ea9afc7435(var_7197385f9266378) {
  assert(!function_4a46360fbf497124(), "<dev string:x24>");

  if(function_4a46360fbf497124()) {
    return;
  }

  self.var_99325aaffcc9c22d = spawnStruct();
  self.var_99325aaffcc9c22d.var_7197385f9266378 = var_7197385f9266378;
  self.var_3de5f173c0cfbb1e = 1;
  self notify(#"hash_d28a0a7f628dd767");
  scripted_widgets::create("ob_reward_select", scripted_widgets::function_652736891a41e948("scripted_widget_reward_selection"));
  scripted_widgets::set_position("ob_reward_select", 0, 0, 3, 3);
  fields = [];
  self.var_ad71feb6ca497232 = self;
  return 1;
}

function function_b5835b60ed0a2421(val) {
  if(isDefined(self.var_ad71feb6ca497232)) {
    if(isDefined(self.var_ad71feb6ca497232.var_94f5e86c4d3a4227)) {
      self.var_ad71feb6ca497232 notify(self.var_ad71feb6ca497232.var_94f5e86c4d3a4227, self);
    }

    if(isDefined(self.var_ad71feb6ca497232.var_99325aaffcc9c22d.var_7197385f9266378)) {
      self.var_ad71feb6ca497232 thread[[self.var_ad71feb6ca497232.var_99325aaffcc9c22d.var_7197385f9266378]](self);
    }

    scripted_widgets::destroy("ob_reward_select");
    self disablephysicaldepthoffieldscripting();
    self.var_ad71feb6ca497232 = undefined;
  }
}

function function_eb421fd85dcd3a46() {
  devgui::function_9082edeb5db93280("<dev string:x4d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5f>", "<dev string:x6b>", &function_b66a2fa63b7e0f5d);
  devgui::function_77df7fe7dd273e10();
}

function function_b66a2fa63b7e0f5d() {
  foreach(player in level.players) {
    player function_837da4ea9afc7435(&function_4e3694303556d570);
  }
}

function function_4e3694303556d570(player) {
  iprintlnbold("<dev string:x77>");
}

# /