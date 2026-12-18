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

if {[info object isa class ::BasicItem]} {
    oo::define ::BasicItem superclass ::JObject
} else {
oo::class create ::BasicItem {
    superclass ::JObject
}
}

oo::define ::BasicItem {
    method initDefaults_BasicItem {} {
        my variable logUtil commonStrings basicItemData itemId number inBaskets weight enabled newOrUsed summary distributor idUsedByDistributor producedBy productionDate startProductionDate description keywords category type smallImage mediumImage largeImage price comment customs downloads groups options permissions specials downloadable timeEntered lastModified
        set logUtil {}
        set commonStrings {}
        set basicItemData {}
        set itemId {}
        set number {}
        set inBaskets {}
        set weight {}
        set enabled {}
        set newOrUsed {}
        set summary {}
        set distributor {}
        set idUsedByDistributor {}
        set producedBy {}
        set productionDate {}
        set startProductionDate {}
        set description {}
        set keywords {}
        set category {}
        set type {}
        set smallImage {}
        set mediumImage {}
        set largeImage {}
        set price {}
        set comment {}
        set customs {}
        set downloads {}
        set groups {}
        set options {}
        set permissions {}
        set specials {}
        set downloadable false
        set timeEntered {}
        set lastModified {}
    }
    method initFields_BasicItem {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_BasicItem
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs itemHashMap
                lappend jctorCalls [list jctor_BasicItem_1 {*}$jctorArgs]
                next 
                my initFields_BasicItem
                break
            }
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_BasicItem_2 {*}$jctorArgs]
                next 
                my initFields_BasicItem
                break
            }
            ::error "No matching BasicItem constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_BasicItem_1 {itemHashMap} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "Constructor(HashMap)"
        }
        my jset itemId [$itemHashMap get [[my jget basicItemData] jget ID]]
        my jset number [$itemHashMap get [[my jget basicItemData] jget NUMBER]]
        my jset inBaskets [$itemHashMap get [[my jget basicItemData] jget INBASKETS]]
        my jset weight [$itemHashMap get [[my jget basicItemData] jget WEIGHT]]
        my jset enabled [$itemHashMap get [[::EntryData::getInstance] jget ENABLE]]
        my jset newOrUsed [$itemHashMap get [[my jget basicItemData] jget NEWORUSED]]
        my jset summary [$itemHashMap get [[my jget basicItemData] jget SUMMARY]]
        my jset distributor [$itemHashMap get [[my jget basicItemData] jget DISTRIBUTOR]]
        my jset idUsedByDistributor [$itemHashMap get [[my jget basicItemData] jget IDUSEDBYDISTRIBUTOR]]
        my jset producedBy [$itemHashMap get [[my jget basicItemData] jget PRODUCEDBY]]
        my jset productionDate [$itemHashMap get [[my jget basicItemData] jget PRODUCTIONDATE]]
        my jset startProductionDate [$itemHashMap get [[my jget basicItemData] jget STARTPRODUCTIONDATE]]
        my jset description [$itemHashMap get [[my jget basicItemData] jget DESCRIPTION]]
        my jset keywords [$itemHashMap get [[my jget basicItemData] jget KEYWORDS]]
        my jset category [$itemHashMap get [[my jget basicItemData] jget CATEGORY]]
        my jset type [$itemHashMap get [[my jget basicItemData] jget TYPE]]
        my jset smallImage [$itemHashMap get [[my jget basicItemData] jget SMALLIMAGE]]
        my jset mediumImage [$itemHashMap get [[my jget basicItemData] jget MEDIUMIMAGE]]
        my jset largeImage [$itemHashMap get [[my jget basicItemData] jget LARGEIMAGE]]
        my jset timeEntered [$itemHashMap get [[::EntryData::getInstance] jget TIMECREATED]]
        my jset lastModified [$itemHashMap get [[::EntryData::getInstance] jget LASTMODIFIED]]
        my jset price [::Money new [$itemHashMap get [[my jget basicItemData] jget PRICE]]]
        my jset comment [$itemHashMap get [[my jget basicItemData] jget COMMENT]]
        my jset customs [$itemHashMap get [[my jget basicItemData] jget CUSTOMS]]
        my setDownloads [$itemHashMap get [[my jget basicItemData] jget DOWNLOADS]]
        my jset groups [$itemHashMap get [[my jget basicItemData] jget GROUPS]]
        my jset options [$itemHashMap get [[my jget basicItemData] jget OPTIONS]]
        my jset permissions [$itemHashMap get [[my jget basicItemData] jget PERMISSIONS]]
        my jset specials [$itemHashMap get [[my jget basicItemData] jget SPECIALS]]
    }
    
    method jctor_BasicItem_2 {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        set EMPTY [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset itemId [[::ProductIdGenerator new] getNext]
        my jset number [[::CommonPhoneStrings::getInstance] jget ZERO]
        my jset inBaskets $EMPTY
        my jset weight $EMPTY
        my jset enabled $EMPTY
        my jset newOrUsed $EMPTY
        my jset summary $EMPTY
        my jset distributor $EMPTY
        my jset idUsedByDistributor $EMPTY
        my jset producedBy $EMPTY
        my jset productionDate $EMPTY
        my jset startProductionDate $EMPTY
        my jset description $EMPTY
        my jset keywords $EMPTY
        my jset category $EMPTY
        my jset type $EMPTY
        my jset smallImage $EMPTY
        my jset mediumImage $EMPTY
        my jset largeImage $EMPTY
        my jset timeEntered $EMPTY
        my jset lastModified $EMPTY
        my jset price [::Money new]
        my jset comment $EMPTY
        my jset customs $EMPTY
        my setDownloads $EMPTY
        my jset groups $EMPTY
        my jset options $EMPTY
        my jset permissions $EMPTY
        my jset specials $EMPTY
    }
    

    method setId {itemId} {
        my jset itemId $itemId
    }
    

    method setNumber {number} {
        my jset number $number
    }
    

    method setInBaskets {value} {
        my jset inBaskets $value
    }
    

    method setWeight {value} {
        my jset weight $value
    }
    

    method setNewOrUsed {value} {
        my jset newOrUsed $value
    }
    

    method setSummary {value} {
        my jset summary $value
    }
    

    method setDistributor {value} {
        my jset distributor $value
    }
    

    method setIdUsedByDistributor {value} {
        my jset idUsedByDistributor $value
    }
    

    method setProducedBy {value} {
        my jset producedBy $value
    }
    

    method setProductionDate {value} {
        my jset productionDate $value
    }
    

    method setStartProductionDate {value} {
        my jset startProductionDate $value
    }
    

    method setDescription {value} {
        my jset description $value
    }
    

    method setKeywords {value} {
        my jset keywords $value
    }
    

    method setCategory {value} {
        my jset category $value
    }
    

    method setType {value} {
        my jset type $value
    }
    

    method setSmallImage {value} {
        my jset smallImage $value
    }
    

    method setMediumImage {value} {
        my jset mediumImage $value
    }
    

    method setLargeImage {value} {
        my jset largeImage $value
    }
    

    method setTimeEntered {value} {
        my jset timeEntered $value
    }
    

    method setLastModified {value} {
        my jset lastModified $value
    }
    

    method setPrice {value} {
        my jset price $value
    }
    

    method setComment {value} {
        my jset comment $value
    }
    

    method setCustoms {value} {
        my jset customs $value
    }
    

    method setDownloads {value} {
        my variable downloads
        my jset downloads $value
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $downloads]}]} {
            set downloadInteger [jstr $downloads]
            if {[expr {[junbox $downloadInteger intValue] != 0}]} {
                my setDownloadable true
            }
        }
    }
    

    method setGroups {value} {
        my jset groups $value
    }
    

    method setOptions {value} {
        my jset options $value
    }
    

    method setPermissions {value} {
        my jset permissions $value
    }
    

    method setSpecials {value} {
        my jset specials $value
    }
    

    method setEnabled {value} {
        my jset enabled $value
    }
    

    method getId {} {
        return [my jget itemId]
    }
    

    method getNumber {} {
        return [my jget number]
    }
    

    method getInBaskets {} {
        return [my jget inBaskets]
    }
    

    method getWeight {} {
        return [my jget weight]
    }
    

    method getNewOrUsed {} {
        return [my jget newOrUsed]
    }
    

    method getSummary {} {
        return [my jget summary]
    }
    

    method getDistributor {} {
        return [my jget distributor]
    }
    

    method getIdUsedByDistributor {} {
        return [my jget idUsedByDistributor]
    }
    

    method getProducedBy {} {
        return [my jget producedBy]
    }
    

    method getProductionDate {} {
        return [my jget productionDate]
    }
    

    method getStartProductionDate {} {
        return [my jget startProductionDate]
    }
    

    method getDescription {} {
        return [my jget description]
    }
    

    method getKeywords {} {
        return [my jget keywords]
    }
    

    method getCategory {} {
        return [my jget category]
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method getSmallImage {} {
        return [my jget smallImage]
    }
    

    method getMediumImage {} {
        return [my jget mediumImage]
    }
    

    method getLargeImage {} {
        return [my jget largeImage]
    }
    

    method getTimeEntered {} {
        return [my jget timeEntered]
    }
    

    method getLastModified {} {
        return [my jget lastModified]
    }
    

    method getPrice {} {
        return [my jget price]
    }
    

    method getComment {} {
        return [my jget comment]
    }
    

    method getCustoms {} {
        return [my jget customs]
    }
    

    method getDownloads {} {
        return [my jget downloads]
    }
    

    method getGroups {} {
        return [my jget groups]
    }
    

    method getOptions {} {
        return [my jget options]
    }
    

    method getPermissions {} {
        return [my jget permissions]
    }
    

    method getSpecials {} {
        return [my jget specials]
    }
    

    method setDownloadable {downloadable} {
        my jset downloadable $downloadable
    }
    

    method isDownloadable {} {
        return [my jget downloadable]
    }
    

    method getEnabled {} {
        return [my jget enabled]
    }
    

    method getTotal {} {
        set itemTotal [::Money new [my jget price]]
        $itemTotal multiply [junbox [my jget number] intValue]
        return $itemTotal
    }
    

    method toHashMap {} {
        my variable basicItemData
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "toHashMap"
        }
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [$basicItemData jget ID] [my jget itemId]
        $hashMap put [$basicItemData jget NUMBER] [my jget number]
        $hashMap put [$basicItemData jget INBASKETS] [my jget inBaskets]
        $hashMap put [$basicItemData jget WEIGHT] [my jget weight]
        $hashMap put [[::EntryData::getInstance] jget ENABLE] [my jget enabled]
        $hashMap put [$basicItemData jget NEWORUSED] [my jget newOrUsed]
        $hashMap put [$basicItemData jget SUMMARY] [my jget summary]
        $hashMap put [$basicItemData jget DISTRIBUTOR] [my jget distributor]
        $hashMap put [$basicItemData jget IDUSEDBYDISTRIBUTOR] [my jget idUsedByDistributor]
        $hashMap put [$basicItemData jget PRODUCEDBY] [my jget producedBy]
        $hashMap put [$basicItemData jget PRODUCTIONDATE] [my jget productionDate]
        $hashMap put [$basicItemData jget STARTPRODUCTIONDATE] [my jget startProductionDate]
        $hashMap put [$basicItemData jget DESCRIPTION] [my jget description]
        $hashMap put [$basicItemData jget KEYWORDS] [my jget keywords]
        $hashMap put [$basicItemData jget CATEGORY] [my jget category]
        $hashMap put [$basicItemData jget TYPE] [my jget type]
        $hashMap put [$basicItemData jget SMALLIMAGE] [my jget smallImage]
        $hashMap put [$basicItemData jget MEDIUMIMAGE] [my jget mediumImage]
        $hashMap put [$basicItemData jget LARGEIMAGE] [my jget largeImage]
        set calendar [::Calendar::getInstance]
        set time [jstr [$calendar getTimeInMillis]]
        $hashMap put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        $hashMap put [$basicItemData jget PRICE] [jstr [my jget price]]
        $hashMap put [$basicItemData jget COMMENT] [my jget comment]
        $hashMap put [$basicItemData jget CUSTOMS] [my jget customs]
        $hashMap put [$basicItemData jget DOWNLOADS] [my getDownloads]
        $hashMap put [$basicItemData jget GROUPS] [my jget groups]
        $hashMap put [$basicItemData jget OPTIONS] [my jget options]
        $hashMap put [$basicItemData jget PERMISSIONS] [my jget permissions]
        $hashMap put [$basicItemData jget SPECIALS] [my jget specials]
        return $hashMap
    }
    

    method toVector {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "toVector"
        }
        set values [::BasicArrayListD new]
        $values add [my jget itemId]
        $values add [my jget number]
        $values add [my jget inBaskets]
        $values add [my jget weight]
        $values add [my jget enabled]
        $values add [my jget newOrUsed]
        $values add [my jget summary]
        $values add [my jget distributor]
        $values add [my jget idUsedByDistributor]
        $values add [my jget producedBy]
        $values add [my jget productionDate]
        $values add [my jget startProductionDate]
        $values add [my jget description]
        $values add [my jget keywords]
        $values add [my jget category]
        $values add [my jget type]
        $values add [my getSmallImage]
        $values add [my getMediumImage]
        $values add [my getLargeImage]
        set calendar [::Calendar::getInstance]
        set time [jstr [$calendar getTimeInMillis]]
        $values add $time
        $values add $time
        $values add [jstr [my jget price]]
        $values add [my jget comment]
        $values add [my jget customs]
        $values add [my getDownloads]
        $values add [my jget groups]
        $values add [my jget options]
        $values add [my jget permissions]
        $values add [my jget specials]
        return $values
    }
    

    method getKey {} {
        return [my getId]
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.BasicItem} ::BasicItem {::ItemInterface}

namespace eval ::BasicItem {
}


