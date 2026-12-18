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
# package views.admin.storefront.statistics
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HttpStoreComponentView}

if {[info object isa class ::StoreFrontStatisticsComponent]} {
    oo::define ::StoreFrontStatisticsComponent superclass ::HttpStoreComponentView
} else {
oo::class create ::StoreFrontStatisticsComponent {
    superclass ::HttpStoreComponentView
}
}

oo::define ::StoreFrontStatisticsComponent {
    method initDefaults_StoreFrontStatisticsComponent {} {
        my variable logUtil newStoreFrontInterface domNodeInterface
        set logUtil {}
        set newStoreFrontInterface {}
        set domNodeInterface {}
    }
    method initFields_StoreFrontStatisticsComponent {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_StoreFrontStatisticsComponent
        next $transformInfoInterface
        my initFields_StoreFrontStatisticsComponent
        my jset newStoreFrontInterface [::StoreFrontFactory::getInstance [$transformInfoInterface getStoreName]]
        my jset domNodeInterface [::RealTimeStoreFrontStatisticsView new [::RealTimeStoreFrontStatistics new [my jget newStoreFrontInterface]] [[my getWeblisketSession] getRole]]
    }
    

    method addDomNodeInterfaces {} {
        my addDomNodeInterface [my jget domNodeInterface]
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
jregisterclass {views.admin.storefront.statistics.StoreFrontStatisticsComponent} ::StoreFrontStatisticsComponent

namespace eval ::StoreFrontStatisticsComponent {
}


