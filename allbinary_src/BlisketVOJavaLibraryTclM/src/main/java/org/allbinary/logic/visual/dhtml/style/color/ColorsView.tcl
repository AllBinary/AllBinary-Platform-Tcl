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
# package org.allbinary.logic.visual.dhtml.style.color

if {[info object isa class ::ColorsView]} {
    oo::define ::ColorsView superclass ::JObject
} else {
oo::class create ::ColorsView {
    superclass ::JObject
}
}

oo::define ::ColorsView {
    method initDefaults_ColorsView {} {
        my variable commonPhoneStrings HEXRADIX MAX delta
        set commonPhoneStrings {}
        set HEXRADIX 0
        set MAX 0
        set delta 0
    }
    method initFields_ColorsView {} {
        my jset commonPhoneStrings [::CommonPhoneStrings::getInstance]
        my jset HEXRADIX 16
        my jset MAX 255
        my jset delta 20
        return
    }
    
    constructor {} {
        my initDefaults_ColorsView
        next
        my initFields_ColorsView
    }
    

    method getColorNode {document redIndex greenIndex blueIndex} {
        my variable commonPhoneStrings HEXRADIX
        set hexColorStringBuffer [::StringMaker new]
        if {[expr {$redIndex < $HEXRADIX}]} {
            $hexColorStringBuffer append [$commonPhoneStrings jget ZERO]
        }
        $hexColorStringBuffer append [::Integer::toString2 $redIndex $HEXRADIX]
        if {[expr {$greenIndex < $HEXRADIX}]} {
            $hexColorStringBuffer append [$commonPhoneStrings jget ZERO]
        }
        $hexColorStringBuffer append [::Integer::toString2 $greenIndex $HEXRADIX]
        if {[expr {$blueIndex < $HEXRADIX}]} {
            $hexColorStringBuffer append [$commonPhoneStrings jget ZERO]
        }
        $hexColorStringBuffer append [::Integer::toString2 $blueIndex $HEXRADIX]
        set colorNode [::ModDomHelper::createNameValueNodes $document [[::ColorData::getInstance] jget NAME] [jstr $hexColorStringBuffer]]
        return $colorNode
    }
    

    method toXmlNode {document} {
        my variable commonPhoneStrings HEXRADIX MAX delta
        set node [::ModDomHelper::createNameValueNodes $document [[::ColorsData::getInstance] jget NAME] "RGB Colors In Hex"]
        set blackNode [::ModDomHelper::createNameValueNodes $document [[::ColorData::getInstance] jget NAME] "000000"]
        $node appendChild $blackNode
        for {set index 0} {[expr {$index < $MAX}]} {set index [jint [expr {$index + $delta}]]} {
            set hexColorStringBuffer [::StringMaker new]
            if {[expr {$index < $HEXRADIX}]} {
                $hexColorStringBuffer append [$commonPhoneStrings jget ZERO]
            }
            $hexColorStringBuffer append [::Integer::toString2 $index $HEXRADIX]
            if {[expr {$index < $HEXRADIX}]} {
                $hexColorStringBuffer append [$commonPhoneStrings jget ZERO]
            }
            $hexColorStringBuffer append [::Integer::toString2 $index $HEXRADIX]
            if {[expr {$index < $HEXRADIX}]} {
                $hexColorStringBuffer append [$commonPhoneStrings jget ZERO]
            }
            $hexColorStringBuffer append [::Integer::toString2 $index $HEXRADIX]
            set colorNode [::ModDomHelper::createNameValueNodes $document [[::ColorData::getInstance] jget NAME] [jstr $hexColorStringBuffer]]
            $node appendChild $colorNode
        }
        set whiteNode [::ModDomHelper::createNameValueNodes $document [[::ColorData::getInstance] jget NAME] "FFFFFF"]
        $node appendChild $whiteNode
        for {set blueIndex [jdiv $MAX 2]} {[expr {$blueIndex < $MAX}]} {set blueIndex [jint [expr {$blueIndex + $delta}]]} {
            for {set greenIndex 0} {[expr {$greenIndex < [jdiv $MAX 2]}]} {set greenIndex [jint [expr {$greenIndex + $delta}]]} {
                for {set redIndex 0} {[expr {$redIndex < [jdiv $MAX 2]}]} {set redIndex [jint [expr {$redIndex + $delta}]]} {
                    $node appendChild [my getColorNode $document $redIndex $greenIndex $blueIndex]
                }
            }
        }
        for {set redIndex [jdiv $MAX 2]} {[expr {$redIndex < $MAX}]} {set redIndex [jint [expr {$redIndex + $delta}]]} {
            for {set greenIndex 0} {[expr {$greenIndex < [jdiv $MAX 2]}]} {set greenIndex [jint [expr {$greenIndex + $delta}]]} {
                for {set blueIndex 0} {[expr {$blueIndex < [jdiv $MAX 2]}]} {set blueIndex [jint [expr {$blueIndex + $delta}]]} {
                    $node appendChild [my getColorNode $document $redIndex $greenIndex $blueIndex]
                }
            }
        }
        for {set greenIndex [jdiv $MAX 2]} {[expr {$greenIndex < $MAX}]} {set greenIndex [jint [expr {$greenIndex + $delta}]]} {
            for {set redIndex 0} {[expr {$redIndex < [jdiv $MAX 2]}]} {set redIndex [jint [expr {$redIndex + $delta}]]} {
                for {set blueIndex 0} {[expr {$blueIndex < [jdiv $MAX 2]}]} {set blueIndex [jint [expr {$blueIndex + $delta}]]} {
                    $node appendChild [my getColorNode $document $redIndex $greenIndex $blueIndex]
                }
            }
        }
        for {set greenIndex 0} {[expr {$greenIndex < $MAX}]} {set greenIndex [jint [expr {$greenIndex + [jint [expr {2 * $delta}]]}]]} {
            for {set redIndex 0} {[expr {$redIndex < $MAX}]} {set redIndex [jint [expr {$redIndex + [jint [expr {2 * $delta}]]}]]} {
                for {set blueIndex 0} {[expr {$blueIndex < $MAX}]} {set blueIndex [jint [expr {$blueIndex + [jint [expr {2 * $delta}]]}]]} {
                    $node appendChild [my getColorNode $document $redIndex $greenIndex $blueIndex]
                }
            }
        }
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.style.color.ColorsView} ::ColorsView {::DomNodeInterface}

namespace eval ::ColorsView {
}


