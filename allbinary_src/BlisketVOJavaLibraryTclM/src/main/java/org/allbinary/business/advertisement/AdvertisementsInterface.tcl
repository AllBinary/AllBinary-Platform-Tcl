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
# package org.allbinary.business.advertisement

if {[info object isa class ::AdvertisementsInterface]} {
    oo::define ::AdvertisementsInterface superclass ::JObject
} else {
oo::class create ::AdvertisementsInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementsInterface {
    method initDefaults_AdvertisementsInterface {} {
    }
    method initFields_AdvertisementsInterface {} {
        return
    }
    

    method add {advertisementInterface} {
        ::error [jexception AbstractMethodError add]
    }
    

    method get {index} {
        ::error [jexception AbstractMethodError get]
    }
    

    method getCurrentPageNum {} {
        ::error [jexception AbstractMethodError getCurrentPageNum]
    }
    

    method getErrorDescription {} {
        ::error [jexception AbstractMethodError getErrorDescription]
    }
    

    method getErrorNum {} {
        ::error [jexception AbstractMethodError getErrorNum]
    }
    

    method getNumberOfPosters {} {
        ::error [jexception AbstractMethodError getNumberOfPosters]
    }
    

    method getNumberOfProductsInPage {} {
        ::error [jexception AbstractMethodError getNumberOfProductsInPage]
    }
    

    method getStatusCode {} {
        ::error [jexception AbstractMethodError getStatusCode]
    }
    

    method getTotalNumberOfProducts {} {
        ::error [jexception AbstractMethodError getTotalNumberOfProducts]
    }
    

    method isSearchValid {} {
        ::error [jexception AbstractMethodError isSearchValid]
    }
    

    method setCurrentPageNum {currentPageNum} {
        ::error [jexception AbstractMethodError setCurrentPageNum]
    }
    

    method setErrorDescription {errorDescription} {
        ::error [jexception AbstractMethodError setErrorDescription]
    }
    

    method setErrorNum {errorNum} {
        ::error [jexception AbstractMethodError setErrorNum]
    }
    

    method setNumberOfProductsInPage {numberOfProductsInPage} {
        ::error [jexception AbstractMethodError setNumberOfProductsInPage]
    }
    

    method setStatusCode {statusCode} {
        ::error [jexception AbstractMethodError setStatusCode]
    }
    

    method setTotalNumberOfProducts {totalNumberOfProducts} {
        ::error [jexception AbstractMethodError setTotalNumberOfProducts]
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
}
jregisterclass {org.allbinary.business.advertisement.AdvertisementsInterface} ::AdvertisementsInterface

namespace eval ::AdvertisementsInterface {
}


