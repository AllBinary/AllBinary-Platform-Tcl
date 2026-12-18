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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

if {[info object isa class ::ImageTypes]} {
    oo::define ::ImageTypes superclass ::JObject
} else {
oo::class create ::ImageTypes {
    superclass ::JObject
}
}

oo::define ::ImageTypes {
    method initDefaults_ImageTypes {} {
        my variable vector
        set vector {}
    }
    method initFields_ImageTypes {} {
        my jset vector [::BasicArrayListD new]
        return
    }
    
    constructor {args} {
        my initDefaults_ImageTypes
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_ImageTypes_1 {*}$jctorArgs]
                next 
                my initFields_ImageTypes
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_ImageTypes_2 {*}$jctorArgs]
                next 
                my initFields_ImageTypes
                break
            }
            ::error "No matching ImageTypes constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ImageTypes_1 {} {
    }
    
    method jctor_ImageTypes_2 {node} {
        set nodeList [$node getChildNodes]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set childNode [$nodeList item $index]
            if {[expr {[[$childNode getNodeName] compareTo [::ImageActionScriptOutputData::staticGet_TYPE]] == 0}]} {
                set nextImageTypeString [::DomNodeHelper::getTextNodeValue $childNode]
                [my getVector] add [::InputImageType::getInstance $nextImageTypeString]
            } else {
                ::error [jexception Exception "ImageTypes Unknown Node"]
            }
        }
    }
    
    

    method getVector {} {
        return [my jget vector]
    }
    

    method toXmlNode {document} {
        my variable vector
        set newNode [$document createElement [::ImageActionScriptOutputData::staticGet_TYPES]]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set imageType [$vector get $index]
            $newNode appendChild [::ModDomHelper::createTextNode $document [::ImageActionScriptOutputData::staticGet_TYPE] [$imageType getName]]
        }
        return $newNode
    }
    

    method toString {} {
        my variable vector
        set stringBuffer [::StringMaker new]
        $stringBuffer append "ImageTypes: "
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set imageType [$vector get $index]
            $stringBuffer append [$imageType getName]
            if {[expr {$index < [jint [expr {$size - 1}]]}]} {
                $stringBuffer append ", "
            }
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes} ::ImageTypes

namespace eval ::ImageTypes {
    proc valueOf {anyType} {
        set imageTypes [::ImageTypes new]
        for {set index 0} {[expr {$index < [$anyType length]}]} {jpostincr index 1} {
            set imageType [::InputImageType::getInstance [$anyType get $index]]
            [$imageTypes getVector] add $imageType
        }
        return $imageTypes
    }
}


