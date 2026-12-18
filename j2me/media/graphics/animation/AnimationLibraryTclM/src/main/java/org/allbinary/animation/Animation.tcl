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
# package org.allbinary.animation

if {[info object isa class ::Animation]} {
    oo::define ::Animation superclass ::JObject
} else {
oo::class create ::Animation {
    superclass ::JObject
}
}

oo::define ::Animation {
    method initDefaults_Animation {} {
        my variable basicSetColorUtil basicColor colorP changeBasicColorP changeColorP alphaP
        set basicSetColorUtil {}
        set basicColor {}
        set colorP 0
        set changeBasicColorP {}
        set changeColorP 0
        set alphaP 0
    }
    method initFields_Animation {} {
        my jset basicSetColorUtil [::BasicColorSetUtil::getInstance]
        my jset basicColor [[::BasicColorFactory::getInstance] jget WHITE]
        
        my jset changeBasicColorP [[::BasicColorFactory::getInstance] jget NULL_COLOR]
        
        
        return
    }
    
    constructor {} {
        my initDefaults_Animation
        next
        my initFields_Animation
    }
    

    method setAlpha {alpha} {
        my jset alphaP $alpha
    }
    

    method nextFrame {} {
    }
    

    method paintXY {graphics x y} {
        [my jget basicSetColorUtil] setBasicColorP3 $graphics [my getBasicColorP] [my getColor]
    }
    

    method paintThreedXYZ {graphics x y z} {
    }
    

    method isThreed {} {
        return false
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
        my jset colorP [junbox [my jget basicColor] intValue]
    }
    

    method setBackgroundBasicColorP {basicColor} {
    }
    

    method getChangeBasicColor {} {
        return [my jget changeBasicColorP]
    }
    

    method changeBasicColor {basicColor} {
        my variable changeBasicColorP
        my jset changeBasicColorP $basicColor
        my jset changeColorP [junbox $changeBasicColorP intValue]
    }
    

    method getChangeColor {} {
        return [my jget changeColorP]
    }
    

    method getColor {} {
        return [my jget colorP]
    }
    

    method setScale {scaleX scaleY} {
    }
    

    method setMaxScale {maxScaleX maxScaleY} {
    }
    

    method set {gl} {
    }
    

    method setDx {dx} {
    }
    

    method getDx {} {
        return 0
    }
    

    method setDy {dy} {
    }
    

    method getDy {} {
        return 0
    }
}
jregisterclass {org.allbinary.animation.Animation} ::Animation {::AnimationInterface ::OpenGLSurfaceChangedInterface}

namespace eval ::Animation {
}


