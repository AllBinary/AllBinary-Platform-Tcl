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
# package org.allbinary.data.tables

if {[info object isa class ::TableMappingInterface]} {
    oo::define ::TableMappingInterface superclass ::JObject
} else {
oo::class create ::TableMappingInterface {
    superclass ::JObject
}
}

oo::define ::TableMappingInterface {
    method initDefaults_TableMappingInterface {} {
    }
    method initFields_TableMappingInterface {} {
        return
    }
    

    method getKey {} {
        ::error [jexception AbstractMethodError getKey]
    }
    

    method toVector {} {
        ::error [jexception AbstractMethodError toVector]
    }
    

    method toHashMap {} {
        ::error [jexception AbstractMethodError toHashMap]
    }
}
jregisterclass {org.allbinary.data.tables.TableMappingInterface} ::TableMappingInterface

namespace eval ::TableMappingInterface {
}


