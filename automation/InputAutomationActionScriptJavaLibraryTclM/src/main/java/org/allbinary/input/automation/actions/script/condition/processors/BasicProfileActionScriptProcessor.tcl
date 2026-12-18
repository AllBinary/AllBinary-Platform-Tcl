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
# package org.allbinary.input.automation.actions.script.condition.processors
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProfileActionScriptItem}

if {[info object isa class ::BasicProfileActionScriptProcessor]} {
    oo::define ::BasicProfileActionScriptProcessor superclass ::ProfileActionScriptItem
} else {
oo::class create ::BasicProfileActionScriptProcessor {
    superclass ::ProfileActionScriptItem
}
}

oo::define ::BasicProfileActionScriptProcessor {
    method initDefaults_BasicProfileActionScriptProcessor {} {
    }
    method initFields_BasicProfileActionScriptProcessor {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs label node
                lappend jctorCalls [list jctor_BasicProfileActionScriptProcessor_1 {*}$jctorArgs]
                next $label $node
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs label
                lappend jctorCalls [list jctor_BasicProfileActionScriptProcessor_2 {*}$jctorArgs]
                next $label
                break
            }
            ::error "No matching BasicProfileActionScriptProcessor constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicProfileActionScriptProcessor_1 {label node} {
        
    }
    
    method jctor_BasicProfileActionScriptProcessor_2 {label} {
        
    }
    

    method actionPerformed {actionEvent} {
        my [jsupermethod [self class] actionPerformed] $actionEvent
        if {[expr {[[$actionEvent getActionCommand] compareTo [::ProfileActionScriptItem::staticGet_DELETE]] == 0}]} {
            if {[jinstanceof [my getParent] ::ProfileActionScriptConditionInterface]} {
                set profileActionScriptConditionInterface [my getParent]
                $profileActionScriptConditionInterface removeProcessor [self]
                [[::JTreeInterfaceFactory::getInstance] getJTreeInterface] updateJTree
            }
        }
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::GenericProfileActionScriptProcessorData::staticGet_NAME]]
        return $node
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor} ::BasicProfileActionScriptProcessor {::ProfileActionScriptProcessorInterface}

namespace eval ::BasicProfileActionScriptProcessor {
}


