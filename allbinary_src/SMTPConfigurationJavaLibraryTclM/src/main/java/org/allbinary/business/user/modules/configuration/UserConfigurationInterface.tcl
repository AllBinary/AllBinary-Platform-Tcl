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
# package org.allbinary.business.user.modules.configuration

if {[info object isa class ::UserConfigurationInterface]} {
    oo::define ::UserConfigurationInterface superclass ::JObject
} else {
oo::class create ::UserConfigurationInterface {
    superclass ::JObject
}
}

oo::define ::UserConfigurationInterface {
    method initDefaults_UserConfigurationInterface {} {
    }
    method initFields_UserConfigurationInterface {} {
        return
    }
    

    method getUserEmailConfigurationInterface {} {
        ::error [jexception AbstractMethodError getUserEmailConfigurationInterface]
    }
    

    method setUserEmailConfigurationInterface {userEmailConfigurationInterface} {
        ::error [jexception AbstractMethodError setUserEmailConfigurationInterface]
    }
    

    method getTimeCreated {} {
        ::error [jexception AbstractMethodError getTimeCreated]
    }
    

    method getTimeLastModified {} {
        ::error [jexception AbstractMethodError getTimeLastModified]
    }
    

    method setTimeCreated {timeCreated} {
        ::error [jexception AbstractMethodError setTimeCreated]
    }
    

    method setTimeLastModified {timeLastModified} {
        ::error [jexception AbstractMethodError setTimeLastModified]
    }
}
jregisterclass {org.allbinary.business.user.modules.configuration.UserConfigurationInterface} ::UserConfigurationInterface

namespace eval ::UserConfigurationInterface {
}


