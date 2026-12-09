# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

if {[info object isa class ::DecalAnimationInterfaceFactory]} {
    oo::define ::DecalAnimationInterfaceFactory superclass ::JObject
} else {
oo::class create ::DecalAnimationInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::DecalAnimationInterfaceFactory {
    method initDefaults_DecalAnimationInterfaceFactory {} {
    }
    method initFields_DecalAnimationInterfaceFactory {} {
        return
    }

    constructor {} {
        my initDefaults_DecalAnimationInterfaceFactory
        next
        my initFields_DecalAnimationInterfaceFactory
    }
    
    

    method getAnimationFactory {basicGameResources basicColor} {
        set animationInterfaceFactoryInterface {}
        if {[expr {$basicColor eq [[::BasicColorFactory::getInstance] jget RED]}]} {
            set animationInterfaceFactoryInterface [[::FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance] get [$basicGameResources jget RESOURCE]]
        } else {
            set animationInterfaceFactoryInterface [::NullRotationAnimationFactory::getFactoryInstance]
        }
        return $animationInterfaceFactoryInterface
    }
}
jregisterclass {org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory} ::DecalAnimationInterfaceFactory

namespace eval ::DecalAnimationInterfaceFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DecalAnimationInterfaceFactory new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::DecalAnimationInterfaceFactory::staticGet_instance]
    }
}


