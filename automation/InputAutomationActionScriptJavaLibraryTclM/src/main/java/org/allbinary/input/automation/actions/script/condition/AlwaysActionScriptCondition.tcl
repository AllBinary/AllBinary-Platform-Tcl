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
# package org.allbinary.input.automation.actions.script.condition
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicProfileActionScriptCondition}

if {[info object isa class ::AlwaysActionScriptCondition]} {
    oo::define ::AlwaysActionScriptCondition superclass ::BasicProfileActionScriptCondition
} else {
oo::class create ::AlwaysActionScriptCondition {
    superclass ::BasicProfileActionScriptCondition
}
}

oo::define ::AlwaysActionScriptCondition {
    method initDefaults_AlwaysActionScriptCondition {} {
        my variable logUtil alwaysActionScriptConditionJPanel isOn
        set logUtil {}
        set alwaysActionScriptConditionJPanel {}
        set isOn false
    }
    method initFields_AlwaysActionScriptCondition {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_AlwaysActionScriptCondition
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_AlwaysActionScriptCondition_1 {*}$jctorArgs]
                next [::AlwaysActionScriptCondition::staticGet_NAME] $node
                my initFields_AlwaysActionScriptCondition
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_AlwaysActionScriptCondition_2 {*}$jctorArgs]
                next [::AlwaysActionScriptCondition::staticGet_NAME]
                my initFields_AlwaysActionScriptCondition
                break
            }
            ::error "No matching AlwaysActionScriptCondition constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_AlwaysActionScriptCondition_1 {node} {
        
        set actionNode [::DomSearchHelper::getNode [::AlwaysActionScriptConditionData::staticGet_NAME] [$node getChildNodes]]
        if {[expr {$actionNode ne {}}]} {
            set nodeList [$actionNode getChildNodes]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set childNode [$nodeList item $index]
                if {[expr {[[$childNode getNodeName] compareTo [::AlwaysActionScriptConditionData::staticGet_IS_ON]] == 0}]} {
                    set booleanString [::DomNodeHelper::getTextNodeValue $childNode]
                    my setIsOn [junbox $booleanString booleanValue]
                } else {
                    ::error [jexception Exception "Action Script Condition Unknown Node"]
                }
            }
        } else {
            ::error [jexception Exception "Action Script Condition Node Null"]
        }
        my init
    }
    
    method jctor_AlwaysActionScriptCondition_2 {} {
        
        my init
    }
    

    method init {} {
        my jset alwaysActionScriptConditionJPanel [::AlwaysActionScriptConditionJPanel new [self]]
    }
    

    method isIsOn {} {
        return [my jget isOn]
    }
    

    method setIsOn {isOn} {
        my jset isOn $isOn
    }
    

    method showDialog {} {
        [[my jget alwaysActionScriptConditionJPanel] getAlwaysActionJDialog] setVisible true
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::AlwaysActionScriptConditionData::staticGet_IS_ON] [jstr [my isIsOn]]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [my [jsupermethod [self class] toXmlNode] $document]
        $node appendChild [::ModDomHelper::createNodeWithValueNodes $document [::AlwaysActionScriptConditionData::staticGet_NAME] [my toHashMap]]
        return $node
    }
    

    method shouldProcess {frame} {
        if {[my isIsOn]} {
            return [my [jsupermethod [self class] shouldProcess] $frame]
        }
        return false
    }
    

    method log {} {
        [my jget logUtil] putF [string cat "Is On: " [jstr [my isIsOn]]] [self] "log"
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition} ::AlwaysActionScriptCondition {::AlwaysActionScriptConditionInterface}

namespace eval ::AlwaysActionScriptCondition {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Always On/Off"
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


