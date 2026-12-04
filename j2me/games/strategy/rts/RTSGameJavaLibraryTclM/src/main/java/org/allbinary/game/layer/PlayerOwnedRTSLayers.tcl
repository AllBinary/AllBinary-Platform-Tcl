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

if {[info object isa class ::PlayerOwnedRTSLayers]} {
    oo::define ::PlayerOwnedRTSLayers superclass ::JObject
} else {
oo::class create ::PlayerOwnedRTSLayers {
    superclass ::JObject
}
}

oo::define ::PlayerOwnedRTSLayers {
    method initFields_PlayerOwnedRTSLayers {} {
        my jset rtsLayerList {}
        my jset rtsLayerList [::BasicArrayListD new]
        return
    }

    constructor {} {
        next
        my initFields_PlayerOwnedRTSLayers
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "All: "
        $stringBuffer appendint [[my jget rtsLayerList] size]
        return [$stringBuffer toString]
    }
}

namespace eval ::PlayerOwnedRTSLayers {
}


