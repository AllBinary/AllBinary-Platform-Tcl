#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DefaultMutableTreeNode}

if {[info object isa class ::ProfileActionScriptItem]} {
    oo::define ::ProfileActionScriptItem superclass ::DefaultMutableTreeNode
} else {
oo::class create ::ProfileActionScriptItem {
    superclass ::DefaultMutableTreeNode
}
}

oo::define ::ProfileActionScriptItem {
    method initDefaults_ProfileActionScriptItem {} {
        my variable logUtil commonStrings jPopupMenu
        set logUtil {}
        set commonStrings {}
        set jPopupMenu {}
    }
    method initFields_ProfileActionScriptItem {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_ProfileActionScriptItem
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs label node
                lappend jctorCalls [list jctor_ProfileActionScriptItem_1 {*}$jctorArgs]
                next $label
                my initFields_ProfileActionScriptItem
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs label
                lappend jctorCalls [list jctor_ProfileActionScriptItem_2 {*}$jctorArgs]
                next $label
                my initFields_ProfileActionScriptItem
                break
            }
            ::error "No matching ProfileActionScriptItem constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ProfileActionScriptItem_1 {label node} {
        
        my init
        [my jget logUtil] putF [string cat "Label: " $label] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    
    method jctor_ProfileActionScriptItem_2 {label} {
        
        my init
        [my jget logUtil] putF [string cat "Label: " $label] [self] [[my jget commonStrings] jget CONSTRUCTOR]
    }
    

    method init {} {
        my setJPopupMenu [::JPopupMenu new]
        set jMenuItemEdit [::JMenuItem new [::ProfileActionScriptItem::staticGet_EDIT]]
        set jMenuItemDelete [::JMenuItem new [::ProfileActionScriptItem::staticGet_DELETE]]
        $jMenuItemEdit addActionListener [self]
        $jMenuItemDelete addActionListener [self]
        [my getJPopupMenu] add $jMenuItemEdit
        [my getJPopupMenu] add $jMenuItemDelete
    }
    

    method process {frame} {
        ::error [jexception RuntimeException {}]
    }
    

    method getJPopupMenu {} {
        return [my jget jPopupMenu]
    }
    

    method showDialog {} {
        ::error [jexception RuntimeException {}]
    }
    

    method actionPerformed {actionEvent} {
        if {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_EDIT]] == 0}]} {
            my showDialog
        }
    }
    

    method setJPopupMenu {jPopupMenu} {
        my jset jPopupMenu $jPopupMenu
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.ProfileActionScriptItem} ::ProfileActionScriptItem {::ProfileActionScriptItemInterface ::ActionListener}

