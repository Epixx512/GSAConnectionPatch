#import <Foundation/Foundation.h>

@interface AIASSession : NSObject
- (NSURLSession *)URLSession;
- (void)setURLSession:(NSURLSession *)session;
@end

%hook AIASSession

- (id)requestWithURL:(id)url data:(id)data clientInfo:(id)clientInfo proxiedClientInfo:(id)proxiedClientInfo companionClientInfo:(id)companionClientInfo {
	NSURLSession *old = [self URLSession];
	NSURLSession *fresh = [NSURLSession sessionWithConfiguration:old.configuration delegate:(id)self delegateQueue:old.delegateQueue];
	[self setURLSession:fresh];
	return %orig;
}

%end