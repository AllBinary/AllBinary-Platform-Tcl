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
# package views.admin.inventory.download
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DownloadableInventoryItemView}

if {[info object isa class ::AddFileValidationView]} {
    oo::define ::AddFileValidationView superclass ::DownloadableInventoryItemView
} else {
oo::class create ::AddFileValidationView {
    superclass ::DownloadableInventoryItemView
}
}

oo::define ::AddFileValidationView {
    method initDefaults_AddFileValidationView {} {
        my variable logUtil basicItemData
        set logUtil {}
        set basicItemData {}
    }
    method initFields_AddFileValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicItemData [::BasicItemData::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_AddFileValidationView
        next $transformInfoInterface
        my initFields_AddFileValidationView
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set command [[my getRequestHashMap] get [::GLOBALS2::staticGet_ADMINCOMMAND]]
            if {[expr {[[::StringValidationUtil::getInstance] isEmpty $command] || [expr {[expr {[jcompareto $command [::AddFileValidationView::staticGet_ADDPRODUCT]] != 0}] && [expr {[jcompareto $command [::AddFileValidationView::staticGet_ADDANOTHERDOWNLOADABLE]] != 0}]}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat "Invalid AdminCommand=" $command] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            try {
                set inventoryEntity [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
                my jset itemInterface [$inventoryEntity getItem [my jget id]]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil put "Existing Item With MoneyException" [self] [[my jget commonStrings] jget IS_VALID] $e
                }
            }
            if {[expr {[my jget itemInterface] eq {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Item Does Not Exist" [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            if {[expr {[[::BasicItemValidation new [my jget itemInterface]] isValid] == false}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "BasicItem is not valid" [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            set storeFrontInterface [::StoreFrontFactory::getInstance [[my getWeblisketSession] getStoreName]]
            set fullCategory [jstr [[[[::StringMaker new] append [::URLGLOBALS::getWebappPath]] append [$storeFrontInterface getCurrentHostNamePath]] append [[my jget itemInterface] getCategory]]]
            set categoryFile [::AbFile::createAbFile $fullCategory]
            if {[expr {![$categoryFile isDirectory]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat "Category Does Not Exist: " $fullCategory] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            set downloadableFileObject [[my getRequestHashMap] get [::DownloadItemData::staticGet_FILE]]
            if {[[::HttpFileUploadUtil::getInstance] isValid $downloadableFileObject]} {
                set fileItem $downloadableFileObject
                set fileName [$fileItem getName]
                set size [$fileItem getSize]
                ::HttpFileUploadUtil::log $fileItem
                if {[expr {[my isValid $fileName $size] eq false}]} {
                    return false
                } else {
                    my processFile $fileItem
                    [my getRequestHashMap] put [::DownloadItemData::staticGet_SIZE] [jstr $size]
                }
            } else {
                [my getRequestHashMap] remove [::DownloadItemData::staticGet_FILE]
            }
            set licenseFileObject [[my getRequestHashMap] get [::DownloadItemData::staticGet_LICENSE_FILE]]
            if {[[::HttpFileUploadUtil::getInstance] isValid $licenseFileObject]} {
                set fileItem $licenseFileObject
                set fileName [$fileItem getName]
                set size [$fileItem getSize]
                ::HttpFileUploadUtil::log $fileItem
                if {[expr {[my isValid $fileName $size] eq false}]} {
                } else {
                    my processFile $fileItem
                }
            } else {
                [my getRequestHashMap] remove [::DownloadItemData::staticGet_LICENSE_FILE]
            }
            set extraFilesObject [[my getRequestHashMap] get [::DownloadItemData::staticGet_EXTRA_FILES]]
            if {[[::HttpFileUploadUtil::getInstance] isValid $extraFilesObject]} {
                set fileItem $extraFilesObject
                set fileName [$fileItem getName]
                set size [$fileItem getSize]
                ::HttpFileUploadUtil::log $fileItem
                if {[expr {[my isValid $fileName $size] eq false}]} {
                } else {
                    my processFile $fileItem
                    my unzip $fileItem
                }
            } else {
                [my getRequestHashMap] remove [::DownloadItemData::staticGet_EXTRA_FILES]
            }
            set hashMap [my getRequestHashMap]
            $hashMap put [[my jget basicItemData] jget ID] [[my jget itemInterface] getId]
            set licenseObject [$hashMap get [::DownloadItemData::staticGet_LICENSE_FILE]]
            if {[expr {$licenseObject ne {}}]} {
                $hashMap put [::DownloadItemData::staticGet_LICENSE_FILE] [$licenseObject getName]
            } else {
                $hashMap put [::DownloadItemData::staticGet_LICENSE_FILE] [[::StringUtil::getInstance] jget EMPTY_STRING]
            }
            set fileObject [$hashMap get [::DownloadItemData::staticGet_FILE]]
            if {[expr {$fileObject ne {}}]} {
                $hashMap put [::DownloadItemData::staticGet_FILE] [$fileObject getName]
            } else {
                $hashMap put [::DownloadItemData::staticGet_FILE] [[::StringUtil::getInstance] jget EMPTY_STRING]
            }
            my jset downloadableItem [::DownloadableItem new $hashMap]
            set downloadableItemValidation [::DownloadableItemValidation new [my jget downloadableItem]]
            if {[expr {[$downloadableItemValidation isValid] == false}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "DownloadableItem is not valid" [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Exception in validation" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args fileName size
        my variable logUtil
        set fileData [::FileData::getInstance]
        if {[expr {$size > [$fileData jget MINDOWNLOADABLEFILESIZE]}]} {
            if {[expr {$size < [$fileData jget MAXDOWNLOADABLEFILESIZE]}]} {
                if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $fileName [$fileData jget MINLEN] [$fileData jget MAXLEN]]}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                        set stringBuffer [::StringMaker new]
                        $stringBuffer append "File name is not valid: "
                        $stringBuffer append $fileName
                        $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                    }
                    return false
                } else {
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "File Size To Large: "
                    $stringBuffer appendlong $size
                    $stringBuffer append ">"
                    $stringBuffer appendint [$fileData jget MAXDOWNLOADABLEFILESIZE]
                    $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "File Size To Small: "
                $stringBuffer appendlong $size
                $stringBuffer append ">"
                $stringBuffer appendint [$fileData jget MINDOWNLOADABLEFILESIZE]
                $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
            }
            return false
        }
        return true
            return
        }
        return [next {*}$args]
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    
    method validationInfo {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set stringBuffer [::StringMaker new]
            set command [[my getRequestHashMap] get [::GLOBALS2::staticGet_ADMINCOMMAND]]
            if {[expr {[[::StringValidationUtil::getInstance] isEmpty $command] || [expr {[expr {[jcompareto $command [::AddFileValidationView::staticGet_ADDPRODUCT]] != 0}] && [expr {[jcompareto $command [::AddFileValidationView::staticGet_ADDANOTHERDOWNLOADABLE]] != 0}]}]}]} {
                return [[::StringUtil::getInstance] jget EMPTY_STRING]
            }
            if {[expr {[my jget itemInterface] eq {}}]} {
                set ITEM_NOT_FOUND "Item Does Not Exist"
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF $ITEM_NOT_FOUND [self] "validationInfo()"
                }
                return $ITEM_NOT_FOUND
            }
            set basicItemValidation [::BasicItemValidation new [my jget itemInterface]]
            if {[expr {[$basicItemValidation isValid] == false}]} {
                $stringBuffer append [$basicItemValidation validationInfo]
                $stringBuffer append "<br/>"
            }
            set storeFrontInterface [::StoreFrontFactory::getInstance [[my getWeblisketSession] getStoreName]]
            set fullCategory [jstr [[[[::StringMaker new] append [::URLGLOBALS::getWebappPath]] append [$storeFrontInterface getCurrentHostNamePath]] append [[my jget itemInterface] getCategory]]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Category: " $fullCategory] [self] "validationInfo()"
            }
            set categoryFile [::AbFile::createAbFile $fullCategory]
            if {[expr {![$categoryFile isDirectory]}]} {
                $stringBuffer append "Category "
                $stringBuffer append [[my jget itemInterface] getCategory]
                $stringBuffer append " does not exist."
                $stringBuffer append "<br />"
            }
            set downloadableFileObject [[my getRequestHashMap] get [::DownloadItemData::staticGet_FILE]]
            if {[[::HttpFileUploadUtil::getInstance] isValid $downloadableFileObject]} {
                set fileItem $downloadableFileObject
                set fileName [$fileItem getName]
                set size [$fileItem getSize]
                my validationInfo $stringBuffer $fileName $size
            } else {
                $stringBuffer append "Download File Missing"
                $stringBuffer append "<br/>"
            }
            set licenseFileObject [[my getRequestHashMap] get [::DownloadItemData::staticGet_LICENSE_FILE]]
            if {[[::HttpFileUploadUtil::getInstance] isValid $licenseFileObject]} {
                set fileItem $licenseFileObject
                set fileName [$fileItem getName]
                set size [$fileItem getSize]
                my validationInfo $stringBuffer $fileName $size
            } else {
            }
            set extraFilesObject [[my getRequestHashMap] get [::DownloadItemData::staticGet_EXTRA_FILES]]
            if {[[::HttpFileUploadUtil::getInstance] isValid $extraFilesObject]} {
                set fileItem $extraFilesObject
                set fileName [$fileItem getName]
                set size [$fileItem getSize]
                my validationInfo $stringBuffer $fileName $size
            } else {
            }
            if {[expr {[my jget downloadableItem] ne {}}]} {
                set downloadableItemValidation [::DownloadableItemValidation new [my jget downloadableItem]]
                if {[expr {[$downloadableItemValidation isValid] == false}]} {
                    set log [$downloadableItemValidation validationInfo]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                        $logUtil putF $log [self] [[my jget commonStrings] jget IS_VALID]
                    }
                    $stringBuffer append $log
                    $stringBuffer append "<br/>"
                }
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                $logUtil put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Getting Validation Info"
        }
            return
        }
        if {[llength $args] == 3} {
            lassign $args stringBuffer fileName size
        set fileData [::FileData::getInstance]
        if {[expr {$size > [$fileData jget MINDOWNLOADABLEFILESIZE]}]} {
            if {[expr {$size < [$fileData jget MAXDOWNLOADABLEFILESIZE]}]} {
                if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $fileName [$fileData jget MINLEN] [$fileData jget MAXLEN]]}]} {
                    $stringBuffer append "File Name must be more than "
                    $stringBuffer appendint [$fileData jget MINLEN]
                    $stringBuffer append " and less than "
                    $stringBuffer appendint [$fileData jget MAXLEN]
                    $stringBuffer append " characters in length: "
                    $stringBuffer append $fileName
                    $stringBuffer append "<br/>"
                } else {
                }
            } else {
                $stringBuffer append "File Is Not The Right Size. "
                $stringBuffer appendint [$fileData jget MINDOWNLOADABLEFILESIZE]
                $stringBuffer append "< >"
                $stringBuffer appendint [$fileData jget MAXDOWNLOADABLEFILESIZE]
                $stringBuffer append "<br/>"
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.inventory.download.AddFileValidationView} ::AddFileValidationView {::ValidationComponentInterface}

namespace eval ::AddFileValidationView {
    variable ADDPRODUCTValue {}
    variable ADDPRODUCTSet 0
    proc staticGet_ADDPRODUCT {} {
        variable ADDPRODUCTValue
        variable ADDPRODUCTSet
        if {!$ADDPRODUCTSet} {
            set ADDPRODUCTSet 1
            set ADDPRODUCTValue "Finish"
        }
        return $ADDPRODUCTValue
    }
    proc staticSet_ADDPRODUCT {value} {
        variable ADDPRODUCTValue
        variable ADDPRODUCTSet
        set ADDPRODUCTSet 1
        set ADDPRODUCTValue $value
    }
    variable ADDANOTHERDOWNLOADABLEValue {}
    variable ADDANOTHERDOWNLOADABLESet 0
    proc staticGet_ADDANOTHERDOWNLOADABLE {} {
        variable ADDANOTHERDOWNLOADABLEValue
        variable ADDANOTHERDOWNLOADABLESet
        if {!$ADDANOTHERDOWNLOADABLESet} {
            set ADDANOTHERDOWNLOADABLESet 1
            set ADDANOTHERDOWNLOADABLEValue "Add Another"
        }
        return $ADDANOTHERDOWNLOADABLEValue
    }
    proc staticSet_ADDANOTHERDOWNLOADABLE {value} {
        variable ADDANOTHERDOWNLOADABLEValue
        variable ADDANOTHERDOWNLOADABLESet
        set ADDANOTHERDOWNLOADABLESet 1
        set ADDANOTHERDOWNLOADABLEValue $value
    }
}


