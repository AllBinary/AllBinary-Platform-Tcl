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
# package org.allbinary.input.automation.module.generic.configuration

if {[info object isa class ::GenericModuleConfigurationInterface]} {
    oo::define ::GenericModuleConfigurationInterface superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationInterface {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationInterface {
    method initDefaults_GenericModuleConfigurationInterface {} {
    }
    method initFields_GenericModuleConfigurationInterface {} {
        return
    }
    

    method getSelectedGenericProfile {} {
        ::error [jexception AbstractMethodError getSelectedGenericProfile]
    }
    

    method setSelectedGenericProfile {selectedGenericProfile} {
        ::error [jexception AbstractMethodError setSelectedGenericProfile]
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationInterface} ::GenericModuleConfigurationInterface

namespace eval ::GenericModuleConfigurationInterface {
}


