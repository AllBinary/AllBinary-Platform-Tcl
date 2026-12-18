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
# package org.allbinary.data.tables.context.module.storefronts

if {[info object isa class ::StoreFrontsEntityInterface]} {
    oo::define ::StoreFrontsEntityInterface superclass ::JObject
} else {
oo::class create ::StoreFrontsEntityInterface {
    superclass ::JObject
}
}

oo::define ::StoreFrontsEntityInterface {
    method initDefaults_StoreFrontsEntityInterface {} {
    }
    method initFields_StoreFrontsEntityInterface {} {
        return
    }
    

    method getStoreFrontInterface {name} {
        ::error [jexception AbstractMethodError getStoreFrontInterface]
    }
    

    method getStoreFrontNames {} {
        ::error [jexception AbstractMethodError getStoreFrontNames]
    }
    

    method delete {value} {
        ::error [jexception AbstractMethodError delete]
    }
    

    method insert {values} {
        ::error [jexception AbstractMethodError insert]
    }
    

    method update {updatedValues} {
        ::error [jexception AbstractMethodError update]
    }
}
jregisterclass {org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityInterface} ::StoreFrontsEntityInterface {::BasicDataTableInterface}

namespace eval ::StoreFrontsEntityInterface {
}


