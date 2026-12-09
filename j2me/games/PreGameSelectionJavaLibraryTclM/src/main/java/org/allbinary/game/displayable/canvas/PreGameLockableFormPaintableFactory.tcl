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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ItemPaintableFactory}

if {[info object isa class ::PreGameLockableFormPaintableFactory]} {
    oo::define ::PreGameLockableFormPaintableFactory superclass ::ItemPaintableFactory
} else {
oo::class create ::PreGameLockableFormPaintableFactory {
    superclass ::ItemPaintableFactory
}
}

oo::define ::PreGameLockableFormPaintableFactory {
    method initDefaults_PreGameLockableFormPaintableFactory {} {
        my jset lockedIndex 0
    }
    method initFields_PreGameLockableFormPaintableFactory {} {
        
        return
    }
    
    constructor {lockedIndex} {
        my initDefaults_PreGameLockableFormPaintableFactory
        next
        my initFields_PreGameLockableFormPaintableFactory
        my jset lockedIndex $lockedIndex
    }
    

    method getInstanceItemPaintable {paintableForm} {
        return [::PreGameLockablePaintable new $paintableForm [my jget lockedIndex]]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.PreGameLockableFormPaintableFactory} ::PreGameLockableFormPaintableFactory

namespace eval ::PreGameLockableFormPaintableFactory {
}


