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

if {[info object isa class ::SVGAsJSONSimpleLoader]} {
    oo::define ::SVGAsJSONSimpleLoader superclass ::JObject
} else {
oo::class create ::SVGAsJSONSimpleLoader {
    superclass ::JObject
}
}

oo::define ::SVGAsJSONSimpleLoader {
    method initDefaults_SVGAsJSONSimpleLoader {} {
        my variable graphicsStrings shapeTypeFactory KEY_SVG KEY_X1 KEY_Y1 KEY_X2 KEY_Y2 KEY_CX KEY_CY KEY_R KEY_X KEY_Y ERROR_PARSE_SVG_JSON ERROR_MISSING_KEY_PREFIX ERROR_INVALID_NUMBER_PREFIX ERROR_EXPECTED_OBJECT_PREFIX EMPTY_POINTS SHAPE_SEPARATOR CIRCLE_SEGMENTS
        set graphicsStrings {}
        set shapeTypeFactory {}
        set KEY_SVG {}
        set KEY_X1 {}
        set KEY_Y1 {}
        set KEY_X2 {}
        set KEY_Y2 {}
        set KEY_CX {}
        set KEY_CY {}
        set KEY_R {}
        set KEY_X {}
        set KEY_Y {}
        set ERROR_PARSE_SVG_JSON {}
        set ERROR_MISSING_KEY_PREFIX {}
        set ERROR_INVALID_NUMBER_PREFIX {}
        set ERROR_EXPECTED_OBJECT_PREFIX {}
        set EMPTY_POINTS {}
        set SHAPE_SEPARATOR {}
        set CIRCLE_SEGMENTS 0
    }
    method initFields_SVGAsJSONSimpleLoader {} {
        my jset graphicsStrings [::GraphicsStrings::getInstance]
        my jset shapeTypeFactory [::ShapeTypeFactory::getInstance]
        my jset KEY_SVG "svg"
        my jset KEY_X1 "x1"
        my jset KEY_Y1 "y1"
        my jset KEY_X2 "x2"
        my jset KEY_Y2 "y2"
        my jset KEY_CX "cx"
        my jset KEY_CY "cy"
        my jset KEY_R "r"
        my jset KEY_X [[::PositionStrings::getInstance] jget X]
        my jset KEY_Y [[::PositionStrings::getInstance] jget Y]
        my jset ERROR_PARSE_SVG_JSON "Unable to parse SVG JSON"
        my jset ERROR_MISSING_KEY_PREFIX "Missing key: "
        my jset ERROR_INVALID_NUMBER_PREFIX "Invalid number for key: "
        my jset ERROR_EXPECTED_OBJECT_PREFIX "Expected object for: "
        my jset EMPTY_POINTS [::PrimitiveIntUtil::getTwoDimensionalArrayInstance]
        my jset SHAPE_SEPARATOR [jarrayfrom [list 1000 1000] {INT}]
        my jset CIRCLE_SEGMENTS 16
        return
    }

    constructor {} {
        my initDefaults_SVGAsJSONSimpleLoader
        next
        my initFields_SVGAsJSONSimpleLoader
    }
    
    

    method load {svgAsJson} {
        my variable shapeTypeFactory KEY_SVG
        if {[expr {$svgAsJson eq {}}]} {
            return [my jget EMPTY_POINTS]
        }
        try {
            set root [::JSONObject new $svgAsJson]
            set svgValue [$root opt $KEY_SVG]
            set svg [expr {[expr {$svgValue eq {}}] ? $root : [my asObject $svgValue $KEY_SVG]}]
            set pointVector [::BasicArrayListD new]
            set objectArray [$svg keysAsArray]
            set size [$objectArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set key [$objectArray get $index]
                set value [$svg opt $key]
                if {[jequals [$shapeTypeFactory jget KEY_LINE] $key]} {
                    my addShapes $pointVector $value [$shapeTypeFactory jget LINE]
                } elseif {[jequals $shapeTypeFactory $key]} {
                    my addShapes $pointVector $value [$shapeTypeFactory jget CIRCLE]
                } elseif {[expr {[jequals [$shapeTypeFactory jget KEY_RECT] $key] || [jequals [$shapeTypeFactory jget KEY_RECTANGLE] $key]}]} {
                    my addShapes $pointVector $value [$shapeTypeFactory jget RECTANGLE]
                }
            }
            return [my toPoints $pointVector]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error [jexception IllegalArgumentException [my jget ERROR_PARSE_SVG_JSON] $e]
        }
    }
    

    method addShapes {pointVector value shapeType} {
        if {[jinstanceof $value ::JSONArray]} {
            set array $value
            set size [$array length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                my addShape $pointVector [$array opt $index] $shapeType
            }
        } else {
            my addShape $pointVector $value $shapeType
        }
    }
    

    method addShape {pointVector value shapeType} {
        my variable shapeTypeFactory
        set shape [my asObject $value [$shapeType getName]]
        if {[expr {$shapeType eq [$shapeTypeFactory jget LINE]}]} {
            my addLine $pointVector $shape
        } elseif {[expr {$shapeType eq [$shapeTypeFactory jget CIRCLE]}]} {
            my addCircle $pointVector $shape
        } else {
            my addRectangle $pointVector $shape
        }
    }
    

    method addLine {pointVector line} {
        my addPoint $pointVector [my readInt $line [my jget KEY_X1]] [my readInt $line [my jget KEY_Y1]]
        my addPoint $pointVector [my readInt $line [my jget KEY_X2]] [my readInt $line [my jget KEY_Y2]]
        my addSeparator $pointVector
    }
    

    method addCircle {pointVector circle} {
        my variable CIRCLE_SEGMENTS
        set cx [my readInt $circle [my jget KEY_CX]]
        set cy [my readInt $circle [my jget KEY_CY]]
        set radius [my readInt $circle [my jget KEY_R]]
        for {set index 0} {[expr {$index <= $CIRCLE_SEGMENTS}]} {jpostincr index 1} {
            set angle [expr {[expr {[expr {[::Math::staticGet_PI] * 2.0}] * [expr {double($index)}]}] / [expr {double($CIRCLE_SEGMENTS)}]}]
            set x [jint [expr {round([expr {[expr {double($cx)}] + [expr {[expr {cos($angle)}] * [expr {double($radius)}]}]}])}]]
            set y [jint [expr {round([expr {[expr {double($cy)}] + [expr {[expr {sin($angle)}] * [expr {double($radius)}]}]}])}]]
            my addPoint $pointVector $x $y
        }
        my addSeparator $pointVector
    }
    

    method addRectangle {pointVector rectangle} {
        my variable graphicsStrings
        set x [my readInt $rectangle [my jget KEY_X] 0]
        set y [my readInt $rectangle [my jget KEY_Y] 0]
        set width [my readInt $rectangle [$graphicsStrings jget WIDTH]]
        set height [my readInt $rectangle [$graphicsStrings jget HEIGHT]]
        my addPoint $pointVector $x $y
        my addPoint $pointVector [jint [expr {$x + $width}]] $y
        my addPoint $pointVector [jint [expr {$x + $width}]] [jint [expr {$y + $height}]]
        my addPoint $pointVector $x [jint [expr {$y + $height}]]
        my addPoint $pointVector $x $y
        my addSeparator $pointVector
    }
    

    method addPoint {pointVector x y} {
        $pointVector add [jarrayfrom [list $x $y] {INT}]
    }
    

    method addSeparator {pointVector} {
        my variable SHAPE_SEPARATOR
        $pointVector add [jarrayfrom [list [$SHAPE_SEPARATOR get 0] [$SHAPE_SEPARATOR get 1]] {INT}]
    }
    
    method readInt {args} {
        if {[llength $args] == 2} {
            lassign $args anyType key
        set value [$anyType get $key]
        if {[expr {$value eq {}}]} {
            ::error [jexception IllegalArgumentException [string cat [my jget ERROR_MISSING_KEY_PREFIX] $key]]
        }
        return [my toInt $value $key]
            return
        }
        if {[llength $args] == 3} {
            lassign $args anyType key defaultValue
        try {
            if {[$anyType has $key]} {
                set value [$anyType get $key]
                return [my toInt $value $key]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $e printStackTrace
        }
        return $defaultValue
            return
        }
        return [next {*}$args]
    }
    
    

    method toInt {value key} {
        if {[jinstanceof $value ::Number]} {
            return [jint [expr {round([junbox $value doubleValue])}]]
        }
        if {[jinstanceof $value ::String]} {
            return [jint [expr {round([string trim $value])}]]
        }
        ::error [jexception IllegalArgumentException [string cat [my jget ERROR_INVALID_NUMBER_PREFIX] $key]]
    }
    

    method asObject {value name} {
        if {[jinstanceof $value ::JSONObject]} {
            return $value
        }
        ::error [jexception IllegalArgumentException [string cat [my jget ERROR_EXPECTED_OBJECT_PREFIX] $name]]
    }
    

    method toPoints {pointVector} {
        if {[expr {[$pointVector size] == 0}]} {
            return [my jget EMPTY_POINTS]
        }
        set points [jmatrix 0 {INT} [$pointVector size] 2]
        for {set index 0} {[expr {$index < [$pointVector size]}]} {jpostincr index 1} {
            set point [$pointVector get $index]
            $points set $index $point
        }
        return $points
    }
    
}
jregisterclass {org.allbinary.animation.SVGAsJSONSimpleLoader} ::SVGAsJSONSimpleLoader

namespace eval ::SVGAsJSONSimpleLoader {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SVGAsJSONSimpleLoader new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::SVGAsJSONSimpleLoader::staticGet_instance]
    }
    proc main {args} {
        set svgAsJson [string cat [string cat [string cat [string cat [string cat [string cat [string cat [string cat [string cat "\{\"svg\": \{\n" "    \"rect\": \{\n"] "        \"width\": 20,\n"] "        \"fill\": \"#008c00\",\n"] "        \"height\": 20\n"] "    \},\n"] "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n"] "    \"width\": 20,\n"] "    \"height\": 20\n"] "\}\}\n"]
        set points [[::SVGAsJSONSimpleLoader::getInstance] load $svgAsJson]
        set stringBuilder [::StringMaker new]
        set size [$points length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set size2 [[$points get $index] length]
            for {set index2 0} {[expr {$index2 < $size2}]} {jpostincr index2 1} {
                $stringBuilder appendint [jint [{*}[$points rowCommand $index] get $index2]]
                $stringBuilder append [[::CommonSeps::getInstance] jget COMMA]
            }
        }
        puts [jstr [jstr $stringBuilder]]
    }
}


