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
# package org.allbinary.data.tables.user.address.shipping
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StreetAddressesEntity}

if {[info object isa class ::ShippingAddressesEntity]} {
    oo::define ::ShippingAddressesEntity superclass ::StreetAddressesEntity
} else {
oo::class create ::ShippingAddressesEntity {
    superclass ::StreetAddressesEntity
}
}

oo::define ::ShippingAddressesEntity {
    method initDefaults_ShippingAddressesEntity {} {
        my variable TABLENAME
        set TABLENAME {}
    }
    method initFields_ShippingAddressesEntity {} {
        my jset TABLENAME "shipping"
        return
    }
    
    constructor {userName} {
        my initDefaults_ShippingAddressesEntity
        next $userName
        my initFields_ShippingAddressesEntity
        my setTableName [my jget TABLENAME]
    }
}
jregisterclass {org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity} ::ShippingAddressesEntity

namespace eval ::ShippingAddressesEntity {
}


