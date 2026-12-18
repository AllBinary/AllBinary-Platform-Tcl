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

if {[info object isa class ::WeblisketSession]} {
    oo::define ::WeblisketSession superclass ::JObject
} else {
oo::class create ::WeblisketSession {
    superclass ::JObject
}
}

oo::define ::WeblisketSession {
    method initDefaults_WeblisketSession {} {
        my variable session
        set session {}
    }
    method initFields_WeblisketSession {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_WeblisketSession
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {HashMap PageContext}]} {
                lassign $jctorArgs hashMap pageContext
                lappend jctorCalls [list jctor_WeblisketSession_1 {*}$jctorArgs]
                set jctorArgs [list $hashMap [$pageContext getRequest]]
                continue
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {HashMap HttpServletRequest}]} {
                lassign $jctorArgs hashMap httpServletRequest
                lappend jctorCalls [list jctor_WeblisketSession_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching WeblisketSession constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_WeblisketSession_1 {hashMap pageContext} {
        
    }
    
    method jctor_WeblisketSession_2 {hashMap httpServletRequest} {
        set propertiesHashMap $hashMap
        set request $httpServletRequest
        my jset session [$request getSession true]
        if {[expr {[my getStoreName] eq {}}]} {
            my setStoreName [$propertiesHashMap get [[::StoreFrontData::getInstance] jget NAME]]
        }
    }
    

    method getId {} {
        return [[my jget session] getId]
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
    

    method setRole {aRole} {
        [my jget session] setAttribute [jstr [::UserRoleData::staticGet_NAME]] $aRole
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
    

    method getRole {} {
        set userRole [[my jget session] getAttribute [jstr [::UserRoleData::staticGet_NAME]]]
        if {[expr {$userRole ne {}}]} {
            return [::UserRoleB::getRole [[$userRole getBasicUserRole] getRole]]
        } else {
            return {}
        }
    }
    

    method getOrder {} {
        my variable session
        set storeFrontInterface [::StoreFrontFactory::getInstance [my getStoreName]]
        set basketName [$storeFrontInterface getBasketName]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $basketName]}]} {
            set orderInterface [$session getAttribute $basketName]
            if {[expr {$orderInterface eq {}}]} {
                set orderInterface [::Order new [::Basket new]]
            }
            $session setAttribute $basketName $orderInterface
            return $orderInterface
        } else {
            ::error [jexception Exception "Basket Name Not Found"]
        }
    }
    
    

    method clear {} {
        my variable session
        $session removeAttribute [::WeblisketSessionData::staticGet_AUTHENTICATED]
        $session removeAttribute [::WeblisketSessionData::staticGet_TIMEOUT]
        $session removeAttribute [jstr [::UserRoleData::staticGet_NAME]]
        $session removeAttribute [::UserData::staticGet_USERNAME]
    }
    

    method getCreationTime {} {
        return [[my jget session] getCreationTime]
    }
    

    method getLastAccessedTime {} {
        return [[my jget session] getLastAccessedTime]
    }
    

    method removeBasket {} {
        set storeFrontInterface [::StoreFrontFactory::getInstance [my getStoreName]]
        set basketName [$storeFrontInterface getBasketName]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $basketName]}]} {
            [my jget session] removeAttribute $basketName
        }
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.session.WeblisketSession} ::WeblisketSession {::WeblisketSessionInterface}

namespace eval ::WeblisketSession {
}


