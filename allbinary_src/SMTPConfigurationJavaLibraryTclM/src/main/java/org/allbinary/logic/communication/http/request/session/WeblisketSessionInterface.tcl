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

if {[info object isa class ::WeblisketSessionInterface]} {
    oo::define ::WeblisketSessionInterface superclass ::JObject
} else {
oo::class create ::WeblisketSessionInterface {
    superclass ::JObject
}
}

oo::define ::WeblisketSessionInterface {
    method initDefaults_WeblisketSessionInterface {} {
    }
    method initFields_WeblisketSessionInterface {} {
        return
    }
    

    method clear {} {
        ::error [jexception AbstractMethodError clear]
    }
    

    method getAttempts {} {
        ::error [jexception AbstractMethodError getAttempts]
    }
    

    method getAuthentication {} {
        ::error [jexception AbstractMethodError getAuthentication]
    }
    

    method getCreationTime {} {
        ::error [jexception AbstractMethodError getCreationTime]
    }
    

    method getId {} {
        ::error [jexception AbstractMethodError getId]
    }
    

    method getLastAccessedTime {} {
        ::error [jexception AbstractMethodError getLastAccessedTime]
    }
    

    method getOrder {} {
        ::error [jexception AbstractMethodError getOrder]
    }
    

    method getPassword {} {
        ::error [jexception AbstractMethodError getPassword]
    }
    

    method getPaymentMethod {} {
        ::error [jexception AbstractMethodError getPaymentMethod]
    }
    

    method getRole {} {
        ::error [jexception AbstractMethodError getRole]
    }
    

    method getStoreName {} {
        ::error [jexception AbstractMethodError getStoreName]
    }
    

    method getTimeout {} {
        ::error [jexception AbstractMethodError getTimeout]
    }
    

    method getUserName {} {
        ::error [jexception AbstractMethodError getUserName]
    }
    

    method getWebAppPath {} {
        ::error [jexception AbstractMethodError getWebAppPath]
    }
    

    method removeBasket {} {
        ::error [jexception AbstractMethodError removeBasket]
    }
    

    method setAttempts {value} {
        ::error [jexception AbstractMethodError setAttempts]
    }
    
    method setAuthenticated {args} {
        if {[llength $args] == 0} {
        ::error [jexception AbstractMethodError setAuthenticated]
            return
        }
        if {[llength $args] == 1} {
            lassign $args value
        ::error [jexception AbstractMethodError setAuthenticated]
            return
        }
        return [next {*}$args]
    }
    
    

    method setPassword {password} {
        ::error [jexception AbstractMethodError setPassword]
    }
    

    method setPaymentMethod {value} {
        ::error [jexception AbstractMethodError setPaymentMethod]
    }
    

    method setRole {aRole} {
        ::error [jexception AbstractMethodError setRole]
    }
    

    method setStoreName {value} {
        ::error [jexception AbstractMethodError setStoreName]
    }
    

    method setTimeout {value} {
        ::error [jexception AbstractMethodError setTimeout]
    }
    

    method setUserName {userName} {
        ::error [jexception AbstractMethodError setUserName]
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface} ::WeblisketSessionInterface

namespace eval ::WeblisketSessionInterface {
}


