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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TagHelper}

if {[info object isa class ::StoreFrontHelper]} {
    oo::define ::StoreFrontHelper superclass ::TagHelper
} else {
oo::class create ::StoreFrontHelper {
    superclass ::TagHelper
}
}

oo::define ::StoreFrontHelper {
    method initDefaults_StoreFrontHelper {} {
        my variable storeFrontInterface currentLocation currentHomeLocation
        set storeFrontInterface {}
        set currentLocation {}
        set currentHomeLocation {}
    }
    method initFields_StoreFrontHelper {} {
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_StoreFrontHelper
        next
        set storeName [$hashMap get [[::StoreFrontData::getInstance] jget NAME]]
        if {[expr {$storeName ne {}}]} {
            my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
            my jset currentLocation [[::Replace new [[::CommonSeps::getInstance] jget SPACE] "%20"] all [string cat [[my jget storeFrontInterface] getCurrentHostName] [[my jget storeFrontInterface] getCurrentHostNamePath]]]
            my jset currentHomeLocation [[::Replace new [[::CommonSeps::getInstance] jget SPACE] "%20"] all [string cat [[my jget storeFrontInterface] getCurrentHomeHostName] [[my jget storeFrontInterface] getCurrentHomeHostNamePath]]]
        } else {
            set stringUtil [::StringUtil::getInstance]
            my jset storeFrontInterface [::StoreFront new]
            my jset currentLocation [$stringUtil jget EMPTY_STRING]
            my jset currentHomeLocation [$stringUtil jget EMPTY_STRING]
        }
    }
    

    method getCurrentLocation {} {
        return [my jget currentLocation]
    }
    

    method getCurrentHomeLocation {} {
        return [my jget currentHomeLocation]
    }
}
jregisterclass {admin.taghelpers.StoreFrontHelper} ::StoreFrontHelper

namespace eval ::StoreFrontHelper {
}


