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

if {[info object isa class ::UserEmailEventConfigurationView]} {
    oo::define ::UserEmailEventConfigurationView superclass ::JObject
} else {
oo::class create ::UserEmailEventConfigurationView {
    superclass ::JObject
}
}

oo::define ::UserEmailEventConfigurationView {
    method initDefaults_UserEmailEventConfigurationView {} {
        my variable userEmailEventConfigurationInterface
        set userEmailEventConfigurationInterface {}
    }
    method initFields_UserEmailEventConfigurationView {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_UserEmailEventConfigurationView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_UserEmailEventConfigurationView_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {UserEmailEventConfigurationInterface}]} {
                lassign $jctorArgs userEmailEventConfigurationInterface
                lappend jctorCalls [list jctor_UserEmailEventConfigurationView_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching UserEmailEventConfigurationView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserEmailEventConfigurationView_1 {node} {
        set childNodeList [$node getChildNodes]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set name [::DomNodeHelper::getTextNodeValue [::UserEmailEventConfigurationData::staticGet_NAME] $childNodeList]
        $hashMap put [::UserEmailEventConfigurationData::staticGet_NAME] $name
        set eventListenerClassPath [::DomNodeHelper::getTextNodeValue [::UserEmailEventConfigurationData::staticGet_LISTENER_CLASSPATH] $childNodeList]
        $hashMap put [::UserEmailEventConfigurationData::staticGet_LISTENER_CLASSPATH] $eventListenerClassPath
        my setUserEmailEventConfigurationInterface [::UserEmailEventConfiguration new $hashMap]
    }
    
    method jctor_UserEmailEventConfigurationView_2 {userEmailEventConfigurationInterface} {
        my setUserEmailEventConfigurationInterface $userEmailEventConfigurationInterface
    }
    

    method toXmlNode {document} {
        set userEmailEventConfigurationMapping [::UserEmailEventConfigurationMapping new [my getUserEmailEventConfigurationInterface]]
        set hashMap [$userEmailEventConfigurationMapping toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [::UserEmailEventConfigurationData::staticGet_NAME] $hashMap]
        return $node
    }
    

    method getUserEmailEventConfigurationInterface {} {
        return [my jget userEmailEventConfigurationInterface]
    }
    

    method setUserEmailEventConfigurationInterface {userEmailEventConfigurationInterface} {
        my jset userEmailEventConfigurationInterface $userEmailEventConfigurationInterface
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView} ::UserEmailEventConfigurationView {::DomNodeInterface}

namespace eval ::UserEmailEventConfigurationView {
}


