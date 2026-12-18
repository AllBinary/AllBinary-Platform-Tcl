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
# package org.allbinary.game.layer.hud.basic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicHud}

if {[info object isa class ::LapWidget]} {
    oo::define ::LapWidget superclass ::BasicHud
} else {
oo::class create ::LapWidget {
    superclass ::BasicHud
}
}

oo::define ::LapWidget {
    method initDefaults_LapWidget {} {
        my variable LAP_STR OF_STR string
        set LAP_STR {}
        set OF_STR {}
        set string {}
    }
    method initFields_LapWidget {} {
        my jset LAP_STR "Lap "
        my jset OF_STR " of "
        my jset string [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    
    constructor {location direction basicColor} {
        my initDefaults_LapWidget
        next $location $direction 2 $basicColor
        my initFields_LapWidget
        my jset updateMaxHeight 15
        my jset updateMaxWidth 40
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args lapInfo
        set stringBuffer [::StringMaker new]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append [my jget LAP_STR]
        $stringBuffer appendint [$lapInfo getCurrentLap]
        $stringBuffer append [my jget OF_STR]
        $stringBuffer appendint [$lapInfo getTotalLaps]
        my jset string [jstr $stringBuffer]
            return
        }
        return [next {*}$args]
    }
    

    method paint {graphics} {
        my [jsupermethod [self class] paintString] $graphics [my jget string]
    }
}
jregisterclass {org.allbinary.game.layer.hud.basic.LapWidget} ::LapWidget

namespace eval ::LapWidget {
}


