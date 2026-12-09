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

if {[info object isa class ::GeographicMapCellPositionBaseFactory]} {
    oo::define ::GeographicMapCellPositionBaseFactory superclass ::JObject
} else {
oo::class create ::GeographicMapCellPositionBaseFactory {
    superclass ::JObject
}
}

oo::define ::GeographicMapCellPositionBaseFactory {
    method initDefaults_GeographicMapCellPositionBaseFactory {} {
    }
    method initFields_GeographicMapCellPositionBaseFactory {} {
        return
    }

    constructor {} {
        my initDefaults_GeographicMapCellPositionBaseFactory
        next
        my initFields_GeographicMapCellPositionBaseFactory
    }
    

    method getInstance {geographicMapInterface} {
        return [::BasicGeographicMapCellPositionFactory new $geographicMapInterface]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory} ::GeographicMapCellPositionBaseFactory

namespace eval ::GeographicMapCellPositionBaseFactory {
}


