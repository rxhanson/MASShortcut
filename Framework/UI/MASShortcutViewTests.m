@interface MASShortcutViewTests : XCTestCase
@end

@implementation MASShortcutViewTests

- (MASShortcutView *) recordingView
{
    [NSApplication sharedApplication];
    MASShortcutView *view = [[MASShortcutView alloc] initWithFrame:NSMakeRect(0, 0, 160, 19)];
    // Without a validator every key is accepted, so a Tab that reaches the recorder is always recorded.
    view.shortcutValidator = nil;
    view.recording = YES;
    return view;
}

// Local event monitors, including the recorder's, run when the app dispatches the event.
- (void) sendTabWithModifiers: (NSEventModifierFlags) modifiers
{
    NSEvent *event = [NSEvent keyEventWithType:NSEventTypeKeyDown location:NSZeroPoint modifierFlags:modifiers
        timestamp:0 windowNumber:0 context:nil characters:@"\t" charactersIgnoringModifiers:@"\t" isARepeat:NO keyCode:kVK_Tab];
    [NSApp sendEvent:event];
}

- (void) testTabWithModifiersIsRecorded
{
    for (NSNumber *modifiers in @[@(NSEventModifierFlagControl), @(NSEventModifierFlagOption), @(NSEventModifierFlagControl | NSEventModifierFlagShift)]) {
        MASShortcutView *view = [self recordingView];
        [self sendTabWithModifiers:modifiers.unsignedIntegerValue];
        MASShortcut *expected = [MASShortcut shortcutWithKeyCode:kVK_Tab modifierFlags:modifiers.unsignedIntegerValue];
        XCTAssertEqualObjects(view.shortcutValue, expected, @"Tab with modifiers %@ is recorded.", modifiers);
        XCTAssertFalse(view.recording, @"Recording ends after Tab with modifiers %@.", modifiers);
        view.recording = NO;
    }
}

- (void) testPlainTabAndShiftTabPassThrough
{
    for (NSNumber *modifiers in @[@0, @(NSEventModifierFlagShift)]) {
        MASShortcutView *view = [self recordingView];
        [self sendTabWithModifiers:modifiers.unsignedIntegerValue];
        XCTAssertNil(view.shortcutValue, @"Tab with modifiers %@ passes through for focus navigation.", modifiers);
        XCTAssertTrue(view.recording, @"Recording continues after Tab with modifiers %@.", modifiers);
        view.recording = NO;
    }
}

@end
