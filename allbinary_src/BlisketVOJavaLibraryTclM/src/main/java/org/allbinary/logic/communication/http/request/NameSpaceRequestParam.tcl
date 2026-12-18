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
# package org.allbinary.logic.communication.http.request

if {[info object isa class ::NameSpaceRequestParam]} {
    oo::define ::NameSpaceRequestParam superclass ::JObject
} else {
oo::class create ::NameSpaceRequestParam {
    superclass ::JObject
}
}

oo::define ::NameSpaceRequestParam {
    method initDefaults_NameSpaceRequestParam {} {
        my variable logUtil nameSpaceVector nameSpacePropertiesHashMap value
        set logUtil {}
        set nameSpaceVector {}
        set nameSpacePropertiesHashMap {}
        set value {}
    }
    method initFields_NameSpaceRequestParam {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {nameSpace value} {
        my initDefaults_NameSpaceRequestParam
        next
        my initFields_NameSpaceRequestParam
        my jset nameSpaceVector [::BasicArrayListD new]
        my jset nameSpacePropertiesHashMap [[::StdUtil::getInstance] createHashMap]
        my jset value $value
        set beginIndex [jstringfind $nameSpace [::NameSpaceRequestParamData::staticGet_NAME] first]
        if {[expr {$beginIndex < 0}]} {
            ::error [jexception Exception "Not a NameSpaceRequest"]
        }
        set packages [jsubstring $nameSpace [jint [expr {[jint [expr {$beginIndex + [[::NameSpaceRequestParamData::staticGet_NAME] length]}]] + [[::NameSpaceRequestParamData::staticGet_SEP] length]}]]]
        set sepTokenizer [::Tokenizer new [::NameSpaceRequestParamData::staticGet_SEP]]
        set nameSpaceWithPropertiesVector [$sepTokenizer getTokensFromString $packages [::BasicArrayListD new]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF [string cat "\nSep Tokens: " [jstr $nameSpaceWithPropertiesVector]] [self] "NameSpaceRequestParam()"
        }
        set nameSpaceAndPropertiesTokenizer [::Tokenizer new [::NameSpaceRequestParamData::staticGet_PROPERTIES]]
        set packageIndex 0
        set list [::BasicArrayListD new]
        set index 0
        set size [$nameSpaceWithPropertiesVector size]
        while {[expr {$index < $size}]} {
            set nameSpaceWithProperties [$nameSpaceWithPropertiesVector get [jpostincr index 1]]
            $list clear
            set nameSpaceAndPropertiesVector [$nameSpaceAndPropertiesTokenizer getTokensFromString $nameSpaceWithProperties $list]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                [my jget logUtil] putF [string cat "\nPackageName and PackageName Properties Tokens: " [jstr $nameSpaceAndPropertiesVector]] [self] "NameSpaceRequestParam()"
            }
            if {[expr {[$nameSpaceAndPropertiesVector size] > 0}]} {
                set packageName [$nameSpaceAndPropertiesVector get 0]
                if {[expr {$packageName eq {}}]} {
                    ::error [jexception Exception "Package Name Is Null"]
                }
                [my jget nameSpaceVector] add $packageName
                if {[expr {[$nameSpaceAndPropertiesVector size] > 1}]} {
                    set properties [$nameSpaceAndPropertiesVector get 1]
                    set packagePropertiesHashMap [my generatePackagePropertiesHashMap $properties]
                    [my jget nameSpacePropertiesHashMap] put [jstr $packageIndex] $packagePropertiesHashMap
                }
                jpostincr packageIndex 1
            }
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF [string cat "NameSpace: " [jstr [my jget nameSpaceVector]]] [self] "NameSpaceRequestParam()"
        }
    }
    

    method getPackages {} {
        my variable nameSpaceVector
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF [string cat "NameSpace: " [jstr $nameSpaceVector]] [self] "getPackages()"
        }
        return $nameSpaceVector
    }
    

    method getPackageProperties {packageIndex} {
        set packagePropertiesHashMap [[my jget nameSpacePropertiesHashMap] get [jstr $packageIndex]]
        if {[expr {$packagePropertiesHashMap eq {}}]} {
            set packagePropertiesHashMap [[::StdUtil::getInstance] createHashMap]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF [string cat "Package Properties: " [jstr $packagePropertiesHashMap]] [self] "getPackagesProperties()"
        }
        return $packagePropertiesHashMap
    }
    

    method getValue {} {
        my variable value
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
            [my jget logUtil] putF [string cat "\nValue: " $value] [self] "getValue()"
        }
        return $value
    }
    

    method generatePackagePropertiesHashMap {properties} {
        set propertiesTokenizer [::Tokenizer new [::NameSpaceRequestParamData::staticGet_PROPERTIESSEPARATOR]]
        set packagePropertiesHashMap [[::StdUtil::getInstance] createHashMap]
        set propertyVector [$propertiesTokenizer getTokensFromString $properties [::BasicArrayListD new]]
        set list [::BasicArrayListD new]
        set propertyTokenizer [::Tokenizer new [[::HtmlNameMathData::getInstance] jget EQUALS]]
        set index 0
        set size [$propertyVector size]
        while {[expr {$index < $size}]} {
            set property [$propertyVector get $index]
            $list clear
            set propertyNameValueVector [$propertyTokenizer getTokensFromString $property $list]
            set index2 0
            while {[expr {$index2 < [$propertyNameValueVector size]}]} {
                set propertyName [$propertyNameValueVector get [jpostincr index2 1]]
                if {[expr {[$propertyNameValueVector size] > 1}]} {
                    set propertyValue [$propertyNameValueVector get [jpostincr index2 1]]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPREQUEST]]} {
                        [my jget logUtil] putF [string cat [string cat [string cat "\nProperty Name: " $propertyName] "\nProperty Value: "] $propertyValue] [self] "generatePackagePropertiesHashMap()"
                    }
                    $packagePropertiesHashMap put $propertyName $propertyValue
                } else {
                    $packagePropertiesHashMap put $propertyName [[::StringUtil::getInstance] jget EMPTY_STRING]
                }
            }
        }
        return $packagePropertiesHashMap
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.NameSpaceRequestParam} ::NameSpaceRequestParam

namespace eval ::NameSpaceRequestParam {
}


