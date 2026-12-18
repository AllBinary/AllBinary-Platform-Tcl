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

if {[info object isa class ::KeyboardActionScriptInput]} {
    oo::define ::KeyboardActionScriptInput superclass ::BasicProfileActionScriptInput
} else {
oo::class create ::KeyboardActionScriptInput {
    superclass ::BasicProfileActionScriptInput
}
}

oo::define ::KeyboardActionScriptInput {
    method initDefaults_KeyboardActionScriptInput {} {
        my variable logUtil keyArray keyboardActionScriptInputJPanel press release delayBetweenKeys
        set logUtil {}
        set keyArray {}
        set keyboardActionScriptInputJPanel {}
        set press false
        set release false
        set delayBetweenKeys 0
    }
    method initFields_KeyboardActionScriptInput {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset keyArray [jarrayfrom [list [::KeySingletonFactory::getInstance [::KeyEvent::staticGet_VK_0]]] {ClassOrInterfaceType}]
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_KeyboardActionScriptInput
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_KeyboardActionScriptInput_1 {*}$jctorArgs]
                next [::KeyboardActionScriptInput::staticGet_NAME] $node
                my initFields_KeyboardActionScriptInput
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_KeyboardActionScriptInput_2 {*}$jctorArgs]
                next [::KeyboardActionScriptInput::staticGet_NAME]
                my initFields_KeyboardActionScriptInput
                break
            }
            ::error "No matching KeyboardActionScriptInput constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_KeyboardActionScriptInput_1 {node} {
        
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        set actionNode [::DomSearchHelper::getNode [::KeyboardActionScriptInputData::staticGet_NAME] [$node getChildNodes]]
        if {[expr {$actionNode ne {}}]} {
            set nodeList [$actionNode getChildNodes]
            set vector [::BasicArrayListD new]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set childNode [$nodeList item $index]
                if {[[$childNode getNodeName] startsWith [::KeyboardActionScriptInputData::staticGet_KEY]]} {
                    set keyString [::DomNodeHelper::getTextNodeValue $childNode]
                    $vector add [jstr $keyString]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::KeyboardActionScriptInputData::staticGet_DELAY_BETWEEN_KEYS]] == 0}]} {
                    set time [::DomNodeHelper::getTextNodeValue $childNode]
                    my setDelayBetweenKeys [junbox [jstr $time] intValue]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::KeyboardActionScriptInputData::staticGet_PRESS]] == 0}]} {
                    set value [::DomNodeHelper::getTextNodeValue $childNode]
                    my setPress [jstr $value]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::KeyboardActionScriptInputData::staticGet_RELEASE]] == 0}]} {
                    set value [::DomNodeHelper::getTextNodeValue $childNode]
                    my setRelease [jstr $value]
                } else {
                    ::error [jexception Exception "Action Script Input Unknown Node"]
                }
            }
            my setKeyArray [$vector toArrayType [jarray [$vector size] {} {ClassOrInterfaceType}]]
        } else {
            ::error [jexception Exception "Action Script Input Node Null"]
        }
        my setAllowsChildren false
        if {[expr {[expr {![my isPress]}] && [expr {![my isRelease]}]}]} {
            my setNormal
        }
        my jset keyboardActionScriptInputJPanel [::KeyboardActionScriptInputJPanel new [self]]
    }
    
    method jctor_KeyboardActionScriptInput_2 {} {
        
        if {[expr {[expr {![my isPress]}] && [expr {![my isRelease]}]}]} {
            my setNormal
        }
        my setAllowsChildren false
        my setTime 120
        my jset keyboardActionScriptInputJPanel [::KeyboardActionScriptInputJPanel new [self]]
    }
    

    method getDelayBetweenKeys {} {
        return [my jget delayBetweenKeys]
    }
    

    method setDelayBetweenKeys {delayBetweenKeys} {
        my jset delayBetweenKeys $delayBetweenKeys
    }
    

    method isPress {} {
        return [my jget press]
    }
    

    method setPress {press} {
        my jset press $press
    }
    

    method isRelease {} {
        return [my jget release]
    }
    

    method setRelease {release} {
        my jset release $release
    }
    

    method isNormal {} {
        return [expr {[my isRelease] && [my isPress]}]
    }
    

    method setNormal {} {
        my setPress true
        my setRelease true
    }
    

    method getKeyArray {} {
        return [my jget keyArray]
    }
    

    method setKeyArray {keyArray} {
        if {[expr {$keyArray ne {}}]} {
            [my jget logUtil] putF [string cat [[::CommonLabels::getInstance] jget START] [jstr [$keyArray length]]] [self] "setKeyArray"
        }
        my jset keyArray $keyArray
    }
    

    method showDialog {} {
        [[my jget keyboardActionScriptInputJPanel] getKeyActionJDialog] setVisible true
    }
    
    method getText {args} {
        if {[llength $args] == 0} {
        return [my getText [my getKeyArray]]
            return
        }
        return [next {*}$args]
    }
    

    method setText {text} {
        [my jget logUtil] putF [string cat [[::CommonLabels::getInstance] jget START] $text] [self] "setText"
        set integerArray [my integerArrayValue $text]
        my setKeyArray $integerArray
    }
    
    

    method integerArrayValue {text} {
        my variable logUtil
        $logUtil putF [string cat [[::CommonLabels::getInstance] jget START] $text] [self] "integerArrayValue"
        set vector [::BasicArrayListD new]
        set index 0
        while {[expr {$index < [string length $text]}]} {
            set aChar [scan [string index $text $index] %c]
            if {[expr {$aChar == [scan "&" %c]}]} {
                if {[expr {[scan [string index $text [jint [expr {$index + 1}]]] %c] == [scan "#" %c]}]} {
                    set endIndex [jstringfind $text [jchar [scan ";" %c]] first [jint [expr {$index + 1}]]]
                    if {[expr {$endIndex != [expr {-1}]}]} {
                        set nextCharString [jsubstring $text [jint [expr {$index + 2}]] $endIndex]
                        $logUtil putF [string cat [string cat [[::CommonLabels::getInstance] jget NEXT] " Char String: "] $nextCharString] [self] "integerArrayValue"
                        $vector add [jstr [jsubstring $nextCharString $index [string length $nextCharString]]]
                        set index [jint [expr {[jint [expr {$index + [string length $nextCharString]}]] + 3}]]
                        continue
                    }
                }
            }
            $vector add [[::KeySingletonFactory::getHashtable] get [jchar $aChar]]
            jpostincr index 1
        }
        set integerArray [$vector toArrayType [jarray [$vector size] {} {ClassOrInterfaceType}]]
        return $integerArray
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        for {set index 0} {[expr {$index < [[my getKeyArray] length]}]} {jpostincr index 1} {
            $hashMap put [string cat [::KeyboardActionScriptInputData::staticGet_KEY] [jstr $index]] [jstr [[my getKeyArray] get $index]]
        }
        $hashMap put [::KeyboardActionScriptInputData::staticGet_DELAY_BETWEEN_KEYS] [jstr [my getDelayBetweenKeys]]
        $hashMap put [::KeyboardActionScriptInputData::staticGet_PRESS] [jstr [my isPress]]
        $hashMap put [::KeyboardActionScriptInputData::staticGet_RELEASE] [jstr [my isRelease]]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [my [jsupermethod [self class] toXmlNode] $document]
        $node appendChild [::ModDomHelper::createNodeWithValueNodes $document [::KeyboardActionScriptInputData::staticGet_NAME] [my toHashMap]]
        return $node
    }
    

    method process {frame} {
        ::KeyboardInputAutomationProcessor::process [self]
    }
    

    method log {} {
        [my jget logUtil] putF [jstr [self]] [self] "log"
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [my [jsupermethod [self class] toString]]
        $stringBuffer append " Text: "
        $stringBuffer append [my getText]
        $stringBuffer append " isPress: "
        $stringBuffer appendboolean [my isPress]
        $stringBuffer append " isRelease: "
        $stringBuffer appendboolean [my isRelease]
        $stringBuffer append " Between Key Delay: "
        $stringBuffer appendint [my getDelayBetweenKeys]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput} ::KeyboardActionScriptInput {::KeyboardActionScriptInputInterface}

namespace eval ::KeyboardActionScriptInput {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Keyboard"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    proc getText {integerArray} {
        set index 0
        set stringBuffer [::StringMaker new]
        while {[expr {$index < [$integerArray length]}]} {
            set nextInteger [$integerArray get $index]
            if {[::KeyUtil::isNormallyDisplayed $nextInteger]} {
                $stringBuffer append [::KeyEvent::getKeyText $nextInteger]
            } else {
                $stringBuffer append [string cat [string cat "&#" [jstr $nextInteger]] ";"]
            }
            jpostincr index 1
        }
        return [jstr $stringBuffer]
    }
}


