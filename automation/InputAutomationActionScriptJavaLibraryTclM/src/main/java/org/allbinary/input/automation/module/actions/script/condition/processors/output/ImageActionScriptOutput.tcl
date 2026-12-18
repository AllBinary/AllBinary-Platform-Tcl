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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicProfileActionScriptOutput}

if {[info object isa class ::ImageActionScriptOutput]} {
    oo::define ::ImageActionScriptOutput superclass ::BasicProfileActionScriptOutput
} else {
oo::class create ::ImageActionScriptOutput {
    superclass ::BasicProfileActionScriptOutput
}
}

oo::define ::ImageActionScriptOutput {
    method initDefaults_ImageActionScriptOutput {} {
        my variable logUtil saved display imageTypes actionScriptOutputJPanel
        set logUtil {}
        set saved false
        set display false
        set imageTypes {}
        set actionScriptOutputJPanel {}
    }
    method initFields_ImageActionScriptOutput {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset saved false
        my jset display false
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_ImageActionScriptOutput
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_ImageActionScriptOutput_1 {*}$jctorArgs]
                next [::ImageActionScriptOutput::staticGet_NAME] $node
                my initFields_ImageActionScriptOutput
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_ImageActionScriptOutput_2 {*}$jctorArgs]
                next [::ImageActionScriptOutput::staticGet_NAME]
                my initFields_ImageActionScriptOutput
                break
            }
            ::error "No matching ImageActionScriptOutput constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_ImageActionScriptOutput_1 {node} {
        
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        set actionNode [::DomSearchHelper::getNode [::ImageActionScriptOutputData::staticGet_NAME] [$node getChildNodes]]
        if {[expr {$actionNode ne {}}]} {
            set nodeList [$actionNode getChildNodes]
            for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
                set childNode [$nodeList item $index]
                if {[expr {[[$childNode getNodeName] compareTo [::ImageActionScriptOutputData::staticGet_SAVE]] == 0}]} {
                    set booleanString [::DomNodeHelper::getTextNodeValue $childNode]
                    my setSaved [junbox $booleanString booleanValue]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ImageActionScriptOutputData::staticGet_DISPLAY]] == 0}]} {
                    set booleanString [::DomNodeHelper::getTextNodeValue $childNode]
                    my setSaved [junbox $booleanString booleanValue]
                } elseif {[expr {[[$childNode getNodeName] compareTo [::ImageActionScriptOutputData::staticGet_TYPES]] == 0}]} {
                    my setImageTypes [::ImageTypes new $childNode]
                } else {
                    ::error [jexception Exception "Action Script Output Unknown Node"]
                }
            }
        } else {
            ::error [jexception Exception "Action Script Output Node Null"]
        }
        my setAllowsChildren false
        my jset actionScriptOutputJPanel [::ImageActionScriptOutputJPanel new [self]]
    }
    
    method jctor_ImageActionScriptOutput_2 {} {
        
        my setImageTypes [::ImageTypes new]
        my setAllowsChildren false
        my jset actionScriptOutputJPanel [::ImageActionScriptOutputJPanel new [self]]
    }
    

    method getActionScriptOutputJPanel {} {
        return [my jget actionScriptOutputJPanel]
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::ImageActionScriptOutputData::staticGet_DISPLAY] [jstr [my isDisplay]]
        $hashMap put [::ImageActionScriptOutputData::staticGet_SAVE] [jstr [my isSaved]]
        [my jget logUtil] putF [string cat "HashMap: " [jstr $hashMap]] [self] "toHashMap()"
        return $hashMap
    }
    

    method toXmlNode {document} {
        set node [my [jsupermethod [self class] toXmlNode] $document]
        set newNode [::ModDomHelper::createNodeWithValueNodes $document [::ImageActionScriptOutputData::staticGet_NAME] [my toHashMap]]
        $newNode appendChild [[my getImageTypes] toXmlNode $document]
        $node appendChild $newNode
        return $node
    }
    

    method process {frame} {
        ::ImageActionScriptOutputProcessor::process [self] $frame
    }
    

    method showDialog {} {
        [[my jget actionScriptOutputJPanel] getCapturedImageActionJDialog] setVisible true
    }
    

    method isSaved {} {
        return [my jget saved]
    }
    

    method setSaved {saved} {
        my jset saved $saved
    }
    

    method isDisplay {} {
        return [my jget display]
    }
    

    method setDisplay {display} {
        my jset display $display
    }
    

    method future_toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append " Is Save: "
        $stringBuffer appendboolean [my isSaved]
        $stringBuffer append " Is Display: "
        $stringBuffer appendboolean [my isDisplay]
        $stringBuffer append " "
        $stringBuffer append [jstr [my getImageTypes]]
        return [jstr $stringBuffer]
    }
    

    method log {} {
        [my jget logUtil] putF [my future_toString] [self] "log"
    }
    

    method getImageTypes {} {
        return [my jget imageTypes]
    }
    

    method setImageTypes {imageTypes} {
        my jset imageTypes $imageTypes
    }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput} ::ImageActionScriptOutput {::ImageActionScriptOutputInterface}

namespace eval ::ImageActionScriptOutput {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "Captures"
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


