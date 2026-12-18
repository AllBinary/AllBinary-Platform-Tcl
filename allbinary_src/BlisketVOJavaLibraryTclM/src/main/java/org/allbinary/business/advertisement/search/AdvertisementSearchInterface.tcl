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
# package org.allbinary.business.advertisement.search

if {[info object isa class ::AdvertisementSearchInterface]} {
    oo::define ::AdvertisementSearchInterface superclass ::JObject
} else {
oo::class create ::AdvertisementSearchInterface {
    superclass ::JObject
}
}

oo::define ::AdvertisementSearchInterface {
    method initDefaults_AdvertisementSearchInterface {} {
    }
    method initFields_AdvertisementSearchInterface {} {
        return
    }
    

    method getWebSite {} {
        ::error [jexception AbstractMethodError getWebSite]
    }
    

    method getCategory {} {
        ::error [jexception AbstractMethodError getCategory]
    }
    

    method getSizeConstraints {} {
        ::error [jexception AbstractMethodError getSizeConstraints]
    }
    

    method getPricingConstraints {} {
        ::error [jexception AbstractMethodError getPricingConstraints]
    }
    

    method getPageNumber {} {
        ::error [jexception AbstractMethodError getPageNumber]
    }
    

    method getProductsPerPage {} {
        ::error [jexception AbstractMethodError getProductsPerPage]
    }
    

    method getSearchParams {} {
        ::error [jexception AbstractMethodError getSearchParams]
    }
    

    method setCategory {advertisementCategoryInterface} {
        ::error [jexception AbstractMethodError setCategory]
    }
    

    method setSizeConstraints {twoDimensionConstraintsInterface} {
        ::error [jexception AbstractMethodError setSizeConstraints]
    }
    

    method setPricingConstraints {priceConstraintInterface} {
        ::error [jexception AbstractMethodError setPricingConstraints]
    }
    

    method setPageNumber {pageNumber} {
        ::error [jexception AbstractMethodError setPageNumber]
    }
    

    method setProductsPerPage {productsPerPage} {
        ::error [jexception AbstractMethodError setProductsPerPage]
    }
    

    method setSearchParams {columnAndKeywordHashMap} {
        ::error [jexception AbstractMethodError setSearchParams]
    }
}
jregisterclass {org.allbinary.business.advertisement.search.AdvertisementSearchInterface} ::AdvertisementSearchInterface

namespace eval ::AdvertisementSearchInterface {
}


