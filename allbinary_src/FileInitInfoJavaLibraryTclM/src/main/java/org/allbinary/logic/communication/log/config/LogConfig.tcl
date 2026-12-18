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
# package org.allbinary.logic.communication.log.config

if {[info object isa class ::LogConfig]} {
    oo::define ::LogConfig superclass ::JObject
} else {
oo::class create ::LogConfig {
    superclass ::JObject
}
}

oo::define ::LogConfig {
    method initDefaults_LogConfig {} {
        my variable isEnabled name description path fileName
        set isEnabled false
        set name {}
        set description {}
        set path {}
        set fileName {}
    }
    method initFields_LogConfig {} {
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_LogConfig
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 4} {
                lassign $jctorArgs aName aDescription aPath aFileName
                lappend jctorCalls [list jctor_LogConfig_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_LogConfig_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching LogConfig constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_LogConfig_1 {aName aDescription aPath aFileName} {
        my jset isEnabled false
        my jset name $aName
        my jset description $aDescription
        my jset path $aPath
        my jset fileName $aFileName
    }
    
    method jctor_LogConfig_2 {node} {
        set enabledValueNode [::DomSearchHelper::getNode [[::EntryData::getInstance] jget ENABLE] [$node getChildNodes]]
        set isEnabledString [::DomNodeHelper::getTextNodeValue $enabledValueNode]
        my jset isEnabled [[::BooleanUtil::getInstance] getFromString $isEnabledString]
        set logConfigData [::LogConfigData::getInstance]
        set nameValueNode [::DomSearchHelper::getNode [$logConfigData jget NAME] [$node getChildNodes]]
        my jset name [::DomNodeHelper::getTextNodeValue $nameValueNode]
        set descriptionValueNode [::DomSearchHelper::getNode [$logConfigData jget DESCRIPTION] [$node getChildNodes]]
        my jset description [::DomNodeHelper::getTextNodeValue $descriptionValueNode]
        set fileValueNode [::DomSearchHelper::getNode [$logConfigData jget FILE] [$node getChildNodes]]
        my jset fileName [::DomNodeHelper::getTextNodeValue $fileValueNode]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method isEnabled {} {
        return [my jget isEnabled]
    }
    

    method enable {} {
        my jset isEnabled true
    }
    

    method disable {} {
        my jset isEnabled false
    }
    

    method getDescription {} {
        return [my jget description]
    }
    

    method getFileName {} {
        return [my jget fileName]
    }
    

    method setName {value} {
        my jset name $value
    }
    

    method setDescription {value} {
        my jset description $value
    }
    

    method setPath {value} {
        my jset path $value
    }
    

    method setFileName {value} {
        my jset fileName $value
    }
    

    method getDoc {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getWebappPath]
        $stringBuffer append [[::PATH_GLOBALS::getInstance] jget INIT_PATH]
        $stringBuffer append [my getFileName]
        set file [::AbFile::createAbFile [jstr $stringBuffer]]
        set document [::DomDocumentHelper::create [::AbFileLocalInputStream new $file]]
        return $document
    }
    

    method getTypeVector {} {
        set logKeyVector [::BasicArrayListD new]
        set document [my getDoc]
        set logConfigTypesNodeList [$document getElementsByTagName [[::LogConfigTypesData::getInstance] jget NAME]]
        set logConfigTypesNode [$logConfigTypesNodeList item 0]
        set logConfigTypeNodeVector [::DomSearchHelper::getAllNodes [[::LogConfigTypeData::getInstance] jget NAME] [$logConfigTypesNode getChildNodes]]
        set size [$logConfigTypeNodeVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set node [$logConfigTypeNodeVector get $i]
            set logType [::LogConfigTypes::getInstance $node]
            $logKeyVector add $logType
        }
        return $logKeyVector
    }
}
jregisterclass {org.allbinary.logic.communication.log.config.LogConfig} ::LogConfig

namespace eval ::LogConfig {
}


