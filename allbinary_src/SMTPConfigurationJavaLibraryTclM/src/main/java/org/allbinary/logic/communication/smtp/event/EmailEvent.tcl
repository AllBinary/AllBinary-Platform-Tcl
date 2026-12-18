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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::EventObject}

if {[info object isa class ::EmailEvent]} {
    oo::define ::EmailEvent superclass ::EventObject
} else {
oo::class create ::EmailEvent {
    superclass ::EventObject
}
}

oo::define ::EmailEvent {
    method initDefaults_EmailEvent {} {
        my variable emailInfo userEmailEventNameData attempts
        set emailInfo {}
        set userEmailEventNameData {}
        set attempts 0
    }
    method initFields_EmailEvent {} {
        
        
        
        return
    }
    
    constructor {emailEventHandler userEmailEventNameData emailInfo attempts} {
        my initDefaults_EmailEvent
        next $emailEventHandler
        my jset userEmailEventNameData $userEmailEventNameData
        my jset emailInfo $emailInfo
    }
    

    method getEmailInfo {} {
        return [my jget emailInfo]
    }
    

    method getAttempts {} {
        return [my jget attempts]
    }
    

    method setAttempts {attempts} {
        my jset attempts $attempts
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "EmailEvent Log: \n"
        $stringBuffer append "Event Name: "
        $stringBuffer append [jstr [my jget userEmailEventNameData]]
        $stringBuffer append [jstr [my getEmailInfo]]
        $stringBuffer append "\nNumber of Attempts: "
        $stringBuffer appendint [my getAttempts]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.event.EmailEvent} ::EmailEvent

namespace eval ::EmailEvent {
}


