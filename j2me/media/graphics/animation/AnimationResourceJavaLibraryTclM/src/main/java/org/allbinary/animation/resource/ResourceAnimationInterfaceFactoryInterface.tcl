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

if {[info object isa class ::ResourceAnimationInterfaceFactoryInterface]} {
    oo::define ::ResourceAnimationInterfaceFactoryInterface superclass ::JObject
} else {
oo::class create ::ResourceAnimationInterfaceFactoryInterface {
    superclass ::JObject
}
}

oo::define ::ResourceAnimationInterfaceFactoryInterface {
    method initDefaults_ResourceAnimationInterfaceFactoryInterface {} {
    }
    method initFields_ResourceAnimationInterfaceFactoryInterface {} {
        return
    }
    

    method getBasicAnimationInterfaceFactoryInstance {resource} {
        ::error [jexception AbstractMethodError getBasicAnimationInterfaceFactoryInstance]
    }
}
jregisterclass {org.allbinary.animation.resource.ResourceAnimationInterfaceFactoryInterface} ::ResourceAnimationInterfaceFactoryInterface

namespace eval ::ResourceAnimationInterfaceFactoryInterface {
}


