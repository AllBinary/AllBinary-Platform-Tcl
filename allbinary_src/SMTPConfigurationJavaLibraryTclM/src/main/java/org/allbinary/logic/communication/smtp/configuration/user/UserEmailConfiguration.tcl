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
# package org.allbinary.logic.communication.smtp.configuration.user

if {[info object isa class ::UserEmailConfiguration]} {
    oo::define ::UserEmailConfiguration superclass ::JObject
} else {
oo::class create ::UserEmailConfiguration {
    superclass ::JObject
}
}

oo::define ::UserEmailConfiguration {
    method initDefaults_UserEmailConfiguration {} {
        my variable logUtil commonStrings userEmailEventsConfigurationInterface
        set logUtil {}
        set commonStrings {}
        set userEmailEventsConfigurationInterface {}
    }
    method initFields_UserEmailConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_UserEmailConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_UserEmailConfiguration_1 {*}$jctorArgs]
                next 
                my initFields_UserEmailConfiguration
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_UserEmailConfiguration_2 {*}$jctorArgs]
                next 
                my initFields_UserEmailConfiguration
                break
            }
            ::error "No matching UserEmailConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserEmailConfiguration_1 {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my setUserEmailEventsConfigurationInterface [::UserEmailEventsConfiguration new]
    }
    
    method jctor_UserEmailConfiguration_2 {hashMap} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my setUserEmailEventsConfigurationInterface [::UserEmailEventsConfiguration new $hashMap]
    }
    

    method getUserEmailEventsConfigurationInterface {} {
        return [my jget userEmailEventsConfigurationInterface]
    }
    

    method setUserEmailEventsConfigurationInterface {userEmailEventsConfigurationInterface} {
        my jset userEmailEventsConfigurationInterface $userEmailEventsConfigurationInterface
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration} ::UserEmailConfiguration {::UserEmailConfigurationInterface}

namespace eval ::UserEmailConfiguration {
}


