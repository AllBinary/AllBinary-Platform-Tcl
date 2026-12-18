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
# package org.allbinary.business.advertisement.thumbnail

if {[info object isa class ::AdvertisementThumbnail]} {
    oo::define ::AdvertisementThumbnail superclass ::JObject
} else {
oo::class create ::AdvertisementThumbnail {
    superclass ::JObject
}
}

oo::define ::AdvertisementThumbnail {
    method initDefaults_AdvertisementThumbnail {} {
        my variable imageFileName imageUrl constraint
        set imageFileName {}
        set imageUrl {}
        set constraint {}
    }
    method initFields_AdvertisementThumbnail {} {
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_AdvertisementThumbnail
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
jregisterclass {org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnail} ::AdvertisementThumbnail {::AdvertisementThumbnailInterface}

namespace eval ::AdvertisementThumbnail {
}


