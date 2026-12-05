#include <ApplicationServices/ApplicationServices.h>
#include <stdio.h>
#include <unistd.h>

int main(void) {
    /* Replace <put username here> with your macOS username (or remove logging). */
    FILE *logFile = fopen("/Users/<put username here>/Applications/spotlight_run.log", "a");
    if (logFile != NULL) {
        fprintf(logFile, "Spotlight Search app executed successfully\n");
        fclose(logFile);
    }

    /* Keycode 0x31 (49) = Space; kCGEventFlagMaskCommand (0x100000) = Cmd+Space */
    CGEventRef keyDown = CGEventCreateKeyboardEvent(NULL, (CGKeyCode)0x31, true);
    if (keyDown != NULL) {
        CGEventSetFlags(keyDown, kCGEventFlagMaskCommand);
    }

    CGEventRef keyUp = CGEventCreateKeyboardEvent(NULL, (CGKeyCode)0x31, false);
    if (keyUp != NULL) {
        CGEventSetFlags(keyUp, kCGEventFlagMaskCommand);
    }

    if (keyDown != NULL && keyUp != NULL) {
        CGEventPost(kCGHIDEventTap, keyDown);
        usleep(50000); /* 50 ms */
        CGEventPost(kCGHIDEventTap, keyUp);
    }

    if (keyDown != NULL) {
        CFRelease(keyDown);
    }
    if (keyUp != NULL) {
        CFRelease(keyUp);
    }

    return 0;
}
