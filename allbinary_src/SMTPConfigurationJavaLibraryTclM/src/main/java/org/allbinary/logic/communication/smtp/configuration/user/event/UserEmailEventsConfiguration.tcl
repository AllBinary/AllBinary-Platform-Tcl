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
# package org.allbinary.logic.communication.smtp.configuration.user.event

if {[info object isa class ::UserEmailEventsConfiguration]} {
    oo::define ::UserEmailEventsConfiguration superclass ::JObject
} else {
oo::class create ::UserEmailEventsConfiguration {
    superclass ::JObject
}
}

oo::define ::UserEmailEventsConfiguration {
    method initDefaults_UserEmailEventsConfiguration {} {
        my variable logUtil commonStrings emailEventHashMap
        set logUtil {}
        set commonStrings {}
        set emailEventHashMap {}
    }
    method initFields_UserEmailEventsConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_UserEmailEventsConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_UserEmailEventsConfiguration_1 {*}$jctorArgs]
                next 
                my initFields_UserEmailEventsConfiguration
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_UserEmailEventsConfiguration_2 {*}$jctorArgs]
                next 
                my initFields_UserEmailEventsConfiguration
                break
            }
            ::error "No matching UserEmailEventsConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserEmailEventsConfiguration_1 {} {
        my init
    }
    
    method jctor_UserEmailEventsConfiguration_2 {hashMap} {
        my init
    }
    

    method init {} {
        my jset emailEventHashMap [[::StdUtil::getInstance] createHashMap]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] " Constructor"
        }
    }
    

    method getEventConfigurationHashMap {} {
        return [my jget emailEventHashMap]
    }
    

    method addUserEmailEventConfiguration {userEmailEventConfigurationInterface} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [string cat "Adding: " [$userEmailEventConfigurationInterface log]] [self] "addUserEmailEventConfiguration"
        }
        [my jget emailEventHashMap] put [$userEmailEventConfigurationInterface getName] $userEmailEventConfigurationInterface
    }
    

    method getEventListener {abeClientInformation userEmailEventNameData userInterface} {
        set userEmailEventConfigurationInterface [[my jget emailEventHashMap] get [jstr $userEmailEventNameData]]
        return [::UserEmailEventListenerFactory::getInstance $abeClientInformation $userEmailEventConfigurationInterface $userInterface]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration} ::UserEmailEventsConfiguration {::UserEmailEventsConfigurationInterface}

namespace eval ::UserEmailEventsConfiguration {
}


