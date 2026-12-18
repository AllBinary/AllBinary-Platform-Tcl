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
# package org.allbinary.business.context.configuration

if {[info object isa class ::ContextConfigurationView]} {
    oo::define ::ContextConfigurationView superclass ::JObject
} else {
oo::class create ::ContextConfigurationView {
    superclass ::JObject
}
}

oo::define ::ContextConfigurationView {
    method initDefaults_ContextConfigurationView {} {
        my variable contextConfigurationInterface
        set contextConfigurationInterface {}
    }
    method initFields_ContextConfigurationView {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_ContextConfigurationView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_ContextConfigurationView_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {ContextConfigurationInterface}]} {
                lassign $jctorArgs contextConfigurationInterface
                lappend jctorCalls [list jctor_ContextConfigurationView_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching ContextConfigurationView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ContextConfigurationView_1 {node} {
        set childNodeList [$node getChildNodes]
        my jset contextConfigurationInterface [::ContextConfiguration new]
        set emailConfigurationNode [::DomSearchHelper::getNode [::EmailServerConfigurationData::staticGet_NAME] $childNodeList]
        set emailServerConfigurationView [::EmailServerConfigurationView new $emailConfigurationNode]
        [my jget contextConfigurationInterface] setEmailServerConfigurationInterface [$emailServerConfigurationView getEmailConfigurationInterface]
    }
    
    method jctor_ContextConfigurationView_2 {contextConfigurationInterface} {
        my jset contextConfigurationInterface $contextConfigurationInterface
    }
    

    method getContextConfigurationInterface {} {
        return [my jget contextConfigurationInterface]
    }
    

    method toXmlNode {document} {
        set node [$document createElement [[::ContextConfigurationData::getInstance] jget NAME]]
        set emailServerConfigurationView [::EmailServerConfigurationView new [[my getContextConfigurationInterface] getEmailServerConfigurationInterface]]
        $node appendChild [$emailServerConfigurationView toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.business.context.configuration.ContextConfigurationView} ::ContextConfigurationView {::DomNodeInterface}

namespace eval ::ContextConfigurationView {
}


