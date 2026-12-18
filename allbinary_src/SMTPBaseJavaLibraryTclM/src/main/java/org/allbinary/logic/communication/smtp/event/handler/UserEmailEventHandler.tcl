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
# package org.allbinary.logic.communication.smtp.event.handler

if {[info object isa class ::UserEmailEventHandler]} {
    oo::define ::UserEmailEventHandler superclass ::JObject
} else {
oo::class create ::UserEmailEventHandler {
    superclass ::JObject
}
}

oo::define ::UserEmailEventHandler {
    method initDefaults_UserEmailEventHandler {} {
        my variable emailVector emailInfo userEmailEventNameData
        set emailVector {}
        set emailInfo {}
        set userEmailEventNameData {}
    }
    method initFields_UserEmailEventHandler {} {
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_UserEmailEventHandler
        next
        my jset emailVector [::BasicArrayListD new]
    }
    

    method receiveEmailInfo {userEmailEventNameData emailInfo} {
        my jset userEmailEventNameData $userEmailEventNameData
        my jset emailInfo $emailInfo
        my fireEmailEvent
    }
    
    method addListener {args} {
        if {[llength $args] == 1 && [joverload $args {BasicArrayList}]} {
            lassign $args vector
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set userEmailEventListenerInterface [$vector get $index]
            my addListener $userEmailEventListenerInterface
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {UserEmailEventListenerInterface}]} {
            lassign $args emailEventListenerInterface
        [my jget emailVector] add $emailEventListenerInterface
            return
        }
        return [next {*}$args]
    }
    
    

    method removeListener {emailEventListenerInterface} {
        [my jget emailVector] remove $emailEventListenerInterface
    }
    

    method fireEmailEvent {} {
        my variable emailVector
        set emailEvent [::EmailEvent new [self] [my jget userEmailEventNameData] [my jget emailInfo] 0]
        set size [$emailVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set emailEventListenerInterface [$emailVector get $index]
            $emailEventListenerInterface onEmailSendRequest $emailEvent
        }
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler} ::UserEmailEventHandler

namespace eval ::UserEmailEventHandler {
}


