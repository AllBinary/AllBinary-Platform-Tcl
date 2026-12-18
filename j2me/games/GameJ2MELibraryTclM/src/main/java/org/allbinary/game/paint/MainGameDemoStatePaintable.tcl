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

if {[info object isa class ::MainGameDemoStatePaintable]} {
    oo::define ::MainGameDemoStatePaintable superclass ::Paintable
} else {
oo::class create ::MainGameDemoStatePaintable {
    superclass ::Paintable
}
}

oo::define ::MainGameDemoStatePaintable {
    method initDefaults_MainGameDemoStatePaintable {} {
        my variable ownershipPaintableInterface menuPaintableInterface
        set ownershipPaintableInterface {}
        set menuPaintableInterface {}
    }
    method initFields_MainGameDemoStatePaintable {} {
        
        
        return
    }
    
    constructor {ownershipPaintableInterface menuPaintableInterface} {
        my initDefaults_MainGameDemoStatePaintable
        next
        my jset ownershipPaintableInterface $ownershipPaintableInterface
        my jset menuPaintableInterface $menuPaintableInterface
    }
    

    method paint {graphics} {
        [my jget menuPaintableInterface] paint $graphics
        [my jget ownershipPaintableInterface] paint $graphics
    }
    

    method getOwnershipPaintableInterface {} {
        return [my jget ownershipPaintableInterface]
    }
    

    method getMenuPaintableInterface {} {
        return [my jget menuPaintableInterface]
    }
}
jregisterclass {org.allbinary.game.paint.MainGameDemoStatePaintable} ::MainGameDemoStatePaintable

namespace eval ::MainGameDemoStatePaintable {
}


