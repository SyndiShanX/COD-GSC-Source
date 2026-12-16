/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6700457f2595c5c8.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\scripted_widgets;

#namespace ob_skill_select;

function function_184eb6a2bf8dfc06(var_7197385f9266378) {
  return scripted_widgets::is_active("ob_skill_select");
}

function function_8290b1293f4ac661(var_7197385f9266378) {
  assert(!function_184eb6a2bf8dfc06(), "<dev string:x24>");

  if(function_184eb6a2bf8dfc06()) {
    return;
  }

  self.var_ed43303166f70603 = spawnStruct();
  self.var_ed43303166f70603.var_7197385f9266378 = var_7197385f9266378;
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"hash_6a129463d0828c8c");
  self.var_3de5f173c0cfbb1e = 1;
  self notify(#"hash_62ed5d719e775673");
  scripted_widgets::create("ob_skill_select", scripted_widgets::function_652736891a41e948("scripted_widget_ob_skill_select"));
  scripted_widgets::set_position("ob_skill_select", 0, 0, 3, 3);
  fields = [];
  self.var_10cae03faff88450 = self;
  return 1;
}

function function_5f1a80de4407a33d(val) {
  if(isDefined(self.var_10cae03faff88450)) {
    if(isDefined(self.var_10cae03faff88450.var_e16b18318cd0ac01)) {
      self.var_10cae03faff88450 notify(self.var_10cae03faff88450.var_e16b18318cd0ac01, self);
    }

    if(isDefined(self.var_10cae03faff88450.var_ed43303166f70603.var_7197385f9266378)) {
      self.var_10cae03faff88450 thread[[self.var_10cae03faff88450.var_ed43303166f70603.var_7197385f9266378]](self);
    }

    scripted_widgets::destroy("ob_skill_select");
    self disablephysicaldepthoffieldscripting();
    self.var_10cae03faff88450 = undefined;
  }
}

function function_c5da992f63af4e7a() {
  devgui::function_9082edeb5db93280("<dev string:x4c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6e>", "<dev string:x80>", &function_3cdc0bbeb3b0b279);
  devgui::function_77df7fe7dd273e10();
}

function function_3cdc0bbeb3b0b279() {
  foreach(player in level.players) {
    player function_8290b1293f4ac661(&function_5992d4aea9c1b18c);
  }
}

function function_5992d4aea9c1b18c(player) {
  iprintlnbold("<dev string:x8c>");
}

# /