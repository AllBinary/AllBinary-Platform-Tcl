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
# package org.allbinary.logic.communication.smtp.configuration.user

if {[info object isa class ::UserEmailConfigurationInterface]} {
    oo::define ::UserEmailConfigurationInterface superclass ::JObject
} else {
oo::class create ::UserEmailConfigurationInterface {
    superclass ::JObject
}
}

oo::define ::UserEmailConfigurationInterface {
    method initDefaults_UserEmailConfigurationInterface {} {
    }
    method initFields_UserEmailConfigurationInterface {} {
        return
    }
    

    method getUserEmailEventsConfigurationInterface {} {
        ::error [jexception AbstractMethodError getUserEmailEventsConfigurationInterface]
    }
    

    method setUserEmailEventsConfigurationInterface {emailEventsConfigurationInterface} {
        ::error [jexception AbstractMethodError setUserEmailEventsConfigurationInterface]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface} ::UserEmailConfigurationInterface

namespace eval ::UserEmailConfigurationInterface {
}


