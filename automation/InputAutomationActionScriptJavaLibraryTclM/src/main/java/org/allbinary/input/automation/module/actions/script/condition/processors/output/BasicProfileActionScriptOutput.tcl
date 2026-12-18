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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicProfileActionScriptProcessor}

if {[info object isa class ::BasicProfileActionScriptOutput]} {
    oo::define ::BasicProfileActionScriptOutput superclass ::BasicProfileActionScriptProcessor
} else {
oo::class create ::BasicProfileActionScriptOutput {
    superclass ::BasicProfileActionScriptProcessor
}
}

oo::define ::BasicProfileActionScriptOutput {
    method initDefaults_BasicProfileActionScriptOutput {} {
    }
    method initFields_BasicProfileActionScriptOutput {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs label node
                lappend jctorCalls [list jctor_BasicProfileActionScriptOutput_1 {*}$jctorArgs]
                next $label $node
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs label
                lappend jctorCalls [list jctor_BasicProfileActionScriptOutput_2 {*}$jctorArgs]
                next $label
                break
            }
            ::error "No matching BasicProfileActionScriptOutput constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicProfileActionScriptOutput_1 {label node} {
        
    }
    
    method jctor_BasicProfileActionScriptOutput_2 {label} {
        
    }
    

    method toXmlNode {document} {
        set node [$document createElement [::GenericProfileActionScriptOutputData::staticGet_NAME]]
        return $node
    }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput} ::BasicProfileActionScriptOutput {::ProfileActionScriptOutputInterface}

namespace eval ::BasicProfileActionScriptOutput {
}


