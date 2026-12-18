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
# package org.allbinary.input.automation.actions.script.condition.processors.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicProfileActionScriptProcessor}

if {[info object isa class ::BasicProfileActionScriptInput]} {
    oo::define ::BasicProfileActionScriptInput superclass ::BasicProfileActionScriptProcessor
} else {
oo::class create ::BasicProfileActionScriptInput {
    superclass ::BasicProfileActionScriptProcessor
}
}

oo::define ::BasicProfileActionScriptInput {
    method initDefaults_BasicProfileActionScriptInput {} {
        my variable logUtil inputRobotInterface time
        set logUtil {}
        set inputRobotInterface {}
        set time 0
    }
    method initFields_BasicProfileActionScriptInput {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_BasicProfileActionScriptInput
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs label node
                lappend jctorCalls [list jctor_BasicProfileActionScriptInput_1 {*}$jctorArgs]
                next $label $node
                my initFields_BasicProfileActionScriptInput
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs label
                lappend jctorCalls [list jctor_BasicProfileActionScriptInput_2 {*}$jctorArgs]
                next $label
                my initFields_BasicProfileActionScriptInput
                break
            }
            ::error "No matching BasicProfileActionScriptInput constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicProfileActionScriptInput_1 {label node} {
        
        [my jget logUtil] putF [string cat [[my jget commonStrings] jget START] $label] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        set actionNode [::DomSearchHelper::getNode [::GenericProfileActionScriptInputData::staticGet_TYPE] [$node getChildNodes]]
        set inputTypeString [::DomNodeHelper::getTextNodeValue $actionNode]
        set timeNode [::DomSearchHelper::getNodeNoThrow [::GenericProfileActionScriptInputData::staticGet_DELAY] [$node getChildNodes]]
        if {[expr {$timeNode ne {}}]} {
            set delayString [::DomNodeHelper::getTextNodeValue $timeNode]
            my setTime [junbox [jstr $delayString] intValue]
        } else {
            my setTime 0
        }
        my setInputRobotInterface [[::InputRobotFactory::getInstance] get $inputTypeString]
    }
    
    method jctor_BasicProfileActionScriptInput_2 {label} {
        
        [my jget logUtil] putF [string cat [[my jget commonStrings] jget START] $label] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        set inputRobotFactory [::InputRobotFactory::getInstance]
        set hashtable [$inputRobotFactory get]
        set set [$hashtable keySet]
        set iterator [$set iterator]
        my setInputRobotInterface [$inputRobotFactory get [$iterator next]]
        my setTime 0
    }
    

    method getTime {} {
        return [my jget time]
    }
    

    method setTime {time} {
        my jset time $time
    }
    

    method BasicProfileActionScriptInput_toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::GenericProfileActionScriptInputData::staticGet_TYPE] [[my getInputRobotInterface] getName]
        $hashMap put [::GenericProfileActionScriptInputData::staticGet_DELAY] [jstr [my getTime]]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [::ModDomHelper::createNodeWithValueNodes $document [::GenericProfileActionScriptInputData::staticGet_NAME] [my BasicProfileActionScriptInput_toHashMap]]
        return $node
    }
    

    method setInputRobotInterface {inputRobotInterface} {
        my jset inputRobotInterface $inputRobotInterface
    }
    

    method getInputRobotInterface {} {
        return [my jget inputRobotInterface]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my [jsupermethod [self class] toString]]
        $stringBuffer append " Input Type: "
        if {[expr {[my getInputRobotInterface] ne {}}]} {
            $stringBuffer append [[my getInputRobotInterface] getName]
        } else {
            $stringBuffer append [[::StringUtil::getInstance] jget NULL_STRING]
        }
        $stringBuffer append " Time: "
        $stringBuffer appendlong [my getTime]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput} ::BasicProfileActionScriptInput {::ProfileActionScriptInputInterface}

namespace eval ::BasicProfileActionScriptInput {
}


