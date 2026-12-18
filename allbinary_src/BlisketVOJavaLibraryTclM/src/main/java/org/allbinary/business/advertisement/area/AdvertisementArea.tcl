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
# package org.allbinary.business.advertisement.area

if {[info object isa class ::AdvertisementArea]} {
    oo::define ::AdvertisementArea superclass ::JObject
} else {
oo::class create ::AdvertisementArea {
    superclass ::JObject
}
}

oo::define ::AdvertisementArea {
    method initDefaults_AdvertisementArea {} {
        my variable name storeName description advertisementAreaConstraintsInterface campaign
        set name {}
        set storeName {}
        set description {}
        set advertisementAreaConstraintsInterface {}
        set campaign {}
    }
    method initFields_AdvertisementArea {} {
        
        
        
        
        
        return
    }
    
    constructor {hashMap} {
        my initDefaults_AdvertisementArea
        next
        my jset name [$hashMap get [[::AdvertisementAreaData::getInstance] jget NAME]]
        my jset storeName [$hashMap get [[::StoreFrontData::getInstance] jget NAME]]
        my jset description [$hashMap get [[::AdvertisementAreaData::getInstance] jget DESCRIPTION]]
        set constraintsDomString [$hashMap get [[::AdvertisementAreaData::getInstance] jget CONSTRAINTS]]
        set document [::DomDocumentHelper::create $constraintsDomString]
        my jset advertisementAreaConstraintsInterface [::AdvertisementAreaConstraints new $document]
        my jset campaign [$hashMap get [[::AdvertisementCampaignData::getInstance] jget NAME]]
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getStoreName {} {
        return [my jget storeName]
    }
    

    method getDescription {} {
        return [my jget description]
    }
    

    method getConstraints {} {
        return [my jget advertisementAreaConstraintsInterface]
    }
    

    method getCampaign {} {
        return [my jget campaign]
    }
    

    method setName {name} {
        my jset name $name
    }
    

    method setStoreName {storeName} {
        my jset storeName $storeName
    }
    

    method setDescription {description} {
        my jset description $description
    }
    

    method setConstraints {advertisementConstraintsInterface} {
        my variable advertisementAreaConstraintsInterface
        my jset advertisementAreaConstraintsInterface $advertisementAreaConstraintsInterface
    }
    

    method setCampaign {campaign} {
        my jset campaign $campaign
    }
}
jregisterclass {org.allbinary.business.advertisement.area.AdvertisementArea} ::AdvertisementArea {::AdvertisementAreaInterface}

namespace eval ::AdvertisementArea {
}