namespace eval ::ProfileActionScriptItem {
    variable EDITValue {}
    variable EDITSet 0
    proc staticGet_EDIT {} {
        variable EDITValue
        variable EDITSet
        if {!$EDITSet} {
            set EDITSet 1
            set EDITValue "Edit"
        }
        return $EDITValue
    }
    proc staticSet_EDIT {value} {
        variable EDITValue
        variable EDITSet
        set EDITSet 1
        set EDITValue $value
    }
    variable DELETEValue {}
    variable DELETESet 0
    proc staticGet_DELETE {} {
        variable DELETEValue
        variable DELETESet
        if {!$DELETESet} {
            set DELETESet 1
            set DELETEValue "Delete"
        }
        return $DELETEValue
    }
    proc staticSet_DELETE {value} {
        variable DELETEValue
        variable DELETESet
        set DELETESet 1
        set DELETEValue $value
    }
    variable NEW_CONDITIONValue {}
    variable NEW_CONDITIONSet 0
    proc staticGet_NEW_CONDITION {} {
        variable NEW_CONDITIONValue
        variable NEW_CONDITIONSet
        if {!$NEW_CONDITIONSet} {
            set NEW_CONDITIONSet 1
            set NEW_CONDITIONValue "New Condition"
        }
        return $NEW_CONDITIONValue
    }
    proc staticSet_NEW_CONDITION {value} {
        variable NEW_CONDITIONValue
        variable NEW_CONDITIONSet
        set NEW_CONDITIONSet 1
        set NEW_CONDITIONValue $value
    }
    variable NEW_INPUTValue {}
    variable NEW_INPUTSet 0
    proc staticGet_NEW_INPUT {} {
        variable NEW_INPUTValue
        variable NEW_INPUTSet
        if {!$NEW_INPUTSet} {
            set NEW_INPUTSet 1
            set NEW_INPUTValue "New Input"
        }
        return $NEW_INPUTValue
    }
    proc staticSet_NEW_INPUT {value} {
        variable NEW_INPUTValue
        variable NEW_INPUTSet
        set NEW_INPUTSet 1
        set NEW_INPUTValue $value
    }
    variable NEW_OUTPUTValue {}
    variable NEW_OUTPUTSet 0
    proc staticGet_NEW_OUTPUT {} {
        variable NEW_OUTPUTValue
        variable NEW_OUTPUTSet
        if {!$NEW_OUTPUTSet} {
            set NEW_OUTPUTSet 1
            set NEW_OUTPUTValue "New Output"
        }
        return $NEW_OUTPUTValue
    }
    proc staticSet_NEW_OUTPUT {value} {
        variable NEW_OUTPUTValue
        variable NEW_OUTPUTSet
        set NEW_OUTPUTSet 1
        set NEW_OUTPUTValue $value
    }
    variable NEW_COLOR_ATValue {}
    variable NEW_COLOR_ATSet 0
    proc staticGet_NEW_COLOR_AT {} {
        variable NEW_COLOR_ATValue
        variable NEW_COLOR_ATSet
        if {!$NEW_COLOR_ATSet} {
            set NEW_COLOR_ATSet 1
            set NEW_COLOR_ATValue "Color At"
        }
        return $NEW_COLOR_ATValue
    }
    proc staticSet_NEW_COLOR_AT {value} {
        variable NEW_COLOR_ATValue
        variable NEW_COLOR_ATSet
        set NEW_COLOR_ATSet 1
        set NEW_COLOR_ATValue $value
    }
    variable NEW_TIME_INTERVALValue {}
    variable NEW_TIME_INTERVALSet 0
    proc staticGet_NEW_TIME_INTERVAL {} {
        variable NEW_TIME_INTERVALValue
        variable NEW_TIME_INTERVALSet
        if {!$NEW_TIME_INTERVALSet} {
            set NEW_TIME_INTERVALSet 1
            set NEW_TIME_INTERVALValue "Time Interval"
        }
        return $NEW_TIME_INTERVALValue
    }
    proc staticSet_NEW_TIME_INTERVAL {value} {
        variable NEW_TIME_INTERVALValue
        variable NEW_TIME_INTERVALSet
        set NEW_TIME_INTERVALSet 1
        set NEW_TIME_INTERVALValue $value
    }
    variable NEW_ALWAYSValue {}
    variable NEW_ALWAYSSet 0
    proc staticGet_NEW_ALWAYS {} {
        variable NEW_ALWAYSValue
        variable NEW_ALWAYSSet
        if {!$NEW_ALWAYSSet} {
            set NEW_ALWAYSSet 1
            set NEW_ALWAYSValue "Always On/Off"
        }
        return $NEW_ALWAYSValue
    }
    proc staticSet_NEW_ALWAYS {value} {
        variable NEW_ALWAYSValue
        variable NEW_ALWAYSSet
        set NEW_ALWAYSSet 1
        set NEW_ALWAYSValue $value
    }
    variable NEW_KEY_INPUTValue {}
    variable NEW_KEY_INPUTSet 0
    proc staticGet_NEW_KEY_INPUT {} {
        variable NEW_KEY_INPUTValue
        variable NEW_KEY_INPUTSet
        if {!$NEW_KEY_INPUTSet} {
            set NEW_KEY_INPUTSet 1
            set NEW_KEY_INPUTValue "Key"
        }
        return $NEW_KEY_INPUTValue
    }
    proc staticSet_NEW_KEY_INPUT {value} {
        variable NEW_KEY_INPUTValue
        variable NEW_KEY_INPUTSet
        set NEW_KEY_INPUTSet 1
        set NEW_KEY_INPUTValue $value
    }
    variable NEW_MOUSE_INPUTValue {}
    variable NEW_MOUSE_INPUTSet 0
    proc staticGet_NEW_MOUSE_INPUT {} {
        variable NEW_MOUSE_INPUTValue
        variable NEW_MOUSE_INPUTSet
        if {!$NEW_MOUSE_INPUTSet} {
            set NEW_MOUSE_INPUTSet 1
            set NEW_MOUSE_INPUTValue "Mouse"
        }
        return $NEW_MOUSE_INPUTValue
    }
    proc staticSet_NEW_MOUSE_INPUT {value} {
        variable NEW_MOUSE_INPUTValue
        variable NEW_MOUSE_INPUTSet
        set NEW_MOUSE_INPUTSet 1
        set NEW_MOUSE_INPUTValue $value
    }
    variable NEW_JOYSTICK_INPUTValue {}
    variable NEW_JOYSTICK_INPUTSet 0
    proc staticGet_NEW_JOYSTICK_INPUT {} {
        variable NEW_JOYSTICK_INPUTValue
        variable NEW_JOYSTICK_INPUTSet
        if {!$NEW_JOYSTICK_INPUTSet} {
            set NEW_JOYSTICK_INPUTSet 1
            set NEW_JOYSTICK_INPUTValue "Joystick"
        }
        return $NEW_JOYSTICK_INPUTValue
    }
    proc staticSet_NEW_JOYSTICK_INPUT {value} {
        variable NEW_JOYSTICK_INPUTValue
        variable NEW_JOYSTICK_INPUTSet
        set NEW_JOYSTICK_INPUTSet 1
        set NEW_JOYSTICK_INPUTValue $value
    }
    variable NEW_IMAGE_OUTPUTValue {}
    variable NEW_IMAGE_OUTPUTSet 0
    proc staticGet_NEW_IMAGE_OUTPUT {} {
        variable NEW_IMAGE_OUTPUTValue
        variable NEW_IMAGE_OUTPUTSet
        if {!$NEW_IMAGE_OUTPUTSet} {
            set NEW_IMAGE_OUTPUTSet 1
            set NEW_IMAGE_OUTPUTValue "Image"
        }
        return $NEW_IMAGE_OUTPUTValue
    }
    proc staticSet_NEW_IMAGE_OUTPUT {value} {
        variable NEW_IMAGE_OUTPUTValue
        variable NEW_IMAGE_OUTPUTSet
        set NEW_IMAGE_OUTPUTSet 1
        set NEW_IMAGE_OUTPUTValue $value
    }
}


