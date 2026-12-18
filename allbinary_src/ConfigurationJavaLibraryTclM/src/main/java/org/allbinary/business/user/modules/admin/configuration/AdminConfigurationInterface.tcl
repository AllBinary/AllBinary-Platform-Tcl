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
# package org.allbinary.business.user.modules.admin.configuration

if {[info object isa class ::AdminConfigurationInterface]} {
    oo::define ::AdminConfigurationInterface superclass ::JObject
} else {
oo::class create ::AdminConfigurationInterface {
    superclass ::JObject
}
}

oo::define ::AdminConfigurationInterface {
    method initDefaults_AdminConfigurationInterface {} {
    }
    method initFields_AdminConfigurationInterface {} {
        return
    }
    

    method write {} {
        ::error [jexception AbstractMethodError write]
    }
    

    method getContextConfigurationInterface {} {
        ::error [jexception AbstractMethodError getContextConfigurationInterface]
    }
    

    method setContextConfigurationInterface {contextConfigurationInterface} {
        ::error [jexception AbstractMethodError setContextConfigurationInterface]
    }
}
jregisterclass {org.allbinary.business.user.modules.admin.configuration.AdminConfigurationInterface} ::AdminConfigurationInterface

namespace eval ::AdminConfigurationInterface {
}


