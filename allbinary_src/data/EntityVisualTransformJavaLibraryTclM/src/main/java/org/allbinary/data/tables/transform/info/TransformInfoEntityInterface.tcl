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
# package org.allbinary.data.tables.transform.info

if {[info object isa class ::TransformInfoEntityInterface]} {
    oo::define ::TransformInfoEntityInterface superclass ::JObject
} else {
oo::class create ::TransformInfoEntityInterface {
    superclass ::JObject
}
}

oo::define ::TransformInfoEntityInterface {
    method initDefaults_TransformInfoEntityInterface {} {
    }
    method initFields_TransformInfoEntityInterface {} {
        return
    }
    
    method get {args} {
        if {[llength $args] == 3} {
            lassign $args name propertiesHashMap pageContext
        ::error [jexception AbstractMethodError get]
            return
        }
        return [next {*}$args]
    }
    

    method getObjectConfigs {storeName} {
        ::error [jexception AbstractMethodError getObjectConfigs]
    }
    

    method getNames {storeName} {
        ::error [jexception AbstractMethodError getNames]
    }
    

    method delete {name} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.transform.info.TransformInfoEntityInterface} ::TransformInfoEntityInterface {::BasicDataTableInterface}

namespace eval ::TransformInfoEntityInterface {
}


