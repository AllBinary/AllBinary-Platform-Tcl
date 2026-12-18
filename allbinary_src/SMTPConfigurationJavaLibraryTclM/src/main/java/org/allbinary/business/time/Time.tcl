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
# package org.allbinary.business.time

if {[info object isa class ::Time]} {
    oo::define ::Time superclass ::JObject
} else {
oo::class create ::Time {
    superclass ::JObject
}
}

oo::define ::Time {
    method initDefaults_Time {} {
        my variable timeLong
        set timeLong {}
    }
    method initFields_Time {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_Time
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs time
                lappend jctorCalls [list jctor_Time_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {LONG}]} {
                lassign $jctorArgs time
                lappend jctorCalls [list jctor_Time_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching Time constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Time_1 {time} {
        my jset timeLong $time
    }
    
    method jctor_Time_2 {time} {
        my jset timeLong $time
    }
    

    method getLong {} {
        return [my jget timeLong]
    }
    

    method getlong {} {
        return [junbox [my jget timeLong] longValue]
    }
    

    method toString {} {
        return [jstr [my getLong]]
    }
}
jregisterclass {org.allbinary.business.time.Time} ::Time

namespace eval ::Time {
}


