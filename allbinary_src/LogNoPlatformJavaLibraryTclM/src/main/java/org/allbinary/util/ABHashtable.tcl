# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Hashtable}

if {[info object isa class ::ABHashtable]} {
    oo::define ::ABHashtable superclass ::Hashtable
} else {
oo::class create ::ABHashtable {
    superclass ::Hashtable
}
}

oo::define ::ABHashtable {
    method initDefaults_ABHashtable {} {
    }
    method initFields_ABHashtable {} {
        return
    }
    
    constructor {args} {
        my initDefaults_ABHashtable
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs initialCapacity
                lappend jctorCalls [list jctor_ABHashtable_1 {*}$jctorArgs]
                next $initialCapacity
                my initFields_ABHashtable
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_ABHashtable_2 {*}$jctorArgs]
                next 
                my initFields_ABHashtable
                break
            }
            ::error "No matching ABHashtable constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ABHashtable_1 {initialCapacity} {
        
    }
    
    method jctor_ABHashtable_2 {} {
        
    }
}
jregisterclass {org.allbinary.util.ABHashtable} ::ABHashtable

namespace eval ::ABHashtable {
}


