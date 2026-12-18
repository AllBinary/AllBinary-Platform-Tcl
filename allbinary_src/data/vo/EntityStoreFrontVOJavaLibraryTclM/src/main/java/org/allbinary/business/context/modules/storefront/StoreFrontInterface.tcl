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
# package org.allbinary.business.context.modules.storefront

if {[info object isa class ::StoreFrontInterface]} {
    oo::define ::StoreFrontInterface superclass ::JObject
} else {
oo::class create ::StoreFrontInterface {
    superclass ::JObject
}
}

oo::define ::StoreFrontInterface {
    method initDefaults_StoreFrontInterface {} {
    }
    method initFields_StoreFrontInterface {} {
        return
    }
    

    method isNameValid {} {
        ::error [jexception AbstractMethodError isNameValid]
    }
    

    method isValid {} {
        ::error [jexception AbstractMethodError isValid]
    }
    

    method nameValidationInfo {} {
        ::error [jexception AbstractMethodError nameValidationInfo]
    }
    

    method validationInfo {} {
        ::error [jexception AbstractMethodError validationInfo]
    }
    

    method getTestHtmlPath {} {
        ::error [jexception AbstractMethodError getTestHtmlPath]
    }
    

    method getCurrentHostName {} {
        ::error [jexception AbstractMethodError getCurrentHostName]
    }
    

    method getCurrentHostNamePath {} {
        ::error [jexception AbstractMethodError getCurrentHostNamePath]
    }
    

    method getCurrentHomeHostName {} {
        ::error [jexception AbstractMethodError getCurrentHomeHostName]
    }
    

    method getCurrentHomeHostNamePath {} {
        ::error [jexception AbstractMethodError getCurrentHomeHostNamePath]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getBasketName {} {
        ::error [jexception AbstractMethodError getBasketName]
    }
    

    method getHomeHostName {} {
        ::error [jexception AbstractMethodError getHomeHostName]
    }
    

    method getHomeHostNamePath {} {
        ::error [jexception AbstractMethodError getHomeHostNamePath]
    }
    

    method getHostName {} {
        ::error [jexception AbstractMethodError getHostName]
    }
    

    method getHostNamePath {} {
        ::error [jexception AbstractMethodError getHostNamePath]
    }
    

    method getTestHomeHostName {} {
        ::error [jexception AbstractMethodError getTestHomeHostName]
    }
    

    method getTestHomeHostNamePath {} {
        ::error [jexception AbstractMethodError getTestHomeHostNamePath]
    }
    

    method getTestHostName {} {
        ::error [jexception AbstractMethodError getTestHostName]
    }
    

    method getTestHostNamePath {} {
        ::error [jexception AbstractMethodError getTestHostNamePath]
    }
    

    method getStaticPath {} {
        ::error [jexception AbstractMethodError getStaticPath]
    }
    

    method getCategoryPath {} {
        ::error [jexception AbstractMethodError getCategoryPath]
    }
    

    method getSubStores {} {
        ::error [jexception AbstractMethodError getSubStores]
    }
    

    method getTagLocation {} {
        ::error [jexception AbstractMethodError getTagLocation]
    }
    

    method getPackageLocation {} {
        ::error [jexception AbstractMethodError getPackageLocation]
    }
    

    method getInventoryControl {} {
        ::error [jexception AbstractMethodError getInventoryControl]
    }
    

    method getContextConfigurationInterface {} {
        ::error [jexception AbstractMethodError getContextConfigurationInterface]
    }
    

    method setContextConfigurationInterface {contextConfigurationInterface} {
        ::error [jexception AbstractMethodError setContextConfigurationInterface]
    }
    

    method getFtp {} {
        ::error [jexception AbstractMethodError getFtp]
    }
    

    method getFtpPath {} {
        ::error [jexception AbstractMethodError getFtpPath]
    }
    

    method getFtpUserName {} {
        ::error [jexception AbstractMethodError getFtpUserName]
    }
    

    method getFtpPassword {} {
        ::error [jexception AbstractMethodError getFtpPassword]
    }
    

    method getTestFtp {} {
        ::error [jexception AbstractMethodError getTestFtp]
    }
    

    method getTestFtpPath {} {
        ::error [jexception AbstractMethodError getTestFtpPath]
    }
    

    method getTestFtpUserName {} {
        ::error [jexception AbstractMethodError getTestFtpUserName]
    }
    

    method getTestFtpPassword {} {
        ::error [jexception AbstractMethodError getTestFtpPassword]
    }
    

    method getTimeCreated {} {
        ::error [jexception AbstractMethodError getTimeCreated]
    }
    

    method getLastModified {} {
        ::error [jexception AbstractMethodError getLastModified]
    }
    

    method setName {value} {
        ::error [jexception AbstractMethodError setName]
    }
    

    method setBasketName {value} {
        ::error [jexception AbstractMethodError setBasketName]
    }
    

    method setHomeHostName {value} {
        ::error [jexception AbstractMethodError setHomeHostName]
    }
    

    method setHomeHostNamePath {value} {
        ::error [jexception AbstractMethodError setHomeHostNamePath]
    }
    

    method setHostName {value} {
        ::error [jexception AbstractMethodError setHostName]
    }
    

    method setHostNamePath {value} {
        ::error [jexception AbstractMethodError setHostNamePath]
    }
    

    method setTestHomeHostName {value} {
        ::error [jexception AbstractMethodError setTestHomeHostName]
    }
    

    method setTestHomeHostNamePath {value} {
        ::error [jexception AbstractMethodError setTestHomeHostNamePath]
    }
    

    method setTestHostName {value} {
        ::error [jexception AbstractMethodError setTestHostName]
    }
    

    method setTestHostNamePath {value} {
        ::error [jexception AbstractMethodError setTestHostNamePath]
    }
    

    method setImagePath {value} {
        ::error [jexception AbstractMethodError setImagePath]
    }
    

    method setStaticPath {value} {
        ::error [jexception AbstractMethodError setStaticPath]
    }
    

    method setCategoryPath {value} {
        ::error [jexception AbstractMethodError setCategoryPath]
    }
    

    method setPackageLocation {value} {
        ::error [jexception AbstractMethodError setPackageLocation]
    }
    

    method setInventoryControl {value} {
        ::error [jexception AbstractMethodError setInventoryControl]
    }
    

    method setFtp {value} {
        ::error [jexception AbstractMethodError setFtp]
    }
    

    method setFtpPath {value} {
        ::error [jexception AbstractMethodError setFtpPath]
    }
    

    method setFtpUserName {value} {
        ::error [jexception AbstractMethodError setFtpUserName]
    }
    

    method setFtpPassword {value} {
        ::error [jexception AbstractMethodError setFtpPassword]
    }
    

    method setTestFtp {value} {
        ::error [jexception AbstractMethodError setTestFtp]
    }
    

    method setTestFtpPath {value} {
        ::error [jexception AbstractMethodError setTestFtpPath]
    }
    

    method setTestFtpUserName {value} {
        ::error [jexception AbstractMethodError setTestFtpUserName]
    }
    

    method setTestFtpPassword {value} {
        ::error [jexception AbstractMethodError setTestFtpPassword]
    }
    

    method setTimeCreated {value} {
        ::error [jexception AbstractMethodError setTimeCreated]
    }
    

    method setLastModified {value} {
        ::error [jexception AbstractMethodError setLastModified]
    }
    

    method install {current total} {
        ::error [jexception AbstractMethodError install]
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.StoreFrontInterface} ::StoreFrontInterface {::TableMappingInterface}

namespace eval ::StoreFrontInterface {
}


