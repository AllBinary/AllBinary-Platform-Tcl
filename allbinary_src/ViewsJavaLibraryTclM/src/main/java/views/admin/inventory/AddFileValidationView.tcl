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

if {[info object isa class ::AddFileValidationView]} {
    oo::define ::AddFileValidationView superclass ::InventoryItemView
} else {
oo::class create ::AddFileValidationView {
    superclass ::InventoryItemView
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
            if {[expr {[[::StringValidationUtil::getInstance] isEmpty $command] || [expr {[expr {[jcompareto $command [::AddFileValidationView::staticGet_ADDPRODUCT]] != 0}] && [expr {[jcompareto $command [::AddFileValidationView::staticGet_NEXTSTEP]] != 0}]}]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "Invalid AdminCommand: "
                    $stringBuffer append $command
                    $stringBuffer append " must be: "
                    $stringBuffer append [::AddFileValidationView::staticGet_ADDPRODUCT]
                    $stringBuffer append " or "
                    $stringBuffer append [::AddFileValidationView::staticGet_NEXTSTEP]
                    $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            set basicItemValidation [::BasicItemValidation new [my jget itemInterface]]
            if {[expr {[$basicItemValidation isValid] == false}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [$basicItemValidation validationInfo] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            set storeFrontInterface [::StoreFrontFactory::getInstance [[my getWeblisketSession] getStoreName]]
            [my jget itemInterface] setCategory [string cat [$storeFrontInterface getCategoryPath] [[my jget itemInterface] getCategory]]
            set fullCategory [jstr [[[[::StringMaker new] append [::URLGLOBALS::getWebappPath]] append [$storeFrontInterface getCurrentHostNamePath]] append [[my jget itemInterface] getCategory]]]
            set categoryFile [::AbFile::createAbFile $fullCategory]
            if {[expr {![$categoryFile isDirectory]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat "Category Does Not Exist: " $fullCategory] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            if {[expr {[[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem [[my jget itemInterface] getId]] ne {}}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF "Item Already Exists" [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            set imageFileItemObject [[my getRequestHashMap] get [[my jget basicItemData] jget IMAGE]]
            if {[[::HttpFileUploadUtil::getInstance] isValid $imageFileItemObject]} {
                set fileItem $imageFileItemObject
                set fileName [$fileItem getName]
                set size [$fileItem getSize]
                ::HttpFileUploadUtil::log $fileItem
                if {[expr {[my isValid $fileName $size] eq false}]} {
                    return false
                }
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
        if {[expr {$size > [$fileData jget MINIMAGEFILESIZE]}]} {
            if {[expr {$size < [$fileData jget MAXIMAGEFILESIZE]}]} {
                if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $fileName [$fileData jget MINLEN] [$fileData jget MAXLEN]]}]} {
                    return false
                } else {
                    set pathData [::AbPathData::getInstance]
                    set extension [$pathData getExtension $fileName]
                    set uploadMedia [::UploadMediaSingleton::getInstance]
                    if {[expr {[expr {![$uploadMedia isWriterSupported $extension]}] && [expr {![$uploadMedia isReaderSupported $extension]}]}]} {
                        return false
                    }
                }
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append "File Size To Large: "
                    $stringBuffer appendlong $size
                    $stringBuffer append ">"
                    $stringBuffer appendint [$fileData jget MAXIMAGEFILESIZE]
                    $logUtil putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            my processImageFiles
        } else {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "File Size To Small: "
                $stringBuffer appendlong $size
                $stringBuffer append ">"
                $stringBuffer appendint [$fileData jget MINIMAGEFILESIZE]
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
            if {[expr {[[::StringValidationUtil::getInstance] isEmpty $command] || [expr {[expr {[jcompareto $command [::AddFileValidationView::staticGet_ADDPRODUCT]] != 0}] && [expr {[jcompareto $command [::AddFileValidationView::staticGet_NEXTSTEP]] != 0}]}]}]} {
                return [[::StringUtil::getInstance] jget EMPTY_STRING]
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
                $stringBuffer append " does not exist.<br />"
            }
            try {
                if {[expr {[[[::InventoryEntityFactory::getInstance] getInventoryEntityInstance] getItem [[my jget itemInterface] getId]] ne {}}]} {
                    $stringBuffer append "Id is already in use. Refresh the page for a valid id.<br/>"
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
                set fileName [$fileItem getName]
                set fileItemFieldName [$fileItem getFieldName]
                set size [$fileItem getSize]
                my validationInfo $stringBuffer $fileName $fileItemFieldName $size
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
        if {[llength $args] == 4} {
            lassign $args stringBuffer fileName fileItemFieldName size
        set fileData [::FileData::getInstance]
        if {[expr {$size > [$fileData jget MINIMAGEFILESIZE]}]} {
            if {[expr {[jcompareto $fileItemFieldName [[my jget basicItemData] jget IMAGE]] == 0}]} {
                if {[expr {$size < [$fileData jget MAXIMAGEFILESIZE]}]} {
                    if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $fileName [$fileData jget MINLEN] [$fileData jget MAXLEN]]}]} {
                        $stringBuffer append "FileName must be >"
                        $stringBuffer appendint [$fileData jget MINLEN]
                        $stringBuffer append " and <"
                        $stringBuffer appendint [$fileData jget MAXLEN]
                        $stringBuffer append "<br/>"
                    } else {
                        set pathData [::AbPathData::getInstance]
                        set extension [$pathData getExtension $fileName]
                        set uploadMedia [::UploadMediaSingleton::getInstance]
                        if {[expr {[expr {![$uploadMedia isWriterSupported $extension]}] && [expr {![$uploadMedia isReaderSupported $extension]}]}]} {
                            $stringBuffer append "Image type: "
                            $stringBuffer append $extension
                            $stringBuffer append " not supported.<br />"
                        }
                    }
                } else {
                    $stringBuffer append "Image File Is To Large. "
                    $stringBuffer appendint [$fileData jget MINIMAGEFILESIZE]
                    $stringBuffer append " < > "
                    $stringBuffer appendint [$fileData jget MAXIMAGEFILESIZE]
                    $stringBuffer append "<br/>"
                }
            }
        } else {
            $stringBuffer append "Image File Is To Small. "
            $stringBuffer appendint [$fileData jget MINIMAGEFILESIZE]
            $stringBuffer append " < > "
            $stringBuffer appendint [$fileData jget MAXIMAGEFILESIZE]
            $stringBuffer append "<br/>"
        }
            return
        }
        return [next {*}$args]
    }
    
    
    

    method getTransformInfoInterface {} {
        return [my [jsupermethod [self class] getTransformInfoInterface]]
    }
}
jregisterclass {views.admin.inventory.AddFileValidationView} ::AddFileValidationView {::ValidationComponentInterface}

namespace eval ::AddFileValidationView {
    variable ADDPRODUCTValue {}
    variable ADDPRODUCTSet 0
    proc staticGet_ADDPRODUCT {} {
        variable ADDPRODUCTValue
        variable ADDPRODUCTSet
        if {!$ADDPRODUCTSet} {
            set ADDPRODUCTSet 1
            set ADDPRODUCTValue "Add Product"
        }
        return $ADDPRODUCTValue
    }
    proc staticSet_ADDPRODUCT {value} {
        variable ADDPRODUCTValue
        variable ADDPRODUCTSet
        set ADDPRODUCTSet 1
        set ADDPRODUCTValue $value
    }
    variable NEXTSTEPValue {}
    variable NEXTSTEPSet 0
    proc staticGet_NEXTSTEP {} {
        variable NEXTSTEPValue
        variable NEXTSTEPSet
        if {!$NEXTSTEPSet} {
            set NEXTSTEPSet 1
            set NEXTSTEPValue [string cat [[::CommonLabels::getInstance] jget NEXT] " Step"]
        }
        return $NEXTSTEPValue
    }
    proc staticSet_NEXTSTEP {value} {
        variable NEXTSTEPValue
        variable NEXTSTEPSet
        set NEXTSTEPSet 1
        set NEXTSTEPValue $value
    }
}


