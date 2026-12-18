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
# package org.allbinary.animation.caption
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CaptionAnimationHelperBase}

if {[info object isa class ::CaptionAnimationHelper]} {
    oo::define ::CaptionAnimationHelper superclass ::CaptionAnimationHelperBase
} else {
oo::class create ::CaptionAnimationHelper {
    superclass ::CaptionAnimationHelperBase
}
}

oo::define ::CaptionAnimationHelper {
    method initDefaults_CaptionAnimationHelper {} {
        my variable timeHelper textAnimation captionAnimation animation
        set timeHelper {}
        set textAnimation {}
        set captionAnimation {}
        set animation {}
    }
    method initFields_CaptionAnimationHelper {} {
        my jset timeHelper [::TimeDelayHelper new 620]
        my jset textAnimation [::TextAnimation new [[::StringUtil::getInstance] jget EMPTY_STRING] [::AnimationBehavior::getInstance]]
        
        my jset animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        return
    }
    
    constructor {captionAnimation captionDx captionDy dx dy} {
        my initDefaults_CaptionAnimationHelper
        next
        my initFields_CaptionAnimationHelper
        my jset captionAnimation [::CaptionAnimation new $captionAnimation [my jget textAnimation] $captionDx $captionDy $dx $dy]
    }
    

    method isShowing {} {
        if {[expr {[my jget animation] eq [my jget captionAnimation]}]} {
            return true
        } else {
            return false
        }
    }
    

    method tick {} {
        if {[[my jget timeHelper] isTime [[::GameTickTimeDelayHelperFactory::getInstance] jget startTime]]} {
            my jset animation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        }
    }
    

    method update {message basicColor} {
        my variable textAnimation
        $textAnimation setBasicColorP $basicColor
        $textAnimation setText $message
        my jset animation [my jget captionAnimation]
        [my jget timeHelper] setStartTimeTNT
    }
    

    method paintXY {graphics x y} {
        [my jget animation] paintXY $graphics $x $y
    }
}
jregisterclass {org.allbinary.animation.caption.CaptionAnimationHelper} ::CaptionAnimationHelper

namespace eval ::CaptionAnimationHelper {
}


