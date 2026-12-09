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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseMenuBehavior}

if {[info object isa class ::InGameMenuBehavior]} {
    oo::define ::InGameMenuBehavior superclass ::BaseMenuBehavior
} else {
oo::class create ::InGameMenuBehavior {
    superclass ::BaseMenuBehavior
}
}

oo::define ::InGameMenuBehavior {
    method initDefaults_InGameMenuBehavior {} {
    }
    method initFields_InGameMenuBehavior {} {
        return
    }

    constructor {} {
        my initDefaults_InGameMenuBehavior
        next
        my initFields_InGameMenuBehavior
    }
    
    
    method onDisplayChangeEvent {args} {
        if {[llength $args] == 2} {
            lassign $args allBinaryGameCanvas displayChangeEvent
        $allBinaryGameCanvas updateMenuFromEvent $displayChangeEvent
            return
        }
        return [next {*}$args]
    }
    
    method initSpecialPaint {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas setNonBotPaintableP [::GameCanvasNonBotPaintable new $allBinaryGameCanvas]
            return
        }
        return [next {*}$args]
    }
    
    method initMenu {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas initMenu2
            return
        }
        return [next {*}$args]
    }
    
    method updateMenu {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas initMenu2
            return
        }
        return [next {*}$args]
    }
    
    method popupMenu {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas popupMenu2
            return
        }
        return [next {*}$args]
    }
    
    method closeMenu {args} {
        if {[llength $args] == 1} {
            lassign $args allBinaryGameCanvas
        $allBinaryGameCanvas closeMenu2
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.InGameMenuBehavior} ::InGameMenuBehavior

namespace eval ::InGameMenuBehavior {
    variable instanceCValue {}
    variable instanceCSet 0
    proc staticGet_instanceC {} {
        variable instanceCValue
        variable instanceCSet
        if {!$instanceCSet} {
            set instanceCSet 1
            set instanceCValue [::InGameMenuBehavior new]
        }
        return $instanceCValue
    }
    proc staticSet_instanceC {value} {
        variable instanceCValue
        variable instanceCSet
        set instanceCSet 1
        set instanceCValue $value
    }
    proc getInstance {} {
        return [::InGameMenuBehavior::staticGet_instanceC]
    }
}


