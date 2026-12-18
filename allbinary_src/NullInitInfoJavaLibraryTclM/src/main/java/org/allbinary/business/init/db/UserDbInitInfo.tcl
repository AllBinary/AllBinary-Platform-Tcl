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
# package org.allbinary.business.init.db
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DbInitInfo}

if {[info object isa class ::UserDbInitInfo]} {
    oo::define ::UserDbInitInfo superclass ::DbInitInfo
} else {
oo::class create ::UserDbInitInfo {
    superclass ::DbInitInfo
}
}

oo::define ::UserDbInitInfo {
    method initDefaults_UserDbInitInfo {} {
    }
    method initFields_UserDbInitInfo {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_UserDbInitInfo_1 {*}$jctorArgs]
                next {} false
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs read
                lappend jctorCalls [list jctor_UserDbInitInfo_2 {*}$jctorArgs]
                next {} false
                break
            }
            ::error "No matching UserDbInitInfo constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserDbInitInfo_1 {} {
        
    }
    
    method jctor_UserDbInitInfo_2 {read} {
        
    }
}
jregisterclass {org.allbinary.business.init.db.UserDbInitInfo} ::UserDbInitInfo

namespace eval ::UserDbInitInfo {
}


