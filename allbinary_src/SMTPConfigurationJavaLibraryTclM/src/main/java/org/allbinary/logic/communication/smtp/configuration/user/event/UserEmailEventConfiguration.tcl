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

if {[info object isa class ::UserEmailEventConfiguration]} {
    oo::define ::UserEmailEventConfiguration superclass ::JObject
} else {
oo::class create ::UserEmailEventConfiguration {
    superclass ::JObject
}
}

oo::define ::UserEmailEventConfiguration {
    method initDefaults_UserEmailEventConfiguration {} {
        my variable logUtil name eventListenerClassPath
        set logUtil {}
        set name {}
        set eventListenerClassPath {}
    }
    method initFields_UserEmailEventConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_UserEmailEventConfiguration
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_UserEmailEventConfiguration_1 {*}$jctorArgs]
                next 
                my initFields_UserEmailEventConfiguration
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_UserEmailEventConfiguration_2 {*}$jctorArgs]
                next 
                my initFields_UserEmailEventConfiguration
                break
            }
            ::error "No matching UserEmailEventConfiguration constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserEmailEventConfiguration_1 {} {
        my setName [[::StringUtil::getInstance] jget EMPTY_STRING]
        my setEventListenerClassPath [[::StringUtil::getInstance] jget EMPTY_STRING]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF "New" [self] " Constructor"
        }
    }
    
    method jctor_UserEmailEventConfiguration_2 {hashMap} {
        my setName [$hashMap get [::UserEmailEventConfigurationData::staticGet_NAME]]
        my setEventListenerClassPath [$hashMap get [::UserEmailEventConfigurationData::staticGet_LISTENER_CLASSPATH]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [string cat "Log: " [jstr [my log]]] [self] " Constructor"
        }
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method getEventListenerClassPath {} {
        return [my jget eventListenerClassPath]
    }
    

    method setEventListenerClassPath {eventListenerClassPath} {
        my jset eventListenerClassPath $eventListenerClassPath
    }
    

    method log {} {
        return [string cat [string cat [string cat [string cat "\nUser Email Event Log Info:" "\nName: "] [my getName]] "\nEventListenerClassPath: "] [jstr [my getEventListenerClassPath]]]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration} ::UserEmailEventConfiguration {::UserEmailEventConfigurationInterface}

namespace eval ::UserEmailEventConfiguration {
}


