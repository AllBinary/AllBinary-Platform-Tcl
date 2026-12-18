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
# package org.allbinary.business.advertisement.search.category

if {[info object isa class ::AdvertisementCategoryInterface]} {
    oo::define ::AdvertisementCategoryInterface superclass ::JObject
} else {
oo::class create ::AdvertisementCategoryInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementCategoryInterface {
    method initDefaults_AdvertisementCategoryInterface {} {
    }
    method initFields_AdvertisementCategoryInterface {} {
        return
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
}
jregisterclass {org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface} ::AdvertisementCategoryInterface

namespace eval ::AdvertisementCategoryInterface {
}


