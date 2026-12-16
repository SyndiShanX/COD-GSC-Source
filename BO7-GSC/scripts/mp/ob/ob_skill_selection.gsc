/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\ob_skill_selection.gsc
************************************************/

#using scripts\common\scripted_widgets;
#using scripts\common\utility;

#namespace ob_skill_selection;

function function_a85b74b5444c831c() {
  return scripted_widgets::is_active("ob_skill_selection");
}

function function_41d2d48df5af021() {
  assert(!function_a85b74b5444c831c(), "<dev string:x24>");

  if(function_a85b74b5444c831c()) {
    return;
  }

  scripted_widgets::create("ob_skill_selection", scripted_widgets::function_652736891a41e948("scripted_widget_skill_selection"));
  return 1;
}

function function_8024ad8395a72b85() {
  if(function_a85b74b5444c831c()) {
    scripted_widgets::destroy("ob_skill_selection");
  }
}

function function_d9353542f9f53014(var_7b955ef638656ecb, var_cb18fbca207f8bda, var_f06bf262e0bdbfb1) {
  self endon(#"disconnect");
  fields = [];
  fields["skill_count"] = var_7b955ef638656ecb.size;
  fields["header_string"] = var_cb18fbca207f8bda;
  fields["is_replace_mode"] = var_f06bf262e0bdbfb1 ? 1 : 0;
  fields["skills"] = [];

  for(var_cccc0f1285302f5e = 0; var_cccc0f1285302f5e < var_7b955ef638656ecb.size; var_cccc0f1285302f5e++) {
    var_ebba42a938049cf7 = ["description": var_7b955ef638656ecb[var_cccc0f1285302f5e].description, "is_replaceable": var_7b955ef638656ecb[var_cccc0f1285302f5e].is_replaceable, "is_upgrade": var_7b955ef638656ecb[var_cccc0f1285302f5e].is_upgrade, "is_equipped": var_7b955ef638656ecb[var_cccc0f1285302f5e].is_equipped, "skill_asset_index": var_7b955ef638656ecb[var_cccc0f1285302f5e].asset];

    if(isDefined(var_7b955ef638656ecb[var_cccc0f1285302f5e].skill_level)) {
      var_ebba42a938049cf7["skill_level"] = var_7b955ef638656ecb[var_cccc0f1285302f5e].skill_level;
    }

    fields["skills"][var_cccc0f1285302f5e] = var_ebba42a938049cf7;
  }

  function_41d2d48df5af021();
  scripted_widgets::function_dd7a63eea5bde0dc("ob_skill_selection", fields);
  result = utility::waittill_any_return_params("skill_select_chosen", "skill_replace_chosen", "skill_select_close", "allow_reward_select", "last_stand_enter", "death", "entitydeleted");
  function_8024ad8395a72b85();

  if(result["message"] == "skill_replace_chosen") {
    var_6530ecec770e8b79 = result[0];

    if(isarray(var_6530ecec770e8b79) && var_6530ecec770e8b79.size > 0) {
      self.var_a7938b5539938bfe = var_6530ecec770e8b79[0];
    }

    return 0;
  }

  if(result["message"] == "skill_select_chosen") {
    var_6530ecec770e8b79 = result[0];

    if(isarray(var_6530ecec770e8b79) && var_6530ecec770e8b79.size > 0) {
      return var_6530ecec770e8b79[0];
    }

    return 0;
  }

  return -1;
}