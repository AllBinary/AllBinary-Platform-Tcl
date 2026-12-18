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

if {[info object isa class ::ColorAtActionScriptCondition]} {
    oo::define ::ColorAtActionScriptCondition superclass ::BasicProfileActionScriptCondition
} else {
oo::class create ::ColorAtActionScriptCondition {
    superclass ::BasicProfileActionScriptCondition
}
}

oo::define ::ColorAtActionScriptCondition {
    method initDefaults_ColorAtActionScriptCondition {} {
        my variable logUtil colorAtActionScriptConditionJPanel point colorRangeInterface
        set logUtil {}
        set colorAtActionScriptConditionJPanel {}
        set point {}
        set colorRangeInterface {}
    }
    method initFields_ColorAtActionScriptCondition {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        my jset colorRangeInterface [::ColorRange new]
        return
    }
    
    constructor {args} {
        my initDefaults_ColorAtActionScriptCondition
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_ColorAtActionScriptCondition_1 {*}$jctorArgs]
                next [::ColorAtActionScriptCondition::staticGet_NAME] $node
                my initFields_ColorAtActionScriptCondition
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_ColorAtActionScriptCondition_2 {*}$jctorArgs]
                next [::ColorAtActionScriptCondition::staticGet_NAME]
                my initFields_ColorAtActionScriptCondition
                break
            }
            ::error "No matching ColorAtActionScriptCondition constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ColorAtActionScriptCondition_1 {node} {
        
        my jset point [::Point new 0 0]
        set actionNode [::DomSearchHelper::getNode [::ColorAtActionScriptConditionData::staticGet_NAME] [$node getChildNodes]]
        if {[expr {$actionNode ne {}}]} {
            set nodeList [$actionNode getChildNodes]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set childNode [$nodeList item $index]
                if {[expr {[[$childNode getNodeName] compareTo [::ColorAtActionScriptConditionData::staticGet_LOCATION_X]] == 0}]} {
                    set locationX [::DomNodeHelper::getTextNodeValue $childNode]
                    [my jget point] jset x [jstr $locationX]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ColorAtActionScriptConditionData::staticGet_LOCATION_Y]] == 0}]} {
                    set locationY [::DomNodeHelper::getTextNodeValue $childNode]
                    [my jget point] jset y [jstr $locationY]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ColorAtActionScriptConditionData::staticGet_MIN_RED]] == 0}]} {
                    set string [::DomNodeHelper::getTextNodeValue $childNode]
                    [my getColorRangeInterface] setMinRed [jstr $string]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ColorAtActionScriptConditionData::staticGet_MAX_RED]] == 0}]} {
                    set string [::DomNodeHelper::getTextNodeValue $childNode]
                    [my getColorRangeInterface] setMaxRed [jstr $string]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ColorAtActionScriptConditionData::staticGet_MIN_GREEN]] == 0}]} {
                    set string [::DomNodeHelper::getTextNodeValue $childNode]
                    [my getColorRangeInterface] setMinGreen [jstr $string]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ColorAtActionScriptConditionData::staticGet_MAX_GREEN]] == 0}]} {
                    set string [::DomNodeHelper::getTextNodeValue $childNode]
                    [my getColorRangeInterface] setMaxGreen [jstr $string]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ColorAtActionScriptConditionData::staticGet_MIN_BLUE]] == 0}]} {
                    set string [::DomNodeHelper::getTextNodeValue $childNode]
                    [my getColorRangeInterface] setMinBlue [jstr $string]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ColorAtActionScriptConditionData::staticGet_MAX_BLUE]] == 0}]} {
                    set string [::DomNodeHelper::getTextNodeValue $childNode]
                    [my getColorRangeInterface] setMaxBlue [jstr $string]
                }
            }
        } else {
            ::error [jexception Exception "Color At Action Script Condition Node Null"]
        }
        my init
    }
    
    method jctor_ColorAtActionScriptCondition_2 {} {
        
        my jset point [::Point new 0 0]
        my init
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        my jset colorAtActionScriptConditionJPanel [::ColorAtActionScriptConditionJPanel new [self]]
            return
        }
        return [next {*}$args]
    }
    

    method getPoint {} {
        return [my jget point]
    }
    

    method setPoint {point} {
        my jset point $point
    }
    

    method showDialog {} {
        [[my jget colorAtActionScriptConditionJPanel] getColorAtActionJDialog] setVisible true
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::ColorAtActionScriptConditionData::staticGet_LOCATION_X] [jstr [[my getPoint] jget x]]
        $hashMap put [::ColorAtActionScriptConditionData::staticGet_LOCATION_Y] [jstr [[my getPoint] jget y]]
        $hashMap put [::ColorAtActionScriptConditionData::staticGet_MIN_RED] [jstr [[my getColorRangeInterface] getMinRed]]
        $hashMap put [::ColorAtActionScriptConditionData::staticGet_MAX_RED] [jstr [[my getColorRangeInterface] getMaxRed]]
        $hashMap put [::ColorAtActionScriptConditionData::staticGet_MIN_GREEN] [jstr [[my getColorRangeInterface] getMinGreen]]
        $hashMap put [::ColorAtActionScriptConditionData::staticGet_MAX_GREEN] [jstr [[my getColorRangeInterface] getMaxGreen]]
        $hashMap put [::ColorAtActionScriptConditionData::staticGet_MIN_BLUE] [jstr [[my getColorRangeInterface] getMinBlue]]
        $hashMap put [::ColorAtActionScriptConditionData::staticGet_MAX_BLUE] [jstr [[my getColorRangeInterface] getMaxBlue]]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [my [jsupermethod [self class] toXmlNode] $document]
        $node appendChild [::ModDomHelper::createNodeWithValueNodes $document [::ColorAtActionScriptConditionData::staticGet_NAME] [my toHashMap]]
        return $node
    }
    

    method shouldProcess {frame} {
        set capturedBufferedImageCacheable [[::CapturedBufferedImagesCacheSingleton::getInstance] get [jstr $frame]]
        set bufferedImage [$capturedBufferedImageCacheable getBufferedImage]
        set automaticCacheInterface [::ColorCacheFactory::getInstance]
        set colorInteger [jstr [$bufferedImage getRGB [[my getPoint] jget x] [[my getPoint] jget y]]]
        set colorCacheable [$automaticCacheInterface get $colorInteger]
        set color [$colorCacheable getColor]
        if {[[my jget colorRangeInterface] isInRange $color]} {
            return [my [jsupermethod [self class] shouldProcess] $frame]
        }
        return false
    }
    

    method log {} {
        set message [jstr [[[[[::StringMaker new] append "getPoint(): "] append [jstr [my getPoint]]] append [[::CommonSeps::getInstance] jget NEW_LINE]] append [jstr [my getColorRangeInterface]]]]
        [my jget logUtil] putF $message [self] "log"
    }
    

    method getColorRangeInterface {} {
        return [my jget colorRangeInterface]
    }
    

    method setColorRangeInterface {colorRangeInterface} {
        my jset colorRangeInterface $colorRangeInterface
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition} ::ColorAtActionScriptCondition {::ColorAtActionScriptConditionInterface}

namespace eval ::ColorAtActionScriptCondition {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "If Color At"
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


