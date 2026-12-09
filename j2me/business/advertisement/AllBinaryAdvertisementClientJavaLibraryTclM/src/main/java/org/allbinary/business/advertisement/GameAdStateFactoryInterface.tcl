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
# package org.allbinary.business.advertisement

if {[info object isa class ::GameAdStateFactoryInterface]} {
    oo::define ::GameAdStateFactoryInterface superclass ::JObject
} else {
oo::class create ::GameAdStateFactoryInterface {
    superclass ::JObject
}
}

oo::define ::GameAdStateFactoryInterface {
    method initDefaults_GameAdStateFactoryInterface {} {
    }
    method initFields_GameAdStateFactoryInterface {} {
        return
    }
    

    method getInstanceForApp {softwareInformation} {
        ::error [jexception AbstractMethodError getInstanceForApp]
    }
}
jregisterclass {org.allbinary.business.advertisement.GameAdStateFactoryInterface} ::GameAdStateFactoryInterface

namespace eval ::GameAdStateFactoryInterface {
}


