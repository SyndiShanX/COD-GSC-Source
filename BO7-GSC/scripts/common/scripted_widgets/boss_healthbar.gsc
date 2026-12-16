/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\scripted_widgets\boss_healthbar.gsc
**************************************************************/

#using scripts\common\callbacks;
#using scripts\common\scripted_widgets;

#namespace boss_healthbar;

function function_c89a55741174fbf2(var_9c9ef71f237400c3) {
  if(isDefined(self.animsetname)) {
    template = callback::get_template(self.animsetname);
    func = var_9c9ef71f237400c3 ?? &function_f49d8de897904a01;

    if(!template callback::exists(#"on_ai_damaged", func)) {
      template callback::add(#"on_ai_damaged", func);
    }
  }

  if(!level callback::exists("on_boss_progress_updated", &on_boss_progress_updated)) {
    level callback::add("on_boss_progress_updated", &on_boss_progress_updated);
  }
}

function function_1194a0ca02e5e856(var_9c9ef71f237400c3) {
  if(isDefined(self.animsetname)) {
    template = callback::get_template(self.animsetname);
    func = var_9c9ef71f237400c3 ?? &function_f49d8de897904a01;

    if(template callback::exists(#"on_ai_damaged", func)) {
      template callback::remove(#"on_ai_damaged", func);
    }
  }

  if(level callback::exists("on_boss_progress_updated", &on_boss_progress_updated)) {
    level callback::remove("on_boss_progress_updated", &on_boss_progress_updated);
  }
}

function function_188f870103dcb348() {
  if(self.var_6f21c22a420f0038) {
    foreach(player in level.players) {
      player boss_healthbar_show(self.var_6f21c22a420f0038, self);
    }
  }
}

function function_f557b1f591e4f7b1() {
  foreach(player in level.players) {
    player boss_healthbar_hide();
  }
}

function boss_healthbar_show(var_3c78c5f31278c74f, var_1ecfb7d8649358f, widget_struct) {
  s_bundle = getscriptbundle("bosshealthbar:" + var_3c78c5f31278c74f);
  assert(isDefined(s_bundle), "<dev string:x24>" + var_3c78c5f31278c74f + "<dev string:x49>");

  if(isDefined(s_bundle)) {
    level.var_14719442b1c9d3ae = int(s_bundle.var_d163c5110958ca28);

    if(!function_495c8ac48a9a368f()) {
      function_1222d38e22ad0c50(widget_struct);
    }

    function_fcb3a95e489eb96c("Vulnerable");
    var_dc0a06d5c804fe02 = function_43b5ed5a14a56573(#"hash_9c9913488ca22949", hashcat(%"bosshealthbar:", var_3c78c5f31278c74f));
    assert(isDefined(var_dc0a06d5c804fe02), "<dev string:x24>" + var_3c78c5f31278c74f + "<dev string:x60>");

    if(var_dc0a06d5c804fe02) {
      scripted_widgets::function_f15c5dfb6c0f57c7("boss_health_bar", "asset_index", var_dc0a06d5c804fe02);
    }

    if(self.var_467806276fb267d2 != var_1ecfb7d8649358f) {
      function_19866ed6b9f6dc55(self.var_467806276fb267d2, self);
    }

    self.var_467806276fb267d2 = var_1ecfb7d8649358f;

    if(isalive(var_1ecfb7d8649358f)) {
      if(!var_1ecfb7d8649358f callback::exists(#"on_ai_killed", &function_13263ee1611d9147)) {
        var_1ecfb7d8649358f callback::add(#"on_ai_killed", &function_13263ee1611d9147);
      }

      function_d4d30f8437fafce1(var_1ecfb7d8649358f.health, var_1ecfb7d8649358f.maxhealth);
      return;
    }

    if(isstruct(var_1ecfb7d8649358f)) {
      function_d4d30f8437fafce1(var_1ecfb7d8649358f.health, var_1ecfb7d8649358f.maxhealth);
    }
  }
}

function function_d4d30f8437fafce1(health = 0, maxhealth = 1) {
  if(function_495c8ac48a9a368f()) {
    maxwidth = 500;

    if(isDefined(level.var_14719442b1c9d3ae)) {
      maxwidth = level.var_14719442b1c9d3ae;
    }

    var_3f2e530d6e2c76c0 = health / maxhealth;

    if(health <= 0 || maxhealth == 1) {
      var_3f2e530d6e2c76c0 = 0;
    }

    var_8c57f71e0781ce25 = int(max(maxwidth * var_3f2e530d6e2c76c0, 1));
    waitframe();
    scripted_widgets::function_f15c5dfb6c0f57c7("boss_health_bar", "width", var_8c57f71e0781ce25);
  }
}

function boss_healthbar_hide() {
  function_19866ed6b9f6dc55(self.var_467806276fb267d2, self);
  self.var_467806276fb267d2 = undefined;

  if(scripted_widgets::is_active("boss_health_bar")) {
    function_75bcdc5f42d68294();
  }
}

function function_495c8ac48a9a368f() {
  return scripted_widgets::is_active("boss_health_bar");
}

function private function_f49d8de897904a01(params) {
  foreach(player in level.players) {
    player function_d4d30f8437fafce1(self.health, self.maxhealth);
  }
}

function private function_19866ed6b9f6dc55(var_1ecfb7d8649358f, var_8a876a7044d70f75) {
  if(!isDefined(var_1ecfb7d8649358f) || isstruct(var_1ecfb7d8649358f)) {
    return;
  }

  foreach(player in level.players) {
    if(player != var_8a876a7044d70f75 && player.var_467806276fb267d2 == var_1ecfb7d8649358f) {
      return;
    }
  }

  function_8b1e04b266fd49c4(var_1ecfb7d8649358f);
}

function private function_8b1e04b266fd49c4(var_1ecfb7d8649358f) {
  if(!isDefined(var_1ecfb7d8649358f) || isstruct(var_1ecfb7d8649358f)) {
    return;
  }

  if(var_1ecfb7d8649358f callback::exists(#"on_ai_killed", &function_13263ee1611d9147)) {
    var_1ecfb7d8649358f callback::remove(#"on_ai_killed", &function_13263ee1611d9147);
  }
}

function private function_13263ee1611d9147(params) {
  foreach(player in level.players) {
    if(player.var_467806276fb267d2 == self) {
      player boss_healthbar_hide();
    }
  }

  function_8b1e04b266fd49c4(self);
}

function private on_boss_progress_updated(params) {
  foreach(player in level.players) {
    player function_d4d30f8437fafce1(params.health, params.maxhealth);
  }
}

function private function_1222d38e22ad0c50(widget_struct = spawnStruct()) {
  if(!isDefined(widget_struct.position)) {
    widget_struct.position = spawnStruct();
    widget_struct.position.left = 0;
    widget_struct.position.top = 0;
    widget_struct.position.horizontal_anchor = 1;
    widget_struct.position.vertical_anchor = 0;
    widget_struct.position.var_d5a4f5f7b4e2145d = 1;
  }

  var_7ab87fa8949e1ddc = 0;
  var_536711e101433266 = 10;

  if(isDefined(widget_struct.streaming)) {
    var_7ab87fa8949e1ddc = widget_struct.streaming.var_7ab87fa8949e1ddc;
    var_536711e101433266 = widget_struct.streaming.var_536711e101433266;
  }

  scripted_widgets::create("boss_health_bar", "scripted_widget_boss_healthbar", widget_struct, var_7ab87fa8949e1ddc, var_536711e101433266);
}

function private function_75bcdc5f42d68294() {
  scripted_widgets::destroy("boss_health_bar");
}

function private function_fcb3a95e489eb96c(value) {
  scripted_widgets::set_state("boss_health_bar", value);
}