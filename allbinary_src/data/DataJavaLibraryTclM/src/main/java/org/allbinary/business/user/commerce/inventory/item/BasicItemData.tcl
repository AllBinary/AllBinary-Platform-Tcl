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

if {[info object isa class ::BasicItemData]} {
    oo::define ::BasicItemData superclass ::JObject
} else {
oo::class create ::BasicItemData {
    superclass ::JObject
}
}

oo::define ::BasicItemData {
    method initDefaults_BasicItemData {} {
        my variable ITEM TOTAL ID NUMBER INBASKETS WEIGHT NEWORUSED SUMMARY DISTRIBUTOR IDUSEDBYDISTRIBUTOR PRODUCEDBY PRODUCTIONDATE STARTPRODUCTIONDATE DESCRIPTION KEYWORDS CATEGORY TYPE IMAGE SMALLIMAGE MEDIUMIMAGE LARGEIMAGE PRICE COMMENT CUSTOMS DOWNLOADS GROUPS OPTIONS PERMISSIONS SPECIALS
        set ITEM {}
        set TOTAL {}
        set ID {}
        set NUMBER {}
        set INBASKETS {}
        set WEIGHT {}
        set NEWORUSED {}
        set SUMMARY {}
        set DISTRIBUTOR {}
        set IDUSEDBYDISTRIBUTOR {}
        set PRODUCEDBY {}
        set PRODUCTIONDATE {}
        set STARTPRODUCTIONDATE {}
        set DESCRIPTION {}
        set KEYWORDS {}
        set CATEGORY {}
        set TYPE {}
        set IMAGE {}
        set SMALLIMAGE {}
        set MEDIUMIMAGE {}
        set LARGEIMAGE {}
        set PRICE {}
        set COMMENT {}
        set CUSTOMS {}
        set DOWNLOADS {}
        set GROUPS {}
        set OPTIONS {}
        set PERMISSIONS {}
        set SPECIALS {}
    }
    method initFields_BasicItemData {} {
        my jset ITEM "BASICITEM"
        my jset TOTAL "BASICITEM_TOTAL"
        my jset ID "BASICITEM_ID"
        my jset NUMBER "BASICITEM_NUMBER"
        my jset INBASKETS "BASICITEM_IN_BASKETS"
        my jset WEIGHT "BASICITEM_WEIGHT"
        my jset NEWORUSED "BASICITEM_NEW_OR_USED"
        my jset SUMMARY "BASICITEM_SUMMARY"
        my jset DISTRIBUTOR "BASICITEM_DISTRIBUTOR"
        my jset IDUSEDBYDISTRIBUTOR "BASICITEM_IDUSEDBYDISTRIBUTOR"
        my jset PRODUCEDBY "BASICITEM_PRODUCEDBY"
        my jset PRODUCTIONDATE "BASICITEM_PRODUCTIONDATE"
        my jset STARTPRODUCTIONDATE "BASICITEM_STARTPRODUCTIONDATE"
        my jset DESCRIPTION "BASICITEM_DESCRIPTION"
        my jset KEYWORDS "BASICITEM_KEYWORDS"
        my jset CATEGORY "BASICITEM_CATEGORY"
        my jset TYPE "BASICITEM_TYPE"
        my jset IMAGE "BASICITEM_IMG"
        my jset SMALLIMAGE "BASICITEM_SMALL_IMG"
        my jset MEDIUMIMAGE "BASICITEM_MEDIUM_IMG"
        my jset LARGEIMAGE "BASICITEM_LARGE_IMG"
        my jset PRICE "BASICITEM_PRICE"
        my jset COMMENT "BASICITEM_COMMENT"
        my jset CUSTOMS "BASICITEM_CUSTOMS"
        my jset DOWNLOADS "BASICITEM_DOWNLOADS"
        my jset GROUPS "BASICITEM_GROUPS"
        my jset OPTIONS "BASICITEM_OPTIONS"
        my jset PERMISSIONS "BASICITEM_PERMISSIONS"
        my jset SPECIALS "BASICITEM_SPECIALS"
        return
    }

    constructor {} {
        my initDefaults_BasicItemData
        next
        my initFields_BasicItemData
    }
    
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.BasicItemData} ::BasicItemData

namespace eval ::BasicItemData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BasicItemData new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::BasicItemData::staticGet_instance]
    }
}


