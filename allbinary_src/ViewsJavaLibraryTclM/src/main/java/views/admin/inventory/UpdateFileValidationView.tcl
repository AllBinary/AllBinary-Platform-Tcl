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
# package views.admin.inventory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InventoryItemView}

if {[info object isa class ::UpdateFileValidationView]} {
    oo::define ::UpdateFileValidationView superclass ::InventoryItemView
} else {
oo::class create ::UpdateFileValidationView {
    superclass ::InventoryItemView
}
}

oo::define ::UpdateFileValidationView {
    method initDefaults_UpdateFileValidationView {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_UpdateFileValidationView {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_UpdateFileValidationView
        next $transformInfoInterface
        my initFields_UpdateFileValidationView
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set command [[my getRequestHashMap] get [::GLOBALS2::staticGet_ADMINCOMMAND]]
            if {[expr {[expr {$command eq {}}] || [expr {[jcompareto $command [::UpdateFileValidationView::staticGet_UPDATEPRODUCT]] != 0}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat "Invalid AdminCommand=" $command] [self] [[my jget commonStrings] jget IS_VALID]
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
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::URLGLOBALS::getWebappPath]
            $stringBuffer append [$storeFrontInterface getCurrentHostNamePath]
            $stringBuffer append [[my jget itemInterface] getCategory]
            set fullCategory [jstr $stringBuffer]
            set categoryFile [::AbFile::createAbFile $fullCategory]
            if {[expr {![$categoryFile isDirectory]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat "Category Does Not Exist: " $fullCategory] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            set inventoryEntity [[::InventoryEntityFactory::getInstance] getInventoryEntityInstance]
            if {[expr {[$inventoryEntity getItem [[my jget itemInterface] getId]] eq {}}]} {
                return false
            }
            set anyType [[my getRequestHashMap] get [[my jget basicItemData] jget IMAGE]]
            if {[[::HttpFileUploadUtil::getInstance] isValid $anyType]} {
                set fileItem $anyType
                set size [$fileItem getSize]
                set fileName [$fileItem getName]
                ::HttpFileUploadUtil::log $fileItem
                if {[expr {[my isValid $fileName $size] eq false}]} {
                    return false
                }
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil put "Exception in validation" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args fileName size
        set fileData [::FileData::getInstance]
        if {[expr {$size > [$fileData jget MINIMAGEFILESIZE]}]} {
            if {[expr {$size < [$fileData jget MAXIMAGEFILESIZE]}]} {
                if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $fileName [$fileData jget MINLEN] [$fileData jget MAXLEN]]}]} {
                    return false
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "File Size To Large: "
                    $stringBuffer appendlong $size
                    $stringBuffer append ">"
                    $stringBuffer appendint [$fileData jget MAXIMAGEFILESIZE]
                    [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            my processImageFiles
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
        set stringBuffer [::StringMaker new]
        set command [[my getRequestHashMap] get [::GLOBALS2::staticGet_ADMINCOMMAND]]
        if {[expr {[expr {$command eq {}}] || [expr {[jcompareto $command [::UpdateFileValidationView::staticGet_UPDATEPRODUCT]] != 0}]}]} {
            return [[::CommonSeps::getInstance] jget SPACE]
        }
        $stringBuffer append [[::BasicItemValidation new [my jget itemInterface]] validationInfo]
        set storeFrontInterface [::StoreFrontFactory::getInstance [[my getWeblisketSession] getStoreName]]
        set fullCategory [string cat [string cat [jstr [::URLGLOBALS::getWebappPath]] [$storeFrontInterface getCurrentHostNamePath]] [[my jget itemInterface] getCategory]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Category: " $fullCategory] [self] "validationInfo()"
        }
        try {
            if {[expr {[[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem [[my jget itemInterface] getId]] eq {}}]} {
                $stringBuffer append "Item does not exist.<br>"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "Existing Item With MoneyException" [self] "validationInfo()"
            }
        }
        set anyType [[my getRequestHashMap] get [[my jget basicItemData] jget IMAGE]]
        if {[[::HttpFileUploadUtil::getInstance] isValid $anyType]} {
            set fileItem $anyType
            set size [$fileItem getSize]
            set fileName [$fileItem getName]
            set fileItemFieldName [$fileItem getFieldName]
            my validationInfo $stringBuffer $fileName $fileItemFieldName $size
        }
        return [jstr $stringBuffer]
            return
        }
        if {[llength $args] == 4} {
            lassign $args stringBuffer fileName fileItemFieldName size
        set fileData [::FileData::getInstance]
        if {[expr {$size > [$fileData jget MINIMAGEFILESIZE]}]} {
            if {[expr {[jcompareto $fileItemFieldName [[my jget basicItemData] jget IMAGE]] == 0}]} {
                if {[expr {$size < [$fileData jget MAXIMAGEFILESIZE]}]} {
                    if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $fileName [$fileData jget MINLEN] [$fileData jget MAXLEN]]}]} {
                        $stringBuffer append "FileName must be >"
                        $stringBuffer appendint [$fileData jget MINLEN]
                        $stringBuffer append "and <"
                        $stringBuffer appendint [$fileData jget MAXLEN]
                        $stringBuffer append "<br />"
                    }
                } else {
                    $stringBuffer append "Image File Is Not The Right Size. "
                    $stringBuffer appendint [$fileData jget MINIMAGEFILESIZE]
                    $stringBuffer append "< > "
                    $stringBuffer appendint [$fileData jget MAXIMAGEFILESIZE]
                    $stringBuffer append "<br />"
                }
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
jregisterclass {views.admin.inventory.UpdateFileValidationView} ::UpdateFileValidationView {::ValidationComponentInterface}

namespace eval ::UpdateFileValidationView {
    variable UPDATEPRODUCTValue {}
    variable UPDATEPRODUCTSet 0
    proc staticGet_UPDATEPRODUCT {} {
        variable UPDATEPRODUCTValue
        variable UPDATEPRODUCTSet
        if {!$UPDATEPRODUCTSet} {
            set UPDATEPRODUCTSet 1
            set UPDATEPRODUCTValue [[::CommonStrings::getInstance] jget UPDATE]
        }
        return $UPDATEPRODUCTValue
    }
    proc staticSet_UPDATEPRODUCT {value} {
        variable UPDATEPRODUCTValue
        variable UPDATEPRODUCTSet
        set UPDATEPRODUCTSet 1
        set UPDATEPRODUCTValue $value
    }
}


