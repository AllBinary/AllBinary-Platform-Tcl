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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

if {[info object isa class ::GenericProfileAction]} {
    oo::define ::GenericProfileAction superclass ::JObject
} else {
oo::class create ::GenericProfileAction {
    superclass ::JObject
}
}

oo::define ::GenericProfileAction {
    method initDefaults_GenericProfileAction {} {
        my variable logUtil name genericProfileActionScript genericProfileActionJPanel
        set logUtil {}
        set name {}
        set genericProfileActionScript {}
        set genericProfileActionJPanel {}
    }
    method initFields_GenericProfileAction {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_GenericProfileAction
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs genericProfileActionJPanel node
                lappend jctorCalls [list jctor_GenericProfileAction_1 {*}$jctorArgs]
                next 
                my initFields_GenericProfileAction
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs name
                lappend jctorCalls [list jctor_GenericProfileAction_2 {*}$jctorArgs]
                next 
                my initFields_GenericProfileAction
                break
            }
            ::error "No matching GenericProfileAction constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GenericProfileAction_1 {genericProfileActionJPanel node} {
        set actionNameNode [::DomSearchHelper::getNode [::GenericProfileActionData::staticGet_NAME] [$node getChildNodes]]
        if {[expr {$actionNameNode ne {}}]} {
            my jset name [::DomNodeHelper::getTextNodeValue $actionNameNode]
        } else {
            ::error [jexception Exception "Profile Action Name Node Null"]
        }
        my setGenericProfileActionScript [::GenericProfileActionScript new [my jget genericProfileActionJPanel] $node]
    }
    
    method jctor_GenericProfileAction_2 {name} {
        my jset name $name
        my setGenericProfileActionScript [::GenericProfileActionScript new [my jget genericProfileActionJPanel]]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::GenericProfileActionData::staticGet_NAME] [my jget name]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [::ModDomHelper::createNodeWithValueNodes $document [::GenericProfileActionData::staticGet_NAME] [my toHashMap]]
        $node appendChild [[my getGenericProfileActionScript] toXmlNode $document]
        return $node
    }
    

    method getGenericProfileActionScript {} {
        return [my jget genericProfileActionScript]
    }
    

    method setGenericProfileActionScript {genericProfileActionScript} {
        my jset genericProfileActionScript $genericProfileActionScript
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction} ::GenericProfileAction {::DomNodeInterface}

namespace eval ::GenericProfileAction {
}


