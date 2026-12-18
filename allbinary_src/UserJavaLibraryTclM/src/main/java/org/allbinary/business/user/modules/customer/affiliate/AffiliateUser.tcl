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
# package org.allbinary.business.user.modules.customer.affiliate
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::User}

if {[info object isa class ::AffiliateUser]} {
    oo::define ::AffiliateUser superclass ::User
} else {
oo::class create ::AffiliateUser {
    superclass ::User
}
}

oo::define ::AffiliateUser {
    method initDefaults_AffiliateUser {} {
        my variable affiliateSales
        set affiliateSales {}
    }
    method initFields_AffiliateUser {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_AffiliateUser
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_AffiliateUser_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs userHashMap
                lappend jctorCalls [list jctor_AffiliateUser_2 {*}$jctorArgs]
                next $userHashMap
                break
            }
            ::error "No matching AffiliateUser constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_AffiliateUser_1 {} {
        
        my jset affiliateSales [::AffiliateSales new]
    }
    
    method jctor_AffiliateUser_2 {userHashMap} {
        
        my jset affiliateSales [::AffiliateSales new]
    }
    

    method validateSession {weblisketSession} {
        my [jsupermethod [self class] validateSession] $weblisketSession
        my updateSession $weblisketSession
    }
    

    method updateSession {weblisketSession} {
        $weblisketSession setStoreName [my getPermissions]
    }
    

    method isSessionValid {} {
        return [[my jget affiliateSales] isValid]
    }
}
jregisterclass {org.allbinary.business.user.modules.customer.affiliate.AffiliateUser} ::AffiliateUser

namespace eval ::AffiliateUser {
}


