#import "SpectacleLoginItemHelper.h"

#import <ServiceManagement/ServiceManagement.h>

// The LSSharedFileList login-item API was removed from modern macOS, so the
// main app is registered as a login item through SMAppService (macOS 13+).
// SMAppService.mainAppService always refers to the running app bundle, so the
// bundle argument is kept only for API compatibility.
@implementation SpectacleLoginItemHelper

+ (BOOL)isLoginItemEnabledForBundle:(NSBundle *)bundle
{
  return SMAppService.mainAppService.status == SMAppServiceStatusEnabled;
}

+ (void)enableLoginItemForBundle:(NSBundle *)bundle
{
  NSError *error = nil;
  if (![SMAppService.mainAppService registerAndReturnError:&error]) {
    NSLog(@"Unable to register Spectacle as a login item: %@", error);
  }
}

+ (void)disableLoginItemForBundle:(NSBundle *)bundle
{
  NSError *error = nil;
  if (![SMAppService.mainAppService unregisterAndReturnError:&error]) {
    NSLog(@"Unable to unregister Spectacle as a login item: %@", error);
  }
}

@end
