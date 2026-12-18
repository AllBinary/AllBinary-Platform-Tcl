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
# package org.allbinary.business.user.modules.customer.wholesale
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::User}

if {[info object isa class ::WholesaleUser]} {
    oo::define ::WholesaleUser superclass ::User
} else {
oo::class create ::WholesaleUser {
    superclass ::User
}
}

oo::define ::WholesaleUser {
    method initDefaults_WholesaleUser {} {
    }
    method initFields_WholesaleUser {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_WholesaleUser_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs userHashMap
                lappend jctorCalls [list jctor_WholesaleUser_2 {*}$jctorArgs]
                next $userHashMap
                break
            }
            ::error "No matching WholesaleUser constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_WholesaleUser_1 {} {
        
    }
    
    method jctor_WholesaleUser_2 {userHashMap} {
        
    }
    

    method validateSession {weblisketSession} {
        my [jsupermethod [self class] validateSession] $weblisketSession
        my updateSession $weblisketSession
    }
    

    method updateSession {weblisketSession} {
        $weblisketSession setStoreName [my getPermissions]
    }
}
jregisterclass {org.allbinary.business.user.modules.customer.wholesale.WholesaleUser} ::WholesaleUser

namespace eval ::WholesaleUser {
}


