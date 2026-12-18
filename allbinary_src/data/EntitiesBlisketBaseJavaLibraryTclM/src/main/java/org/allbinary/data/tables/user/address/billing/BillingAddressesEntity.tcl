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
# package org.allbinary.data.tables.user.address.billing
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::StreetAddressesEntity}

if {[info object isa class ::BillingAddressesEntity]} {
    oo::define ::BillingAddressesEntity superclass ::StreetAddressesEntity
} else {
oo::class create ::BillingAddressesEntity {
    superclass ::StreetAddressesEntity
}
}

oo::define ::BillingAddressesEntity {
    method initDefaults_BillingAddressesEntity {} {
        my variable TABLENAME
        set TABLENAME {}
    }
    method initFields_BillingAddressesEntity {} {
        my jset TABLENAME "billing"
        return
    }
    
    constructor {userName} {
        my initDefaults_BillingAddressesEntity
        next $userName
        my initFields_BillingAddressesEntity
        my setTableName [my jget TABLENAME]
    }
}
jregisterclass {org.allbinary.data.tables.user.address.billing.BillingAddressesEntity} ::BillingAddressesEntity

namespace eval ::BillingAddressesEntity {
}


