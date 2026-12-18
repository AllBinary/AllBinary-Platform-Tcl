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
# package org.allbinary.business.time.modified
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Time}

if {[info object isa class ::TimeLastModified]} {
    oo::define ::TimeLastModified superclass ::Time
} else {
oo::class create ::TimeLastModified {
    superclass ::Time
}
}

oo::define ::TimeLastModified {
    method initDefaults_TimeLastModified {} {
    }
    method initFields_TimeLastModified {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs time
                lappend jctorCalls [list jctor_TimeLastModified_1 {*}$jctorArgs]
                next [string trim $time]
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {LONG}]} {
                lassign $jctorArgs time
                lappend jctorCalls [list jctor_TimeLastModified_2 {*}$jctorArgs]
                next $time
                break
            }
            ::error "No matching TimeLastModified constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TimeLastModified_1 {time} {
        
    }
    
    method jctor_TimeLastModified_2 {time} {
        
    }
}
jregisterclass {org.allbinary.business.time.modified.TimeLastModified} ::TimeLastModified

namespace eval ::TimeLastModified {
}


