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
# package org.allbinary.business.user.commerce.inventory.item.download
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::DownloadableItemValidation]} {
    oo::define ::DownloadableItemValidation superclass ::Validation
} else {
oo::class create ::DownloadableItemValidation {
    superclass ::Validation
}
}

oo::define ::DownloadableItemValidation {
    method initDefaults_DownloadableItemValidation {} {
        my variable logUtil downloadableItem
        set logUtil {}
        set downloadableItem {}
    }
    method initFields_DownloadableItemValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {downloadableItem} {
        my initDefaults_DownloadableItemValidation
        next
        my initFields_DownloadableItemValidation
        my jset downloadableItem $downloadableItem
    }
    

    method isValid {} {
        my variable downloadableItem
        try {
            if {[expr {[expr {[expr {[$downloadableItem getId] eq {}}] || [expr {[[$downloadableItem getId] length] < 1}]}] || [expr {[[$downloadableItem getId] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                return false
            }
            if {[expr {[expr {[$downloadableItem getId] ne {}}] && [expr {![[::StringValidationUtil::getInstance] isNumber [$downloadableItem getId]]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$downloadableItem getSystem] eq {}}] || [expr {[[$downloadableItem getSystem] length] < 1}]}] || [expr {[[$downloadableItem getSystem] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$downloadableItem getPlatform] eq {}}] || [expr {[[$downloadableItem getPlatform] length] < 1}]}] || [expr {[[$downloadableItem getPlatform] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$downloadableItem getSpecialName] eq {}}] || [expr {[[$downloadableItem getSpecialName] length] < 0}]}] || [expr {[[$downloadableItem getSpecialName] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$downloadableItem getVersion] eq {}}] || [expr {[[$downloadableItem getVersion] length] < 1}]}] || [expr {[[$downloadableItem getVersion] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                return false
            }
            if {[expr {[expr {[expr {[$downloadableItem getChanges] eq {}}] || [expr {[[$downloadableItem getChanges] length] < 1}]}] || [expr {[[$downloadableItem getChanges] length] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                return false
            }
            if {[expr {[$downloadableItem getSize] eq {}}]} {
                return false
            } else {
                set size [jstr [$downloadableItem getSize]]
                if {[expr {[expr {[string length $size] < 1}] || [expr {[string length $size] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                    return false
                }
            }
            if {[expr {[$downloadableItem getValidTime] eq {}}]} {
                return false
            } else {
                set size [jstr [$downloadableItem getValidTime]]
                if {[expr {[expr {[string length $size] < 1}] || [expr {[string length $size] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                    return false
                }
            }
            if {[expr {[$downloadableItem getRetries] eq {}}]} {
                return false
            } else {
                set size [jstr [$downloadableItem getRetries]]
                if {[expr {[expr {[string length $size] < 1}] || [expr {[string length $size] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                    return false
                }
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        my variable downloadableItem
        try {
            set stringBuffer [::StringMaker new]
            if {[expr {[expr {[expr {[$downloadableItem getId] eq {}}] || [expr {[[$downloadableItem getId] length] < 1}]}] || [expr {[[$downloadableItem getId] length] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                $stringBuffer append "Id is invalid. Must be number < "
                $stringBuffer appendint [::AbSqlData::staticGet_MAXNUM]
                $stringBuffer append " and > 0 digits.<br/>"
            }
            if {[expr {[expr {[$downloadableItem getId] ne {}}] && [expr {![[::StringValidationUtil::getInstance] isNumber [$downloadableItem getId]]}]}]} {
                $stringBuffer append "Id is invalid. Must be > 0.<br/>"
            }
            if {[expr {[expr {[expr {[$downloadableItem getSystem] eq {}}] || [expr {[[$downloadableItem getSystem] length] < 1}]}] || [expr {[[$downloadableItem getSystem] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append "System value is invalid. Must be < "
                $stringBuffer appendint [::AbSqlData::staticGet_MAXSTRING]
                $stringBuffer append " and > 0 characters long.<br/>"
            }
            if {[expr {[expr {[expr {[$downloadableItem getPlatform] eq {}}] || [expr {[[$downloadableItem getPlatform] length] < 1}]}] || [expr {[[$downloadableItem getPlatform] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append "Platform value is invalid. Must be < "
                $stringBuffer appendint [::AbSqlData::staticGet_MAXSTRING]
                $stringBuffer append " and > 0 characters long.<br/>"
            }
            if {[expr {[expr {[expr {[$downloadableItem getSpecialName] eq {}}] || [expr {[[$downloadableItem getSpecialName] length] < 0}]}] || [expr {[[$downloadableItem getSpecialName] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append "Special Name value is invalid. Must be < "
                $stringBuffer appendint [::AbSqlData::staticGet_MAXSTRING]
                $stringBuffer append " and > 0 characters long.<br/>"
            }
            if {[expr {[expr {[expr {[$downloadableItem getVersion] eq {}}] || [expr {[[$downloadableItem getVersion] length] < 1}]}] || [expr {[[$downloadableItem getVersion] length] > [::AbSqlData::staticGet_MAXSTRING]}]}]} {
                $stringBuffer append "Version value is invalid. Must be < "
                $stringBuffer appendint [::AbSqlData::staticGet_MAXSTRING]
                $stringBuffer append " and > 0 characters long.<br/>"
            }
            if {[expr {[expr {[expr {[$downloadableItem getChanges] eq {}}] || [expr {[[$downloadableItem getChanges] length] < 0}]}] || [expr {[[$downloadableItem getChanges] length] > [::AbSqlData::staticGet_MAXBLOB]}]}]} {
                $stringBuffer append "Changes value is invalid. Must be < "
                $stringBuffer appendint [::AbSqlData::staticGet_MAXBLOB]
                $stringBuffer append " and >= 0 characters long.<br/>"
            }
            if {[expr {[$downloadableItem getSize] eq {}}]} {
                $stringBuffer append "File Size is null"
            } else {
                set size [jstr [$downloadableItem getSize]]
                if {[expr {[expr {[string length $size] < 1}] || [expr {[string length $size] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                    $stringBuffer append "File Size is invalid. Must be number < "
                    $stringBuffer appendint [::AbSqlData::staticGet_MAXNUM]
                    $stringBuffer append " and > 0 digits.<br/>"
                }
            }
            if {[expr {[$downloadableItem getValidTime] eq {}}]} {
                $stringBuffer append "Valid Time is null"
            } else {
                set size [jstr [$downloadableItem getValidTime]]
                if {[expr {[expr {[string length $size] < 1}] || [expr {[string length $size] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                    $stringBuffer append "Valid Time is invalid. Must be number < "
                    $stringBuffer appendint [::AbSqlData::staticGet_MAXNUM]
                    $stringBuffer append " and > 0 digits.<br/>"
                }
            }
            if {[expr {[$downloadableItem getRetries] eq {}}]} {
                $stringBuffer append "Retries is null"
            } else {
                set size [jstr [$downloadableItem getRetries]]
                if {[expr {[expr {[string length $size] < 1}] || [expr {[string length $size] > [::AbSqlData::staticGet_MAXNUM]}]}]} {
                    $stringBuffer append "Retries is invalid. Must be number < "
                    $stringBuffer appendint [::AbSqlData::staticGet_MAXNUM]
                    $stringBuffer append " and > 0 digits.<br/>"
                }
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Validating Form"
        }
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
}
jregisterclass {org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation} ::DownloadableItemValidation

namespace eval ::DownloadableItemValidation {
}


