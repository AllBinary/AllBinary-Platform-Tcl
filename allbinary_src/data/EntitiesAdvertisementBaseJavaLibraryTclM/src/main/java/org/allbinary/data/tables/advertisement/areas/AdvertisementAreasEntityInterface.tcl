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
# package org.allbinary.data.tables.advertisement.areas

if {[info object isa class ::AdvertisementAreasEntityInterface]} {
    oo::define ::AdvertisementAreasEntityInterface superclass ::JObject
} else {
oo::class create ::AdvertisementAreasEntityInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementAreasEntityInterface {
    method initDefaults_AdvertisementAreasEntityInterface {} {
    }
    method initFields_AdvertisementAreasEntityInterface {} {
        return
    }
    
    method get {args} {
        if {[llength $args] == 1} {
            lassign $args storeName
        ::error [jexception AbstractMethodError get]
            return
        }
        if {[llength $args] == 2} {
            lassign $args storeName advertisementAreaName
        ::error [jexception AbstractMethodError get]
            return
        }
        return [next {*}$args]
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
jregisterclass {org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityInterface} ::AdvertisementAreasEntityInterface {::BasicDataTableInterface}

namespace eval ::AdvertisementAreasEntityInterface {
}


