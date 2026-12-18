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
# package org.allbinary.business.user.modules.configuration

if {[info object isa class ::UserConfigurationView]} {
    oo::define ::UserConfigurationView superclass ::JObject
} else {
oo::class create ::UserConfigurationView {
    superclass ::JObject
}
}

oo::define ::UserConfigurationView {
    method initDefaults_UserConfigurationView {} {
        my variable userConfigurationInterface
        set userConfigurationInterface {}
    }
    method initFields_UserConfigurationView {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_UserConfigurationView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_UserConfigurationView_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {UserConfigurationInterface}]} {
                lassign $jctorArgs userConfigurationInterface
                lappend jctorCalls [list jctor_UserConfigurationView_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching UserConfigurationView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_UserConfigurationView_1 {node} {
        my jset userConfigurationInterface [::UserConfiguration new]
        set childNodeList [$node getChildNodes]
        set emailConfigurationNode [::DomSearchHelper::getNode [::UserEmailConfigurationData::staticGet_NAME] $childNodeList]
        set userEmailConfigurationView [::UserEmailConfigurationView new $emailConfigurationNode]
        set userEmailConfigurationInterface [$userEmailConfigurationView getEmailConfigurationInterface]
        [my jget userConfigurationInterface] setUserEmailConfigurationInterface $userEmailConfigurationInterface
        set timeCreatedNode [::DomSearchHelper::getNode [[::EntryData::getInstance] jget TIMECREATED] $childNodeList]
        set timeCreatedView [::TimeCreatedView new $timeCreatedNode]
        [my jget userConfigurationInterface] setTimeCreated [$timeCreatedView getTimeCreated]
        set timeLastModifiedNode [::DomSearchHelper::getNode [[::EntryData::getInstance] jget LASTMODIFIED] $childNodeList]
        set timeLastModifiedView [::TimeLastModifiedView new $timeLastModifiedNode]
        [my jget userConfigurationInterface] setTimeLastModified [$timeLastModifiedView getTimeLastModified]
    }
    
    method jctor_UserConfigurationView_2 {userConfigurationInterface} {
        my jset userConfigurationInterface $userConfigurationInterface
    }
    

    method getUserConfigurationInterface {} {
        return [my jget userConfigurationInterface]
    }
    

    method toXmlNode {document} {
        my variable userConfigurationInterface
        set node [$document createElement [::UserConfigurationData::staticGet_NAME]]
        set userEmailConfigurationView [::UserEmailConfigurationView new [$userConfigurationInterface getUserEmailConfigurationInterface]]
        $node appendChild [$userEmailConfigurationView toXmlNode $document]
        set timeCreatedView [::TimeCreatedView new [$userConfigurationInterface getTimeCreated]]
        $node appendChild [$timeCreatedView toXmlNode $document]
        set timeLastModifiedView [::TimeLastModifiedView new [$userConfigurationInterface getTimeLastModified]]
        $node appendChild [$timeLastModifiedView toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.business.user.modules.configuration.UserConfigurationView} ::UserConfigurationView {::DomNodeInterface}

namespace eval ::UserConfigurationView {
}


