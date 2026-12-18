# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation.image
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RotationAnimation ::RotationAnimation}

if {[info object isa class ::LazyImageRotationAnimation]} {
    oo::define ::LazyImageRotationAnimation superclass ::RotationAnimation
} else {
oo::class create ::LazyImageRotationAnimation {
    superclass ::RotationAnimation
}
}

oo::define ::LazyImageRotationAnimation {
    method initDefaults_LazyImageRotationAnimation {} {
        my variable logUtil layoutIndex instanceId animationInterfaceFactoryInterface NULL_INDEX_ANIMATION animation scaleProperties
        set logUtil {}
        set layoutIndex 0
        set instanceId 0
        set animationInterfaceFactoryInterface {}
        set NULL_INDEX_ANIMATION {}
        set animation {}
        set scaleProperties {}
    }
    method initFields_LazyImageRotationAnimation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        my jset scaleProperties [::ScaleProperties::staticGet_instance]
        return
    }
    
    constructor {layoutIndex instanceId scaleProperties animationInterfaceFactoryInterface animationBehavior} {
        my initDefaults_LazyImageRotationAnimation
        next [::AngleInfo::getInstance [[::AngleFactory::getInstance] jget QUARTER_TOTAL_ANGLE]] [::CircularIndexUtil::createInstance 4] $animationBehavior
        my initFields_LazyImageRotationAnimation
        my jset layoutIndex $layoutIndex
        my jset instanceId $instanceId
        my jset animationInterfaceFactoryInterface $animationInterfaceFactoryInterface
        set imageCache [::ImageCacheFactory::getInstance]
        $imageCache add [self]
        my jset scaleProperties $scaleProperties
        my jset NULL_INDEX_ANIMATION [[::NullRotationAnimationFactory::getFactoryInstance] getInstance 0]
        
        my jset animation [::LazyImageRotationAnimation_ActualRotationAnimation new [self]]
    }
    

    method setRealAnimation {} {
        my variable animationInterfaceFactoryInterface
        try {
            set animation [my jget animation]
            $animationInterfaceFactoryInterface setInitialScale [my jget scaleProperties]
            my jset animation [$animationInterfaceFactoryInterface getInstance [my jget instanceId]]
            [my jget animation] setState $animation
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [::LazyImageRotationAnimation::staticGet_SET_REAL_ANIMATION] $e
        }
    }
    

    method setScale {scaleX scaleY} {
        [my jget animation] setScale $scaleX $scaleY
    }
    

    method getAnimationBehavior {} {
        return [[my jget animation] getAnimationBehavior]
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args gl
        [my jget animation] set $gl
            return
        }
        return [next {*}$args]
    }
    
    method setAlpha {args} {
        if {[llength $args] == 1} {
            lassign $args alpha
        [my jget animation] setAlpha $alpha
            return
        }
        return [next {*}$args]
    }
    

    method setDx {dx} {
        [my jget animation] setDx $dx
    }
    

    method setDy {dy} {
        [my jget animation] setDy $dy
    }
    

    method setMaxScale {maxScaleX maxScaleY} {
        [my jget animation] setMaxScale $maxScaleX $maxScaleY
    }
    

    method nextRotation {} {
        set rotationAnimation [my jget animation]
        $rotationAnimation nextRotation
    }
    

    method previousRotation {} {
        set rotationAnimation [my jget animation]
        $rotationAnimation previousRotation
    }
    

    method nextRotationX {} {
        set rotationAnimation [my jget animation]
        $rotationAnimation nextRotationX
    }
    

    method previousRotationX {} {
        set rotationAnimation [my jget animation]
        $rotationAnimation previousRotationX
    }
    

    method nextRotationZ {} {
        set rotationAnimation [my jget animation]
        $rotationAnimation nextRotationZ
    }
    

    method previousRotationZ {} {
        set rotationAnimation [my jget animation]
        $rotationAnimation previousRotationZ
    }
    

    method changeBasicColor {basicColor} {
        [my jget animation] changeBasicColor $basicColor
    }
    

    method getBasicColorP {} {
        return [[my jget animation] getBasicColorP]
    }
    

    method getChangeBasicColor {} {
        return [[my jget animation] getChangeBasicColor]
    }
    

    method getChangeColor {} {
        return [[my jget animation] getChangeColor]
    }
    

    method getColor {} {
        return [[my jget animation] getColor]
    }
    

    method getDx {} {
        return [[my jget animation] getDx]
    }
    

    method getDy {} {
        return [[my jget animation] getDy]
    }
    

    method isThreed {} {
        return [[my jget animation] isThreed]
    }
    

    method nextFrame {} {
        [my jget animation] nextFrame
    }
    

    method reset {} {
        [my jget animation] reset
    }
    

    method setFrame {index} {
        [my jget animation] setFrame $index
    }
    

    method getFrame {} {
        return [[my jget animation] getFrame]
    }
    

    method getAnimationSize {} {
        return [[my jget animation] getAnimationSize]
    }
    

    method getSize {} {
        return [[my jget animation] getSize]
    }
    

    method previousFrame {} {
        [my jget animation] previousFrame
    }
    

    method isLastFrame {} {
        return [[my jget animation] isLastFrame]
    }
    

    method setSequence {sequence} {
        [my jget animation] setSequence $sequence
    }
    

    method getSequence {} {
        return [[my jget animation] getSequence]
    }
    
    method getWidth {args} {
        if {[llength $args] == 0} {
        return [[my jget animation] getWidth]
            return
        }
        return [next {*}$args]
    }
    

    method paintXY {graphics x y} {
        try {
            [my jget animation] paintXY $graphics $x $y
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
        }
    }
    

    method paintThreedXYZ {graphics x y z} {
        try {
            [my jget animation] paintThreedXYZ $graphics $x $y $z
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
        }
    }
    

    method toString {} {
        set commonSeps [::CommonSeps::getInstance]
        set image [[my jget animationInterfaceFactoryInterface] getImage]
        return [jstr [[[[[[[[::StringMaker new] append [my [jsupermethod [self class] toString]]] append [$commonSeps jget SPACE]] append [$image getName]] append [$commonSeps jget SPACE]] appendint [jint [$image getWidth]]] append [$commonSeps jget SPACE]] appendint [$image getHeight]]]
    }
}
jregisterclass {org.allbinary.animation.image.LazyImageRotationAnimation} ::LazyImageRotationAnimation

