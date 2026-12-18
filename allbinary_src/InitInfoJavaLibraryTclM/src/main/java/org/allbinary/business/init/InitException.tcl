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
# package org.allbinary.business.init
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Exception}

if {[info object isa class ::InitException]} {
    oo::define ::InitException superclass ::Exception
} else {
oo::class create ::InitException {
    superclass ::Exception
}
}

oo::define ::InitException {
    method initDefaults_InitException {} {
    }
    method initFields_InitException {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_InitException_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs msg
                lappend jctorCalls [list jctor_InitException_2 {*}$jctorArgs]
                next $msg
                break
            }
            ::error "No matching InitException constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_InitException_1 {} {
    }
    
    method jctor_InitException_2 {msg} {
        
    }
}
jregisterclass {org.allbinary.business.init.InitException} ::InitException

namespace eval ::InitException {
}


