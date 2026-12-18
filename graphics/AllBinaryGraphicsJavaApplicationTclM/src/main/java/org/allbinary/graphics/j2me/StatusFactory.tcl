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
# package org.allbinary.graphics.j2me

if {[info object isa class ::StatusFactory]} {
    oo::define ::StatusFactory superclass ::JObject
} else {
oo::class create ::StatusFactory {
    superclass ::JObject
}
}

oo::define ::StatusFactory {
    method initDefaults_StatusFactory {} {
        my variable logUtil SETSTATUS STATUS_LABEL
        set logUtil {}
        set SETSTATUS {}
        set STATUS_LABEL {}
    }
    method initFields_StatusFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset SETSTATUS "setStatus"
        my jset STATUS_LABEL "Status: "
        return
    }

    constructor {} {
        my initDefaults_StatusFactory
        next
        my initFields_StatusFactory
    }
    
    

    method setStatusNoLog {status} {
        [::MyFrame::staticGet_statusJLabel] setText $status
    }
    

    method setStatus {status} {
        my setStatusNoLog $status
        [my jget logUtil] putF [string cat [my jget STATUS_LABEL] $status] [self] [my jget SETSTATUS]
    }
}
jregisterclass {org.allbinary.graphics.j2me.StatusFactory} ::StatusFactory

namespace eval ::StatusFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StatusFactory new]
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
        return [::StatusFactory::staticGet_instance]
    }
}


