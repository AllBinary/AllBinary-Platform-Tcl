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
# package org.allbinary.business.user

if {[info object isa class ::NewUserFactory]} {
    oo::define ::NewUserFactory superclass ::JObject
} else {
oo::class create ::NewUserFactory {
    superclass ::JObject
}
}

oo::define ::NewUserFactory {
    method initDefaults_NewUserFactory {} {
    }
    method initFields_NewUserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
}
jregisterclass {org.allbinary.business.user.NewUserFactory} ::NewUserFactory

namespace eval ::NewUserFactory {
    proc getInstance {args} {
        if {[llength $args] == 0} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 1} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] == 2} {return [getInstance_overload2 {*}$args]}
        if {[llength $args] ni {0 1 2}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {} {
        return [::User new]
    }
    proc getInstance_overload1 {transformInfoInterface} {
        set httpTransformInfoInterface $transformInfoInterface
        set httpServletRequest [[$httpTransformInfoInterface getPageContext] getRequest]
        set hashMap [[::RequestParams new $httpServletRequest] toHashMap]
        set role [[$httpTransformInfoInterface getPropertiesHashMap] get [jstr [::UserRoleData::staticGet_NAME]]]
        $hashMap put [jstr [::UserRoleData::staticGet_NAME]] $role
        return [::CreateUserFactory::getInstance $hashMap]
    }
    proc getInstance_overload2 {httpServletRequest propertiesHashMap} {
        if {[expr {$propertiesHashMap ne {}}]} {
            set requestHashMap [[::RequestParams new $httpServletRequest] toHashMap]
            set roleString [$propertiesHashMap get [jstr [::UserRoleData::staticGet_NAME]]]
            $requestHashMap put [jstr [::UserRoleData::staticGet_NAME]] $roleString
            return [::CreateUserFactory::getInstance $requestHashMap]
        } else {
            ::error [jexception Exception "Null HashMap"]
        }
    }
}


