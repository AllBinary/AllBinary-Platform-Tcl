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
# package org.allbinary.logic.system.security.licensing

if {[info object isa class ::AbeClientInformationInterface]} {
    oo::define ::AbeClientInformationInterface superclass ::JObject
} else {
oo::class create ::AbeClientInformationInterface {
    superclass ::JObject
}
}

oo::define ::AbeClientInformationInterface {
    method initDefaults_AbeClientInformationInterface {} {
    }
    method initFields_AbeClientInformationInterface {} {
        return
    }
    

    method init {} {
        ::error [jexception AbstractMethodError init]
    }
    

    method getOperatingSystemInterface {} {
        ::error [jexception AbstractMethodError getOperatingSystemInterface]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getSpecialName {} {
        ::error [jexception AbstractMethodError getSpecialName]
    }
    

    method getVersion {} {
        ::error [jexception AbstractMethodError getVersion]
    }
    

    method getLicenseId {} {
        ::error [jexception AbstractMethodError getLicenseId]
    }
    

    method getLicenseServers {} {
        ::error [jexception AbstractMethodError getLicenseServers]
    }
    

    method getLicenseServer {index} {
        ::error [jexception AbstractMethodError getLicenseServer]
    }
    

    method getNumberOfLicenseServers {} {
        ::error [jexception AbstractMethodError getNumberOfLicenseServers]
    }
    

    method toHashtable {} {
        ::error [jexception AbstractMethodError toHashtable]
    }
    

    method isSameId {alicenseId} {
        ::error [jexception AbstractMethodError isSameId]
    }
    

    method isLargerOrDifferentServerList {vector} {
        ::error [jexception AbstractMethodError isLargerOrDifferentServerList]
    }
    

    method isHardSale {} {
        ::error [jexception AbstractMethodError isHardSale]
    }
    

    method toShortString {} {
        ::error [jexception AbstractMethodError toShortString]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.AbeClientInformationInterface} ::AbeClientInformationInterface

namespace eval ::AbeClientInformationInterface {
}


