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
# package org.allbinary.animation

if {[info object isa class ::BaseAnimationInterfaceFactoryInterfaceComposite]} {
    oo::define ::BaseAnimationInterfaceFactoryInterfaceComposite superclass ::JObject
} else {
oo::class create ::BaseAnimationInterfaceFactoryInterfaceComposite {
    superclass ::JObject
}
}

oo::define ::BaseAnimationInterfaceFactoryInterfaceComposite {
    method initDefaults_BaseAnimationInterfaceFactoryInterfaceComposite {} {
        my jset basicAnimationInterfaceFactoryInterfaceArray {}
    }
    method initFields_BaseAnimationInterfaceFactoryInterfaceComposite {} {
        
        return
    }
    
    constructor {basicAnimationInterfaceFactoryInterfaceArray} {
        my initDefaults_BaseAnimationInterfaceFactoryInterfaceComposite
        next
        my initFields_BaseAnimationInterfaceFactoryInterfaceComposite
        my jset basicAnimationInterfaceFactoryInterfaceArray $basicAnimationInterfaceFactoryInterfaceArray
    }
    

    method getInstance {instanceId} {
        return [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
    }
    

    method getBasicAnimationInterfaceFactoryInterfaceArray {} {
        return [my jget basicAnimationInterfaceFactoryInterfaceArray]
    }
    

    method setBasicAnimationInterfaceFactoryInterfaceArray {basicAnimationInterfaceFactoryInterfaceArray} {
        my jset basicAnimationInterfaceFactoryInterfaceArray $basicAnimationInterfaceFactoryInterfaceArray
    }
    

    method setInitialScale {scaleProperties} {
    }
}
jregisterclass {org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite} ::BaseAnimationInterfaceFactoryInterfaceComposite {::AnimationInterfaceFactoryInterface}

namespace eval ::BaseAnimationInterfaceFactoryInterfaceComposite {
}


