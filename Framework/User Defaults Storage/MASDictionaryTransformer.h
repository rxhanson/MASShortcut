#import <AppKit/AppKit.h>

extern NSString *const MASDictionaryTransformerName;

/**
 Converts shortcuts for storage in user defaults.

 User defaults can’t stored custom types directly, they have to
 be serialized to `NSData` or some other supported type like an
 `NSDictionary`. In Cocoa Bindings, the conversion can be done
 using value transformers like this one.

 This is the default storage format used by `MASShortcutBinder` and
 `MASShortcutView`. Storing shortcuts as dictionaries instead of archived
 `NSData` makes sense – the defaults look better
 when inspected with the `defaults` command-line utility and the
 format is compatible with an older shortcut library called Shortcut
 Recorder.
*/
@interface MASDictionaryTransformer : NSValueTransformer
@end
