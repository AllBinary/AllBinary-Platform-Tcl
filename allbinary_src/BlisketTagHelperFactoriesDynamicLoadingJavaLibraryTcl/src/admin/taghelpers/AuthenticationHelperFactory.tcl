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

if {[info object isa class ::AuthenticationHelperFactory]} {
    oo::define ::AuthenticationHelperFactory superclass ::JObject
} else {
oo::class create ::AuthenticationHelperFactory {
    superclass ::JObject
}
}

oo::define ::AuthenticationHelperFactory {
    method initDefaults_AuthenticationHelperFactory {} {
    }
    method initFields_AuthenticationHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 2 && [joverload $args {HashMap PageContext}]} {
            lassign $args hashMap pageContext
        return [::HelperFactory::getInstance [::AuthenticationHelperFactory::staticGet_FACTORYNAME] [::AuthenticationHelperFactory::staticGet_CLASSNAME] $hashMap $pageContext]
            return
        }
        if {[llength $args] == 2 && [joverload $args {HashMap HttpServletRequest}]} {
            lassign $args hashMap httpServletRequest
        return [::HelperFactory::getInstance [::AuthenticationHelperFactory::staticGet_FACTORYNAME] [::AuthenticationHelperFactory::staticGet_CLASSNAME] $hashMap $httpServletRequest]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {admin.taghelpers.AuthenticationHelperFactory} ::AuthenticationHelperFactory {::TagHelperFactoryInterface}

namespace eval ::AuthenticationHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "admin.taghelpers.AuthenticationHelper"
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
            set FACTORYNAMEValue "AuthenticationHelperFactory"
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


