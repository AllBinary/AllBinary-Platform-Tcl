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
# package org.allbinary.business.user.modules.configuration

if {[info object isa class ::UserConfiguration]} {
    oo::define ::UserConfiguration superclass ::JObject
} else {
oo::class create ::UserConfiguration {
    superclass ::JObject
}
}

oo::define ::UserConfiguration {
    method initDefaults_UserConfiguration {} {
        my variable userEmailConfigurationInterface timeCreated timeLastModified
        set userEmailConfigurationInterface {}
        set timeCreated {}
        set timeLastModified {}
    }
    method initFields_UserConfiguration {} {
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_UserConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_UserConfiguration_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_UserConfiguration_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching UserConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserConfiguration_1 {} {
        my jset userEmailConfigurationInterface [::UserEmailConfiguration new]
        my jset timeCreated [::TimeCreated new 0]
        my jset timeLastModified [::TimeLastModified new 0]
    }
    
    method jctor_UserConfiguration_2 {hashMap} {
        my jset userEmailConfigurationInterface [::UserEmailConfiguration new $hashMap]
        my jset timeCreated [::TimeCreated new [$hashMap get [[::EntryData::getInstance] jget TIMECREATED]]]
        my jset timeLastModified [::TimeLastModified new [$hashMap get [[::EntryData::getInstance] jget LASTMODIFIED]]]
    }
    

    method getUserEmailConfigurationInterface {} {
        return [my jget userEmailConfigurationInterface]
    }
    

    method setUserEmailConfigurationInterface {userEmailConfigurationInterface} {
        my jset userEmailConfigurationInterface $userEmailConfigurationInterface
    }
    

    method getTimeCreated {} {
        return [my jget timeCreated]
    }
    

    method getTimeLastModified {} {
        return [my jget timeLastModified]
    }
    

    method setTimeCreated {timeCreated} {
        my jset timeCreated $timeCreated
    }
    

    method setTimeLastModified {timeLastModified} {
        my jset timeLastModified $timeLastModified
    }
}
jregisterclass {org.allbinary.business.user.modules.configuration.UserConfiguration} ::UserConfiguration {::UserConfigurationInterface}

namespace eval ::UserConfiguration {
}


