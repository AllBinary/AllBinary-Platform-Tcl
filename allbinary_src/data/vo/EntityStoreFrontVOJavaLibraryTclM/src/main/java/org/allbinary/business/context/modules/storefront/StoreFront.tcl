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
# package org.allbinary.business.context.modules.storefront

if {[info object isa class ::StoreFront]} {
    oo::define ::StoreFront superclass ::JObject
} else {
oo::class create ::StoreFront {
    superclass ::JObject
}
}

oo::define ::StoreFront {
    method initDefaults_StoreFront {} {
        my variable logUtil commonStrings directory stringUtil abPathUtil name basketName homeHostName homeHostNamePath hostName hostNamePath testHomeHostName testHomeHostNamePath testHostName testHostNamePath imagePath staticPath categoryPath inventoryControl contextConfigurationInterface subStores tagLocation packageLocation ftp ftpPath ftpUserName ftpPassword testFtp testFtpPath testFtpUserName testFtpPassword timeCreated lastModified MINCHAR MINSTORENAMELENGTH MAXCHAR EMPTY_STRING ONE_EMPTY_STRING_ARRAY
        set logUtil {}
        set commonStrings {}
        set directory {}
        set stringUtil {}
        set abPathUtil {}
        set name {}
        set basketName {}
        set homeHostName {}
        set homeHostNamePath {}
        set hostName {}
        set hostNamePath {}
        set testHomeHostName {}
        set testHomeHostNamePath {}
        set testHostName {}
        set testHostNamePath {}
        set imagePath {}
        set staticPath {}
        set categoryPath {}
        set inventoryControl {}
        set contextConfigurationInterface {}
        set subStores {}
        set tagLocation {}
        set packageLocation {}
        set ftp {}
        set ftpPath {}
        set ftpUserName {}
        set ftpPassword {}
        set testFtp {}
        set testFtpPath {}
        set testFtpUserName {}
        set testFtpPassword {}
        set timeCreated {}
        set lastModified {}
        set MINCHAR 0
        set MINSTORENAMELENGTH 0
        set MAXCHAR 0
        set EMPTY_STRING {}
        set ONE_EMPTY_STRING_ARRAY {}
    }
    method initFields_StoreFront {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset directory [::Directory::getInstance]
        my jset stringUtil [::StringUtil::getInstance]
        my jset abPathUtil [::AbPathUtil::getInstance]
        my jset name [[my jget stringUtil] jget EMPTY_STRING]
        my jset basketName [[my jget stringUtil] jget EMPTY_STRING]
        my jset homeHostName [[my jget stringUtil] jget EMPTY_STRING]
        my jset homeHostNamePath [[my jget abPathUtil] jget NO_ABPATH]
        my jset hostName [[my jget stringUtil] jget EMPTY_STRING]
        my jset hostNamePath [[my jget abPathUtil] jget NO_ABPATH]
        my jset testHomeHostName [[my jget stringUtil] jget EMPTY_STRING]
        my jset testHomeHostNamePath [[my jget abPathUtil] jget NO_ABPATH]
        my jset testHostName [[my jget stringUtil] jget EMPTY_STRING]
        my jset testHostNamePath [[my jget abPathUtil] jget NO_ABPATH]
        my jset imagePath [[my jget abPathUtil] jget NO_ABPATH]
        my jset staticPath [[my jget abPathUtil] jget NO_ABPATH]
        my jset categoryPath [[my jget abPathUtil] jget NO_ABPATH]
        my jset inventoryControl [[my jget stringUtil] jget EMPTY_STRING]
        
        my jset subStores [[my jget stringUtil] jget EMPTY_STRING]
        my jset tagLocation [[my jget stringUtil] jget EMPTY_STRING]
        my jset packageLocation [[my jget stringUtil] jget EMPTY_STRING]
        my jset ftp [[my jget stringUtil] jget EMPTY_STRING]
        my jset ftpPath [[my jget abPathUtil] jget NO_ABPATH]
        my jset ftpUserName [[my jget stringUtil] jget EMPTY_STRING]
        my jset ftpPassword [[my jget stringUtil] jget EMPTY_STRING]
        my jset testFtp [[my jget stringUtil] jget EMPTY_STRING]
        my jset testFtpPath [[my jget abPathUtil] jget NO_ABPATH]
        my jset testFtpUserName [[my jget stringUtil] jget EMPTY_STRING]
        my jset testFtpPassword [[my jget stringUtil] jget EMPTY_STRING]
        my jset timeCreated [[my jget stringUtil] jget EMPTY_STRING]
        my jset lastModified [[my jget stringUtil] jget EMPTY_STRING]
        my jset MINCHAR 0
        my jset MINSTORENAMELENGTH 1
        my jset MAXCHAR 255
        my jset EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        my jset ONE_EMPTY_STRING_ARRAY [[::StringUtil::getInstance] jget ONE_EMPTY_STRING_ARRAY]
        return
    }
    
    constructor {args} {
        my initDefaults_StoreFront
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_StoreFront_1 {*}$jctorArgs]
                next 
                my initFields_StoreFront
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HttpServletRequest}]} {
                lassign $jctorArgs request
                lappend jctorCalls [list jctor_StoreFront_2 {*}$jctorArgs]
                next 
                my initFields_StoreFront
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs hashMap
                lappend jctorCalls [list jctor_StoreFront_3 {*}$jctorArgs]
                next 
                my initFields_StoreFront
                break
            }
            ::error "No matching StoreFront constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_StoreFront_1 {} {
        my jset contextConfigurationInterface [::ContextConfiguration new]
    }
    
    method jctor_StoreFront_2 {request} {
        my getFormData [[::RequestParams new $request] toHashMap]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGING]]} {
            [my jget logUtil] putF "TWB- needs update for adding and updating context configuration - currently defaults to admin context config" [self] "StoreFront"
        }
        my setContextConfigurationInterface [[::ContextConfigurationInterfaceFactory::getInstance] getInstance "Admin"]
    }
    
    method jctor_StoreFront_3 {hashMap} {
        my getFormData $hashMap
        set domDocumentString [$hashMap get [[::StoreFrontData::getInstance] jget CONFIGURATION]]
        if {[expr {$domDocumentString eq {}}]} {
            set document [::DomDocumentHelper::create $domDocumentString]
            my setContextConfigurationInterface [[::ContextConfigurationInterfaceFactory::getInstance] getInstance $document]
        }
    }
    

    method isColumn {columnName} {
        if {[expr {[expr {[jcompareto $columnName [[::StoreFrontData::getInstance] jget NAME]] == 0}] || [expr {[jcompareto $columnName [::UserData::staticGet_MAINEMAIL]] == 0}]}]} {
            return true
        } else {
            return false
        }
    }
    
    method createPath {args} {
        if {[llength $args] == 2} {
            lassign $args key hashMap
        return [::AbPath new [my create [my jget EMPTY_STRING] $key $hashMap] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            return
        }
        if {[llength $args] == 3} {
            lassign $args append key hashMap
        return [::AbPath new [my create $append $key $hashMap] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            return
        }
        return [next {*}$args]
    }
    
    

    method get {key hashMap} {
        return [my create [my jget EMPTY_STRING] $key $hashMap]
    }
    

    method create {append key hashMap} {
        set path [$hashMap get $key]
        if {[[::StringValidationUtil::getInstance] isEmpty $path]} {
            return [my jget EMPTY_STRING]
        } else {
            if {[my isColumn $path]} {
                return [string cat [jstr [$hashMap get $path]] $append]
            } else {
                return $path
            }
        }
    }
    

    method getFormData {storeHashMap} {
        set storeFrontData [::StoreFrontData::getInstance]
        my jset name [$storeHashMap get [$storeFrontData jget NAME]]
        my jset basketName [$storeHashMap get [$storeFrontData jget NAME]]
        my jset homeHostName [$storeHashMap get [$storeFrontData jget HOMEHOSTNAME]]
        my jset homeHostNamePath [my createPath [$storeFrontData jget HOMEHOSTNAMEPATH] $storeHashMap]
        my jset hostName [$storeHashMap get [$storeFrontData jget HOSTNAME]]
        my jset hostNamePath [my createPath [$storeFrontData jget HOSTNAMEPATH] $storeHashMap]
        my jset testHomeHostName [$storeHashMap get [$storeFrontData jget TESTHOMEHOSTNAME]]
        my jset testHomeHostNamePath [my createPath [$storeFrontData jget TESTHOMEHOSTNAMEPATH] $storeHashMap]
        my jset testHostName [$storeHashMap get [$storeFrontData jget TESTHOSTNAME]]
        my jset testHostNamePath [my createPath [$storeFrontData jget TESTHOSTNAMEPATH] $storeHashMap]
        my jset imagePath [my createPath [::StoreFront::staticGet_RESOURCES] [$storeFrontData jget IMAGEPATH] $storeHashMap]
        my jset staticPath [my createPath [string cat " Products" [[::AbPathData::getInstance] jget SEPARATOR]] [$storeFrontData jget STATICPATH] $storeHashMap]
        my jset categoryPath [my createPath [::StoreFront::staticGet_RESOURCES] [$storeFrontData jget CATEGORYPATH] $storeHashMap]
        my jset inventoryControl [$storeHashMap get [$storeFrontData jget INVENTORYCONTROL]]
        my jset subStores [$storeHashMap get [$storeFrontData jget SUBSTORES]]
        my jset tagLocation [$storeHashMap get [$storeFrontData jget TAGLOCATION]]
        my jset packageLocation [$storeHashMap get [$storeFrontData jget PACKAGELOCATION]]
        my jset ftp [$storeHashMap get [$storeFrontData jget FTP]]
        my jset ftpPath [my createPath [$storeFrontData jget FTPPATH] $storeHashMap]
        my jset ftpUserName [$storeHashMap get [$storeFrontData jget FTPUSERNAME]]
        my jset ftpPassword [$storeHashMap get [$storeFrontData jget FTPPASSWORD]]
        my jset testFtp [$storeHashMap get [$storeFrontData jget TESTFTP]]
        my jset testFtpPath [my createPath [$storeFrontData jget TESTFTPPATH] $storeHashMap]
        my jset testFtpUserName [$storeHashMap get [$storeFrontData jget TESTFTPUSERNAME]]
        my jset testFtpPassword [$storeHashMap get [$storeFrontData jget TESTFTPPASSWORD]]
        my jset timeCreated [$storeHashMap get [[::EntryData::getInstance] jget TIMECREATED]]
        my jset lastModified [$storeHashMap get [[::EntryData::getInstance] jget LASTMODIFIED]]
    }
    

    method isNameValid {} {
        my variable name
        if {[expr {![[::StringValidationUtil::getInstance] isValidRequired $name [my jget MINSTORENAMELENGTH] [my jget MAXCHAR]]}]} {
            return false
        } else {
            set isEscapedCharactersContained false
            set storeNameEscaped [::StringEscapeUtils::escapeHtml3 $name]
            if {[expr {[jcompareto $name $storeNameEscaped] != 0}]} {
                set isEscapedCharactersContained true
            }
            set stringValidationUtil [::StringValidationUtil::getInstance]
            set isSpacesContained false
            if {[$stringValidationUtil containsSpaces $name]} {
                set isSpacesContained true
            }
            if {[expr {$isSpacesContained || $isEscapedCharactersContained}]} {
                set hashMap [::SpecialCharacterUtil::getHashMap]
                $hashMap put [jarrayfrom [list [[::CommonSeps::getInstance] jget SPACE]] {ClassOrInterfaceType}] [my jget ONE_EMPTY_STRING_ARRAY]
                my jset name [[::Replace new $hashMap] all $name]
            }
        }
        return true
    }
    

    method isValid {} {
        my variable MINCHAR MAXCHAR
        set valid true
        set valid [my isNameValid]
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {![$stringValidationUtil isValidRequired [my jget basketName] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget homeHostName] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget homeHostNamePath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget hostName] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [jstr [my jget hostNamePath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget testHomeHostName] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget testHomeHostNamePath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget testHostName] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget testHostNamePath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [jstr [my jget imagePath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [jstr [my jget staticPath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [jstr [my jget categoryPath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget inventoryControl] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget subStores] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget tagLocation] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget packageLocation] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget ftp] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget ftpPath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget ftpUserName] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget ftpPassword] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget testFtp] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget testFtpPath]] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget testFtpUserName] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget testFtpPassword] $MINCHAR $MAXCHAR]}]} {
            set valid false
        }
        if {[expr {[junbox $valid booleanValue] == true}]} {
            return true
        } else {
            return false
        }
    }
    

    method nameValidationInfo {} {
        my variable MAXCHAR
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {![$stringValidationUtil isValidRequired [my jget name] [my jget MINCHAR] $MAXCHAR]}]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Name is invalid. Must be < "
            $stringBuffer appendint $MAXCHAR
            $stringBuffer append " and > 0 characters.<br>"
            return [jstr $stringBuffer]
        }
        return [my jget EMPTY_STRING]
    }
    

    method validationInfo {} {
        my variable MINCHAR MAXCHAR
        try {
            set stringValidationUtil [::StringValidationUtil::getInstance]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [my nameValidationInfo]
            if {[expr {![$stringValidationUtil isValidRequired [my jget basketName] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append "Basket name is invalid. Must be < "
                $stringBuffer appendint $MAXCHAR
                $stringBuffer append " and > 0 characters.<br>"
            }
            if {[expr {![$stringValidationUtil isValidRequired [my jget homeHostName] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append "Home host name is invalid. Must be < "
                $stringBuffer appendint $MAXCHAR
                $stringBuffer append " and > 0 characters.<br>"
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget homeHostNamePath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append "Home host name path is invalid. Must be < "
                $stringBuffer appendint $MAXCHAR
                $stringBuffer append " and > 0 characters.<br>"
            }
            if {[expr {![$stringValidationUtil isValidRequired [my jget hostName] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append "Host name is invalid. Must be < "
                $stringBuffer appendint $MAXCHAR
                $stringBuffer append " and > 0 characters.<br>"
            }
            if {[expr {![$stringValidationUtil isValidRequired [jstr [my jget hostNamePath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append "Host name path is invalid. Must be < "
                $stringBuffer appendint $MAXCHAR
                $stringBuffer append " and > 0 characters.<br>"
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget testHomeHostName] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Test home host name is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget testHomeHostNamePath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Test home host name path is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget testHostName] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Test host name is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget testHostNamePath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Test host name path is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidRequired [jstr [my jget imagePath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Image path is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidRequired [jstr [my jget staticPath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Static path is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidRequired [jstr [my jget categoryPath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Category path is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidRequired [my jget inventoryControl] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Inventory control is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget subStores] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Sub stores is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget tagLocation] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Tag location is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidRequired [my jget packageLocation] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Package location is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget ftp] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Ftp is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget ftpPath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Ftp path is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget ftpUserName] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Ftp username is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget ftpPassword] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Ftp password is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget testFtp] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Test ftp is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [jstr [my jget testFtpPath]] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Test ftp Path is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget testFtpUserName] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Test ftp username is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
            }
            if {[expr {![$stringValidationUtil isValidNotRequired [my jget testFtpPassword] $MINCHAR $MAXCHAR]}]} {
                $stringBuffer append [string cat [string cat "Test ftp password is invalid. Must be < " [jstr $MAXCHAR]] " and > 0 characters.<br>"]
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
    

    method getTestHtmlPath {} {
        return [expr {[::URLGLOBALS::getTestHtmlPath] + [my getCurrentHostNamePath]}]
    }
    

    method getCurrentHostName {} {
        set location [my jget EMPTY_STRING]
        if {[::URLGLOBALS::isTestingMode]} {
            set location [my getTestHostName]
        } else {
            set location [my getHostName]
        }
        return $location
    }
    

    method getCurrentHostNamePath {} {
        set location [my jget EMPTY_STRING]
        if {[::URLGLOBALS::isTestingMode]} {
            set location [my getTestHostNamePath]
        } else {
            set location [my getHostNamePath]
        }
        return $location
    }
    

    method getCurrentHomeHostName {} {
        set location [my jget EMPTY_STRING]
        if {[::URLGLOBALS::isTestingMode]} {
            set location [my getTestHomeHostName]
        } else {
            set location [my getHomeHostName]
        }
        return $location
    }
    

    method getCurrentHomeHostNamePath {} {
        set location [my jget EMPTY_STRING]
        if {[::URLGLOBALS::isTestingMode]} {
            set location [my getTestHomeHostNamePath]
        } else {
            set location [my getHomeHostNamePath]
        }
        return $location
    }
    

    method getName {} {
        return [my jget name]
    }
    

    method getBasketName {} {
        return [my jget basketName]
    }
    

    method getHomeHostName {} {
        return [my jget homeHostName]
    }
    

    method getHomeHostNamePath {} {
        return [jstr [my jget homeHostNamePath]]
    }
    

    method getHostName {} {
        return [my jget hostName]
    }
    

    method getHostNamePath {} {
        return [jstr [my jget hostNamePath]]
    }
    

    method getTestHomeHostName {} {
        return [my jget testHomeHostName]
    }
    

    method getTestHomeHostNamePath {} {
        return [jstr [my jget testHomeHostNamePath]]
    }
    

    method getTestHostName {} {
        return [my jget testHostName]
    }
    

    method getTestHostNamePath {} {
        return [jstr [my jget testHostNamePath]]
    }
    

    method getStaticPath {} {
        return [jstr [my jget staticPath]]
    }
    

    method getCategoryPath {} {
        return [jstr [my jget categoryPath]]
    }
    

    method getInventoryControl {} {
        return [my jget inventoryControl]
    }
    

    method getSubStores {} {
        try {
            set tokenizer [::Tokenizer new [[::CommonSeps::getInstance] jget SEMICOLON]]
            set subStoreVector [$tokenizer getTokensFromString [my jget subStores] [::BasicArrayListD new]]
            return $subStoreVector
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method getTagLocation {} {
        return [my jget tagLocation]
    }
    
    method getPackageLocation {args} {
        if {[llength $args] == 0} {
        return [my jget packageLocation]
            return
        }
        if {[llength $args] == 1} {
            lassign $args value
        my jset packageLocation $value
            return
        }
        return [next {*}$args]
    }
    

    method getFtp {} {
        return [my jget ftp]
    }
    

    method getFtpUserName {} {
        return [my jget ftpUserName]
    }
    

    method getFtpPassword {} {
        return [my jget ftpPassword]
    }
    

    method getTestFtp {} {
        return [my jget testFtp]
    }
    

    method getTestFtpUserName {} {
        return [my jget testFtpUserName]
    }
    

    method getTestFtpPassword {} {
        return [my jget testFtpPassword]
    }
    

    method getFtpPath {} {
        return [jstr [my jget ftpPath]]
    }
    

    method getTestFtpPath {} {
        return [jstr [my jget testFtpPath]]
    }
    

    method getTimeCreated {} {
        return [my jget timeCreated]
    }
    

    method getLastModified {} {
        return [my jget lastModified]
    }
    

    method setName {value} {
        my jset name $value
    }
    

    method setBasketName {value} {
        my jset basketName $value
    }
    

    method setHomeHostName {value} {
        my jset homeHostName $value
    }
    

    method setHomeHostNamePath {value} {
        my jset homeHostNamePath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method setHostName {value} {
        my jset hostName $value
    }
    

    method setHostNamePath {value} {
        my jset hostNamePath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method setTestHomeHostName {value} {
        my jset testHomeHostName $value
    }
    

    method setTestHomeHostNamePath {value} {
        my jset testHomeHostNamePath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method setTestHostName {value} {
        my jset testHostName $value
    }
    

    method setTestHostNamePath {value} {
        my jset testHostNamePath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method setImagePath {value} {
        my jset imagePath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method setStaticPath {value} {
        my jset staticPath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method setCategoryPath {value} {
        my jset categoryPath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method setSubStores {value} {
        my jset subStores $value
    }
    

    method setTagLocation {value} {
        my jset tagLocation $value
    }
    

    method setPackageLocation {value} {
        my jset packageLocation $value
    }
    

    method setInventoryControl {value} {
        my jset inventoryControl $value
    }
    
    

    method setFtp {value} {
        my jset ftp $value
    }
    

    method setFtpUserName {value} {
        my jset ftpUserName $value
    }
    

    method setFtpPassword {value} {
        my jset ftpPassword $value
    }
    

    method setTestFtp {value} {
        my jset testFtp $value
    }
    

    method setTestFtpUserName {value} {
        my jset testFtpUserName $value
    }
    

    method setTestFtpPassword {value} {
        my jset testFtpPassword $value
    }
    

    method setTimeCreated {value} {
        my jset timeCreated $value
    }
    

    method setLastModified {value} {
        my jset lastModified $value
    }
    

    method setFtpPath {value} {
        my jset ftpPath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method setTestFtpPath {value} {
        my jset testFtpPath [::AbPath new $value [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method createDirectories {} {
        my variable directory
        set storeAbPath [::AbPath new [string cat [::URLGLOBALS::getWebappPath] [jstr [my getCurrentHomeHostNamePath]]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        if {[expr {![$directory create $storeAbPath]}]} {
            return false
        }
        if {[expr {![$directory create [::AbPath new [expr {$storeAbPath + [my getCategoryPath]}] [[::StringUtil::getInstance] jget EMPTY_STRING]]]}]} {
            return false
        }
        if {[expr {![$directory create [::AbPath new [expr {$storeAbPath + [my getStaticPath]}] [[::StringUtil::getInstance] jget EMPTY_STRING]]]}]} {
            return false
        }
        return true
    }
    

    method install {current total} {
        try {
            if {[expr {![my createDirectories]}]} {
                ::error [jexception Exception "Unable to create store directories"]
            }
            set stringBuffer [::StringMaker new]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append [::URLGLOBALS::getMainPath]
            $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
            set viewPath [jstr $stringBuffer]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append $viewPath
            $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget INSTALLPATH]
            set fromDirectoryAbPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append $viewPath
            $stringBuffer append "special"
            $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
            set fromSpecialDirectoryAbPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append $viewPath
            $stringBuffer append [my getName]
            $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
            set toDirectoryAbPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            if {[expr {$current == 0}]} {
                if {[expr {![[my jget directory] create $toDirectoryAbPath]}]} {
                    ::error [jexception Exception [string cat "Unable to create store view directory: " [jstr $toDirectoryAbPath]]]
                }
            }
            set viewTotal [jdiv [jint [expr {$total * 85}]] 100]
            set installTotal [jdiv [jint [expr {$total * 93}]] 100]
            if {[expr {$current < $viewTotal}]} {
                set file [::AbFile::createAbFileFromAbPath $fromSpecialDirectoryAbPath]
                if {[$file isDirectory]} {
                    set halfViewTotal [jdiv $viewTotal 2]
                    if {[expr {$current < $halfViewTotal}]} {
                        my installViews $fromSpecialDirectoryAbPath $toDirectoryAbPath $current $halfViewTotal
                    } elseif {[expr {$current < $viewTotal}]} {
                        my installViews $fromDirectoryAbPath $toDirectoryAbPath [jint [expr {$current - $halfViewTotal}]] [jint [expr {$viewTotal - $halfViewTotal}]]
                    }
                } else {
                    my installViews $fromDirectoryAbPath $toDirectoryAbPath $current $viewTotal
                }
            } elseif {[expr {$current < $installTotal}]} {
                my installResources $fromDirectoryAbPath [jint [expr {$current - $viewTotal}]] [jint [expr {$installTotal - $viewTotal}]]
            } else {
                my installMedia $fromDirectoryAbPath [jint [expr {$current - $installTotal}]] [jint [expr {$total - $installTotal}]]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "install()" $e
            }
            ::error $e
        }
    }
    

    method installViews {fromDirectoryAbPath toDirectoryAbPath current total} {
        [::FileUtil::getInstance] copyDirectoryPortion $fromDirectoryAbPath $toDirectoryAbPath true false $current $total
    }
    

    method installResources {fromDirectoryAbPath current total} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jstr $fromDirectoryAbPath]
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append "Resources"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        set installCategoryAbPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        $stringBuffer delete 0 [$stringBuffer length]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [my getCurrentHomeHostNamePath]
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append [my getCategoryPath]
        set categoryAbPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        [::FileUtil::getInstance] copyDirectoryPortion $installCategoryAbPath $categoryAbPath true false $current $total
    }
    

    method installMedia {fromDirectoryAbPath current total} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jstr $fromDirectoryAbPath]
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget TEMPLATEPATH]
        $stringBuffer append "images"
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        set viewStoreImagesDirectoryAbPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        set storeAbPath [::AbPath new [string cat [::URLGLOBALS::getWebappPath] [jstr [my getCurrentHomeHostNamePath]]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        [::FileUtil::getInstance] copyDirectoryPortion $viewStoreImagesDirectoryAbPath $storeAbPath true false $current $total
    }
    

    method toVector {} {
        set dataVector [::BasicArrayListD new]
        $dataVector add [my jget name]
        $dataVector add [my jget homeHostName]
        $dataVector add [jstr [my jget homeHostNamePath]]
        $dataVector add [my jget hostName]
        $dataVector add [jstr [my jget hostNamePath]]
        $dataVector add [my jget testHomeHostName]
        $dataVector add [jstr [my jget testHomeHostNamePath]]
        $dataVector add [my jget testHostName]
        $dataVector add [jstr [my jget testHostNamePath]]
        $dataVector add [jstr [my jget imagePath]]
        $dataVector add [jstr [my jget staticPath]]
        $dataVector add [jstr [my jget categoryPath]]
        $dataVector add [my jget inventoryControl]
        set contextConfigurationDomDocumentMapping [::ContextConfigurationDomDocumentMapping new [my getContextConfigurationInterface]]
        $dataVector add [$contextConfigurationDomDocumentMapping toDomDocumentString]
        $dataVector add [my jget subStores]
        $dataVector add [my jget tagLocation]
        $dataVector add [my jget packageLocation]
        $dataVector add [my jget ftp]
        $dataVector add [jstr [my jget ftpPath]]
        $dataVector add [my jget ftpUserName]
        $dataVector add [my jget ftpPassword]
        $dataVector add [my jget testFtp]
        $dataVector add [jstr [my jget testFtpPath]]
        $dataVector add [my jget testFtpUserName]
        $dataVector add [my jget testFtpPassword]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $dataVector add $time
        $dataVector add $time
        return $dataVector
    }
    

    method toHashMap {} {
        set storeFrontData [::StoreFrontData::getInstance]
        set dataHashMap [[::StdUtil::getInstance] createHashMap]
        $dataHashMap put [$storeFrontData jget NAME] [my jget name]
        $dataHashMap put [$storeFrontData jget HOMEHOSTNAME] [my jget homeHostName]
        $dataHashMap put [$storeFrontData jget HOMEHOSTNAMEPATH] [jstr [my jget homeHostNamePath]]
        $dataHashMap put [$storeFrontData jget HOSTNAME] [my jget hostName]
        $dataHashMap put [$storeFrontData jget HOSTNAMEPATH] [jstr [my jget hostNamePath]]
        $dataHashMap put [$storeFrontData jget TESTHOMEHOSTNAME] [my jget testHomeHostName]
        $dataHashMap put [$storeFrontData jget TESTHOMEHOSTNAMEPATH] [jstr [my jget testHomeHostNamePath]]
        $dataHashMap put [$storeFrontData jget TESTHOSTNAME] [my jget testHostName]
        $dataHashMap put [$storeFrontData jget TESTHOSTNAMEPATH] [jstr [my jget testHostNamePath]]
        $dataHashMap put [$storeFrontData jget IMAGEPATH] [jstr [my jget imagePath]]
        $dataHashMap put [$storeFrontData jget STATICPATH] [jstr [my jget staticPath]]
        $dataHashMap put [$storeFrontData jget CATEGORYPATH] [jstr [my jget categoryPath]]
        $dataHashMap put [$storeFrontData jget INVENTORYCONTROL] [my jget inventoryControl]
        set contextConfigurationDomDocumentMapping [::ContextConfigurationDomDocumentMapping new [my getContextConfigurationInterface]]
        $dataHashMap put [$storeFrontData jget CONFIGURATION] [$contextConfigurationDomDocumentMapping toDomDocumentString]
        $dataHashMap put [$storeFrontData jget SUBSTORES] [my jget subStores]
        $dataHashMap put [$storeFrontData jget TAGLOCATION] [my jget tagLocation]
        $dataHashMap put [$storeFrontData jget PACKAGELOCATION] [my jget packageLocation]
        $dataHashMap put [$storeFrontData jget FTP] [my jget ftp]
        $dataHashMap put [$storeFrontData jget FTPPATH] [jstr [my jget ftpPath]]
        $dataHashMap put [$storeFrontData jget FTPUSERNAME] [my jget ftpUserName]
        $dataHashMap put [$storeFrontData jget FTPPASSWORD] [my jget ftpPassword]
        $dataHashMap put [$storeFrontData jget TESTFTP] [my jget testFtp]
        $dataHashMap put [$storeFrontData jget TESTFTPPATH] [jstr [my jget testFtpPath]]
        $dataHashMap put [$storeFrontData jget TESTFTPUSERNAME] [my jget testFtpUserName]
        $dataHashMap put [$storeFrontData jget TESTFTPPASSWORD] [my jget testFtpPassword]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $dataHashMap put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        return $dataHashMap
    }
    

    method getKey {} {
        return [my getName]
    }
    

    method getContextConfigurationInterface {} {
        return [my jget contextConfigurationInterface]
    }
    

    method setContextConfigurationInterface {contextConfigurationInterface} {
        my jset contextConfigurationInterface $contextConfigurationInterface
    }
}
jregisterclass {org.allbinary.business.context.modules.storefront.StoreFront} ::StoreFront {::StoreFrontInterface}

namespace eval ::StoreFront {
    variable RESOURCESValue {}
    variable RESOURCESSet 0
    proc staticGet_RESOURCES {} {
        variable RESOURCESValue
        variable RESOURCESSet
        if {!$RESOURCESSet} {
            set RESOURCESSet 1
            set RESOURCESValue [string cat " Resources" [[::AbPathData::getInstance] jget SEPARATOR]]
        }
        return $RESOURCESValue
    }
    proc staticSet_RESOURCES {value} {
        variable RESOURCESValue
        variable RESOURCESSet
        set RESOURCESSet 1
        set RESOURCESValue $value
    }
}


