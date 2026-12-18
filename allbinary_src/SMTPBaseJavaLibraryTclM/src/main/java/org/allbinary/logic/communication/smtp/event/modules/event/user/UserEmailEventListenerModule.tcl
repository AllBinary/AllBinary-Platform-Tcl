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
# package org.allbinary.logic.communication.smtp.event.modules.event.user

if {[info object isa class ::UserEmailEventListenerModule]} {
    oo::define ::UserEmailEventListenerModule superclass ::JObject
} else {
oo::class create ::UserEmailEventListenerModule {
    superclass ::JObject
}
}

oo::define ::UserEmailEventListenerModule {
    method initDefaults_UserEmailEventListenerModule {} {
        my variable logUtil userInterface
        set logUtil {}
        set userInterface {}
    }
    method initFields_UserEmailEventListenerModule {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {userInterface} {
        my initDefaults_UserEmailEventListenerModule
        next
        my initFields_UserEmailEventListenerModule
        my jset userInterface $userInterface
    }
    

    method onEmailSendFailure {emailEvent} {
        set to [[my jget userInterface] getSecondaryEmail]
        set email [::BasicEmail new [$emailEvent getEmailInfo] $to]
        [::EmailQueueFactory::getInstance] offer [$email getEmail]
    }
    

    method onEmailSendRequest {emailEvent} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [string cat "Add Email To Que For Sending: " [jstr $emailEvent]] [self] "onEmailSendRequest"
        }
        set to [[my jget userInterface] getMainEmail]
        set email [::BasicEmail new [$emailEvent getEmailInfo] $to]
        [::EmailQueueFactory::getInstance] offer [$email getEmail]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.event.modules.event.user.UserEmailEventListenerModule} ::UserEmailEventListenerModule {::UserEmailEventListenerInterface}

namespace eval ::UserEmailEventListenerModule {
}


