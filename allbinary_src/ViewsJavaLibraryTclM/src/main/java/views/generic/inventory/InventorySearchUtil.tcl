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
# package views.generic.inventory

if {[info object isa class ::InventorySearchUtil]} {
    oo::define ::InventorySearchUtil superclass ::JObject
} else {
oo::class create ::InventorySearchUtil {
    superclass ::JObject
}
}

oo::define ::InventorySearchUtil {
    method initDefaults_InventorySearchUtil {} {
        my variable logUtil commonStrings commonPhoneStrings basicItemData
        set logUtil {}
        set commonStrings {}
        set commonPhoneStrings {}
        set basicItemData {}
    }
    method initFields_InventorySearchUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonPhoneStrings [::CommonPhoneStrings::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        return
    }

    constructor {} {
        my initDefaults_InventorySearchUtil
        next
        my initFields_InventorySearchUtil
    }
    
    

    method getBasicItemIdColumn {searchRequest} {
        my variable logUtil basicItemData
        set inventoryEntityInterface [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
        set storeFrontInterface [$searchRequest getStoreFront]
        set inventorySearchUtil [::InventoryColumnUtil::getInstance]
        set column [$inventorySearchUtil getColumnWhereLike $inventoryEntityInterface [$storeFrontInterface getCategoryPath] [$basicItemData jget ID]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            $logUtil putF [string cat "Number Of Items Found: " [jstr [$column size]]] [self] "search"
        }
        set subStoreVector [$storeFrontInterface getSubStores]
        set size [$subStoreVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set subStore [$subStoreVector get $index]
            set substoreIdColumn [$inventorySearchUtil getColumnWhereLike $inventoryEntityInterface $subStore [$basicItemData jget ID]]
            $column addAllList $substoreIdColumn
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            $logUtil putF [string cat "Number Of Items Found Including SubStores: " [jstr [$column size]]] [self] "search"
        }
        return $column
    }
    

    method getNoResults {viewDocumentInterface inventoryNode} {
        my variable commonPhoneStrings
        $inventoryNode appendChild [::ModDomHelper::createNameValueNodes [$viewDocumentInterface getDoc] [::SearchData::staticGet_TOTAL_NUMBER_PAGES] [$commonPhoneStrings jget ZERO]]
        $inventoryNode appendChild [::ModDomHelper::createNameValueNodes [$viewDocumentInterface getDoc] [::SearchData::staticGet_TOTAL_NUMBER_ITEMS] [$commonPhoneStrings jget ZERO]]
        set success [::XmlDocumentHelper::toString1 [$viewDocumentInterface getDoc]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGING]]} {
            [my jget logUtil] putF [string cat "No Results Xml: " $success] [self] "search"
        }
        return $success
    }
    

    method search {abeClientInformation searchRequest column} {
        try {
            set inventoryEntityInterface [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
            set searchParams [$searchRequest getParams]
            set startPage [junbox [$searchParams getStartPageInt] intValue]
            set endPage [junbox [$searchParams getEndPageInt] intValue]
            set pageLength [junbox [$searchParams getLengthInt] intValue]
            set savedPagesInRange 0
            set columnValueHashMap [$searchParams get]
            set keyword [[::Replace new "-" [[::CommonSeps::getInstance] jget SPACE]] all [$columnValueHashMap get [[my jget basicItemData] jget KEYWORDS]]]
            if {[[::StringValidationUtil::getInstance] isEmpty $keyword]} {
                return {}
            }
            set stringBuffer [::StringMaker new]
            if {[expr {$startPage >= 0}]} {
                if {[expr {$pageLength == 0}]} {
                    set pageLength [::SearchData::staticGet_DEFAULT_PAGE_LENGTH]
                }
                set MAXPAGES 100
                set productListingPages [jarray $MAXPAGES {} {ClassOrInterfaceType}]
                set documents [jarray $MAXPAGES {} {ClassOrInterfaceType}]
                set inventoryNodes [jarray $MAXPAGES {} {ClassOrInterfaceType}]
                set keyword [string toupper $keyword]
                set lastPage [expr {-1}]
                set numberOfResultsOnCurrentPage 0
                set numberOfResults 0
                set viewDocumentInterface [::TransformStoreDocumentFactory::getInstance $searchRequest]
                set inventoryNode [[$viewDocumentInterface getDoc] createElement [::InventoryData::staticGet_INVENTORY]]
                [$viewDocumentInterface getBaseNode] appendChild $inventoryNode
                $inventoryNode appendChild [::ModDomHelper::createNameValueNodes [$viewDocumentInterface getDoc] [::SearchData::staticGet_PAGE] [jstr $startPage]]
                if {[expr {[$searchRequest getFileBaseName] ne {}}]} {
                    $inventoryNode appendChild [$searchRequest getFileBaseNameNode [$viewDocumentInterface getDoc]]
                }
                set currentPage [expr {-1}]
                set size [$column size]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    set product [jstringfrom [$column get $index]]
                    set itemInterface [$inventoryEntityInterface getItem $product]
                    set keywords [$itemInterface getKeywords]
                    set keywords [string toupper $keywords]
                    if {[expr {[jstringfind $keywords $keyword first] != [expr {-1}]}]} {
                        if {[expr {[expr {[jint [expr {$currentPage + 1}]] >= $startPage}] && [expr {[jint [expr {$currentPage + 1}]] <= $endPage}]}]} {
                            set itemNode [[::BasicItemView new $itemInterface [::BasicArrayListD new]] toXmlNode [$viewDocumentInterface getDoc]]
                            $itemNode appendChild [::ModDomHelper::createNameValueNodes [$viewDocumentInterface getDoc] [::BasketData::staticGet_ITEMTOTALINBASKET] [[my jget commonPhoneStrings] jget ONE]]
                            $inventoryNode appendChild [$itemNode cloneNode true]
                        }
                        set currentPage [jint [expr {[jdiv [jint [expr {$numberOfResults + 1}]] $pageLength] - 1}]]
                        jpostincr numberOfResultsOnCurrentPage 1
                        if {[expr {$lastPage < $currentPage}]} {
                            if {[expr {[expr {$currentPage >= $startPage}] && [expr {$currentPage <= $endPage}]}]} {
                                $inventoryNode appendChild [::ModDomHelper::createNameValueNodes [$viewDocumentInterface getDoc] [::SearchData::staticGet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE] [jstr $numberOfResultsOnCurrentPage]]
                                $documents set $currentPage [$viewDocumentInterface getDoc]
                                $inventoryNodes set $currentPage $inventoryNode
                                jpostincr savedPagesInRange 1
                                set viewDocumentInterface [::TransformStoreDocumentFactory::getInstance $searchRequest]
                                set inventoryNode [[$viewDocumentInterface getDoc] createElement [::InventoryData::staticGet_INVENTORY]]
                                [$viewDocumentInterface getBaseNode] appendChild $inventoryNode
                                $inventoryNode appendChild [::ModDomHelper::createNameValueNodes [$viewDocumentInterface getDoc] [::SearchData::staticGet_PAGE] [jstr [jint [expr {$currentPage + 1}]]]]
                                if {[expr {[$searchRequest getFileBaseName] ne {}}]} {
                                    $inventoryNode appendChild [$searchRequest getFileBaseNameNode [$viewDocumentInterface getDoc]]
                                }
                            }
                            set lastPage $currentPage
                            set numberOfResultsOnCurrentPage 0
                        }
                        jpostincr numberOfResults 1
                        if {[expr {$lastPage >= [jint [expr {$MAXPAGES - 1}]]}]} {
                            break
                        }
                    }
                }
                if {[expr {[expr {$numberOfResultsOnCurrentPage > 0}] && [expr {[expr {[jint [expr {$currentPage + 1}]] >= $startPage}] && [expr {[jint [expr {$currentPage + 1}]] <= $endPage}]}]}]} {
                    $inventoryNode appendChild [::ModDomHelper::createNameValueNodes [$viewDocumentInterface getDoc] [::SearchData::staticGet_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE] [jstr [jint [expr {$numberOfResultsOnCurrentPage - 1}]]]]
                    $documents set [jint [expr {$lastPage + 1}]] [$viewDocumentInterface getDoc]
                    $inventoryNodes set [jint [expr {$lastPage + 1}]] $inventoryNode
                    jpostincr savedPagesInRange 1
                }
                if {[expr {$numberOfResultsOnCurrentPage > 0}]} {
                    jpostincr lastPage 1
                }
                if {[expr {$endPage > [jint [expr {$MAXPAGES - 1}]]}]} {
                    set endPage [jint [expr {$MAXPAGES - 1}]]
                }
                for {set index $startPage} {[expr {$index <= $endPage}]} {jpostincr index 1} {
                    if {[expr {$index <= $lastPage}]} {
                        set tempDocument [$documents get $index]
                        [$inventoryNodes get $index] appendChild [::ModDomHelper::createNameValueNodes $tempDocument [::SearchData::staticGet_TOTAL_NUMBER_PAGES] [jstr [jint [expr {$lastPage + 1}]]]]
                        [$inventoryNodes get $index] appendChild [::ModDomHelper::createNameValueNodes $tempDocument [::SearchData::staticGet_TOTAL_NUMBER_ITEMS] [jstr $numberOfResults]]
                        for {set pageIndex 0} {[expr {$pageIndex <= $lastPage}]} {jpostincr pageIndex 1} {
                            $stringBuffer delete 0 [$stringBuffer length]
                            $stringBuffer append [$searchRequest getFileBaseName]
                            if {[expr {[$stringBuffer length] > 0}]} {
                                if {[expr {$pageIndex != 0}]} {
                                    $stringBuffer append [jstr $pageIndex]
                                }
                                [$inventoryNodes get $index] appendChild [::ModDomHelper::createNameValueNodes $tempDocument [::SearchData::staticGet_PAGE_INFO] [jstr $pageIndex] [jstr $stringBuffer]]
                            } else {
                                [$inventoryNodes get $index] appendChild [::ModDomHelper::createNameValueNodes $tempDocument [::SearchData::staticGet_PAGE_INFO] [jstr $pageIndex] [::SearchData::staticGet_SEARCH]]
                            }
                        }
                        set success [::XmlDocumentHelper::toString1 $tempDocument]
                        $productListingPages set $index [[::StoreTransformer new $abeClientInformation [::TransformInfoHttpSearch new $searchRequest]] translate $success]
                    }
                }
                if {[expr {$savedPagesInRange == 0}]} {
                    set result [my getNoResults $viewDocumentInterface $inventoryNode]
                    $productListingPages set 0 [[::StoreTransformer new $abeClientInformation [::TransformInfoHttpSearch new $searchRequest]] translate $result]
                }
                return $productListingPages
            } else {
                return {}
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRODUCTSEARCHLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget FAILURE] [self] "search" $e
            }
            return {}
        }
    }
}
jregisterclass {views.generic.inventory.InventorySearchUtil} ::InventorySearchUtil

namespace eval ::InventorySearchUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InventorySearchUtil new]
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
        return [::InventorySearchUtil::staticGet_instance]
    }
}


