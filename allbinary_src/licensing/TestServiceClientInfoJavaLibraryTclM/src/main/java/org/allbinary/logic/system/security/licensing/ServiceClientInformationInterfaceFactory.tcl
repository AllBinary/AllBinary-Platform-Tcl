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

if {[info object isa class ::ServiceClientInformationInterfaceFactory]} {
    oo::define ::ServiceClientInformationInterfaceFactory superclass ::JObject
} else {
oo::class create ::ServiceClientInformationInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::ServiceClientInformationInterfaceFactory {
    method initDefaults_ServiceClientInformationInterfaceFactory {} {
    }
    method initFields_ServiceClientInformationInterfaceFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory} ::ServiceClientInformationInterfaceFactory

namespace eval ::ServiceClientInformationInterfaceFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TestClientInformation new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ServiceClientInformationInterfaceFactory::staticGet_instance]
    }
}


