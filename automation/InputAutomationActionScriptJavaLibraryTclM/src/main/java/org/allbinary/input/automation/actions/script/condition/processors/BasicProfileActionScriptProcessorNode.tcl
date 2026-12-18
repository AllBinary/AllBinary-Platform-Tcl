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

if {[info object isa class ::BasicProfileActionScriptProcessorNode]} {
    oo::define ::BasicProfileActionScriptProcessorNode superclass ::JObject
} else {
oo::class create ::BasicProfileActionScriptProcessorNode {
    superclass ::JObject
}
}

oo::define ::BasicProfileActionScriptProcessorNode {
    method initDefaults_BasicProfileActionScriptProcessorNode {} {
    }
    method initFields_BasicProfileActionScriptProcessorNode {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_BasicProfileActionScriptProcessorNode_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_BasicProfileActionScriptProcessorNode_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching BasicProfileActionScriptProcessorNode constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicProfileActionScriptProcessorNode_1 {node} {
        set actionNode [::DomSearchHelper::getNode [::GenericProfileActionScriptProcessorData::staticGet_NAME] [$node getChildNodes]]
    }
    
    method jctor_BasicProfileActionScriptProcessorNode_2 {} {
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::GenericProfileActionScriptProcessorData::staticGet_NAME]]
        return $node
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessorNode} ::BasicProfileActionScriptProcessorNode

namespace eval ::BasicProfileActionScriptProcessorNode {
}


