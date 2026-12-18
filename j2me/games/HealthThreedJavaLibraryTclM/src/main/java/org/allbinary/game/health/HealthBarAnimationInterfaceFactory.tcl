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
# package org.allbinary.game.health

if {[info object isa class ::HealthBarAnimationInterfaceFactory]} {
    oo::define ::HealthBarAnimationInterfaceFactory superclass ::JObject
} else {
oo::class create ::HealthBarAnimationInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::HealthBarAnimationInterfaceFactory {
    method initDefaults_HealthBarAnimationInterfaceFactory {} {
    }
    method initFields_HealthBarAnimationInterfaceFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstanceByLocation {layerInterface location} {
        return [::HealthBarThreedAnimation new $layerInterface $location]
    }
    

    method getInstance {instanceId} {
        return {}
    }
    

    method getInstanceAnimation {animationInterface} {
        return {}
    }
    

    method setInitialScale {scaleProperties} {
    }
}
jregisterclass {org.allbinary.game.health.HealthBarAnimationInterfaceFactory} ::HealthBarAnimationInterfaceFactory {::AnimationInterfaceFactoryInterface ::ProceduralAnimationInterfaceFactoryInterface}

namespace eval ::HealthBarAnimationInterfaceFactory {
}


