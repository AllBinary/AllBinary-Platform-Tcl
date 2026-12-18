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
# package org.allbinary.input.automation.module.game

if {[info object isa class ::MeteredGameObject]} {
    oo::define ::MeteredGameObject superclass ::JObject
} else {
oo::class create ::MeteredGameObject {
    superclass ::JObject
}
}

oo::define ::MeteredGameObject {
    method initDefaults_MeteredGameObject {} {
        my variable ratios good dropping minX maxX y size RATIOS_LABEL IS_GOOD_LABEL IS_DROPPPING_LABEL
        set ratios {}
        set good false
        set dropping false
        set minX {}
        set maxX {}
        set y {}
        set size {}
        set RATIOS_LABEL {}
        set IS_GOOD_LABEL {}
        set IS_DROPPPING_LABEL {}
    }
    method initFields_MeteredGameObject {} {
        
        my jset good false
        my jset dropping false
        
        
        
        
        my jset RATIOS_LABEL "Ratios: "
        my jset IS_GOOD_LABEL "isGood: "
        my jset IS_DROPPPING_LABEL "isDropping: "
        return
    }
    
    constructor {bufferedImage minX maxX y} {
        my initDefaults_MeteredGameObject
        next
        my initFields_MeteredGameObject
        my setRatios [jarray [$bufferedImage length] {} {ClassOrInterfaceType}]
        my setMinX $minX
        my setMaxX $maxX
        my setY $y
        my setSize [expr {$maxX - $minX}]
        for {set index 0} {[expr {$index < [$bufferedImage length]}]} {jpostincr index 1} {
            set nominator [::GraphicsAnalysisUtil::getNominator [$bufferedImage get $index] [my getMinX] [my getMaxX] [my getY]]
            [my getRatios] set $index [expr {$nominator / [my getSize]}]
        }
        if {[expr {[junbox [[my getRatios] get [jint [expr {[$bufferedImage length] - 1}]]] doubleValue] > [expr {double(0.93)}]}]} {
            my setGood true
        } else {
            my setGood false
        }
        if {[expr {[junbox [[my getRatios] get [jint [expr {[$bufferedImage length] - 1}]]] doubleValue] < [junbox [[my getRatios] get 0] doubleValue]}]} {
            my setDropping true
        } else {
            my setDropping false
        }
    }
    

    method isGood {} {
        return [my jget good]
    }
    

    method setGood {good} {
        my jset good $good
    }
    

    method isDropping {} {
        return [my jget dropping]
    }
    

    method setDropping {dropping} {
        my jset dropping $dropping
    }
    

    method getRatios {} {
        return [my jget ratios]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        set commonSeps [::CommonSeps::getInstance]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append [my jget RATIOS_LABEL]
        for {set index 0} {[expr {$index < [[my getRatios] length]}]} {jpostincr index 1} {
            $stringBuffer append [jstr [[my getRatios] get $index]]
            if {[expr {$index < [jint [expr {[[my getRatios] length] - 1}]]}]} {
                $stringBuffer append [$commonSeps jget COMMA_SEP]
            }
        }
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append [my jget IS_GOOD_LABEL]
        $stringBuffer appendboolean [my isGood]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append [my jget IS_DROPPPING_LABEL]
        $stringBuffer appendboolean [my isDropping]
        return [jstr $stringBuffer]
    }
    

    method setRatios {ratios} {
        my jset ratios $ratios
    }
    

    method getMinX {} {
        return [my jget minX]
    }
    

    method setMinX {minX} {
        my jset minX $minX
    }
    

    method getMaxX {} {
        return [my jget maxX]
    }
    

    method setMaxX {maxX} {
        my jset maxX $maxX
    }
    

    method getY {} {
        return [my jget y]
    }
    

    method setY {y} {
        my jset y $y
    }
    

    method getSize {} {
        return [my jget size]
    }
    

    method setSize {size} {
        my jset size $size
    }
}
jregisterclass {org.allbinary.input.automation.module.game.MeteredGameObject} ::MeteredGameObject {::MeteredGameObjectInterface}

namespace eval ::MeteredGameObject {
}


