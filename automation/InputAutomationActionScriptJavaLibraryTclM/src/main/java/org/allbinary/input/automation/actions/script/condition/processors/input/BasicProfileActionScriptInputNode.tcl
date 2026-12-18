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
# package org.allbinary.input.automation.actions.script.condition.processors.input

if {[info object isa class ::BasicProfileActionScriptInputNode]} {
    oo::define ::BasicProfileActionScriptInputNode superclass ::JObject
} else {
oo::class create ::BasicProfileActionScriptInputNode {
    superclass ::JObject
}
}

oo::define ::BasicProfileActionScriptInputNode {
    method initDefaults_BasicProfileActionScriptInputNode {} {
    }
    method initFields_BasicProfileActionScriptInputNode {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_BasicProfileActionScriptInputNode_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_BasicProfileActionScriptInputNode_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching BasicProfileActionScriptInputNode constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicProfileActionScriptInputNode_1 {node} {
        set actionNode [::DomSearchHelper::getNode [::GenericProfileActionScriptInputData::staticGet_NAME] [$node getChildNodes]]
    }
    
    method jctor_BasicProfileActionScriptInputNode_2 {} {
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::GenericProfileActionScriptInputData::staticGet_NAME]]
        return $node
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInputNode} ::BasicProfileActionScriptInputNode

namespace eval ::BasicProfileActionScriptInputNode {
}


