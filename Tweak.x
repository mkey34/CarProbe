#import <Foundation/Foundation.h>
#import <objc/runtime.h>

// Ghi lại các class DB*/CAR* và method của chúng trong tiến trình CarPlay
static void DumpClasses(void) {
    NSMutableString *out = [NSMutableString string];
    unsigned int count = 0;
    Class *classes = objc_copyClassList(&count);
    for (unsigned int i = 0; i < count; i++) {
        NSString *name = @(class_getName(classes[i]));
        if (![name hasPrefix:@"DB"] && ![name hasPrefix:@"CAR"]) continue;
        Class sup = class_getSuperclass(classes[i]);
        [out appendFormat:@"\n@%@ : %s\n", name, sup ? class_getName(sup) : "-"];
        unsigned int mc = 0;
        Method *methods = class_copyMethodList(classes[i], &mc);
        for (unsigned int j = 0; j < mc; j++)
            [out appendFormat:@"  -%@\n", NSStringFromSelector(method_getName(methods[j]))];
        free(methods);
    }
    free(classes);
    NSString *path = [NSTemporaryDirectory() stringByAppendingPathComponent:@"carprobe.txt"];
    BOOL ok = [out writeToFile:path atomically:YES encoding:NSUTF8StringEncoding error:nil];
    NSLog(@"[CarProbe] ok=%d path=%@", ok, path);
}

%ctor {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 10 * NSEC_PER_SEC),
                   dispatch_get_main_queue(), ^{ DumpClasses(); });
}
