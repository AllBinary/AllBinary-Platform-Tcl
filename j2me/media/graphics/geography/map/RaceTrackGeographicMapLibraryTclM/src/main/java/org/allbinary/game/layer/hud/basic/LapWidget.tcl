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
    method initFields_LapWidget {} {
        my jset LAP_STR {}
        my jset OF_STR {}
        my jset string {}
        my jset LAP_STR "Lap "
        my jset OF_STR " of "
        my jset string [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    

    constructor {location direction basicColor} {
        next $location $direction 2 $basicColor
        my initFields_LapWidget
        my jset updateMaxHeight 15
        my jset updateMaxWidth 40
    }
    

    method update {lapInfo} {
        set stringBuffer [::StringMaker new]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append [my jget LAP_STR]
        $stringBuffer appendint [jint [$lapInfo getCurrentLap]]
        $stringBuffer append [my jget OF_STR]
        $stringBuffer appendint [jint [$lapInfo getTotalLaps]]
        my jset string [$stringBuffer toString]
    }
    

    method paint {graphics} {
        next $graphics [my jget string]
    }
}

namespace eval ::LapWidget {
}


