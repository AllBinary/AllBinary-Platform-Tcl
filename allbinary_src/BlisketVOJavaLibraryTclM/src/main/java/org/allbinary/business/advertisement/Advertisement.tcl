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

if {[info object isa class ::Advertisement]} {
    oo::define ::Advertisement superclass ::JObject
} else {
oo::class create ::Advertisement {
    superclass ::JObject
}
}

oo::define ::Advertisement {
    method initDefaults_Advertisement {} {
        my variable artist artistLink title dateAdded directory framedLink rank listPrice ourPrice image product thumbnail displayInBrowserContraintsInterface
        set artist {}
        set artistLink {}
        set title {}
        set dateAdded {}
        set directory {}
        set framedLink {}
        set rank 0
        set listPrice {}
        set ourPrice {}
        set image {}
        set product {}
        set thumbnail {}
        set displayInBrowserContraintsInterface {}
    }
    method initFields_Advertisement {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_Advertisement
        next
        my jset displayInBrowserContraintsInterface {}
    }
    

    method getArtist {} {
        return [my jget artist]
    }
    

    method setArtist {artist} {
        my jset artist $artist
    }
    

    method getArtistLink {} {
        return [my jget artistLink]
    }
    

    method setArtistLink {artistLink} {
        my jset artistLink $artistLink
    }
    

    method getTitle {} {
        return [my jget title]
    }
    

    method setTitle {title} {
        my jset title $title
    }
    

    method getDateAdded {} {
        return [my jget dateAdded]
    }
    

    method setDateAdded {dateAdded} {
        my jset dateAdded $dateAdded
    }
    

    method getDirectory {} {
        return [my jget directory]
    }
    

    method setDirectory {directory} {
        my jset directory $directory
    }
    

    method getFramedLink {} {
        return [my jget framedLink]
    }
    

    method setFramedLink {framedLink} {
        my jset framedLink $framedLink
    }
    

    method getListPrice {} {
        return [my jget listPrice]
    }
    

    method setListPrice {listPrice} {
        my jset listPrice $listPrice
    }
    

    method getOurPrice {} {
        return [my jget ourPrice]
    }
    

    method setOurPrice {ourPrice} {
        my jset ourPrice $ourPrice
    }
    

    method getRank {} {
        return [my jget rank]
    }
    

    method setRank {rank} {
        my jset rank $rank
    }
    

    method getImage {} {
        return [my jget image]
    }
    

    method setImage {image} {
        my jset image $image
    }
    

    method getProduct {} {
        return [my jget product]
    }
    

    method setProduct {product} {
        my jset product $product
    }
    

    method getThumbnail {} {
        return [my jget thumbnail]
    }
    

    method setThumbnail {thumbnail} {
        my jset thumbnail $thumbnail
    }
    

    method getDisplayInBrowserContraintsInterface {} {
        return [my jget displayInBrowserContraintsInterface]
    }
}
jregisterclass {org.allbinary.business.advertisement.Advertisement} ::Advertisement {::AdvertisementInterface}

namespace eval ::Advertisement {
}


