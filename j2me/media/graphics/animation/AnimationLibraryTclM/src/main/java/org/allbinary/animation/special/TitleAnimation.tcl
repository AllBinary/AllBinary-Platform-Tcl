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
# package org.allbinary.animation.special
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::SpecialAnimation}

if {[info object isa class ::TitleAnimation]} {
    oo::define ::TitleAnimation superclass ::SpecialAnimation
} else {
oo::class create ::TitleAnimation {
    superclass ::SpecialAnimation
}
}

oo::define ::TitleAnimation {
    method initDefaults_TitleAnimation {} {
        my variable systemWrapper deltaX deltaY deltaZ basicColorArray dxArray dyArray widthP animationInterfaceArray sizeP y lastFrameStartTime displayInfoSingleton CLEAR_COLOR
        set systemWrapper {}
        set deltaX 0.0
        set deltaY 0.0
        set deltaZ 0.0
        set basicColorArray {}
        set dxArray {}
        set dyArray {}
        set widthP 0
        set animationInterfaceArray {}
        set sizeP 0
        set y 0
        set lastFrameStartTime 0
        set displayInfoSingleton {}
        set CLEAR_COLOR {}
    }
    method initFields_TitleAnimation {} {
        my jset systemWrapper [::ABSystemWrapper::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        my jset displayInfoSingleton [::DisplayInfoSingleton::getInstance]
        my jset CLEAR_COLOR [[::BasicColorFactory::getInstance] jget CLEAR_COLOR]
        return
    }
    
    
    constructor {animationInterfaceArray basicColorArray dxArray dyArray y width animationBehavior} {
        my initDefaults_TitleAnimation
        next $animationBehavior
        my initFields_TitleAnimation
        my jset lastFrameStartTime [[my jget systemWrapper] currentTimeMillis]
        my jset animationInterfaceArray $animationInterfaceArray
        my jset sizeP [[my jget animationInterfaceArray] length]
        my jset basicColorArray $basicColorArray
        my jset dxArray $dxArray
        my jset dyArray $dyArray
        my jset y $y
        my jset widthP $width
        my reset
    }
    

    method nextFrame {} {
        my variable lastFrameStartTime
        set currentTime [[my jget systemWrapper] currentTimeMillis]
        set totalTimeElapsed [jlong [expr {$currentTime - $lastFrameStartTime}]]
        set indexedAnimationBehavior [my getAnimationBehavior]
        if {[expr {$totalTimeElapsed > [$indexedAnimationBehavior jget frameDelayTime]}]} {
            my previousFrame
            my jset lastFrameStartTime $currentTime
        }
        if {[expr {[[[my jget animationInterfaceArray] get 0] getFrame] == 0}]} {
            $indexedAnimationBehavior jpostinc loopIndex 1
        }
    }
    

    method isComplete {} {
        set indexedAnimationBehavior [my getAnimationBehavior]
        if {[expr {[expr {[expr {[$indexedAnimationBehavior jget loopTotal] == [expr {-1}]}] || [expr {[$indexedAnimationBehavior jget loopIndex] < [$indexedAnimationBehavior jget loopTotal]}]}] || [expr {[my getFrame] != 0}]}]} {
            return false
        } else {
            return true
        }
    }
    

    method setSequence {sequence} {
    }
    

    method getSequence {} {
        return [::PrimitiveIntUtil::getArrayInstance]
    }
    

    method getSize {} {
        return [[[my jget animationInterfaceArray] get 0] getSize]
    }
    

    method getFrame {} {
        return [[[my jget animationInterfaceArray] get 0] getFrame]
    }
    

    method setFrame {frame} {
        for {set index 0} {[expr {$index < [my jget sizeP]}]} {jpostincr index 1} {
            [[my jget animationInterfaceArray] get $index] setFrame $frame
        }
    }
    

    method setLastFrame {} {
        my setFrame [jint [expr {[my getSize] - 1}]]
    }
    

    method reset {} {
        my setLastFrame
        set indexedAnimationBehavior [my getAnimationBehavior]
        $indexedAnimationBehavior reset
    }
    

    method previousFrame {} {
        for {set index 0} {[expr {$index < [my jget sizeP]}]} {jpostincr index 1} {
            [[my jget animationInterfaceArray] get $index] previousFrame
        }
    }
    

    method paintFrameXY {graphics frame x y} {
        my setFrame $frame
        my paintXY $graphics $x $y
    }
    

    method paintXY {graphics ax ay} {
        my variable basicColorArray widthP
        set x 0
        if {[expr {$widthP != [::Integer::staticGet_MIN_VALUE]}]} {
            set x [jdiv [jint [expr {[[my jget displayInfoSingleton] getLastWidth] - $widthP}]] 2]
        }
        set deltaX 0
        set deltaY 0
        for {set index 0} {[expr {$index < [my jget sizeP]}]} {jpostincr index 1} {
            set deltaX [jint [expr {[[my jget dxArray] get $index] + $x}]]
            set deltaY [jint [expr {[[my jget dyArray] get $index] + [my jget y]}]]
            if {[expr {[$basicColorArray get $index] ne [my jget CLEAR_COLOR]}]} {
                [my jget basicSetColorUtil] setBasicColorP $graphics [$basicColorArray get $index]
            }
            [[my jget animationInterfaceArray] get $index] paintXY $graphics $deltaX $deltaY
        }
    }
}
jregisterclass {org.allbinary.animation.special.TitleAnimation} ::TitleAnimation

namespace eval ::TitleAnimation {
    proc createAnimation {animationInterfaceArray basicColorArray dxArray dyArray y width} {
        return [::TitleAnimation new $animationInterfaceArray $basicColorArray $dxArray $dyArray $y $width [::IndexedAnimationBehavior new 1 250]]
    }
}


