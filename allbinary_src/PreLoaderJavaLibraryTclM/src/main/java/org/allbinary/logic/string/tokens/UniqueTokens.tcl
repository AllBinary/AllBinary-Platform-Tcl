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
# package org.allbinary.logic.string.tokens

if {[info object isa class ::UniqueTokens]} {
    oo::define ::UniqueTokens superclass ::JObject
} else {
oo::class create ::UniqueTokens {
    superclass ::JObject
}
}

oo::define ::UniqueTokens {
    method initDefaults_UniqueTokens {} {
        my variable specialCharacters
        set specialCharacters {}
    }
    method initFields_UniqueTokens {} {
        my jset specialCharacters [::BasicArrayListD new]
        return
    }
    
    constructor {} {
        my initDefaults_UniqueTokens
        next
        my initFields_UniqueTokens
        [my jget specialCharacters] add "!"
        [my jget specialCharacters] add "@"
        [my jget specialCharacters] add [[::CommonPhoneStrings::getInstance] jget POUND]
        [my jget specialCharacters] add "\$"
        [my jget specialCharacters] add "%"
        [my jget specialCharacters] add "^"
        [my jget specialCharacters] add [[::CommonSeps::getInstance] jget AMPERSAND]
        [my jget specialCharacters] add [[::CommonPhoneStrings::getInstance] jget STAR]
        [my jget specialCharacters] add "("
        [my jget specialCharacters] add ")"
        [my jget specialCharacters] add "-"
        [my jget specialCharacters] add "_"
        [my jget specialCharacters] add "+"
        [my jget specialCharacters] add "="
        [my jget specialCharacters] add "\\"
        [my jget specialCharacters] add "|"
        [my jget specialCharacters] add [[::AbPathData::getInstance] jget EXTENSION_SEP]
        [my jget specialCharacters] add ","
        [my jget specialCharacters] add "<"
        [my jget specialCharacters] add ">"
        [my jget specialCharacters] add "?"
        [my jget specialCharacters] add "/"
        [my jget specialCharacters] add "~"
        [my jget specialCharacters] add "`"
    }
    

    method getWhithoutDashesAndSkipNumberOnlyTokens {stringVector} {
        try {
            set hashSet [::HashSet new]
            set index 0
            set commonSeps [::CommonSeps::getInstance]
            while {[expr {$index < [$stringVector size]}]} {
                set keywords [$stringVector get $index]
                set tokenizer [::Tokenizer new [$commonSeps jget COMMA]]
                set keywordVector [$tokenizer getTokensFromString $keywords [::BasicArrayListD new]]
                for {set forIndex 0} {[expr {$forIndex < [$keywordVector size]}]} {jpostincr forIndex 1} {
                    set cleanString [$keywordVector get $forIndex]
                    set cleanString [string trim $cleanString]
                    if {[expr {[jstringfind $cleanString [jchar [scan "-" %c]] first] != [expr {-1}]}]} {
                        set cleanString [[::Replace new "-" [$commonSeps jget SPACE]] all $cleanString]
                    }
                    $hashSet add $cleanString
                    if {[expr {[jstringfind $cleanString [jchar [scan " " %c]] first] != [expr {-1}]}]} {
                        set spaceTokenizer [::Tokenizer new [$commonSeps jget SPACE]]
                        set subKeywordVector [$spaceTokenizer getTokensFromString $cleanString [::BasicArrayListD new]]
                        for {set spaceIndex 0} {[expr {$spaceIndex < [$subKeywordVector size]}]} {jpostincr spaceIndex 1} {
                            set subCleanString [$subKeywordVector get $spaceIndex]
                            if {[expr {[expr {![my isSpecialCharacter $subCleanString]}] && [expr {![my numberOnly $subCleanString]}]}]} {
                                $hashSet add $subCleanString
                            }
                        }
                    }
                }
                jpostincr index 1
            }
            return $hashSet
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        }
    }
    

    method numberOnly {subCleaningString} {
        try {
            string trim $subCleaningString
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            return false
        }
    }
    

    method isSpecialCharacter {subCleaningString} {
        my variable specialCharacters
        for {set index 0} {[expr {$index < [$specialCharacters size]}]} {jpostincr index 1} {
            if {[expr {[jcompareto $subCleaningString [$specialCharacters get $index]] == 0}]} {
                return true
            }
        }
        return false
    }
}
jregisterclass {org.allbinary.logic.string.tokens.UniqueTokens} ::UniqueTokens

namespace eval ::UniqueTokens {
}


