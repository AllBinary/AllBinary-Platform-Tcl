# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.data.tables.generator

if {[info object isa class ::IdGeneratorEntityInterface]} {
    oo::define ::IdGeneratorEntityInterface superclass ::JObject
} else {
oo::class create ::IdGeneratorEntityInterface {
    superclass ::JObject
}
}

oo::define ::IdGeneratorEntityInterface {
    method initDefaults_IdGeneratorEntityInterface {} {
    }
    method initFields_IdGeneratorEntityInterface {} {
        return
    }
    

    method get {name} {
        ::error [jexception AbstractMethodError get]
    }
    

    method deleteWhere {key value} {
        ::error [jexception AbstractMethodError deleteWhere]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.generator.IdGeneratorEntityInterface} ::IdGeneratorEntityInterface {::BasicDataTableInterface}

namespace eval ::IdGeneratorEntityInterface {
}


