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
# package org.allbinary.logic.visual.dhtml.style.css.property

if {[info object isa class ::CssProperty]} {
    oo::define ::CssProperty superclass ::JObject
} else {
oo::class create ::CssProperty {
    superclass ::JObject
}
}

oo::define ::CssProperty {
    method initDefaults_CssProperty {} {
        my variable logUtil propertyName cssPropertyValues
        set logUtil {}
        set propertyName {}
        set cssPropertyValues {}
    }
    method initFields_CssProperty {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_CssProperty
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs name
                lappend jctorCalls [list jctor_CssProperty_1 {*}$jctorArgs]
                next 
                my initFields_CssProperty
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_CssProperty_2 {*}$jctorArgs]
                next 
                my initFields_CssProperty
                break
            }
            ::error "No matching CssProperty constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CssProperty_1 {name} {
        my jset propertyName $name
        my jset cssPropertyValues [::CssPropertyValues new]
    }
    
    method jctor_CssProperty_2 {node} {
        set propertyNode [::DomSearchHelper::getNode [::DomData::staticGet_VALUE] [$node getChildNodes]]
        my jset propertyName [::DomNodeHelper::getTextNodeValue $propertyNode]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget STYLE]]} {
            [my jget logUtil] putF [string cat "Name: " [my getName]] [self] "CssProperty()"
        }
        set propertyValuesNode [::DomSearchHelper::getNode [[::CssPropertyData::getInstance] jget VALUES] [$node getChildNodes]]
        my jset cssPropertyValues [::CssPropertyValues new $propertyValuesNode]
    }
    

    method getName {} {
        return [my jget propertyName]
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [[::CssPropertyData::getInstance] jget NAME] [my jget propertyName]
        return $hashMap
    }
    

    method toXmlNode {document} {
        set hashMap [my toHashMap]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "CssView HashMap: " [jstr $hashMap]] [self] "toXmlNode()"
        }
        set node [::ModDomHelper::createNameValueNodes $document [[::CssPropertyData::getInstance] jget NAME] [my jget propertyName]]
        $node appendChild [[my jget cssPropertyValues] toXmlNode $document]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.CssProperty} ::CssProperty {::DomNodeInterface}

namespace eval ::CssProperty {
}


