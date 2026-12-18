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
# package org.allbinary.game.paint
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Paintable}

#SwtToJ2ME
if {[info object isa class ::FullScreenPaintable]} {
    oo::define ::FullScreenPaintable superclass ::Paintable
} else {
oo::class create ::FullScreenPaintable {
    superclass ::Paintable
}
}

oo::define ::FullScreenPaintable {
    method initDefaults_FullScreenPaintable {} {
        my variable displayInfo myFontProcessor FULLSCREEN_TEXT anchor Y beginWidth
        set displayInfo {}
        set myFontProcessor {}
        set FULLSCREEN_TEXT {}
        set anchor 0
        set Y 0
        set beginWidth 0
    }
    method initFields_FullScreenPaintable {} {
        my jset displayInfo [::DisplayInfoSingleton::getInstance]
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset FULLSCREEN_TEXT "F11 - Toggle Fullscreen"
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_FullScreenPaintable
        next
        my initFields_FullScreenPaintable
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset Y [jint [expr {4 * [$font getHeight]}]]
        my jset beginWidth [expr {[$font stringWidth [my jget FULLSCREEN_TEXT]] >> 1}]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method paint {graphics} {
        my variable displayInfo
        [my jget myFontProcessor] process $graphics
        set halfWidth [$displayInfo getLastHalfWidth]
        set height [$displayInfo getLastHeight]
        $graphics drawString [my jget FULLSCREEN_TEXT] [jint [expr {$halfWidth - [my jget beginWidth]}]] [jint [expr {$height - [my jget Y]}]] [my jget anchor]
    }
}
jregisterclass {org.allbinary.game.paint.FullScreenPaintable} ::FullScreenPaintable {::UpdateMyFontInterface}

namespace eval ::FullScreenPaintable {
    proc getInstance {} {
        return [::FullScreenPaintable new]
    }
}


