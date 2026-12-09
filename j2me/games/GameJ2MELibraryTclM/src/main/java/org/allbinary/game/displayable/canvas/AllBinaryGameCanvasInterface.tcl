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

if {[info object isa class ::AllBinaryGameCanvasInterface]} {
    oo::define ::AllBinaryGameCanvasInterface superclass ::JObject
} else {
oo::class create ::AllBinaryGameCanvasInterface {
    superclass ::JObject
}
}

oo::define ::AllBinaryGameCanvasInterface {
    method initDefaults_AllBinaryGameCanvasInterface {} {
    }
    method initFields_AllBinaryGameCanvasInterface {} {
        return
    }
    

    method getLayerManager {} {
        ::error [jexception AbstractMethodError getLayerManager]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface} ::AllBinaryGameCanvasInterface {::DisplayableInterface}

namespace eval ::AllBinaryGameCanvasInterface {
}


