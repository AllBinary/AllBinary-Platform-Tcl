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
# package org.allbinary.logic.system.os.solaris
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GenericOperatingSystem}

if {[info object isa class ::SolarisOS]} {
    oo::define ::SolarisOS superclass ::GenericOperatingSystem
} else {
oo::class create ::SolarisOS {
    superclass ::GenericOperatingSystem
}
}

oo::define ::SolarisOS {
    method initDefaults_SolarisOS {} {
    }
    method initFields_SolarisOS {} {
        return
    }
    
    constructor {} {
        my initDefaults_SolarisOS
        next
        my initFields_SolarisOS
        my jset scalable true
    }
    

    method isAutoHide {} {
        return true
    }
}
jregisterclass {org.allbinary.logic.system.os.solaris.SolarisOS} ::SolarisOS

namespace eval ::SolarisOS {
}


