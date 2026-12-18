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
# package views.generic.advertisement.area
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::AdvertisementAreaView]} {
    oo::define ::AdvertisementAreaView superclass ::HttpStoreComponentView
} else {
oo::class create ::AdvertisementAreaView {
    superclass ::HttpStoreComponentView
}
}

oo::define ::AdvertisementAreaView {
    method initDefaults_AdvertisementAreaView {} {
        my variable logUtil advertisementAreaName
        set logUtil {}
        set advertisementAreaName {}
    }
    method initFields_AdvertisementAreaView {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_AdvertisementAreaView
        next $transformInfoInterface
        my initFields_AdvertisementAreaView
        my jset advertisementAreaName [[my getPropertiesHashMap] get [[::AdvertisementAreaData::getInstance] jget NAME]]
    }
    

    method toXmlNode {document} {
        try {
            set advertisementAreasEntityInterface [::AdvertisementAreasEntityFactory::getInstance]
            set advertisementAreaInterface [$advertisementAreasEntityInterface get [[my getTransformInfoInterface] getStoreName] [my jget advertisementAreaName]]
            return {}
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget XSLLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "toXmlNode" $e
            }
            ::error $e
        }
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [self]
    }
    

    method view {} {
        try {
            my addDomNodeInterfaces
            return [my [jsupermethod [self class] view]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "view()" $e
            }
            ::error $e
        }
    }
}
jregisterclass {views.generic.advertisement.area.AdvertisementAreaView} ::AdvertisementAreaView {::DomNodeInterface}

namespace eval ::AdvertisementAreaView {
}


