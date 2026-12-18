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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

if {[info object isa class ::BasicPopupMenuPaintable]} {
    oo::define ::BasicPopupMenuPaintable superclass ::Paintable
} else {
oo::class create ::BasicPopupMenuPaintable {
    superclass ::Paintable
}
}

oo::define ::BasicPopupMenuPaintable {
    method initDefaults_BasicPopupMenuPaintable {} {
        my variable basicSetColorUtil drawStringUtil label foregroundBasicColor myFontProcessor rectangle BORDER heightOffset offset animationInterface
        set basicSetColorUtil {}
        set drawStringUtil {}
        set label {}
        set foregroundBasicColor {}
        set myFontProcessor {}
        set rectangle {}
        set BORDER 0
        set heightOffset 0
        set offset 0
        set animationInterface {}
    }
    method initFields_BasicPopupMenuPaintable {} {
        my jset basicSetColorUtil [::BasicColorSetUtil::getInstance]
        my jset drawStringUtil [::DrawVerticalStringUtil::getInstance]
        
        
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        
        
        
        
        
        return
    }
    
    constructor {rectangle backgroundBasicColor foregroundBasicColor} {
        my initDefaults_BasicPopupMenuPaintable
        next
        my initFields_BasicPopupMenuPaintable
        my jset foregroundBasicColor $foregroundBasicColor
        my jset label [::BasicPopupMenuPaintable::staticGet_NAME]
        my jset rectangle $rectangle
        if {[expr {[::J2MEUtil::isJ2ME] || [::J2MEUtil::isHTML]}]} {
            my jset animationInterface [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        } else {
            my jset animationInterface [::RectangleFilledAnimation new [[my jget rectangle] getWidth] [[my jget rectangle] getHeight] [[::BasicColorFactory::getInstance] jget TRANSPARENT_GREY]]
        }
        my init $rectangle
    }
    
    method updateMeasurement {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        my variable heightOffset
        set font [$graphics getFont]
        set features [::Features::getInstance]
        set isOpenGL [$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]
        [my jget drawStringUtil] updateMeasurement $graphics [my jget label]
        set BORDER 0
        if {[expr {[::J2MEUtil::isHTML] || $isOpenGL}]} {
            set BORDER [jdiv [::MyFontProcessor::defaultCharWidth $font] 2]
        } elseif {[expr {[expr {[::AndroidUtil::isAndroid] || [::J2MEUtil::isJ2SE]}] || [::SWTUtil::staticGet_isSWT]}]} {
            set BORDER [::MyFontProcessor::defaultCharWidth $font]
        } else {
            set BORDER [jint [expr {[::MyFontProcessor::defaultCharWidth $font] * 2}]]
        }
        my jset BORDER $BORDER
        my jset heightOffset [jint [expr {[[my jget rectangle] getHeight] - [jint [expr {[$font getHeight] * [[::BasicPopupMenuPaintable::staticGet_NAME] length]}]]}]]
        if {[[::OpenGLFeatureUtil::getInstance] isAnyThreed]} {
            my jset heightOffset [jint [expr {$heightOffset - [jint [expr {[$font getHeight] + 2}]]}]]
            if {[::AndroidUtil::isAndroid]} {
                my jset heightOffset [$font getHeight]
            } else {
                my jset heightOffset [jint [expr {$heightOffset - [jint [expr {[$font getHeight] + 2}]]}]]
            }
        }
        my jset offset [jint [expr {[expr {$heightOffset >> 1}] + [expr {[[::SWTJOGLProcessor::getInstance] isJOGL] ? 4 : 0}]}]]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
            return
        }
        return [next {*}$args]
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args rectangle
        my jset rectangle $rectangle
        set width [[my jget rectangle] getWidth]
        set height [[my jget rectangle] getHeight]
        if {[expr {[::J2MEUtil::isJ2ME] || [::J2MEUtil::isHTML]}]} {
        } else {
            set rectangleFilledAnimation [my jget animationInterface]
            $rectangleFilledAnimation setWidth $width
            $rectangleFilledAnimation setHeight $height
        }
            return
        }
        return [next {*}$args]
    }
    

    method paint {graphics} {
        my variable rectangle
        [my jget myFontProcessor] process $graphics
        set point [$rectangle getPoint]
        set x [$point getX]
        set y [$point getY]
        set width [$rectangle getWidth]
        set height [$rectangle getHeight]
        [my jget animationInterface] paintXY $graphics $x $y
        [my jget basicSetColorUtil] setBasicColorP $graphics [my jget foregroundBasicColor]
        [my jget drawStringUtil] paintVerticle $graphics [my jget label] [jint [expr {$x + [my jget BORDER]}]] [jint [expr {$y + [my jget offset]}]] 0
        $graphics drawRect $x $y $width $height
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable} ::BasicPopupMenuPaintable {::UpdateMyFontInterface}

namespace eval ::BasicPopupMenuPaintable {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "MENU"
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


