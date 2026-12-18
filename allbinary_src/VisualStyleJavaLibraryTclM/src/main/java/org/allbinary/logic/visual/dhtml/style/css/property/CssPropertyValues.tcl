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

if {[info object isa class ::CssPropertyValues]} {
    oo::define ::CssPropertyValues superclass ::JObject
} else {
oo::class create ::CssPropertyValues {
    superclass ::JObject
}
}

oo::define ::CssPropertyValues {
    method initDefaults_CssPropertyValues {} {
        my variable logUtil propertyValueVector
        set logUtil {}
        set propertyValueVector {}
    }
    method initFields_CssPropertyValues {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_CssPropertyValues
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_CssPropertyValues_1 {*}$jctorArgs]
                next 
                my initFields_CssPropertyValues
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_CssPropertyValues_2 {*}$jctorArgs]
                next 
                my initFields_CssPropertyValues
                break
            }
            ::error "No matching CssPropertyValues constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CssPropertyValues_1 {} {
        my jset propertyValueVector [::BasicArrayListD new]
    }
    
    method jctor_CssPropertyValues_2 {node} {
        set indexPropertyValueHashMap [[::StdUtil::getInstance] createHashMap]
        my jset propertyValueVector [::BasicArrayListD new]
        set cssPropertyNodeVector [::DomSearchHelper::getAllNodes [[::CssPropertyValueData::getInstance] jget NAME] [$node getChildNodes]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget STYLE]]} {
            [my jget logUtil] putF [string cat "Number Of Properties: " [jstr [$cssPropertyNodeVector size]]] [self] "CssProperties()"
        }
        set size [$cssPropertyNodeVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set cssPropertyValueNode [$cssPropertyNodeVector get $index]
            set valueNode [::DomSearchHelper::getNode [::DomData::staticGet_VALUE] [$cssPropertyValueNode getChildNodes]]
            set propertyValue [::DomNodeHelper::getTextNodeValue $valueNode]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget STYLE]]} {
                [my jget logUtil] putF [string cat "Property Value: " $propertyValue] [self] "CssProperties()"
            }
            set indexNode [::DomSearchHelper::getNode [::DomData::staticGet_INDEX] [$cssPropertyValueNode getChildNodes]]
            set indexValue [::DomNodeHelper::getTextNodeValue $indexNode]
            $indexPropertyValueHashMap put $indexValue $propertyValue
        }
        set size2 [[$indexPropertyValueHashMap keySet] size]
        for {set index 0} {[expr {$index < $size2}]} {jpostincr index 1} {
            set indexInt $index
            set propertyValue [$indexPropertyValueHashMap get [jstr $indexInt]]
            [my jget propertyValueVector] add $propertyValue
        }
    }
    

    method toHashMap {} {
        my variable propertyValueVector
        set commonSeps [::CommonSeps::getInstance]
        set cssPropertyValueData [::CssPropertyValueData::getInstance]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set stringBuffer [::StringMaker new]
        set size [$propertyValueVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set value [$propertyValueVector get $index]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append [$cssPropertyValueData jget NAME]
            $stringBuffer append [$commonSeps jget BRACKET_OPEN]
            $stringBuffer appendint $index
            $stringBuffer append [$commonSeps jget BRACKET_CLOSE]
            $hashMap put [jstr $stringBuffer] $value
            jpostincr index 1
        }
        return $hashMap
    }
    

    method toXmlNode {document} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set hashMap [my toHashMap]
            [my jget logUtil] putF [string cat "CssPropertyValues HashMap: " [jstr $hashMap]] [self] "toXmlNode()"
        }
        return [::ModDomHelper::createNameValueIndexNodes $document [[::CssPropertyData::getInstance] jget VALUES] [[::CssPropertyValueData::getInstance] jget NAME] [my jget propertyValueVector]]
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues} ::CssPropertyValues {::DomNodeInterface}

namespace eval ::CssPropertyValues {
}


