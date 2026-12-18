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
# package org.allbinary.business.advertisement.product

if {[info object isa class ::AdvertisementProduct]} {
    oo::define ::AdvertisementProduct superclass ::JObject
} else {
oo::class create ::AdvertisementProduct {
    superclass ::JObject
}
}

oo::define ::AdvertisementProduct {
    method initDefaults_AdvertisementProduct {} {
        my variable type link number constraint
        set type {}
        set link {}
        set number 0
        set constraint {}
    }
    method initFields_AdvertisementProduct {} {
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_AdvertisementProduct
        next
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method getLink {} {
        return [my jget link]
    }
    

    method getNumber {} {
        return [my jget number]
    }
    

    method getTwoDimensionalConstraint {} {
        return [my jget constraint]
    }
}
jregisterclass {org.allbinary.business.advertisement.product.AdvertisementProduct} ::AdvertisementProduct {::AdvertisementProductInterface}

namespace eval ::AdvertisementProduct {
}


