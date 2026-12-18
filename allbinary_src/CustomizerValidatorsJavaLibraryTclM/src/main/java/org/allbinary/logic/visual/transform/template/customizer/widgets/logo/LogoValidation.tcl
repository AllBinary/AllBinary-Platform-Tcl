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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Validation}

if {[info object isa class ::LogoValidation]} {
    oo::define ::LogoValidation superclass ::Validation
} else {
oo::class create ::LogoValidation {
    superclass ::Validation
}
}

oo::define ::LogoValidation {
    method initDefaults_LogoValidation {} {
        my variable logUtil logoFileItem logoAbPath logoFile isFile
        set logUtil {}
        set logoFileItem {}
        set logoAbPath {}
        set logoFile {}
        set isFile false
    }
    method initFields_LogoValidation {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_LogoValidation
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_LogoValidation_1 {*}$jctorArgs]
                next 
                my initFields_LogoValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_LogoValidation_2 {*}$jctorArgs]
                next 
                my initFields_LogoValidation
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_LogoValidation_3 {*}$jctorArgs]
                next 
                my initFields_LogoValidation
                break
            }
            ::error "No matching LogoValidation constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_LogoValidation_1 {} {
        my jset isFile false
        my jset logoAbPath {}
        my jset logoFile {}
    }
    
    method jctor_LogoValidation_2 {node} {
        my jset isFile false
        my jset logoAbPath [::AbPath new [[::DomSearchHelper::getNode [[::LogoData::getInstance] jget IMAGEPATH] [$node getChildNodes]] getNodeValue] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my jset logoFile [[::DomSearchHelper::getNode [[::LogoData::getInstance] jget IMAGEFILENAME] [$node getChildNodes]] getNodeValue]
    }
    
    method jctor_LogoValidation_3 {hashMap} {
        my jset isFile true
        my getFormData $hashMap
    }
    

    method getFormData {hashMap} {
        my variable logoFileItem logoFile
        my jset logoFileItem [$hashMap get [[::LogoData::getInstance] jget IMAGE]]
        my jset logoAbPath [::AbPath new [$hashMap get [[::LogoData::getInstance] jget IMAGEPATH]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        if {[expr {$logoFileItem ne {}}]} {
            my jset logoFile [[::HttpRequestUtil::getInstance] generateFileName [$logoFileItem getName]]
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "HashMap: "
            $stringBuffer append [jstr $hashMap]
            $stringBuffer append "\nLogoFileName: "
            $stringBuffer append $logoFile
            [my jget logUtil] putF [jstr $stringBuffer] [self] "getFormData()"
        }
    }
    
    method isValid {args} {
        if {[llength $args] == 0} {
        my variable logUtil logoFileItem logoAbPath logoFile
        try {
            set valid true
            set fileData [::FileData::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF "LogoValidation" [self] [[my jget commonStrings] jget IS_VALID]
            }
            if {[expr {![[::StringValidationUtil::getInstance] isValidRequired [jstr $logoAbPath] 0 512]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat "logoPath is invalid: " [jstr $logoAbPath]] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $logoFile [$fileData jget MINLEN] [$fileData jget MAXLEN]]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                    $logUtil putF [string cat "logoFile is invalid: " $logoFile] [self] [[my jget commonStrings] jget IS_VALID]
                }
                return false
            }
            if {[my jget isFile]} {
                if {[expr {$logoFileItem eq {}}]} {
                    return false
                }
                if {[expr {[expr {[$logoFileItem getSize] > [$fileData jget MAXIMAGEFILESIZE]}] || [expr {[$logoFileItem getSize] < [$fileData jget MINIMAGEFILESIZE]}]}]} {
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                        $logUtil putF [string cat [string cat [string cat "Image File Is Not The Right Size. " [jstr [$fileData jget MINIMAGEFILESIZE]]] "< > "] [jstr [$fileData jget MAXIMAGEFILESIZE]]] [self] [[my jget commonStrings] jget IS_VALID]
                    }
                    return false
                }
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "Logo Validation: " [jstr $valid]] [self] [[my jget commonStrings] jget IS_VALID]
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put "Failed to validate form" [self] [[my jget commonStrings] jget IS_VALID] $e
            }
            return false
        }
            return
        }
        return [next {*}$args]
    }
    

    method validationInfo {} {
        try {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Logo is not valid."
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
    

    method toHashMap {} {
        my variable logoFile
        set stringUtil [::StringUtil::getInstance]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [[::LogoData::getInstance] jget IMAGE] [$stringUtil jget EMPTY_STRING]
        if {[expr {$logoFile ne {}}]} {
            $hashMap put [[::LogoData::getInstance] jget IMAGEPATH] [jstr [my jget logoAbPath]]
            $hashMap put [[::LogoData::getInstance] jget IMAGEFILENAME] $logoFile
        } else {
            $hashMap put [[::LogoData::getInstance] jget IMAGEPATH] {}
            $hashMap put [[::LogoData::getInstance] jget IMAGEFILENAME] $logoFile
        }
        return $hashMap
    }
    

    method toXmlNode {document} {
        set hashMap [my toHashMap]
        return [::ModDomHelper::createNameValueNodes $document [[::LogoData::getInstance] jget NAME] $hashMap]
    }
    

    method processLogoFile {} {
        my variable logoAbPath logoFile
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Processing logoFile: "
            $stringBuffer append [jstr $logoAbPath]
            $stringBuffer append $logoFile
            [my jget logUtil] putF [jstr $stringBuffer] [self] "processLogoFile()"
        }
        [::LogoImageFileUtil new $logoAbPath $logoFile] saveFiles [my jget logoFileItem]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation} ::LogoValidation {::DomNodeInterface}

namespace eval ::LogoValidation {
}


