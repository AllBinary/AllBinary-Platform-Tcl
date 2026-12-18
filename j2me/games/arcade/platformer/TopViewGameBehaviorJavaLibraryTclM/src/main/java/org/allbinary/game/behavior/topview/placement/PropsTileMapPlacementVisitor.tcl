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

if {[info object isa class ::PropsTileMapPlacementVisitor]} {
    oo::define ::PropsTileMapPlacementVisitor superclass ::TileMapPlacementVisitor
} else {
oo::class create ::PropsTileMapPlacementVisitor {
    superclass ::TileMapPlacementVisitor
}
}

oo::define ::PropsTileMapPlacementVisitor {
    method initDefaults_PropsTileMapPlacementVisitor {} {
        my variable logUtil randomFactory
        set logUtil {}
        set randomFactory {}
    }
    method initFields_PropsTileMapPlacementVisitor {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset randomFactory [::MyRandomFactory::getInstance]
        return
    }

    constructor {} {
        my initDefaults_PropsTileMapPlacementVisitor
        next
        my initFields_PropsTileMapPlacementVisitor
    }
    

    method visit {lastMap mapData} {
        my variable randomFactory
        set layerIndex 0
        set tileLayer [$lastMap getLayer $layerIndex]
        set mapArray [$tileLayer getMapArray]
        set size [$mapData length]
        set size2 [[$mapData get 0] length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            for {set index2 0} {[expr {$index2 < $size2}]} {jpostincr index2 1} {
                if {[expr {[{*}[$mapArray rowCommand $index] get $index2] == 14}]} {
                } else {
                    my visit2 $mapArray $mapData $index $index2
                }
                if {[expr {[jrem $index 7] == 0}]} {
                    if {[expr {[{*}[$mapArray rowCommand $index] get $index2] == 19}]} {
                        set randomInt [$randomFactory getAbsoluteNextIntAllowZero 3]
                        if {[expr {$randomInt == 0}]} {
                            {*}[$mapData rowCommand $index] set $index2 1
                        } elseif {[expr {$randomInt == 1}]} {
                            {*}[$mapData rowCommand $index] set $index2 81
                        } elseif {[expr {$randomInt == 2}]} {
                            {*}[$mapData rowCommand $index] set $index2 97
                        }
                    } elseif {[expr {[{*}[$mapArray rowCommand $index] get $index2] == 17}]} {
                        set randomInt [$randomFactory getAbsoluteNextIntAllowZero 3]
                        if {[expr {$randomInt == 0}]} {
                            {*}[$mapData rowCommand $index] set $index2 17
                        } elseif {[expr {$randomInt == 1}]} {
                            {*}[$mapData rowCommand $index] set $index2 81
                        } elseif {[expr {$randomInt == 2}]} {
                            {*}[$mapData rowCommand $index] set $index2 97
                        }
                    }
                }
                if {[expr {[jrem $index2 7] == 0}]} {
                    if {[expr {[{*}[$mapArray rowCommand $index] get $index2] == 34}]} {
                        set randomInt [$randomFactory getAbsoluteNextIntAllowZero 4]
                        if {[expr {$randomInt == 0}]} {
                            {*}[$mapData rowCommand $index] set $index2 33
                        } elseif {[expr {$randomInt == 1}]} {
                            {*}[$mapData rowCommand $index] set $index2 65
                        } elseif {[expr {$randomInt == 2}]} {
                            {*}[$mapData rowCommand $index] set $index2 81
                        } elseif {[expr {$randomInt == 3}]} {
                            {*}[$mapData rowCommand $index] set $index2 97
                        }
                    }
                }
            }
        }
    }
    

    method visit2 {mapArray mapData index index2} {
        set commonStrings [::CommonStrings::getInstance]
        set countX 0
        set countY 0
        set index3 [jint [expr {$index - 1}]]
        for {set index4 [jint [expr {$index2 - 1}]]} {[expr {$index4 > 0}]} {jpostincr index4 -1} {
            jpostincr index3 -1
            if {[expr {[expr {$index3 < 0}] || [expr {$index4 < 0}]}]} {
                return
            }
            if {[expr {[expr {[{*}[$mapArray rowCommand $index3] get $index4] != 14}] || [expr {[{*}[$mapData rowCommand $index3] get $index4] != 0}]}]} {
                if {[expr {[expr {$countX > 10}] && [expr {$countY > 10}]}]} {
                    for {set index5 [jint [expr {$index3 + 1}]]} {[expr {$index5 < [jint [expr {$index - 1}]]}]} {jpostincr index5 1} {
                        for {set index6 [jint [expr {$index4 + 1}]]} {[expr {$index6 < [jint [expr {$index2 - 1}]]}]} {jpostincr index6 1} {
                            if {[expr {[expr {[{*}[$mapArray rowCommand $index5] get $index6] != 14}] || [expr {[{*}[$mapData rowCommand $index5] get $index6] != 0}]}]} {
                                return
                            }
                        }
                    }
                    set x [jint [expr {$index - [jdiv $countX 2]}]]
                    set y [jint [expr {$index2 - [jdiv $countY 2]}]]
                    if {[expr {[expr {[expr {[expr {$x >= 0}] && [expr {$y >= 0}]}] && [expr {$x < [$mapData length]}]}] && [expr {$y < [[$mapData get 0] length]}]}]} {
                    }
                }
                return
            }
            jpostincr countY 1
            jpostincr countX 1
        }
    }
}
jregisterclass {org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor} ::PropsTileMapPlacementVisitor

namespace eval ::PropsTileMapPlacementVisitor {
}


