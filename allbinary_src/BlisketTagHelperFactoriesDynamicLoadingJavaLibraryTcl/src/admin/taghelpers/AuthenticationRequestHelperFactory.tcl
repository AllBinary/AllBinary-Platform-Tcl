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

if {[info object isa class ::AuthenticationRequestHelperFactory]} {
    oo::define ::AuthenticationRequestHelperFactory superclass ::JObject
} else {
oo::class create ::AuthenticationRequestHelperFactory {
    superclass ::JObject
}
}

oo::define ::AuthenticationRequestHelperFactory {
    method initDefaults_AuthenticationRequestHelperFactory {} {
    }
    method initFields_AuthenticationRequestHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 2 && [joverload $args {HashMap PageContext}]} {
            lassign $args hashMap pageContext
        return [::HelperFactory::getInstance [::AuthenticationRequestHelperFactory::staticGet_FACTORYNAME] [::AuthenticationRequestHelperFactory::staticGet_CLASSNAME] $hashMap $pageContext]
            return
        }
        if {[llength $args] == 2 && [joverload $args {HashMap HttpServletRequest}]} {
            lassign $args hashMap httpServletRequest
        return [::HelperFactory::getInstance [::AuthenticationRequestHelperFactory::staticGet_FACTORYNAME] [::AuthenticationRequestHelperFactory::staticGet_CLASSNAME] $hashMap $httpServletRequest]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {admin.taghelpers.AuthenticationRequestHelperFactory} ::AuthenticationRequestHelperFactory {::TagHelperFactoryInterface}

namespace eval ::AuthenticationRequestHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "admin.taghelpers.AuthenticationRequestHelper"
        }
        return $CLASSNAMEValue
    }
    proc staticSet_CLASSNAME {value} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        set CLASSNAMESet 1
        set CLASSNAMEValue $value
    }
    variable FACTORYNAMEValue {}
    variable FACTORYNAMESet 0
    proc staticGet_FACTORYNAME {} {
        variable FACTORYNAMEValue
        variable FACTORYNAMESet
        if {!$FACTORYNAMESet} {
            set FACTORYNAMESet 1
            set FACTORYNAMEValue "AuthenticationRequestHelperFactory"
        }
        return $FACTORYNAMEValue
    }
    proc staticSet_FACTORYNAME {value} {
        variable FACTORYNAMEValue
        variable FACTORYNAMESet
        set FACTORYNAMESet 1
        set FACTORYNAMEValue $value
    }
}


