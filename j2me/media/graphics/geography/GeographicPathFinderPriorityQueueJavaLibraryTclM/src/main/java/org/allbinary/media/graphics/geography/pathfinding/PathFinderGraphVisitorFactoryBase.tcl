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
# package org.allbinary.media.graphics.geography.pathfinding

if {[info object isa class ::PathFinderGraphVisitorFactoryBase]} {
    oo::define ::PathFinderGraphVisitorFactoryBase superclass ::JObject
} else {
oo::class create ::PathFinderGraphVisitorFactoryBase {
    superclass ::JObject
}
}

oo::define ::PathFinderGraphVisitorFactoryBase {
    method initDefaults_PathFinderGraphVisitorFactoryBase {} {
    }
    method initFields_PathFinderGraphVisitorFactoryBase {} {
        return
    }

    constructor {} {
        my initDefaults_PathFinderGraphVisitorFactoryBase
        next
        my initFields_PathFinderGraphVisitorFactoryBase
    }
    

    method getInstance {geographicMapInterface} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorFactoryBase} ::PathFinderGraphVisitorFactoryBase

namespace eval ::PathFinderGraphVisitorFactoryBase {
}


