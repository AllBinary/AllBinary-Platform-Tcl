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

if {[info object isa class ::BasicAdvertisementCategory]} {
    oo::define ::BasicAdvertisementCategory superclass ::JObject
} else {
oo::class create ::BasicAdvertisementCategory {
    superclass ::JObject
}
}

oo::define ::BasicAdvertisementCategory {
    method initDefaults_BasicAdvertisementCategory {} {
        my variable categoryId
        set categoryId {}
    }
    method initFields_BasicAdvertisementCategory {} {
        
        return
    }
    
    constructor {categoryId} {
        my initDefaults_BasicAdvertisementCategory
        next
        my jset categoryId $categoryId
    }
    

    method toString {} {
        return [my jget categoryId]
    }
}
jregisterclass {org.allbinary.business.advertisement.search.category.BasicAdvertisementCategory} ::BasicAdvertisementCategory {::AdvertisementCategoryInterface}

namespace eval ::BasicAdvertisementCategory {
}


