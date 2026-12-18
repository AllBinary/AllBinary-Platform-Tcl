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
# package org.allbinary.osgi

if {[info object isa class ::OSGIActivatorUtil]} {
    oo::define ::OSGIActivatorUtil superclass ::JObject
} else {
oo::class create ::OSGIActivatorUtil {
    superclass ::JObject
}
}

oo::define ::OSGIActivatorUtil {
    method initDefaults_OSGIActivatorUtil {} {
    }
    method initFields_OSGIActivatorUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.osgi.OSGIActivatorUtil} ::OSGIActivatorUtil

namespace eval ::OSGIActivatorUtil {
    proc registerAsService {args} {
        if {[llength $args] == 3} {return [registerAsService_overload0 {*}$args]}
        if {[llength $args] == 4} {return [registerAsService_overload1 {*}$args]}
        if {[llength $args] ni {3 4}} {::error [jexception NoSuchMethodError "registerAsService with [llength $args] arguments"]}
        ::error "No matching overload for registerAsService"
    }
    proc registerAsService_overload0 {bundleContext anyType serviceName} {
        ::OSGIActivatorUtil::registerAsService $bundleContext $anyType $serviceName [[::StdUtil::getInstance] createHashtable]
    }
    proc registerAsService_overload1 {bundleContext anyType serviceName properties} {
        set serviceRegistration [$bundleContext registerService $serviceName $anyType $properties]
        set serviceReference [$serviceRegistration getReference]
        set serviceReference [$bundleContext getServiceReference $serviceName]
        if {[expr {$serviceReference eq [[::NullServiceReferenceFactory::getInstance] jget NULL_SERVICE_REFERENCE]}]} {
            ::error [jexception Exception "No Such Service Reference"]
        }
    }
}


