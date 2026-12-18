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
# package org.allbinary.business.init.db

if {[info object isa class ::InitDbHelperFactory]} {
    oo::define ::InitDbHelperFactory superclass ::JObject
} else {
oo::class create ::InitDbHelperFactory {
    superclass ::JObject
}
}

oo::define ::InitDbHelperFactory {
    method initDefaults_InitDbHelperFactory {} {
    }
    method initFields_InitDbHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.business.init.db.InitDbHelperFactory} ::InitDbHelperFactory

namespace eval ::InitDbHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "org.allbinary.business.installer.InitDbCrypted"
        }
        return $CLASSNAMEValue
    }
    proc staticSet_CLASSNAME {value} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        set CLASSNAMESet 1
        set CLASSNAMEValue $value
    }
    proc getInstance {args} {
        if {[llength $args] == 2} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 1} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] ni {2 1}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {abeClientInformation databaseConnectionInfoInterface} {
        set params [jarray 1 {} {ClassOrInterfaceType}]
        set classes [jarray 1 {} {ClassOrInterfaceType}]
        $classes set 0 {::DatabaseConnectionInfoInterface}
        $params set 0 $databaseConnectionInfoInterface
        set anyType [[::AbeFactory::getInstance] getInstance $abeClientInformation [::InitDbHelperFactory::staticGet_CLASSNAME] $classes $params]
        return $anyType
    }
    proc getInstance_overload1 {abeClientInformation} {
        set anyType [[::AbeFactory::getInstance] getInstance $abeClientInformation [::InitDbHelperFactory::staticGet_CLASSNAME] {} {}]
        return $anyType
    }
}


