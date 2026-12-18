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
# package org.allbinary.game.graphics.hud

if {[info object isa class ::BasicHud]} {
    oo::define ::BasicHud superclass ::JObject
} else {
oo::class create ::BasicHud {
    superclass ::JObject
}
}

oo::define ::BasicHud {
    method initDefaults_BasicHud {} {
        my variable logUtil commonStrings canvasStrings basicSetColorUtil displayInfo updateMyFontProcessor myFontProcessor location direction bufferZone bufferZoneY hudGraphicsPosition x y basicColor color updateMaxWidth updateMaxHeight offsetY
        set logUtil {}
        set commonStrings {}
        set canvasStrings {}
        set basicSetColorUtil {}
        set displayInfo {}
        set updateMyFontProcessor {}
        set myFontProcessor {}
        set location 0
        set direction 0
        set bufferZone 0
        set bufferZoneY 0
        set hudGraphicsPosition {}
        set x 0
        set y 0
        set basicColor {}
        set color 0
        set updateMaxWidth 0
        set updateMaxHeight 0
        set offsetY 0
    }
    method initFields_BasicHud {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset canvasStrings [::CanvasStrings::getInstance]
        my jset basicSetColorUtil [::BasicColorSetUtil::getInstance]
        my jset displayInfo [::DisplayInfoSingleton::getInstance]
        my jset updateMyFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset myFontProcessor [my jget updateMyFontProcessor]
        
        
        
        
        my jset hudGraphicsPosition [::HudGraphicsPosition::staticGet_NULL_HUD_GRAPHICS_POSITION]
        
        
        my jset basicColor [[::BasicColorFactory::getInstance] jget BLACK]
        
        
        
        
        return
    }
    
    constructor {location direction bufferZone basicColor} {
        my initDefaults_BasicHud
        next
        my initFields_BasicHud
        my setLocation $location
        my setDirection $direction
        my setBufferZone $bufferZone
        my onDisplayChangeEvent [[::DisplayInfoSingleton::getInstance] jget displayChangeEvent]
        my setBasicColorP $basicColor
        my jset color [junbox $basicColor intValue]
    }
    

    method updateMeasurement {graphics} {
        my variable displayInfo hudGraphicsPosition
        try {
            my jset hudGraphicsPosition [my getHudGraphicsPositionWH [$displayInfo getLastWidth] [$displayInfo getLastHeight] [my jget updateMaxWidth] [my jget updateMaxHeight]]
            my jset x [[$hudGraphicsPosition getPoint] getX]
            my setY [[$hudGraphicsPosition getPoint] getY]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [[my jget canvasStrings] jget ON_DISPLAY_CHANGE_EVENT] $e
        }
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method getLocation {} {
        return [my jget location]
    }
    

    method getDirection {} {
        return [my jget direction]
    }
    

    method getHudGraphicsPositionWH {width height maxWidth maxHeight} {
        my variable bufferZone bufferZoneY
        set x 0
        set y 0
        set anchor 0
        set basicHudFactory [::BasicHudFactory::getInstance]
        if {[expr {[$basicHudFactory jget BOTTOMLEFT] == [my getLocation]}]} {
            set x [jint [expr {$bufferZone + 2}]]
            set y [jint [expr {[jint [expr {$height - $maxHeight}]] - $bufferZone}]]
            set anchor [expr {[::Graphics::staticGet_BOTTOM] & [::Graphics::staticGet_LEFT]}]
        } elseif {[expr {[$basicHudFactory jget BOTTOMRIGHT] == [my getLocation]}]} {
            set x [jint [expr {$width - $maxWidth}]]
            set y [jint [expr {[jint [expr {$height - $maxHeight}]] - $bufferZone}]]
            set anchor [expr {[::Graphics::staticGet_BOTTOM] & [::Graphics::staticGet_RIGHT]}]
        } elseif {[expr {[$basicHudFactory jget TOPLEFT] == [my getLocation]}]} {
            set x [jint [expr {$bufferZone + 2}]]
            set y $bufferZoneY
            set anchor [::Anchor::staticGet_TOP_LEFT]
        } elseif {[expr {[$basicHudFactory jget TOPRIGHT] == [my getLocation]}]} {
            set x [jint [expr {$width - $maxWidth}]]
            set y $bufferZoneY
            set anchor [expr {[::Graphics::staticGet_TOP] & [::Graphics::staticGet_RIGHT]}]
        } elseif {[expr {[$basicHudFactory jget TOPCENTER] == [my getLocation]}]} {
            set x [jdiv [jint [expr {$width - $maxWidth}]] 2]
            set y $bufferZoneY
            set anchor [expr {[::Graphics::staticGet_TOP] & [::Graphics::staticGet_HCENTER]}]
        } elseif {[expr {[$basicHudFactory jget BOTTOMCENTER] == [my getLocation]}]} {
            set x [jdiv [jint [expr {$width - $maxWidth}]] 2]
            set y [jint [expr {[jint [expr {$height - $maxHeight}]] - $bufferZone}]]
            set anchor [expr {[::Graphics::staticGet_BOTTOM] & [::Graphics::staticGet_HCENTER]}]
        } elseif {[expr {[$basicHudFactory jget ABSOLUTE] == [my getLocation]}]} {
            set x $maxHeight
            set y $maxWidth
            set anchor 0
        }
        return [::HudGraphicsPosition new [my getPoint $x $y] $anchor]
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onDisplayChangeEvent {displayChangeEvent} {
        my jset myFontProcessor [my jget updateMyFontProcessor]
    }
    

    method getPoint {x y} {
        return [[::PointFactory::getInstance] createXY $x $y]
    }
    

    method getBufferZone {} {
        return [my jget bufferZone]
    }
    

    method setBufferZone {bufferZone} {
        my variable bufferZoneY
        my jset bufferZone $bufferZone
        if {[::J2MEUtil::isHTML]} {
            my jset bufferZoneY [my jget bufferZone]
        } else {
            my jset bufferZoneY [jint [expr {[my jget bufferZone] + 5}]]
        }
    }
    

    method setLocation {location} {
        my jset location $location
    }
    

    method setDirection {direction} {
        my jset direction $direction
    }
    

    method getHudGraphicsPosition {} {
        return [my jget hudGraphicsPosition]
    }
    

    method getColor {} {
        return [my jget color]
    }
    

    method getX {} {
        return [my jget x]
    }
    

    method setX {x} {
        my jset x $x
    }
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
    

    method setY {y} {
        my jset y $y
    }
    

    method getY {} {
        return [my jget y]
    }
    

    method paintSSO {graphics string string2 offset} {
        my variable hudGraphicsPosition x
        [my jget myFontProcessor] process $graphics
        [my jget basicSetColorUtil] setBasicColorP $graphics [my getBasicColorP]
        $graphics drawString $string $x [my getY] [$hudGraphicsPosition getAnchor]
        $graphics drawString $string2 [jint [expr {$x + $offset}]] [my getY] [$hudGraphicsPosition getAnchor]
    }
    

    method paintSSOO {graphics string string2 offset offset2} {
        my variable hudGraphicsPosition x
        [my jget myFontProcessor] process $graphics
        $graphics setColor [my getColor]
        $graphics drawString $string [jint [expr {$x + $offset}]] [my getY] [$hudGraphicsPosition getAnchor]
        $graphics drawString $string2 [jint [expr {$x + $offset2}]] [my getY] [$hudGraphicsPosition getAnchor]
    }
    

    method paintDXY {graphics charArray offset len charArray2 offset2 len2 xOffset xOffset2} {
        my variable hudGraphicsPosition x
        [my jget myFontProcessor] process $graphics
        [my jget basicSetColorUtil] setBasicColorP $graphics [my getBasicColorP]
        set y [my getY]
        $graphics drawChars $charArray $offset $len [jint [expr {$x + $xOffset}]] $y [$hudGraphicsPosition getAnchor]
        $graphics drawChars $charArray2 $offset2 $len2 [jint [expr {$x + $xOffset2}]] $y [$hudGraphicsPosition getAnchor]
    }
    

    method paintDX {graphics charArray offset len charArray2 offset2 len2 xOffset} {
        my variable hudGraphicsPosition x
        [my jget myFontProcessor] process $graphics
        [my jget basicSetColorUtil] setBasicColorP $graphics [my getBasicColorP]
        set y [my getY]
        $graphics drawChars $charArray $offset $len $x $y [$hudGraphicsPosition getAnchor]
        $graphics drawChars $charArray2 $offset2 $len2 [jint [expr {$x + $xOffset}]] $y [$hudGraphicsPosition getAnchor]
    }
    

    method paintOffsetAndLength {graphics charArray offset len} {
        [my jget myFontProcessor] process $graphics
        [my jget basicSetColorUtil] setBasicColorP $graphics [my getBasicColorP]
        set y [my getY]
        $graphics drawChars $charArray $offset $len [my jget x] $y [[my jget hudGraphicsPosition] getAnchor]
    }
    

    method paintString {graphics string} {
        [my jget myFontProcessor] process $graphics
        [my jget basicSetColorUtil] setBasicColorP $graphics [my getBasicColorP]
        set y [jint [expr {[my getY] + [my jget offsetY]}]]
        $graphics drawString $string [my jget x] $y [[my jget hudGraphicsPosition] getAnchor]
    }
}
jregisterclass {org.allbinary.game.graphics.hud.BasicHud} ::BasicHud {::UpdateMyFontInterface}

namespace eval ::BasicHud {
}


