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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

if {[info object isa class ::BasicProfileActionScriptOutputNode]} {
    oo::define ::BasicProfileActionScriptOutputNode superclass ::JObject
} else {
oo::class create ::BasicProfileActionScriptOutputNode {
    superclass ::JObject
}
}

oo::define ::BasicProfileActionScriptOutputNode {
    method initDefaults_BasicProfileActionScriptOutputNode {} {
    }
    method initFields_BasicProfileActionScriptOutputNode {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_BasicProfileActionScriptOutputNode_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_BasicProfileActionScriptOutputNode_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching BasicProfileActionScriptOutputNode constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicProfileActionScriptOutputNode_1 {node} {
        set actionNode [::DomSearchHelper::getNode [::GenericProfileActionScriptOutputData::staticGet_NAME] [$node getChildNodes]]
    }
    
    method jctor_BasicProfileActionScriptOutputNode_2 {} {
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::GenericProfileActionScriptOutputData::staticGet_NAME]]
        return $node
    }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutputNode} ::BasicProfileActionScriptOutputNode

namespace eval ::BasicProfileActionScriptOutputNode {
}


