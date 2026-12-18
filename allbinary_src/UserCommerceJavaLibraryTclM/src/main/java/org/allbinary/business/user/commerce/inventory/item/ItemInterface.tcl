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
# package org.allbinary.business.user.commerce.inventory.item

if {[info object isa class ::ItemInterface]} {
    oo::define ::ItemInterface superclass ::JObject
} else {
oo::class create ::ItemInterface {
    superclass ::JObject
}
}

oo::define ::ItemInterface {
    method initDefaults_ItemInterface {} {
    }
    method initFields_ItemInterface {} {
        return
    }
    

    method setId {itemId} {
        ::error [jexception AbstractMethodError setId]
    }
    

    method setNumber {number} {
        ::error [jexception AbstractMethodError setNumber]
    }
    

    method setInBaskets {value} {
        ::error [jexception AbstractMethodError setInBaskets]
    }
    

    method setWeight {value} {
        ::error [jexception AbstractMethodError setWeight]
    }
    

    method setEnabled {value} {
        ::error [jexception AbstractMethodError setEnabled]
    }
    

    method setNewOrUsed {value} {
        ::error [jexception AbstractMethodError setNewOrUsed]
    }
    

    method setSummary {value} {
        ::error [jexception AbstractMethodError setSummary]
    }
    

    method setDistributor {value} {
        ::error [jexception AbstractMethodError setDistributor]
    }
    

    method setIdUsedByDistributor {value} {
        ::error [jexception AbstractMethodError setIdUsedByDistributor]
    }
    

    method setProducedBy {value} {
        ::error [jexception AbstractMethodError setProducedBy]
    }
    

    method setProductionDate {value} {
        ::error [jexception AbstractMethodError setProductionDate]
    }
    

    method setStartProductionDate {value} {
        ::error [jexception AbstractMethodError setStartProductionDate]
    }
    

    method setDescription {value} {
        ::error [jexception AbstractMethodError setDescription]
    }
    

    method setKeywords {value} {
        ::error [jexception AbstractMethodError setKeywords]
    }
    

    method setCategory {value} {
        ::error [jexception AbstractMethodError setCategory]
    }
    

    method setType {value} {
        ::error [jexception AbstractMethodError setType]
    }
    

    method setSmallImage {value} {
        ::error [jexception AbstractMethodError setSmallImage]
    }
    

    method setMediumImage {value} {
        ::error [jexception AbstractMethodError setMediumImage]
    }
    

    method setLargeImage {value} {
        ::error [jexception AbstractMethodError setLargeImage]
    }
    

    method setTimeEntered {value} {
        ::error [jexception AbstractMethodError setTimeEntered]
    }
    

    method setLastModified {value} {
        ::error [jexception AbstractMethodError setLastModified]
    }
    

    method setPrice {value} {
        ::error [jexception AbstractMethodError setPrice]
    }
    

    method setComment {value} {
        ::error [jexception AbstractMethodError setComment]
    }
    

    method setCustoms {value} {
        ::error [jexception AbstractMethodError setCustoms]
    }
    

    method setDownloads {value} {
        ::error [jexception AbstractMethodError setDownloads]
    }
    

    method setGroups {value} {
        ::error [jexception AbstractMethodError setGroups]
    }
    

    method setOptions {value} {
        ::error [jexception AbstractMethodError setOptions]
    }
    

    method setPermissions {value} {
        ::error [jexception AbstractMethodError setPermissions]
    }
    

    method setSpecials {value} {
        ::error [jexception AbstractMethodError setSpecials]
    }
    

    method getId {} {
        ::error [jexception AbstractMethodError getId]
    }
    

    method getNumber {} {
        ::error [jexception AbstractMethodError getNumber]
    }
    

    method getInBaskets {} {
        ::error [jexception AbstractMethodError getInBaskets]
    }
    

    method getWeight {} {
        ::error [jexception AbstractMethodError getWeight]
    }
    

    method getEnabled {} {
        ::error [jexception AbstractMethodError getEnabled]
    }
    

    method getNewOrUsed {} {
        ::error [jexception AbstractMethodError getNewOrUsed]
    }
    

    method getSummary {} {
        ::error [jexception AbstractMethodError getSummary]
    }
    

    method getDistributor {} {
        ::error [jexception AbstractMethodError getDistributor]
    }
    

    method getIdUsedByDistributor {} {
        ::error [jexception AbstractMethodError getIdUsedByDistributor]
    }
    

    method getProducedBy {} {
        ::error [jexception AbstractMethodError getProducedBy]
    }
    

    method getProductionDate {} {
        ::error [jexception AbstractMethodError getProductionDate]
    }
    

    method getStartProductionDate {} {
        ::error [jexception AbstractMethodError getStartProductionDate]
    }
    

    method getDescription {} {
        ::error [jexception AbstractMethodError getDescription]
    }
    

    method getKeywords {} {
        ::error [jexception AbstractMethodError getKeywords]
    }
    

    method getCategory {} {
        ::error [jexception AbstractMethodError getCategory]
    }
    

    method getType {} {
        ::error [jexception AbstractMethodError getType]
    }
    

    method getSmallImage {} {
        ::error [jexception AbstractMethodError getSmallImage]
    }
    

    method getMediumImage {} {
        ::error [jexception AbstractMethodError getMediumImage]
    }
    

    method getLargeImage {} {
        ::error [jexception AbstractMethodError getLargeImage]
    }
    

    method getTimeEntered {} {
        ::error [jexception AbstractMethodError getTimeEntered]
    }
    

    method getLastModified {} {
        ::error [jexception AbstractMethodError getLastModified]
    }
    

    method getPrice {} {
        ::error [jexception AbstractMethodError getPrice]
    }
    

    method getComment {} {
        ::error [jexception AbstractMethodError getComment]
    }
    

    method getCustoms {} {
        ::error [jexception AbstractMethodError getCustoms]
    }
    

    method getDownloads {} {
        ::error [jexception AbstractMethodError getDownloads]
    }
    

    method getGroups {} {
        ::error [jexception AbstractMethodError getGroups]
    }
    

    method getOptions {} {
        ::error [jexception AbstractMethodError getOptions]
    }
    

    method getPermissions {} {
        ::error [jexception AbstractMethodError getPermissions]
    }
    

    method getSpecials {} {
        ::error [jexception AbstractMethodError getSpecials]
    }
    

    method getTotal {} {
        ::error [jexception AbstractMethodError getTotal]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.ItemInterface} ::ItemInterface {::TableMappingInterface}

namespace eval ::ItemInterface {
}


