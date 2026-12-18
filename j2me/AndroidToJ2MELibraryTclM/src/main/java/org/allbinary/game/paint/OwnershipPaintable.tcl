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

#AndroidToJ2ME
if {[info object isa class ::OwnershipPaintable]} {
    oo::define ::OwnershipPaintable superclass ::Paintable
} else {
oo::class create ::OwnershipPaintable {
    superclass ::Paintable
}
}

oo::define ::OwnershipPaintable {
    method initDefaults_OwnershipPaintable {} {
        my variable logUtil displayInfo myFontProcessor COPYRIGHT basicColor color anchor COPYRIGHT_Y beginWidth
        set logUtil {}
        set displayInfo {}
        set myFontProcessor {}
        set COPYRIGHT {}
        set basicColor {}
        set color 0
        set anchor 0
        set COPYRIGHT_Y 0
        set beginWidth 0
    }
    method initFields_OwnershipPaintable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset displayInfo [::DisplayInfoSingleton::getInstance]
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset COPYRIGHT "AllBinary Copyright (c) 2011"
        my jset basicColor [[::BasicColorFactory::getInstance] jget WHITE]
        my jset color [junbox [my jget basicColor] intValue]
        my jset anchor [::Anchor::staticGet_TOP_LEFT]
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_OwnershipPaintable
        next
        my initFields_OwnershipPaintable
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        my jset COPYRIGHT_Y [jint [expr {2 * [$font getHeight]}]]
        my jset beginWidth [expr {[$font stringWidth [my jget COPYRIGHT]] >> 1}]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
        my jset color [junbox $basicColor intValue]
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    

    method paint {graphics} {
        my variable displayInfo
        [my jget myFontProcessor] process $graphics
        $graphics setColor [my jget color]
        set halfWidth [$displayInfo getLastHalfWidth]
        set height [$displayInfo getLastHeight]
        $graphics drawString [my jget COPYRIGHT] [jint [expr {$halfWidth - [my jget beginWidth]}]] [jint [expr {$height - [my jget COPYRIGHT_Y]}]] [my jget anchor]
    }
}
jregisterclass {org.allbinary.game.paint.OwnershipPaintable} ::OwnershipPaintable {::UpdateMyFontInterface}

namespace eval ::OwnershipPaintable {
    proc getInstance {} {
        return [::OwnershipPaintable new]
    }
}


