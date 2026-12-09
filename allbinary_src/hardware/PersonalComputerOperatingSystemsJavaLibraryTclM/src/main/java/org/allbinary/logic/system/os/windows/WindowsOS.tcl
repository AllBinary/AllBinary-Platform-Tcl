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
# package org.allbinary.logic.system.os.windows
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GenericOperatingSystem}

if {[info object isa class ::WindowsOS]} {
    oo::define ::WindowsOS superclass ::GenericOperatingSystem
} else {
oo::class create ::WindowsOS {
    superclass ::GenericOperatingSystem
}
}

oo::define ::WindowsOS {
    method initDefaults_WindowsOS {} {
    }
    method initFields_WindowsOS {} {
        return
    }
    
    constructor {} {
        my initDefaults_WindowsOS
        next
        my initFields_WindowsOS
        my jset scalable true
    }
    

    method isAutoHide {} {
        return true
    }
}
jregisterclass {org.allbinary.logic.system.os.windows.WindowsOS} ::WindowsOS

namespace eval ::WindowsOS {
}


