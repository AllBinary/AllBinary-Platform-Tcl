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

#super.paint(graphics, positionString, currentPostString, offset2, offset);
if {[info object isa class ::PositionWidget]} {
    oo::define ::PositionWidget superclass ::BasicHud
} else {
oo::class create ::PositionWidget {
    superclass ::BasicHud
}
}

oo::define ::PositionWidget {
    method initFields_PositionWidget {} {
        my jset position 0
        my jset positionString {}
        my jset position 0
        my jset positionString [[::StringUtil::getInstance] jget EMPTY_STRING]
        return
    }
    

    constructor {position location direction basicColor} {
        next $location $direction 2 $basicColor
        my initFields_PositionWidget
        my jset updateMaxHeight 10
        my jset updateMaxWidth 40
    }
    

    method get {} {
        return [my jget position]
    }
    

    method set {position} {
        my jset position $position
        my jset positionString [::PositionWidget::toString1 [my get]]
    }
    

    method paint {graphics} {
        next $graphics [my jget positionString]
    }
    
}

namespace eval ::PositionWidget {
    proc toString {position} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jstr $position]
        if {[expr {$position == 1}]} {
            $stringBuffer append "st"
        } elseif {[expr {$position == 2}]} {
            $stringBuffer append "nd"
        } elseif {[expr {$position == 3}]} {
            $stringBuffer append "rd"
        } else {
            $stringBuffer append "th"
        }
        return [$stringBuffer toString]
    }
}


