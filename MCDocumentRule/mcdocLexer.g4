lexer grammar mcdocLexer;
options {
    language = CSharp;
}

WS : [ \t\r\n\u000C\u00A0\p{Mn}\p{Mc}\p{Zs}] -> skip;

// ========== 最长符号（三字符、双字符）优先 ==========
TripleDot : '...';
DoubleDot : '..';
DoubleColon : '::';

// ========== 括号对（两字符）优先于单括号 ==========
SquareBrackets : '[]';
RoundBrackets : '()';
CurlyBrackets : '{}';
AngleBrackets : '<>';

// ========== ResourceLocation 包含冒号，必须在 ColonMark 和 Identifier 之前 ==========
fragment ResourceLocationChar : [a-z0-9-_.];
ResourceLocation : [a-zA-Z0-9_-] ResourceLocationChar* ':' ResourceLocationChar+ ('/' ResourceLocationChar+)*;

// ========== 单字符符号 ==========
ColonMark : ':';
Comma : ',';
Dot : '.';
At : '@';
QuestionMark : '?';
Plus : '+';
Equal : '=';
Sharp : '#';
Remainder : '%';
LeftSquareBracket : '[';
RightSquareBracket : ']';
LeftRoundBracket : '(';
RightRoundBracket : ')';
LeftCurlyBracket : '{';
RightCurlyBracket : '}';
LeftAngleBracket : '<';
RightAngleBracket : '>';
LogicalOR : '|';

// ========== 关键字（字母） ==========
As : 'as';
TypeKey : 'type ';
StructKeyType : 'struct';
Inject : 'inject';
Enum : 'enum';
Use : 'use';
To : 'to';
Dispatch : 'dispatch';
RemainderFallback : '%fallback';
RemainderNone : '%none';
RemainderUnknown : '%unknown';
RemainderParent : '%parent';
RemainderKey : '%key';
Any : 'any';
BoolValue : 'true' | 'false';

// 基本类型关键字
ByteKeyType : 'byte';
IntKeyType : 'int';
LongKeyType : 'long';
StringKeyType : 'string';
BooleanKeyType : 'boolean';
ShortKeyType : 'short';
FloatKeyType : 'float';
DoubleKeyType : 'double';

// ========== 数值单位（折进数字字面量里，不能单独成 token） ==========
// 以前 IntTypedUnit/FloatTypedUnit 是独立 token，[bBsSlL] / [dDfF] 会把单字母标识符
// 抢成单位（type AggregateProvider<S> 里的 S 就解析不了）。
fragment IntTypedUnit : [bBsSlL];
fragment FloatTypedUnit : [dDfF];

// ========== 标识符（最后匹配） ==========
fragment IdentStart : [\p{L}\p{Nl}_%];
fragment IdentContinue : IdentStart | [\u200C\u200D.] | [\p{Mn}\p{Mc}\p{Nd}\p{Pc}];
Identifier : IdentStart IdentContinue*;

// ========== 其余规则保持不变 ==========
fragment HexDigit : [0-9a-fA-F];
fragment UnicodeEscape : 'u' HexDigit HexDigit HexDigit HexDigit;
fragment EscapeChar : '\\' (["\\bfnrt] | UnicodeEscape);

DocCommentary : '///' ~[\r\n]* ('\r'? '\n')?;
Commentary : '//' ~[/] ~[\r\n]* ('\r'? '\n')? -> skip;
DoubleQuotes : '"';

Int : ('0' | ([-+]?[1-9][0-9]*)) IntTypedUnit?;
fragment FloatExponent : [eE]([-+])?[0-9]+;
Float : ((([-+])?[0-9]+ FloatExponent?) | (([-+])?[0-9]* Dot [0-9]+ FloatExponent?)) FloatTypedUnit?;
PositiveInteger : [0-9]+;

fragment SingleStringValue : ~["\p{Cc}] | EscapeChar;
String : '"' SingleStringValue* '"';

PathSegment : 'super' | Identifier;
Path : ('::')? PathSegment ('::' PathSegment)*;