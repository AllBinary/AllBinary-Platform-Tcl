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
# package org.allbinary.logic.communication.smtp.event.modules.log

if {[info object isa class ::LogUserEmailEventListenerModule]} {
    oo::define ::LogUserEmailEventListenerModule superclass ::JObject
} else {
oo::class create ::LogUserEmailEventListenerModule {
    superclass ::JObject
}
}

oo::define ::LogUserEmailEventListenerModule {
    method initDefaults_LogUserEmailEventListenerModule {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_LogUserEmailEventListenerModule {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_LogUserEmailEventListenerModule
        next
        my initFields_LogUserEmailEventListenerModule
    }
    

    method onEmailSendRequest {userEmailInfoEvent} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set message [string cat "Logging EmailEvent - Temporary Listener for debugging.\n\n" [jstr $userEmailInfoEvent]]
            [my jget logUtil] putF $message [self] "onEmailSendRequest"
        }
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule} ::LogUserEmailEventListenerModule {::UserEmailEventListenerInterface}

namespace eval ::LogUserEmailEventListenerModule {
}


