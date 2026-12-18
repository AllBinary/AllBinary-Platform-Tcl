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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicProfileActionScriptInput}

if {[info object isa class ::MouseActionScriptInput]} {
    oo::define ::MouseActionScriptInput superclass ::BasicProfileActionScriptInput
} else {
oo::class create ::MouseActionScriptInput {
    superclass ::BasicProfileActionScriptInput
}
}

oo::define ::MouseActionScriptInput {
    method initDefaults_MouseActionScriptInput {} {
        my variable logUtil point buttons mouseActionScriptInputJPanel
        set logUtil {}
        set point {}
        set buttons 0
        set mouseActionScriptInputJPanel {}
    }
    method initFields_MouseActionScriptInput {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_MouseActionScriptInput
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_MouseActionScriptInput_1 {*}$jctorArgs]
                next [::MouseActionScriptInput::staticGet_NAME] $node
                my initFields_MouseActionScriptInput
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_MouseActionScriptInput_2 {*}$jctorArgs]
                next [::MouseActionScriptInput::staticGet_NAME]
                my initFields_MouseActionScriptInput
                break
            }
            ::error "No matching MouseActionScriptInput constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_MouseActionScriptInput_1 {node} {
        
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset point [::Point new]
        set actionNode [::DomSearchHelper::getNode [::MouseActionScriptInputData::staticGet_NAME] [$node getChildNodes]]
        if {[expr {$actionNode ne {}}]} {
            set nodeList [$actionNode getChildNodes]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set childNode [$nodeList item $index]
                if {[expr {[[$childNode getNodeName] compareTo [::MouseActionScriptInputData::staticGet_BUTTONS]] == 0}]} {
                    set buttons [::DomNodeHelper::getTextNodeValue $childNode]
                    my setButtonClicks [junbox [jstr $buttons] intValue]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::MouseActionScriptInputData::staticGet_MOVE]] == 0}]} {
                    set mouseXNode [::DomSearchHelper::getNode [::MouseActionScriptInputData::staticGet_MOVE_X] [$childNode getChildNodes]]
                    set mouseXString [::DomNodeHelper::getTextNodeValue $mouseXNode]
                    set mouseXInteger [jstr $mouseXString]
                    set mouseYNode [::DomSearchHelper::getNode [::MouseActionScriptInputData::staticGet_MOVE_Y] [$childNode getChildNodes]]
                    set mouseYString [::DomNodeHelper::getTextNodeValue $mouseYNode]
                    set mouseYInteger [jstr $mouseYString]
                    set newPoint [::Point new [junbox $mouseXInteger intValue] [junbox $mouseYInteger intValue]]
                    my setPoint $newPoint
                } else {
                    ::error [jexception Exception "Action Script Input Unknown Node"]
                }
            }
        } else {
            ::error [jexception Exception "Action Script Input Node Null"]
        }
        my setAllowsChildren false
        my jset mouseActionScriptInputJPanel [::MouseActionScriptInputJPanel new [self]]
    }
    
    method jctor_MouseActionScriptInput_2 {} {
        
        my jset point [::Point new]
        my setAllowsChildren false
        my jset mouseActionScriptInputJPanel [::MouseActionScriptInputJPanel new [self]]
    }
    

    method setPoint {point} {
        my jset point $point
    }
    

    method getPoint {} {
        return [my jget point]
    }
    

    method getButtonClicks {} {
        return [my jget buttons]
    }
    

    method setButtonClicks {buttons} {
        my jset buttons $buttons
    }
    

    method showDialog {} {
        [[my jget mouseActionScriptInputJPanel] getMouseActionJDialog] setVisible true
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::MouseActionScriptInputData::staticGet_BUTTONS] [jstr [my getButtonClicks]]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [my [jsupermethod [self class] toXmlNode] $document]
        set mouseNode [::ModDomHelper::createNodeWithValueNodes $document [::MouseActionScriptInputData::staticGet_NAME] [my toHashMap]]
        $node appendChild $mouseNode
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::MouseActionScriptInputData::staticGet_MOVE_X] [jstr [[my getPoint] jget x]]
        $hashMap put [::MouseActionScriptInputData::staticGet_MOVE_Y] [jstr [[my getPoint] jget y]]
        $mouseNode appendChild [::ModDomHelper::createNodeWithValueNodes $document [::MouseActionScriptInputData::staticGet_MOVE] $hashMap]
        return $node
    }
    

    method process {frame} {
        ::MouseInputAutomationProcessor::process [self]
    }
    

    method log {} {
        set buttonStringBuffer [::StringMaker new]
        $buttonStringBuffer append "1: "
        set booleanFactory [::BooleanFactory::getInstance]
        if {[expr {[expr {[my getButtonClicks] & [::InputEvent::staticGet_BUTTON1_MASK]}] != 0}]} {
            $buttonStringBuffer append [$booleanFactory jget TRUE_STRING]
        } else {
            $buttonStringBuffer append [$booleanFactory jget FALSE_STRING]
        }
        $buttonStringBuffer append " 2: "
        if {[expr {[expr {[my getButtonClicks] & [::InputEvent::staticGet_BUTTON2_MASK]}] != 0}]} {
            $buttonStringBuffer append [$booleanFactory jget TRUE_STRING]
        } else {
            $buttonStringBuffer append [$booleanFactory jget FALSE_STRING]
        }
        $buttonStringBuffer append " 3: "
        if {[expr {[expr {[my getButtonClicks] & [::InputEvent::staticGet_BUTTON3_MASK]}] != 0}]} {
            $buttonStringBuffer append [$booleanFactory jget TRUE_STRING]
        } else {
            $buttonStringBuffer append [$booleanFactory jget FALSE_STRING]
        }
        [my jget logUtil] putF [string cat [string cat [string cat [string cat [string cat "Input Type: " [[my getInputRobotInterface] getName]] " Point: "] [jstr [my getPoint]]] " Buttons Clicked: "] [jstr $buttonStringBuffer]] [self] "log"
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput} ::MouseActionScriptInput {::MouseActionScriptInputInterface}

namespace eval ::MouseActionScriptInput {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Mouse"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}


