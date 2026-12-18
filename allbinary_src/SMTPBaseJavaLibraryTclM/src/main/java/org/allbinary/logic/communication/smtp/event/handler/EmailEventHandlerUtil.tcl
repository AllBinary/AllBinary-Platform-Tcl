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

if {[info object isa class ::EmailEventHandlerUtil]} {
    oo::define ::EmailEventHandlerUtil superclass ::JObject
} else {
oo::class create ::EmailEventHandlerUtil {
    superclass ::JObject
}
}

oo::define ::EmailEventHandlerUtil {
    method initDefaults_EmailEventHandlerUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_EmailEventHandlerUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_EmailEventHandlerUtil
        next
        my initFields_EmailEventHandlerUtil
    }
    

    method getEventHandler {abeClientInformation userEmailEventNameData userVector} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Returning UserEmailEventHandler for "
            $stringBuffer appendint [$userVector size]
            $stringBuffer append " users."
            [my jget logUtil] putF [jstr $stringBuffer] [self] "getEventHandler"
        }
        set userEmailEventHandler [::UserEmailEventHandler new]
        $userEmailEventHandler addListener [::LogUserEmailEventListenerModule new]
        set size [$userVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set userInterface [$userVector get $index]
            set vector [::EmailEventHandlerUtil::getUserEmailEventListenerVector $abeClientInformation $userEmailEventNameData $userInterface]
            $userEmailEventHandler addListener $vector
        }
        return $userEmailEventHandler
    }
    
}
jregisterclass {org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil} ::EmailEventHandlerUtil

namespace eval ::EmailEventHandlerUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::EmailEventHandlerUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::EmailEventHandlerUtil::staticGet_instance]
    }
    proc getUserEmailEventListenerVector {abeClientInformation userEmailEventNameData userInterface} {
        set userConfigurationInterface [$userInterface getUserConfigurationInterface]
        set userEmailConfigurationInterface [$userConfigurationInterface getUserEmailConfigurationInterface]
        set userEmailEventsConfigurationInterface [$userEmailConfigurationInterface getUserEmailEventsConfigurationInterface]
        set userEmailEventListenerInterface [$userEmailEventsConfigurationInterface getEventListener $abeClientInformation $userEmailEventNameData $userInterface]
        set vector [::BasicArrayListD new]
        $vector add $userEmailEventListenerInterface
        return $vector
    }
}


