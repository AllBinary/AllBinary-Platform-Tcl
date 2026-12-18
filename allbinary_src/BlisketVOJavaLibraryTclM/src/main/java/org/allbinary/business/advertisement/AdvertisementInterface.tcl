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
# package org.allbinary.business.advertisement

if {[info object isa class ::AdvertisementInterface]} {
    oo::define ::AdvertisementInterface superclass ::JObject
} else {
oo::class create ::AdvertisementInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementInterface {
    method initDefaults_AdvertisementInterface {} {
    }
    method initFields_AdvertisementInterface {} {
        return
    }
    

    method getArtist {} {
        ::error [jexception AbstractMethodError getArtist]
    }
    

    method getArtistLink {} {
        ::error [jexception AbstractMethodError getArtistLink]
    }
    

    method getTitle {} {
        ::error [jexception AbstractMethodError getTitle]
    }
    

    method getDateAdded {} {
        ::error [jexception AbstractMethodError getDateAdded]
    }
    

    method getDirectory {} {
        ::error [jexception AbstractMethodError getDirectory]
    }
    

    method getFramedLink {} {
        ::error [jexception AbstractMethodError getFramedLink]
    }
    

    method getListPrice {} {
        ::error [jexception AbstractMethodError getListPrice]
    }
    

    method getOurPrice {} {
        ::error [jexception AbstractMethodError getOurPrice]
    }
    

    method getRank {} {
        ::error [jexception AbstractMethodError getRank]
    }
    

    method getImage {} {
        ::error [jexception AbstractMethodError getImage]
    }
    

    method getProduct {} {
        ::error [jexception AbstractMethodError getProduct]
    }
    

    method getThumbnail {} {
        ::error [jexception AbstractMethodError getThumbnail]
    }
    

    method getDisplayInBrowserContraintsInterface {} {
        ::error [jexception AbstractMethodError getDisplayInBrowserContraintsInterface]
    }
    

    method setArtist {artist} {
        ::error [jexception AbstractMethodError setArtist]
    }
    

    method setArtistLink {artistLink} {
        ::error [jexception AbstractMethodError setArtistLink]
    }
    

    method setTitle {title} {
        ::error [jexception AbstractMethodError setTitle]
    }
    

    method setDateAdded {dateAdded} {
        ::error [jexception AbstractMethodError setDateAdded]
    }
    

    method setDirectory {directory} {
        ::error [jexception AbstractMethodError setDirectory]
    }
    

    method setFramedLink {framedLink} {
        ::error [jexception AbstractMethodError setFramedLink]
    }
    

    method setRank {rank} {
        ::error [jexception AbstractMethodError setRank]
    }
    

    method setImage {AdvertisementImageInterface} {
        ::error [jexception AbstractMethodError setImage]
    }
    

    method setProduct {AdvertisementProductInterface} {
        ::error [jexception AbstractMethodError setProduct]
    }
    

    method setThumbnail {AdvertisementThumbnailInterface} {
        ::error [jexception AbstractMethodError setThumbnail]
    }
}
jregisterclass {org.allbinary.business.advertisement.AdvertisementInterface} ::AdvertisementInterface

namespace eval ::AdvertisementInterface {
}


