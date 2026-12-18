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

if {[info object isa class ::NullServiceReference]} {
    oo::define ::NullServiceReference superclass ::JObject
} else {
oo::class create ::NullServiceReference {
    superclass ::JObject
}
}

oo::define ::NullServiceReference {
    method initDefaults_NullServiceReference {} {
    }
    method initFields_NullServiceReference {} {
        return
    }

    constructor {} {
        next
    }
    

    method getProperty {key} {
        return [[::NullUtil::getInstance] jget NULL_OBJECT]
    }
    

    method getPropertyKeys {} {
        return [[::StringUtil::getInstance] getArrayInstance]
    }
    

    method compareTo {o} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.osgi.framework.NullServiceReference} ::NullServiceReference

namespace eval ::NullServiceReference {
}


