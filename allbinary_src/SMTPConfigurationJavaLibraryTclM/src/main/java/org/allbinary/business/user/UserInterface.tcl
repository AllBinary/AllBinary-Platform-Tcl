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

if {[info object isa class ::UserInterface]} {
    oo::define ::UserInterface superclass ::JObject
} else {
oo::class create ::UserInterface {
    superclass ::JObject
}
}

oo::define ::UserInterface {
    method initDefaults_UserInterface {} {
    }
    method initFields_UserInterface {} {
        return
    }
    

    method setUserName {value} {
        ::error [jexception AbstractMethodError setUserName]
    }
    

    method setPrefixName {value} {
        ::error [jexception AbstractMethodError setPrefixName]
    }
    

    method setFirstName {value} {
        ::error [jexception AbstractMethodError setFirstName]
    }
    

    method setLastName {value} {
        ::error [jexception AbstractMethodError setLastName]
    }
    

    method setMiddleName {value} {
        ::error [jexception AbstractMethodError setMiddleName]
    }
    

    method setSuffixName {value} {
        ::error [jexception AbstractMethodError setSuffixName]
    }
    

    method setCompany {value} {
        ::error [jexception AbstractMethodError setCompany]
    }
    

    method setPositionAtCompany {value} {
        ::error [jexception AbstractMethodError setPositionAtCompany]
    }
    

    method setMainEmail {value} {
        ::error [jexception AbstractMethodError setMainEmail]
    }
    

    method setSecondaryEmail {value} {
        ::error [jexception AbstractMethodError setSecondaryEmail]
    }
    

    method setHomePhone {value} {
        ::error [jexception AbstractMethodError setHomePhone]
    }
    

    method setCellPhone {value} {
        ::error [jexception AbstractMethodError setCellPhone]
    }
    

    method setWorkPhone {value} {
        ::error [jexception AbstractMethodError setWorkPhone]
    }
    

    method setOtherContact {value} {
        ::error [jexception AbstractMethodError setOtherContact]
    }
    

    method setElectronicContact {value} {
        ::error [jexception AbstractMethodError setElectronicContact]
    }
    

    method setFax {value} {
        ::error [jexception AbstractMethodError setFax]
    }
    

    method setRole {aRole} {
        ::error [jexception AbstractMethodError setRole]
    }
    

    method setEncryption {value} {
        ::error [jexception AbstractMethodError setEncryption]
    }
    

    method setSecret {value} {
        ::error [jexception AbstractMethodError setSecret]
    }
    

    method setPassword {value} {
        ::error [jexception AbstractMethodError setPassword]
    }
    

    method setPermissions {value} {
        ::error [jexception AbstractMethodError setPermissions]
    }
    

    method enable {} {
        ::error [jexception AbstractMethodError enable]
    }
    

    method setEnable {enable} {
        ::error [jexception AbstractMethodError setEnable]
    }
    

    method getUserName {} {
        ::error [jexception AbstractMethodError getUserName]
    }
    

    method getPrefixName {} {
        ::error [jexception AbstractMethodError getPrefixName]
    }
    

    method getFirstName {} {
        ::error [jexception AbstractMethodError getFirstName]
    }
    

    method getLastName {} {
        ::error [jexception AbstractMethodError getLastName]
    }
    

    method getMiddleName {} {
        ::error [jexception AbstractMethodError getMiddleName]
    }
    

    method getSuffixName {} {
        ::error [jexception AbstractMethodError getSuffixName]
    }
    

    method getCompany {} {
        ::error [jexception AbstractMethodError getCompany]
    }
    

    method getPositionAtCompany {} {
        ::error [jexception AbstractMethodError getPositionAtCompany]
    }
    

    method getMainEmail {} {
        ::error [jexception AbstractMethodError getMainEmail]
    }
    

    method getSecondaryEmail {} {
        ::error [jexception AbstractMethodError getSecondaryEmail]
    }
    

    method getHomePhone {} {
        ::error [jexception AbstractMethodError getHomePhone]
    }
    

    method getCellPhone {} {
        ::error [jexception AbstractMethodError getCellPhone]
    }
    

    method getWorkPhone {} {
        ::error [jexception AbstractMethodError getWorkPhone]
    }
    

    method getOtherContact {} {
        ::error [jexception AbstractMethodError getOtherContact]
    }
    

    method getElectronicContact {} {
        ::error [jexception AbstractMethodError getElectronicContact]
    }
    

    method getFax {} {
        ::error [jexception AbstractMethodError getFax]
    }
    

    method getRole {} {
        ::error [jexception AbstractMethodError getRole]
    }
    

    method getEncryption {} {
        ::error [jexception AbstractMethodError getEncryption]
    }
    

    method getSecret {} {
        ::error [jexception AbstractMethodError getSecret]
    }
    

    method getPassword {} {
        ::error [jexception AbstractMethodError getPassword]
    }
    

    method getPermissions {} {
        ::error [jexception AbstractMethodError getPermissions]
    }
    

    method getUserConfigurationInterface {} {
        ::error [jexception AbstractMethodError getUserConfigurationInterface]
    }
    

    method setUserConfigurationInterface {userConfigurationInterface} {
        ::error [jexception AbstractMethodError setUserConfigurationInterface]
    }
    

    method toPasswordHashMap {} {
        ::error [jexception AbstractMethodError toPasswordHashMap]
    }
    

    method validateSession {weblisketSession} {
        ::error [jexception AbstractMethodError validateSession]
    }
    

    method updateSession {weblisketSession} {
        ::error [jexception AbstractMethodError updateSession]
    }
    

    method isSessionValid {} {
        ::error [jexception AbstractMethodError isSessionValid]
    }
}
jregisterclass {org.allbinary.business.user.UserInterface} ::UserInterface {::TableMappingInterface ::ValidationInterface}

namespace eval ::UserInterface {
}


