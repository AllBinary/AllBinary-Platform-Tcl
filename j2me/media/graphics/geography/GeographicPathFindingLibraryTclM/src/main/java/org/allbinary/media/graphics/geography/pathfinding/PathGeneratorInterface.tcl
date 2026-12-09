# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.media.graphics.geography.pathfinding

if {[info object isa class ::PathGeneratorInterface]} {
    oo::define ::PathGeneratorInterface superclass ::JObject
} else {
oo::class create ::PathGeneratorInterface {
    superclass ::JObject
}
}

oo::define ::PathGeneratorInterface {
    method initDefaults_PathGeneratorInterface {} {
    }
    method initFields_PathGeneratorInterface {} {
        return
    }
    

    method createList {geographicMapInterface geographicMapCellHistory pathFindingInfo totalPaths} {
        ::error [jexception AbstractMethodError createList]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface} ::PathGeneratorInterface

namespace eval ::PathGeneratorInterface {
}


