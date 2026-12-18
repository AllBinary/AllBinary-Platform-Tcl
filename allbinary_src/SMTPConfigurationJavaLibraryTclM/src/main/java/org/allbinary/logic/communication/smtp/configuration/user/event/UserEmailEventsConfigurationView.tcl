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

if {[info object isa class ::UserEmailEventsConfigurationView]} {
    oo::define ::UserEmailEventsConfigurationView superclass ::JObject
} else {
oo::class create ::UserEmailEventsConfigurationView {
    superclass ::JObject
}
}

oo::define ::UserEmailEventsConfigurationView {
    method initDefaults_UserEmailEventsConfigurationView {} {
        my variable logUtil commonStrings userEmailEventsConfigurationInterface
        set logUtil {}
        set commonStrings {}
        set userEmailEventsConfigurationInterface {}
    }
    method initFields_UserEmailEventsConfigurationView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_UserEmailEventsConfigurationView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_UserEmailEventsConfigurationView_1 {*}$jctorArgs]
                next 
                my initFields_UserEmailEventsConfigurationView
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {UserEmailEventsConfigurationInterface}]} {
                lassign $jctorArgs userEmailEventsConfigurationInterface
                lappend jctorCalls [list jctor_UserEmailEventsConfigurationView_2 {*}$jctorArgs]
                next 
                my initFields_UserEmailEventsConfigurationView
                break
            }
            ::error "No matching UserEmailEventsConfigurationView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserEmailEventsConfigurationView_1 {node} {
        my jset userEmailEventsConfigurationInterface [::UserEmailEventsConfiguration new]
        set childNodeList [$node getChildNodes]
        set emailEventConfigurationNodeVector [::DomSearchHelper::getAllNodesNoThrow [::UserEmailEventConfigurationData::staticGet_NAME] $childNodeList]
        set size [$emailEventConfigurationNodeVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set userEmailConfigurationNode [$emailEventConfigurationNodeVector get $index]
            set userEmailEventConfigurationView [::UserEmailEventConfigurationView new $userEmailConfigurationNode]
            [my jget userEmailEventsConfigurationInterface] addUserEmailEventConfiguration [$userEmailEventConfigurationView getUserEmailEventConfigurationInterface]
        }
    }
    
    method jctor_UserEmailEventsConfigurationView_2 {userEmailEventsConfigurationInterface} {
        my jset userEmailEventsConfigurationInterface $userEmailEventsConfigurationInterface
    }
    

    method getUserEmailEventsConfigurationInterface {} {
        return [my jget userEmailEventsConfigurationInterface]
    }
    

    method toXmlNode {document} {
        set userEmailConfigurationMapping [::UserEmailEventsConfigurationMapping new [my jget userEmailEventsConfigurationInterface]]
        set node [$document createElement [::UserEmailEventsConfigurationData::staticGet_NAME]]
        set emailEventHashMap [[my getUserEmailEventsConfigurationInterface] getEventConfigurationHashMap]
        set set [$emailEventHashMap keySet]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF [string cat "Number Of Email Events Specified in file: " [jstr [$set size]]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        set eventNameArray [$set toArray]
        set size [$eventNameArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set eventName [$eventNameArray get $index]
            set userEmailEventsConfigurationInterface [$emailEventHashMap get $eventName]
            set userEmailEventConfigurationView [::UserEmailEventConfigurationView new $userEmailEventsConfigurationInterface]
            $node appendChild [$userEmailEventConfigurationView toXmlNode $document]
        }
        return $node
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView} ::UserEmailEventsConfigurationView {::DomNodeInterface}

namespace eval ::UserEmailEventsConfigurationView {
}


