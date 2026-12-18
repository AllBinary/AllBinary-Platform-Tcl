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
# package org.allbinary.input.automation.module.generic.configuration.profile

if {[info object isa class ::GenericProfile]} {
    oo::define ::GenericProfile superclass ::JObject
} else {
oo::class create ::GenericProfile {
    superclass ::JObject
}
}

oo::define ::GenericProfile {
    method initDefaults_GenericProfile {} {
        my variable logUtil name vector genericProfileActions
        set logUtil {}
        set name {}
        set vector {}
        set genericProfileActions {}
    }
    method initFields_GenericProfile {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_GenericProfile
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_GenericProfile_1 {*}$jctorArgs]
                next 
                my initFields_GenericProfile
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs name
                lappend jctorCalls [list jctor_GenericProfile_2 {*}$jctorArgs]
                next 
                my initFields_GenericProfile
                break
            }
            ::error "No matching GenericProfile constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_GenericProfile_1 {node} {
        my setName [::DomNodeHelper::getTextNodeValue $node]
        my jset vector [::BasicArrayListD new]
        set nodeList [$node getChildNodes]
        [my jget logUtil] putF [string cat [string cat [string cat "Name: " [my getName]] " Child Nodes: "] [jstr [$nodeList getLength]]] [self] "Contructor"
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set profileNode [$nodeList item $index]
            if {[expr {[[$profileNode getNodeName] compareTo [::GenericProfileDataWorkerData::staticGet_NAME]] == 0}]} {
                set genericProfileDataWorkerType [::GenericProfileDataWorkerType::getInstance $profileNode]
                [my jget logUtil] putF [string cat "Adding GenericProfileDataWorkerType: " [jstr $genericProfileDataWorkerType]] [self] "Contructor"
                [my jget vector] add $genericProfileDataWorkerType
            }
        }
    }
    
    method jctor_GenericProfile_2 {name} {
        my setName $name
        my jset vector [::BasicArrayListD new]
    }
    

    method getGenericProfileDataWorkerTypeVector {} {
        return [my jget vector]
    }
    

    method add {genericProfileDataWorkerType} {
        my variable vector
        if {[expr {![$vector contains $genericProfileDataWorkerType]}]} {
            $vector add $genericProfileDataWorkerType
        }
    }
    

    method remove {genericProfileDataWorkerType} {
        [my jget vector] remove $genericProfileDataWorkerType
    }
    

    method toXmlNode {document} {
        my variable vector
        set node [::ModDomHelper::createTextNode $document [::GenericProfileData::staticGet_NAME] [my jget name]]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set genericProfileDataWorkerType [$vector get $index]
            $node appendChild [$genericProfileDataWorkerType toXmlNode $document]
        }
        return $node
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method getGenericProfileActions {} {
        return [my jget genericProfileActions]
    }
    

    method setGenericProfileActions {genericProfileActions} {
        my jset genericProfileActions $genericProfileActions
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile} ::GenericProfile

namespace eval ::GenericProfile {
}


