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
# package org.allbinary.logic.communication.smtp.event

if {[info object isa class ::UserEmailEventListenerInterface]} {
    oo::define ::UserEmailEventListenerInterface superclass ::JObject
} else {
oo::class create ::UserEmailEventListenerInterface {
    superclass ::JObject
}
}

oo::define ::UserEmailEventListenerInterface {
    method initDefaults_UserEmailEventListenerInterface {} {
    }
    method initFields_UserEmailEventListenerInterface {} {
        return
    }
    

    method onEmailSendRequest {userEmailInfoEvent} {
        ::error [jexception AbstractMethodError onEmailSendRequest]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface} ::UserEmailEventListenerInterface {::EventListener}

namespace eval ::UserEmailEventListenerInterface {
}


