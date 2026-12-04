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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LockablePaintable}

if {[info object isa class ::PreGameLockablePaintable]} {
    oo::define ::PreGameLockablePaintable superclass ::LockablePaintable
} else {
oo::class create ::PreGameLockablePaintable {
    superclass ::LockablePaintable
}
}

oo::define ::PreGameLockablePaintable {
    method initFields_PreGameLockablePaintable {} {
        my jset halfWidth 0
        my jset paintableForm {}
        
        
        return
    }
    

    constructor {paintableForm lockedIndex} {
        next $lockedIndex
        my initFields_PreGameLockablePaintable
        my jset paintableForm $paintableForm
        my jset halfWidth [expr {[[[::GameFeatureImageCacheFactory::getInstance] getWithKey [[::LockedResources::getInstance] jget LOCKED_DEMO_GAME_FEATURE_RESOURCE]] getWidth] / 2}]
    }
    

    method paint {graphics currentIndex x y} {
        if {[expr {[[::LockedUtil::getInstance] isLocked] && [expr {[[my getPaintableForm] getSelectedIndex] >= [my getLockedIndex]}]}]} {
            [my getAnimation] paintXY $graphics [expr {[[my getPaintableForm] getDx] - [my jget halfWidth]}] [expr {[[my getPaintableForm] getDy] + 34}]
        }
    }
    

    method getPaintableForm {} {
        return [my jget paintableForm]
    }
}

namespace eval ::PreGameLockablePaintable {
}


