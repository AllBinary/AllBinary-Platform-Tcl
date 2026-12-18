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
# package org.allbinary.business.user.role

if {[info object isa class ::UserRole]} {
    oo::define ::UserRole superclass ::JObject
} else {
oo::class create ::UserRole {
    superclass ::JObject
}
}

oo::define ::UserRole {
    method initDefaults_UserRole {} {
        my variable basicUserRole userFactoryInterface
        set basicUserRole {}
        set userFactoryInterface {}
    }
    method initFields_UserRole {} {
        
        
        return
    }
    
    constructor {aBasicUserRole aUserFactoryInterface} {
        my initDefaults_UserRole
        next
        my jset basicUserRole $aBasicUserRole
        my jset userFactoryInterface $aUserFactoryInterface
    }
    

    method toString {} {
        return [jstr [my jget basicUserRole]]
    }
    

    method getBasicUserRole {} {
        return [my jget basicUserRole]
    }
    

    method getUserFactory {} {
        return [my jget userFactoryInterface]
    }
    

    method getSessionTimeout {} {
        return [[my jget basicUserRole] getSessionTimeout]
    }
    

    method getSessionInactivityTimeout {} {
        return [[my jget basicUserRole] getSessionInactivityTimeout]
    }
}
jregisterclass {org.allbinary.business.user.role.UserRole} ::UserRole {::Serializable}

namespace eval ::UserRole {
}


