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
# package org.allbinary.data.tables.user.address

if {[info object isa class ::StreetAddressesEntityInterface]} {
    oo::define ::StreetAddressesEntityInterface superclass ::JObject
} else {
oo::class create ::StreetAddressesEntityInterface {
    superclass ::JObject
}
}

oo::define ::StreetAddressesEntityInterface {
    method initDefaults_StreetAddressesEntityInterface {} {
    }
    method initFields_StreetAddressesEntityInterface {} {
        return
    }
    

    method remove {index} {
        ::error [jexception AbstractMethodError remove]
    }
    

    method add {address} {
        ::error [jexception AbstractMethodError add]
    }
    

    method update {address} {
        ::error [jexception AbstractMethodError update]
    }
    

    method getLastId {} {
        ::error [jexception AbstractMethodError getLastId]
    }
    

    method getDefault {} {
        ::error [jexception AbstractMethodError getDefault]
    }
    

    method setDefault {value} {
        ::error [jexception AbstractMethodError setDefault]
    }
}
jregisterclass {org.allbinary.data.tables.user.address.StreetAddressesEntityInterface} ::StreetAddressesEntityInterface {::BasicDataTableInterface}

namespace eval ::StreetAddressesEntityInterface {
}


