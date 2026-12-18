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

if {[info object isa class ::OSGIServiceVisitorInterface]} {
    oo::define ::OSGIServiceVisitorInterface superclass ::JObject
} else {
oo::class create ::OSGIServiceVisitorInterface {
    superclass ::JObject
}
}

oo::define ::OSGIServiceVisitorInterface {
    method initDefaults_OSGIServiceVisitorInterface {} {
    }
    method initFields_OSGIServiceVisitorInterface {} {
        return
    }
    
    method visit {args} {
        if {[llength $args] == 1 && [joverload $args {OSGIServiceInterface}]} {
            lassign $args osgiServiceInterface
        ::error [jexception AbstractMethodError visit]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.osgi.OSGIServiceVisitorInterface} ::OSGIServiceVisitorInterface {::VisitorInterface}

namespace eval ::OSGIServiceVisitorInterface {
}


