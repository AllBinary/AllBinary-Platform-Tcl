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
# package views.admin.inventory.listings

if {[info object isa class ::ProductListing]} {
    oo::define ::ProductListing superclass ::JObject
} else {
oo::class create ::ProductListing {
    superclass ::JObject
}
}

oo::define ::ProductListing {
    method initDefaults_ProductListing {} {
        my variable logUtil directory basicItemData storeFronts staticPages inventory searchRequest INVENTORY
        set logUtil {}
        set directory {}
        set basicItemData {}
        set storeFronts {}
        set staticPages {}
        set inventory {}
        set searchRequest {}
        set INVENTORY {}
    }
    method initFields_ProductListing {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset directory [::Directory::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        
        
        
        
        my jset INVENTORY ".InventoryView"
        return
    }
    
    constructor {searchRequest} {
        my initDefaults_ProductListing
        next
        my initFields_ProductListing
        my jset searchRequest $searchRequest
        my jset storeFronts [::StoreFrontsEntity new]
        my jset staticPages [::StaticPagesEntity new]
        my jset inventory [::InventoryEntity new]
    }
    

    method getHashSet {storeFront} {
        my variable basicItemData inventory
        set inventoryColumnUtil [::InventoryColumnUtil::getInstance]
        set keywords [$inventoryColumnUtil getColumnWhereLike $inventory [$storeFront getCategoryPath] [$basicItemData jget KEYWORDS]]
        set subStoreVector [$storeFront getSubStores]
        set size [$subStoreVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set subStore [$subStoreVector get $index]
            set substoreKeywords [$inventoryColumnUtil getColumnWhereLike $inventory [string cat [[::AbPathData::getInstance] jget SEPARATOR] $subStore] [$basicItemData jget CATEGORY]]
            $keywords addAllList $substoreKeywords
        }
        set uniqueTokens [::UniqueTokens new]
        set keywordHashSet [$uniqueTokens getWhithoutDashesAndSkipNumberOnlyTokens $keywords]
        return $keywordHashSet
    }
    

    method savePage {file data} {
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget STATICPAGEGENERATIONLOGGING]]} {
            $logUtil putF [string cat "Creating File: " $file] [self] "generateAll()"
        }
        set newFile [::AbFile::createAbFile $file]
        if {[$newFile exists]} {
            $newFile delete
        }
        $newFile createNewFile
        if {[$newFile exists]} {
            set idOutData [[::DataOutputStreamFactory::getInstance] getInstanceForAbFile $newFile]
            $idOutData writeBytes $data
            $idOutData flush
            [::StreamUtil::getInstance] close $idOutData
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget STATICPAGEGENERATIONLOGGING]]} {
                $logUtil putF [string cat "Wrote Total Bytes: " [jstr [$newFile length]]] [self] "generateAll()"
            }
        } else {
            ::error [jexception Exception [string cat "Could Not Create: " $file]]
        }
    }
    

    method create {keywordData keywordFilenameHashMap vector staticPath} {
        my variable searchRequest
        set stringBuffer [::StringMaker new]
        set hashMap [::SpecialCharacterUtil::getHashMap]
        $hashMap put [[::CommonSeps::getInstance] jget SPACE] [[::StringUtil::getInstance] jget EMPTY_STRING]
        set pageName [[::Replace new $hashMap] all $keywordData]
        set searchParams [$searchRequest getParams]
        $searchParams add [[my jget basicItemData] jget KEYWORDS] $keywordData
        $searchParams setStartPage [[::CommonPhoneStrings::getInstance] jget ZERO]
        $searchRequest setParams $searchParams
        $searchRequest setFileBaseName $pageName
        set abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        set inventorySearchUtil [::InventorySearchUtil::getInstance]
        set productListingPages [$inventorySearchUtil search $abeClientInformation $searchRequest $vector]
        for {set index 0} {[expr {$index < [$productListingPages length]}]} {jpostincr index 1} {
            if {[expr {[$productListingPages get $index] eq {}}]} {
                break
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget STATICPAGEGENERATIONLOGGING]]} {
                [my jget logUtil] putF [string cat "Saving Listing: " [jstr $index]] [self] "generateAll()"
            }
            set indexStr [[::StringUtil::getInstance] jget EMPTY_STRING]
            if {[expr {$index > 0}]} {
                set indexStr [jstr $index]
            }
            $keywordFilenameHashMap put $keywordData [string cat $pageName $indexStr]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append [jstr $staticPath]
            $stringBuffer append $pageName
            $stringBuffer append $indexStr
            $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
            $stringBuffer append [[::InputOutputTypeData::getInstance] jget DEFAULT]
            set file [jstr $stringBuffer]
            if {[expr {![[my jget directory] create $staticPath]}]} {
                ::error [jexception Exception [string cat "Could Not Create Directory: " [jstr $staticPath]]]
            }
            my savePage $file [$productListingPages get $index]
        }
    }
    

    method addStaticPageInfoToDatabase {storeFront keywordFilenameHashMap} {
        set keywordHashSet [$keywordFilenameHashMap keySet]
        set keywordArray [$keywordHashSet toArray]
        set size [$keywordArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set insertVector [::BasicArrayListD new]
            set keywordData [$keywordArray get $index]
            set fileName [$keywordFilenameHashMap get $keywordData]
            $insertVector add [$storeFront getName]
            $insertVector add $keywordData
            $insertVector add $fileName
            [my jget staticPages] insert $insertVector
        }
    }
    
    method generateAll {args} {
        if {[llength $args] == 0} {
        my variable searchRequest
        try {
            set storeFront [$searchRequest getStoreFront]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getWebappPath]
            $stringBuffer append [$storeFront getName]
            $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
            $stringBuffer append [$storeFront getStaticPath]
            set staticPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget STATICPAGEGENERATIONLOGGING]]} {
                [my jget logUtil] putF [string cat "Store Static Pages Path: " [jstr $staticPath]] [self] "generateAll()"
            }
            set keywordHashSet [my getHashSet $storeFront]
            set keywordArray [$keywordHashSet toArray]
            set size [$keywordArray length]
            set keywordFilenameHashMap [[::StdUtil::getInstance] createHashMap]
            if {[expr {$size == 0}]} {
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append "Products For "
                $stringBuffer append [$storeFront getName]
                $stringBuffer append " Store Not Found"
                return [jstr $stringBuffer]
            }
            set inventorySearchUtil [::InventorySearchUtil::getInstance]
            set vector [$inventorySearchUtil getBasicItemIdColumn $searchRequest]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set keywordData [$keywordArray get $index]
                if {[expr {[string length $keywordData] > 1}]} {
                    my create $keywordData $keywordFilenameHashMap $vector $staticPath
                }
            }
            my addStaticPageInfoToDatabase $storeFront $keywordFilenameHashMap
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append "Static Files Generated Successfully For "
            $stringBuffer append [$storeFront getName]
            $stringBuffer append " it used packages "
            $stringBuffer append [$storeFront getPackageLocation]
            $stringBuffer append [my jget INVENTORY]
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args storeName
        my variable storeFronts searchRequest
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {$storeName ne {}}]} {
                if {[expr {[jcompareto $storeName [::GLOBALS2::staticGet_GENERATEALLSTORES]] != 0}]} {
                    $searchRequest setStoreFront [$storeFronts getStoreFrontInterface $storeName]
                    $stringBuffer append [my generateAll]
                    $stringBuffer append "<br />"
                } else {
                    set storeFrontVector [$storeFronts getStoreFrontNames]
                    set size [$storeFrontVector size]
                    for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                        set storeName [$storeFrontVector get $index]
                        $searchRequest setStoreFront [$storeFronts getStoreFrontInterface $storeName]
                        $stringBuffer append [my generateAll]
                        $stringBuffer append "<br />"
                    }
                }
            } else {
                return "Generation Failed No Store Specified<br/>"
            }
            $stringBuffer append "All Static Pages Generated<br/>"
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {views.admin.inventory.listings.ProductListing} ::ProductListing {::ProductListingInterface}

namespace eval ::ProductListing {
}


