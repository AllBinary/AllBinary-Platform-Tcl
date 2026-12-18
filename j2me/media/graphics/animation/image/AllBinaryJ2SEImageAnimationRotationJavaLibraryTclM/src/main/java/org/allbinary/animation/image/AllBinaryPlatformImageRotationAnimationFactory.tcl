# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryJ2SEImageRotationAnimationFactory}

if {[info object isa class ::AllBinaryPlatformImageRotationAnimationFactory]} {
    oo::define ::AllBinaryPlatformImageRotationAnimationFactory superclass ::AllBinaryJ2SEImageRotationAnimationFactory
} else {
oo::class create ::AllBinaryPlatformImageRotationAnimationFactory {
    superclass ::AllBinaryJ2SEImageRotationAnimationFactory
}
}

oo::define ::AllBinaryPlatformImageRotationAnimationFactory {
    method initDefaults_AllBinaryPlatformImageRotationAnimationFactory {} {
    }
    method initFields_AllBinaryPlatformImageRotationAnimationFactory {} {
        return
    }
    
    constructor {image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation} {
        next $image $width $height $angleIncrement $animationBehaviorFactory $resizeCanvasForRotation
    }
}
jregisterclass {org.allbinary.animation.image.AllBinaryPlatformImageRotationAnimationFactory} ::AllBinaryPlatformImageRotationAnimationFactory

namespace eval ::AllBinaryPlatformImageRotationAnimationFactory {
}


