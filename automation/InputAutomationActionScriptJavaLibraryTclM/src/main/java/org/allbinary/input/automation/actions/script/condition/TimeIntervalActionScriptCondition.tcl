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

if {[info object isa class ::TimeIntervalActionScriptCondition]} {
    oo::define ::TimeIntervalActionScriptCondition superclass ::BasicProfileActionScriptCondition
} else {
oo::class create ::TimeIntervalActionScriptCondition {
    superclass ::BasicProfileActionScriptCondition
}
}

oo::define ::TimeIntervalActionScriptCondition {
    method initDefaults_TimeIntervalActionScriptCondition {} {
        my variable logUtil timeIntervalActionScriptConditionJPanel timeHelper
        set logUtil {}
        set timeIntervalActionScriptConditionJPanel {}
        set timeHelper {}
    }
    method initFields_TimeIntervalActionScriptCondition {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_TimeIntervalActionScriptCondition
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_TimeIntervalActionScriptCondition_1 {*}$jctorArgs]
                next [::TimeIntervalActionScriptCondition::staticGet_NAME] $node
                my initFields_TimeIntervalActionScriptCondition
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_TimeIntervalActionScriptCondition_2 {*}$jctorArgs]
                next [::TimeIntervalActionScriptCondition::staticGet_NAME]
                my initFields_TimeIntervalActionScriptCondition
                break
            }
            ::error "No matching TimeIntervalActionScriptCondition constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TimeIntervalActionScriptCondition_1 {node} {
        
        set actionNode [::DomSearchHelper::getNode [::TimeIntervalActionScriptConditionData::staticGet_NAME] [$node getChildNodes]]
        if {[expr {$actionNode ne {}}]} {
            set nodeList [$actionNode getChildNodes]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set childNode [$nodeList item $index]
                if {[expr {[[$childNode getNodeName] compareTo [::TimeIntervalActionScriptConditionData::staticGet_TIME]] == 0}]} {
                    set interval [::DomNodeHelper::getTextNodeValue $childNode]
                    my setTimeDelayHelper [::TimeDelayHelper new [jstr $interval]]
                } else {
                    ::error [jexception Exception "Time Interval Action Script Condition Unknown Node"]
                }
            }
        } else {
            ::error [jexception Exception "Time Interval Action Script Condition Node Null"]
        }
        my init
    }
    
    method jctor_TimeIntervalActionScriptCondition_2 {} {
        
        my setTimeDelayHelper [::TimeDelayHelper new 0]
        my init
    }
    

    method init {} {
        my jset timeIntervalActionScriptConditionJPanel [::TimeIntervalActionScriptConditionJPanel new [self]]
    }
    

    method showDialog {} {
        [[my jget timeIntervalActionScriptConditionJPanel] getTimeIntervalActionJDialog] setVisible true
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::TimeIntervalActionScriptConditionData::staticGet_TIME] [jstr [[my jget timeHelper] jget delay]]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [my [jsupermethod [self class] toXmlNode] $document]
        $node appendChild [::ModDomHelper::createNodeWithValueNodes $document [::TimeIntervalActionScriptConditionData::staticGet_NAME] [my toHashMap]]
        return $node
    }
    

    method log {} {
        [my jget logUtil] putF [string cat "Time Interval: " [jstr [[my jget timeHelper] jget delay]]] [self] "log"
    }
    

    method getTimeDelayHelper {} {
        return [my jget timeHelper]
    }
    

    method setTimeDelayHelper {timeHelper} {
        my jset timeHelper $timeHelper
    }
    

    method shouldProcess {frame} {
        set timeHelper [my getTimeDelayHelper]
        if {[$timeHelper isTimeTNT]} {
            $timeHelper setStartTimeTNT
            return [my [jsupermethod [self class] shouldProcess] $frame]
        }
        return false
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition} ::TimeIntervalActionScriptCondition {::TimeIntervalActionScriptConditionInterface}

namespace eval ::TimeIntervalActionScriptCondition {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Time Interval"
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


