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
# package org.allbinary.animation.resource

if {[info object isa class ::FeatureResourceAnimationInterfaceFactoryInterface]} {
    oo::define ::FeatureResourceAnimationInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::FeatureResourceAnimationInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::FeatureResourceAnimationInterfaceFactoryInterface {
    method initDefaults_FeatureResourceAnimationInterfaceFactoryInterface {} {
    }
    method initFields_FeatureResourceAnimationInterfaceFactoryInterface {} {
        return
    }
    

    method getHashtable {} {
        ::error [jexception AbstractMethodError getHashtable]
    }
}
jregisterclass {org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface} ::FeatureResourceAnimationInterfaceFactoryInterface {::ResourceAnimationInterfaceFactoryInterface ::RectangleResourceFactoryInterface ::GameFeatureControlledInterface}

namespace eval ::FeatureResourceAnimationInterfaceFactoryInterface {
}


