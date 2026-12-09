# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.view

if {[info object isa class ::StaticTileLayerViewPositionFactory]} {
    oo::define ::StaticTileLayerViewPositionFactory superclass ::JObject
} else {
oo::class create ::StaticTileLayerViewPositionFactory {
    superclass ::JObject
}
}

oo::define ::StaticTileLayerViewPositionFactory {
    method initDefaults_StaticTileLayerViewPositionFactory {} {
    }
    method initFields_StaticTileLayerViewPositionFactory {} {
        return
    }

    constructor {} {
        my initDefaults_StaticTileLayerViewPositionFactory
        next
        my initFields_StaticTileLayerViewPositionFactory
    }
    

    method getInstance {} {
        return [::StaticTileLayerIntoPositionViewPosition new]
    }
}
jregisterclass {org.allbinary.game.view.StaticTileLayerViewPositionFactory} ::StaticTileLayerViewPositionFactory {::ViewPositionFactoryInterface}

namespace eval ::StaticTileLayerViewPositionFactory {
}