namespace eval ::LazyImageRotationAnimation {
    variable SET_REAL_ANIMATIONValue {}
    variable SET_REAL_ANIMATIONSet 0
    proc staticGet_SET_REAL_ANIMATION {} {
        variable SET_REAL_ANIMATIONValue
        variable SET_REAL_ANIMATIONSet
        if {!$SET_REAL_ANIMATIONSet} {
            set SET_REAL_ANIMATIONSet 1
            set SET_REAL_ANIMATIONValue "setRealAnimation"
        }
        return $SET_REAL_ANIMATIONValue
    }
    proc staticSet_SET_REAL_ANIMATION {value} {
        variable SET_REAL_ANIMATIONValue
        variable SET_REAL_ANIMATIONSet
        set SET_REAL_ANIMATIONSet 1
        set SET_REAL_ANIMATIONValue $value
    }
}

if {[info object isa class ::LazyImageRotationAnimation_ActualRotationAnimation]} {
    oo::define ::LazyImageRotationAnimation_ActualRotationAnimation superclass ::RotationAnimation
} else {
oo::class create ::LazyImageRotationAnimation_ActualRotationAnimation {
    superclass ::RotationAnimation
}
}

oo::define ::LazyImageRotationAnimation_ActualRotationAnimation {
    method initDefaults_LazyImageRotationAnimation_ActualRotationAnimation {} {
        my variable lazyImageRotationAnimation index
        set lazyImageRotationAnimation {}
        set index 0
    }
    method initFields_LazyImageRotationAnimation_ActualRotationAnimation {} {
                
                
        return
    }
            
    constructor {lazyImageRotationAnimation} {
        my initDefaults_LazyImageRotationAnimation_ActualRotationAnimation
                next [::AngleInfo::getInstance [[::AngleFactory::getInstance] jget QUARTER_TOTAL_ANGLE]] [::CircularIndexUtil::createInstance 4] [my jget animationBehavior]
                my jset lazyImageRotationAnimation $lazyImageRotationAnimation
            }
            

            method setFrame {index} {
                my jset index $index
            }
            

            method getFrame {} {
                return [my jget index]
            }
            

            method paintXY {graphics x y} {
                try {
                    [::ImageCacheFactory::getInstance] insertFirst [self]
                    [my jget lazyImageRotationAnimation] jset animation [[my jget lazyImageRotationAnimation] jget NULL_INDEX_ANIMATION]
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    set logUtil [::LogUtil::getInstance]
                    $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
                }
            }
            

            method paintThreedXYZ {graphics x y z} {
                try {
                    [::ImageCacheFactory::getInstance] insertFirst [self]
                    [my jget lazyImageRotationAnimation] jset animation [[my jget lazyImageRotationAnimation] jget NULL_INDEX_ANIMATION]
                } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                    set logUtil [::LogUtil::getInstance]
                    $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget PROCESS] $e
                }
            }
}
jregisterclass {org.allbinary.animation.image.LazyImageRotationAnimation_ActualRotationAnimation} ::LazyImageRotationAnimation_ActualRotationAnimation

namespace eval ::LazyImageRotationAnimation_ActualRotationAnimation {
}


