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
# package org.allbinary.logic.visual.transform
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbTransformer}

if {[info object isa class ::BasicTransformer]} {
    oo::define ::BasicTransformer superclass ::AbTransformer
} else {
oo::class create ::BasicTransformer {
    superclass ::AbTransformer
}
}

oo::define ::BasicTransformer {
    method initDefaults_BasicTransformer {} {
        my variable logUtil streamUtil abeClientInformation
        set logUtil {}
        set streamUtil {}
        set abeClientInformation {}
    }
    method initFields_BasicTransformer {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset streamUtil [::StreamUtil::getInstance]
        
        return
    }
    
    constructor {abeClientInformation transformInfoInterface} {
        my initDefaults_BasicTransformer
        next $transformInfoInterface
        my initFields_BasicTransformer
        my jset abeClientInformation $abeClientInformation
        my setTemplateAsInputStream
    }
    

    method setEncryptedTemplateFileAsInputStream {file} {
        my variable logUtil streamUtil
        set outputStream {}
        set inputStream {}
        try {
            set outputStream [::ByteArrayOutputStream new]
            set inputStream [::AbFileInputStream::createFromAbFile $file]
            set outputStream [$streamUtil get $inputStream $outputStream [jarray 16384 0 {BYTE}]]
            set abCrypt [::AbCrypt new [::KeySpecFactory::staticGet_DESEDE] [[::AbKeys::getInstance] getKey [my jget abeClientInformation] [$file getAbsolutePath]]]
            set decrypted [$abCrypt decrypt [$outputStream toByteArray]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [string cat "Decrypted Template: \n" [jstr [jstringfrom $decrypted]]] [self] "setEncryptedTemplateFileAsInputStream(file)"
            }
            my setInputStream [::ByteArrayInputStream new $decrypted]
            my setURIResolver [::BasicUriResolver new [[::TransformInfoTemplateData::getInstance] jget ENCRYPTED_EXTENSION]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set stringBuffer [::StringMaker new]
                $stringBuffer append "Failed to get Encrypted File: "
                $stringBuffer append [$file getPath]
                $stringBuffer append " \nName:"
                $stringBuffer append [$file getName]
                $logUtil put [jstr $stringBuffer] [self] "setEncryptedTemplateFileAsInputStream()" $e
            }
            ::error $e
        } finally {
            $streamUtil close $outputStream
            $streamUtil close $inputStream
        }
    }
    

    method setEncryptedTemplateAsInputStream {} {
        my variable logUtil streamUtil
        set outputStream {}
        set inputStream {}
        try {
            set outputStream [::ByteArrayOutputStream new]
            set inputStream [::ByteArrayInputStream new [[[my getTransformInfoInterface] getTemplate] getBytes]]
            set outputStream [$streamUtil get $inputStream $outputStream [jarray 16384 0 {BYTE}]]
            set abCrypt [::AbCrypt new [::KeySpecFactory::staticGet_DESEDE] [[::AbKeys::getInstance] getKey [my jget abeClientInformation] [[my getTransformInfoInterface] getName]]]
            set decrypted [$abCrypt decrypt [$outputStream toByteArray]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [string cat "Decrypted Template: \n" [jstr $decrypted]] [self] "setEncryptedTemplateAsInputStream()"
            }
            my setInputStream [::ByteArrayInputStream new $decrypted]
            my setURIResolver [::BasicUriResolver new [[::TransformInfoTemplateData::getInstance] jget ENCRYPTED_EXTENSION]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                $logUtil put [string cat "Failed to set with template: " [jstr [[my getTransformInfoInterface] getTemplateFilePath]]] [self] "setEncryptedTemplateFileAsInputStream()" $e
            }
            ::error $e
        } finally {
            $streamUtil close $outputStream
            $streamUtil close $inputStream
        }
    }
    

    method setTemplateAsInputStream {} {
        my variable logUtil streamUtil
        set inputStream {}
        set outputStream {}
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                $logUtil putF [[my getTransformInfoInterface] log] [self] "setTemplateAsInputStream()"
            }
            set transformInfoTemplateData [::TransformInfoTemplateData::getInstance]
            set pathUtil [::PathUtil::getInstance]
            if {[expr {[[my getTransformInfoInterface] getTemplateFilePath] ne {}}]} {
                set extension [$pathUtil getExtensionWithAbPath [[my getTransformInfoInterface] getTemplateFilePath]]
                set filePath [$pathUtil getWithoutExtensionWithAbPath [[my getTransformInfoInterface] getTemplateFilePath]]
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                    $logUtil putF [[my getTransformInfoInterface] log] [self] "setTemplateAsInputStream()"
                }
                if {[expr {[jcompareto $extension [$transformInfoTemplateData jget UNCRYPTED_EXTENSION]] == 0}]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append $filePath
                    $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
                    $stringBuffer append [$transformInfoTemplateData jget ENCRYPTED_EXTENSION]
                    set encFile [::AbFile::createAbFile [jstr $stringBuffer]]
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                        $logUtil putF [[my getTransformInfoInterface] log] [self] "setTemplateAsInputStream()"
                    }
                    if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                        set stringBuffer [::StringMaker new]
                        $stringBuffer append "Encrypted Template File isFile="
                        $stringBuffer appendboolean [$encFile isFile]
                        $stringBuffer append "\nEncTemplateFilePath: "
                        $stringBuffer append [$encFile getPath]
                        $logUtil putF [jstr $stringBuffer] [self] "setTemplateAsInputStream()"
                    }
                    if {[$encFile isFile]} {
                        my setEncryptedTemplateFileAsInputStream $encFile
                        return
                    } else {
                        set file [::AbFile::createAbFileFromAbPath [[my getTransformInfoInterface] getTemplateFilePath]]
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                            $logUtil putF [[my getTransformInfoInterface] log] [self] "setTemplateAsInputStream()"
                        }
                        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                            $logUtil putF [string cat "Template File isFile=" [jstr [$file isFile]]] [self] "setTemplateAsInputStream()"
                        }
                        if {[$file isFile]} {
                            set inputStream [::AbFileInputStream::createFromAbFile $file]
                            set outputStream [::ByteArrayOutputStream new]
                            set outputStream [$streamUtil get $inputStream $outputStream [jarray 16384 0 {BYTE}]]
                            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
                                $logUtil putF [string cat "Template: " [jstr $outputStream]] [self] "getTemplateAsInputStream()"
                            }
                            my setInputStream [::ByteArrayInputStream new [$outputStream toByteArray]]
                            my setURIResolver [::BasicUriResolver new [$transformInfoTemplateData jget UNCRYPTED_EXTENSION]]
                            return
                        }
                    }
                } elseif {[expr {[jcompareto $extension [$transformInfoTemplateData jget ENCRYPTED_EXTENSION]] == 0}]} {
                    set stringBuffer [::StringMaker new]
                    $stringBuffer append $filePath
                    $stringBuffer append [[::AbPathData::getInstance] jget EXTENSION_SEP]
                    $stringBuffer append [$transformInfoTemplateData jget ENCRYPTED_EXTENSION]
                    set file [::AbFile::createAbFile [jstr $stringBuffer]]
                    if {[$file isFile]} {
                        my setEncryptedTemplateFileAsInputStream $file
                    }
                } else {
                    ::error [jexception Exception [string cat "View Template File Type Is Not Recognized: " [jstr [[my getTransformInfoInterface] getTemplateFilePath]]]]
                }
            } else {
                my setEncryptedTemplateAsInputStream
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                $logUtil put "Failed to get Template Data" [self] "setTemplateAsInputStream()" $e
            }
            ::error $e
        } finally {
            $streamUtil close $outputStream
            $streamUtil close $inputStream
        }
        ::error [jexception Exception "Error setTemplateAsInputStream()"]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.BasicTransformer} ::BasicTransformer

namespace eval ::BasicTransformer {
}


