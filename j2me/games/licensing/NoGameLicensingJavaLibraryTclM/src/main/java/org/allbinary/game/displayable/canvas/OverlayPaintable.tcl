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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitUpdatePaintable}

if {[info object isa class ::OverlayPaintable]} {
    oo::define ::OverlayPaintable superclass ::InitUpdatePaintable
} else {
oo::class create ::OverlayPaintable {
    superclass ::InitUpdatePaintable
}
}

oo::define ::OverlayPaintable {
    method initDefaults_OverlayPaintable {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_OverlayPaintable {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_OverlayPaintable
        next
        my initFields_OverlayPaintable
    }
    

    method update {} {
        try {
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget UPDATE] $e
        }
    }
    

    method paint {graphics} {
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.OverlayPaintable} ::OverlayPaintable

namespace eval ::OverlayPaintable {
}


