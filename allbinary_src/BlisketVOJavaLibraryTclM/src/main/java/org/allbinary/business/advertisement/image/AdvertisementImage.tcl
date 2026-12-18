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
# package org.allbinary.business.advertisement.image

if {[info object isa class ::AdvertisementImage]} {
    oo::define ::AdvertisementImage superclass ::JObject
} else {
oo::class create ::AdvertisementImage {
    superclass ::JObject
}
}

oo::define ::AdvertisementImage {
    method initDefaults_AdvertisementImage {} {
        my variable imageFileName imageUrl constraint
        set imageFileName {}
        set imageUrl {}
        set constraint {}
    }
    method initFields_AdvertisementImage {} {
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_AdvertisementImage
        next
    }
    

    method getFileName {} {
        return [my jget imageFileName]
    }
    

    method getUrl {} {
        return [my jget imageUrl]
    }
    

    method getTwoDimensionalConstraint {} {
        return [my jget constraint]
    }
}
jregisterclass {org.allbinary.business.advertisement.image.AdvertisementImage} ::AdvertisementImage {::AdvertisementImageInterface}

namespace eval ::AdvertisementImage {
}


