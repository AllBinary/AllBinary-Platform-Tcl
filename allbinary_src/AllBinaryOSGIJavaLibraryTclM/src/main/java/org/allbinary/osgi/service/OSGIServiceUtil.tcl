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
# package org.allbinary.osgi.service

if {[info object isa class ::OSGIServiceUtil]} {
    oo::define ::OSGIServiceUtil superclass ::JObject
} else {
oo::class create ::OSGIServiceUtil {
    superclass ::JObject
}
}

oo::define ::OSGIServiceUtil {
    method initDefaults_OSGIServiceUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_OSGIServiceUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_OSGIServiceUtil
        next
        my initFields_OSGIServiceUtil
    }
    

    method getServicesObjectVector {bundleContext serviceReferences} {
        set vector [::BasicArrayListD new]
        if {[expr {$serviceReferences ne {}}]} {
            set size [$serviceReferences length]
            [my jget logUtil] putF [string cat "Service References: " [jstr $size]] [self] "getServicesObjectVector"
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set serviceReference [$serviceReferences get $index]
                if {[expr {$serviceReference ne {}}]} {
                    set osgiServiceInterface [$bundleContext getService $serviceReference]
                    if {[expr {$osgiServiceInterface eq {}}]} {
                        ::error [jexception Exception "No Service For Reference"]
                    }
                    $vector add $osgiServiceInterface
                }
            }
        }
        return $vector
    }
}
jregisterclass {org.allbinary.osgi.service.OSGIServiceUtil} ::OSGIServiceUtil

namespace eval ::OSGIServiceUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OSGIServiceUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::OSGIServiceUtil::staticGet_instance]
    }
}


