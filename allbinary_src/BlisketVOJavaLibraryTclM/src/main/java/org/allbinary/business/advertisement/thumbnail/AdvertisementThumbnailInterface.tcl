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

if {[info object isa class ::AdvertisementThumbnailInterface]} {
    oo::define ::AdvertisementThumbnailInterface superclass ::JObject
} else {
oo::class create ::AdvertisementThumbnailInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementThumbnailInterface {
    method initDefaults_AdvertisementThumbnailInterface {} {
    }
    method initFields_AdvertisementThumbnailInterface {} {
        return
    }
}
jregisterclass {org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface} ::AdvertisementThumbnailInterface {::AdvertisementImageInterface}

namespace eval ::AdvertisementThumbnailInterface {
}


