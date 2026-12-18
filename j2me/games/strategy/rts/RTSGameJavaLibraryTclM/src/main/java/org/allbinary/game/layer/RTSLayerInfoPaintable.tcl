# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InitUpdatePaintable}

if {[info object isa class ::RTSLayerInfoPaintable]} {
    oo::define ::RTSLayerInfoPaintable superclass ::InitUpdatePaintable
} else {
oo::class create ::RTSLayerInfoPaintable {
    superclass ::InitUpdatePaintable
}
}

oo::define ::RTSLayerInfoPaintable {
    method initDefaults_RTSLayerInfoPaintable {} {
        my variable initUpdatePaintable
        set initUpdatePaintable {}
    }
    method initFields_RTSLayerInfoPaintable {} {
        my jset initUpdatePaintable [::NullInitUpdatePaintable::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_RTSLayerInfoPaintable
        next
        my initFields_RTSLayerInfoPaintable
    }
    

    method update {} {
        [my jget initUpdatePaintable] update
    }
    

    method paint {graphics} {
        [my jget initUpdatePaintable] paint $graphics
    }
    

    method updateRTSLayerInfoInit {hudPaintable} {
        my jset initUpdatePaintable $hudPaintable
    }
    

    method updateRTSLayerInfoSelection {hudPaintable} {
        $hudPaintable updateSelectionInfo
        my jset initUpdatePaintable $hudPaintable
    }
}
jregisterclass {org.allbinary.game.layer.RTSLayerInfoPaintable} ::RTSLayerInfoPaintable

namespace eval ::RTSLayerInfoPaintable {
}


