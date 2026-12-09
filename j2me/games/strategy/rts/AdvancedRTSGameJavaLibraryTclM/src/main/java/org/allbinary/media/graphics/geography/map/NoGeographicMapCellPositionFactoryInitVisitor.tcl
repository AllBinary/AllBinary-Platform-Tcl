# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::NoGeographicMapCellPositionFactoryInitVisitor]} {
    oo::define ::NoGeographicMapCellPositionFactoryInitVisitor superclass ::JObject
} else {
oo::class create ::NoGeographicMapCellPositionFactoryInitVisitor {
    superclass ::JObject
}
}

oo::define ::NoGeographicMapCellPositionFactoryInitVisitor {
    method initDefaults_NoGeographicMapCellPositionFactoryInitVisitor {} {
    }
    method initFields_NoGeographicMapCellPositionFactoryInitVisitor {} {
        return
    }

    constructor {} {
        my initDefaults_NoGeographicMapCellPositionFactoryInitVisitor
        next
        my initFields_NoGeographicMapCellPositionFactoryInitVisitor
    }
    

    method visit {tiledLayer cellPosition} {
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.NoGeographicMapCellPositionFactoryInitVisitor} ::NoGeographicMapCellPositionFactoryInitVisitor {::GeographicMapCellPositionFactoryInitVisitorInterface}

namespace eval ::NoGeographicMapCellPositionFactoryInitVisitor {
}


