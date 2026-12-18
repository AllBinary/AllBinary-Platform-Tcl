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
# package org.allbinary.business.user.modules.customer.subscriber
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::User}

if {[info object isa class ::SubscriberUser]} {
    oo::define ::SubscriberUser superclass ::User
} else {
oo::class create ::SubscriberUser {
    superclass ::User
}
}

oo::define ::SubscriberUser {
    method initDefaults_SubscriberUser {} {
        my variable subscription
        set subscription {}
    }
    method initFields_SubscriberUser {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_SubscriberUser
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_SubscriberUser_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs userHashMap
                lappend jctorCalls [list jctor_SubscriberUser_2 {*}$jctorArgs]
                next $userHashMap
                break
            }
            ::error "No matching SubscriberUser constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_SubscriberUser_1 {} {
        
        my jset subscription [::Subscription new]
    }
    
    method jctor_SubscriberUser_2 {userHashMap} {
        
        my jset subscription [::Subscription new]
    }
    

    method validateSession {weblisketSession} {
        my [jsupermethod [self class] validateSession] $weblisketSession
        my updateSession $weblisketSession
    }
    

    method updateSession {weblisketSession} {
        $weblisketSession setStoreName [my getPermissions]
    }
    

    method isSessionValid {} {
        return [[my jget subscription] isSubscribed]
    }
}
jregisterclass {org.allbinary.business.user.modules.customer.subscriber.SubscriberUser} ::SubscriberUser

namespace eval ::SubscriberUser {
}


