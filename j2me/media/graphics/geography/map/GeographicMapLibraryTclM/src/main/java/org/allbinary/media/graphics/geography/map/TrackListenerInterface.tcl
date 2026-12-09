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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::TrackListenerInterface]} {
    oo::define ::TrackListenerInterface superclass ::JObject
} else {
oo::class create ::TrackListenerInterface {
    superclass ::JObject
}
}

oo::define ::TrackListenerInterface {
    method initDefaults_TrackListenerInterface {} {
    }
    method initFields_TrackListenerInterface {} {
        return
    }
    

    method finished {layerInterface} {
        ::error [jexception AbstractMethodError finished]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.TrackListenerInterface} ::TrackListenerInterface

namespace eval ::TrackListenerInterface {
}


