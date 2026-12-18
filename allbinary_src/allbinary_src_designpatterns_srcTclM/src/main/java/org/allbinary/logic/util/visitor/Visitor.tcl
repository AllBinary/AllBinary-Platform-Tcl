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
# package org.allbinary.logic.util.visitor

if {[info object isa class ::Visitor]} {
    oo::define ::Visitor superclass ::JObject
} else {
oo::class create ::Visitor {
    superclass ::JObject
}
}

oo::define ::Visitor {
    method initDefaults_Visitor {} {
        my variable nullUtil
        set nullUtil {}
    }
    method initFields_Visitor {} {
        my jset nullUtil [::NullUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_Visitor
        next
        my initFields_Visitor
    }
    

    method visit {anyType} {
        return [[my jget nullUtil] jget NULL_OBJECT]
    }
    
}
jregisterclass {org.allbinary.logic.util.visitor.Visitor} ::Visitor {::VisitorInterface}

namespace eval ::Visitor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::Visitor new]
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
        return [::Visitor::staticGet_instance]
    }
}


