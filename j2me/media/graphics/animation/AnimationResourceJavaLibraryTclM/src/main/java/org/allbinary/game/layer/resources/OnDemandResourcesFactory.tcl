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
# package org.allbinary.game.layer.resources

if {[info object isa class ::OnDemandResourcesFactory]} {
    oo::define ::OnDemandResourcesFactory superclass ::JObject
} else {
oo::class create ::OnDemandResourcesFactory {
    superclass ::JObject
}
}

oo::define ::OnDemandResourcesFactory {
    method initDefaults_OnDemandResourcesFactory {} {
    }
    method initFields_OnDemandResourcesFactory {} {
        return
    }

    constructor {} {
        my initDefaults_OnDemandResourcesFactory
        next
        my initFields_OnDemandResourcesFactory
    }
    

    method size {} {
        return 0
    }
    

    method remove {layerId} {
        return [::OnDemandResources::staticGet_NULL_ON_DEMAND_RESOURCES]
    }
}
jregisterclass {org.allbinary.game.layer.resources.OnDemandResourcesFactory} ::OnDemandResourcesFactory

namespace eval ::OnDemandResourcesFactory {
}


