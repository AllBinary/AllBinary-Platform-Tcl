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
# package org.allbinary.logic.communication.http.request.session

if {[info object isa class ::BasicWeblisketSession]} {
    oo::define ::BasicWeblisketSession superclass ::JObject
} else {
oo::class create ::BasicWeblisketSession {
    superclass ::JObject
}
}

oo::define ::BasicWeblisketSession {
    method initDefaults_BasicWeblisketSession {} {
        my variable session pageContext
        set session {}
        set pageContext {}
    }
    method initFields_BasicWeblisketSession {} {
        
        
        return
    }
    
    constructor {pageContext} {
        my initDefaults_BasicWeblisketSession
        next
        my jset pageContext $pageContext
        set request [$pageContext getRequest]
        my jset session [$request getSession true]
    }
    

    method setRole {aRole} {
        [my jget session] setAttribute [jstr [::BasicUserRoleData::staticGet_NAME]] $aRole
    }
    

    method getRole {} {
        return [[my jget session] getAttribute [jstr [::BasicUserRoleData::staticGet_NAME]]]
    }
    

    method setPassword {password} {
        [my jget session] setAttribute [::UserData::staticGet_PASSWORD] $password
    }
    

    method setUserName {userName} {
        [my jget session] setAttribute [::UserData::staticGet_USERNAME] $userName
    }
    

    method setPaymentMethod {value} {
        [my jget session] setAttribute [jstr [::PaymentGatewayData::staticGet_NAME]] $value
    }
    
    method setAuthenticated {args} {
        if {[llength $args] == 0} {
        [my jget session] setAttribute [::WeblisketSessionData::staticGet_AUTHENTICATED] [[::BooleanFactory::getInstance] jget TRUE_STRING]
            return
        }
        if {[llength $args] == 1} {
            lassign $args value
        [my jget session] setAttribute [::WeblisketSessionData::staticGet_AUTHENTICATED] [[::BooleanFactory::getInstance] jget FALSE_STRING]
            return
        }
        return [next {*}$args]
    }
    

    method setAttempts {value} {
        [my jget session] setAttribute [::WeblisketSessionData::staticGet_ATTEMPTS] $value
    }
    

    method setTimeout {value} {
        [my jget session] setAttribute [::WeblisketSessionData::staticGet_TIMEOUT] $value
    }
    

    method setStoreName {value} {
        [my jget session] setAttribute [[::StoreFrontData::getInstance] jget NAME] $value
    }
    

    method getWebAppPath {} {
        return [[my jget session] getAttribute [::GLOBALS2::staticGet_WEBAPPPATH]]
    }
    

    method getUserName {} {
        return [[my jget session] getAttribute [::UserData::staticGet_USERNAME]]
    }
    

    method getPassword {} {
        return [[my jget session] getAttribute [::UserData::staticGet_PASSWORD]]
    }
    

    method getPaymentMethod {} {
        return [[my jget session] getAttribute [jstr [::PaymentGatewayData::staticGet_NAME]]]
    }
    

    method getAuthentication {} {
        return [[my jget session] getAttribute [::WeblisketSessionData::staticGet_AUTHENTICATED]]
    }
    

    method getAttempts {} {
        return [[my jget session] getAttribute [::WeblisketSessionData::staticGet_ATTEMPTS]]
    }
    

    method getTimeout {} {
        return [[my jget session] getAttribute [::WeblisketSessionData::staticGet_TIMEOUT]]
    }
    

    method getStoreName {} {
        return [[my jget session] getAttribute [[::StoreFrontData::getInstance] jget NAME]]
    }
    
    

    method clear {} {
        my variable session
        $session removeAttribute [::WeblisketSessionData::staticGet_AUTHENTICATED]
        $session removeAttribute [::WeblisketSessionData::staticGet_TIMEOUT]
        $session removeAttribute [jstr [::BasicUserRoleData::staticGet_NAME]]
        $session removeAttribute [::UserData::staticGet_USERNAME]
    }
    

    method getCreationTime {} {
        return [[my jget session] getCreationTime]
    }
    

    method getLastAccessedTime {} {
        set lastAccessedTime [[my jget session] getLastAccessedTime]
        return $lastAccessedTime
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.session.BasicWeblisketSession} ::BasicWeblisketSession

namespace eval ::BasicWeblisketSession {
}


