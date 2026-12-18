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
# package org.osgi.framework

if {[info object isa class ::BaseServiceReference]} {
    oo::define ::BaseServiceReference superclass ::JObject
} else {
oo::class create ::BaseServiceReference {
    superclass ::JObject
}
}

oo::define ::BaseServiceReference {
    method initDefaults_BaseServiceReference {} {
    }
    method initFields_BaseServiceReference {} {
        return
    }

    constructor {} {
        next
    }
    

    method getProperty {key} {
        ::error [jexception RuntimeException {}]
    }
    

    method getPropertyKeys {} {
        ::error [jexception RuntimeException {}]
    }
    

    method compareTo {o} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.osgi.framework.BaseServiceReference} ::BaseServiceReference {::ServiceReference}

namespace eval ::BaseServiceReference {
}


