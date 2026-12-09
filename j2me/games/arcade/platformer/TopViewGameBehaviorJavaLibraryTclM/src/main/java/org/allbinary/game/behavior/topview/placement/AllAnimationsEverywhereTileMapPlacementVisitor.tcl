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
# package org.allbinary.game.behavior.topview.placement
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TileMapPlacementVisitor}

if {[info object isa class ::AllAnimationsEverywhereTileMapPlacementVisitor]} {
    oo::define ::AllAnimationsEverywhereTileMapPlacementVisitor superclass ::TileMapPlacementVisitor
} else {
oo::class create ::AllAnimationsEverywhereTileMapPlacementVisitor {
    superclass ::TileMapPlacementVisitor
}
}

oo::define ::AllAnimationsEverywhereTileMapPlacementVisitor {
    method initDefaults_AllAnimationsEverywhereTileMapPlacementVisitor {} {
    }
    method initFields_AllAnimationsEverywhereTileMapPlacementVisitor {} {
        return
    }

    constructor {} {
        my initDefaults_AllAnimationsEverywhereTileMapPlacementVisitor
        next
        my initFields_AllAnimationsEverywhereTileMapPlacementVisitor
    }
    

    method visit {lastMap mapData} {
        set size [$mapData length]
        set size2 [jint [expr {[[$mapData get 0] length] - 7}]]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            for {set index2 0} {[expr {$index2 < $size2}]} {set index2 [jint [expr {$index2 + 7}]]} {
                [$mapData get $index] set $index2 1
                [$mapData get $index] set [jint [expr {$index2 + 1}]] 17
                [$mapData get $index] set [jint [expr {$index2 + 2}]] 33
                [$mapData get $index] set [jint [expr {$index2 + 3}]] 49
                [$mapData get $index] set [jint [expr {$index2 + 4}]] 65
                [$mapData get $index] set [jint [expr {$index2 + 5}]] 81
                [$mapData get $index] set [jint [expr {$index2 + 6}]] 97
            }
        }
    }
}
jregisterclass {org.allbinary.game.behavior.topview.placement.AllAnimationsEverywhereTileMapPlacementVisitor} ::AllAnimationsEverywhereTileMapPlacementVisitor

namespace eval ::AllAnimationsEverywhereTileMapPlacementVisitor {
}


