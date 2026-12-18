# Generated Code Do Not Modify
# package org.allbinary.media.image

if {[info object isa class ::BufferedImageUtil2]} {
    oo::define ::BufferedImageUtil2 superclass ::JObject
} else {
oo::class create ::BufferedImageUtil2 {
    superclass ::JObject
}
}

oo::define ::BufferedImageUtil2 {
    method initDefaults_BufferedImageUtil2 {} {
        my variable imageUtil
        set imageUtil {}
    }
    method initFields_BufferedImageUtil2 {} {
        my jset imageUtil [::ImageUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_BufferedImageUtil2
        next
        my initFields_BufferedImageUtil2
    }
    
    

    method createSpriteImage {bufferedImageArray} {
        set columns [$bufferedImageArray length]
        set max $columns
        set rows 0
        if {[expr {[$bufferedImageArray length] < $columns}]} {
            set columns [$bufferedImageArray length]
        }
        set rows [jdiv [$bufferedImageArray length] $columns]
        if {[expr {[jrem [$bufferedImageArray length] $columns] != 0}]} {
            jpostincr rows 1
        }
        set bufferedImage [[my jget imageUtil] create [expr {[[$bufferedImageArray get 0] getWidth {}] * $columns}] [expr {[[$bufferedImageArray get 0] getHeight {}] * $rows}]]
        set g [$bufferedImage createGraphics]
        set columnIndex 0
        set rowIndex 0
        for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
            if {[expr {[expr {[jdiv $index $max] != 0}] && [expr {[jrem $index $max] == 0}]}]} {
                jpostincr rowIndex 1
                set columnIndex 0
            }
            $g drawImage [$bufferedImageArray get $index] [expr {[[$bufferedImageArray get $index] getWidth {}] * $columnIndex}] [expr {[[$bufferedImageArray get $index] getHeight {}] * $rowIndex}] [[$bufferedImageArray get $index] getWidth {}] [[$bufferedImageArray get $index] getHeight {}] {}
            jpostincr columnIndex 1
        }
        $g dispose
        return $bufferedImage
    }
}
jregisterclass {org.allbinary.media.image.BufferedImageUtil2} ::BufferedImageUtil2

namespace eval ::BufferedImageUtil2 {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BufferedImageUtil2 new]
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
        return [::BufferedImageUtil2::staticGet_instance]
    }
}


