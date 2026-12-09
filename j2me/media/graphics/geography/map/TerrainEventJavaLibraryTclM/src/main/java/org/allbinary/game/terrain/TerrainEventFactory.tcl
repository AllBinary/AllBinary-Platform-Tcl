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
# package org.allbinary.game.terrain

if {[info object isa class ::TerrainEventFactory]} {
    oo::define ::TerrainEventFactory superclass ::JObject
} else {
oo::class create ::TerrainEventFactory {
    superclass ::JObject
}
}

oo::define ::TerrainEventFactory {
    method initDefaults_TerrainEventFactory {} {
    }
    method initFields_TerrainEventFactory {} {
        return
    }
    
    constructor {} {
        my initDefaults_TerrainEventFactory
        next
        my initFields_TerrainEventFactory
    }
    

    method getInstance {} {
        return [::TerrainEvent new [[::NullUtil::getInstance] jget NULL_OBJECT]]
    }
}
jregisterclass {org.allbinary.game.terrain.TerrainEventFactory} ::TerrainEventFactory {::AllBinaryEventObjectFactoryInterface}

namespace eval ::TerrainEventFactory {
}


