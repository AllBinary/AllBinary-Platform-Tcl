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

if {[info object isa class ::HealthBarFactory]} {
    oo::define ::HealthBarFactory superclass ::JObject
} else {
oo::class create ::HealthBarFactory {
    superclass ::JObject
}
}

oo::define ::HealthBarFactory {
    method initDefaults_HealthBarFactory {} {
    }
    method initFields_HealthBarFactory {} {
        return
    }

    constructor {} {
        next
    }
    

    method getInstance {layerInterface healthInterface location direction} {
        if {[[::OpenGLFeatureUtil::getInstance] isAnyThreed]} {
            set featuredAnimationInterfaceFactoryInterfaceFactory [::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance]
            set healthBarAnimationInterfaceFactory [$featuredAnimationInterfaceFactoryInterfaceFactory get [::Health::staticGet_NAME]]
            return [::HealthBar new $layerInterface $healthInterface [$healthBarAnimationInterfaceFactory getInstanceByLocation $layerInterface $location] $direction]
        } else {
            return [::HealthBar new $layerInterface $healthInterface [::HealthBarTwodAnimation new $layerInterface $location] $direction]
        }
    }
}
jregisterclass {org.allbinary.game.health.HealthBarFactory} ::HealthBarFactory

namespace eval ::HealthBarFactory {
}


