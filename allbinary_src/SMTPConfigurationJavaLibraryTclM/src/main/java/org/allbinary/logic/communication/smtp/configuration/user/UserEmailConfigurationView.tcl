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

if {[info object isa class ::UserEmailConfigurationView]} {
    oo::define ::UserEmailConfigurationView superclass ::JObject
} else {
oo::class create ::UserEmailConfigurationView {
    superclass ::JObject
}
}

oo::define ::UserEmailConfigurationView {
    method initDefaults_UserEmailConfigurationView {} {
        my variable logUtil commonStrings userEmailConfigurationInterface
        set logUtil {}
        set commonStrings {}
        set userEmailConfigurationInterface {}
    }
    method initFields_UserEmailConfigurationView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_UserEmailConfigurationView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_UserEmailConfigurationView_1 {*}$jctorArgs]
                next 
                my initFields_UserEmailConfigurationView
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {UserEmailConfigurationInterface}]} {
                lassign $jctorArgs userEmailConfigurationInterface
                lappend jctorCalls [list jctor_UserEmailConfigurationView_2 {*}$jctorArgs]
                next 
                my initFields_UserEmailConfigurationView
                break
            }
            ::error "No matching UserEmailConfigurationView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserEmailConfigurationView_1 {node} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my jset userEmailConfigurationInterface [::UserEmailConfiguration new]
        set childNodeList [$node getChildNodes]
        set userEmailEventsConfigurationNode [::DomSearchHelper::getNodeNoThrow [::UserEmailEventsConfigurationData::staticGet_NAME] $childNodeList]
        set userEmailEventsConfigurationView [::UserEmailEventsConfigurationView new $userEmailEventsConfigurationNode]
        [my jget userEmailConfigurationInterface] setUserEmailEventsConfigurationInterface [$userEmailEventsConfigurationView getUserEmailEventsConfigurationInterface]
    }
    
    method jctor_UserEmailConfigurationView_2 {userEmailConfigurationInterface} {
        my jset userEmailConfigurationInterface $userEmailConfigurationInterface
    }
    

    method getEmailConfigurationInterface {} {
        return [my jget userEmailConfigurationInterface]
    }
    

    method toXmlNode {document} {
        set emailConfigurationMapping [::UserEmailConfigurationMapping new [my jget userEmailConfigurationInterface]]
        set hashMap [$emailConfigurationMapping toHashMap]
        set node [::ModDomHelper::createNameValueNodes $document [::UserEmailConfigurationData::staticGet_NAME] $hashMap]
        set userEmailConfigurationInterface [my getEmailConfigurationInterface]
        set userEmailEventsConfigurationInterface [$userEmailConfigurationInterface getUserEmailEventsConfigurationInterface]
        set userEmailEventsConfigurationView [::UserEmailEventsConfigurationView new $userEmailEventsConfigurationInterface]
        $node appendChild [$userEmailEventsConfigurationView toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView} ::UserEmailConfigurationView {::DomNodeInterface}

namespace eval ::UserEmailConfigurationView {
}


