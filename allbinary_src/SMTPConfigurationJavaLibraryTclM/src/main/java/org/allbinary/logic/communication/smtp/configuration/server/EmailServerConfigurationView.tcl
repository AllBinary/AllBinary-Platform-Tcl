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
# package org.allbinary.logic.communication.smtp.configuration.server

if {[info object isa class ::EmailServerConfigurationView]} {
    oo::define ::EmailServerConfigurationView superclass ::JObject
} else {
oo::class create ::EmailServerConfigurationView {
    superclass ::JObject
}
}

oo::define ::EmailServerConfigurationView {
    method initDefaults_EmailServerConfigurationView {} {
        my variable emailServerConfigurationInterface
        set emailServerConfigurationInterface {}
    }
    method initFields_EmailServerConfigurationView {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_EmailServerConfigurationView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_EmailServerConfigurationView_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {EmailServerConfigurationInterface}]} {
                lassign $jctorArgs emailServerConfigurationInterface
                lappend jctorCalls [list jctor_EmailServerConfigurationView_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching EmailServerConfigurationView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_EmailServerConfigurationView_1 {node} {
        set childNodeList [$node getChildNodes]
        set server [::DomNodeHelper::getTextNodeValue [::EmailServerConfigurationData::staticGet_SERVER] $childNodeList]
        set accountName [::DomNodeHelper::getTextNodeValue [::EmailServerConfigurationData::staticGet_ACCOUNT] $childNodeList]
        set password [::DomNodeHelper::getTextNodeValue [::EmailServerConfigurationData::staticGet_PASSWORD] $childNodeList]
        my jset emailServerConfigurationInterface [::EmailServerConfiguration new $accountName $password $server]
    }
    
    method jctor_EmailServerConfigurationView_2 {emailServerConfigurationInterface} {
        my jset emailServerConfigurationInterface $emailServerConfigurationInterface
    }
    

    method getEmailConfigurationInterface {} {
        return [my jget emailServerConfigurationInterface]
    }
    

    method toXmlNode {document} {
        set emailConfigurationMapping [::EmailServerConfigurationMapping new [my jget emailServerConfigurationInterface]]
        set hashMap [$emailConfigurationMapping toHashMap]
        set node [::ModDomHelper::createNodeWithValueNodes $document [::EmailServerConfigurationData::staticGet_NAME] $hashMap]
        return $node
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView} ::EmailServerConfigurationView {::DomNodeInterface}

namespace eval ::EmailServerConfigurationView {
}


