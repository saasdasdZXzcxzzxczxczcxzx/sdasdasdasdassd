//
//  main.mm — in-app ImGui host (no jailbreak / TrollStore required).
//

#import <UIKit/UIKit.h>
#import "TSImGuiView.h"
#import "TSEspView.h"

@interface IGViewController : UIViewController
@end

@implementation IGViewController {
    TSEspView *_espView;
    TSImGuiView *_imguiView;
    UIButton *_menuButton;
}

- (void)viewDidLoad
{
    [super viewDidLoad];

    CGRect bounds = CGRectIsEmpty(self.view.bounds) ? [UIScreen mainScreen].bounds : self.view.bounds;
    self.view.backgroundColor = [UIColor colorWithRed:0.07 green:0.08 blue:0.11 alpha:1.0];

    // Shapes layer (draws only, never takes touches).
    _espView = [[TSEspView alloc] initWithFrame:bounds];
    _espView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:_espView];

    // Button to reopen the menu after it was closed with the title-bar X.
    _menuButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_menuButton setTitle:@"Open ImGui menu" forState:UIControlStateNormal];
    _menuButton.titleLabel.font = [UIFont boldSystemFontOfSize:17];
    [_menuButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    _menuButton.backgroundColor = [UIColor colorWithRed:0.26 green:0.59 blue:0.98 alpha:1.0];
    _menuButton.layer.cornerRadius = 12;
    _menuButton.contentEdgeInsets = UIEdgeInsetsMake(12, 22, 12, 22);
    _menuButton.translatesAutoresizingMaskIntoConstraints = NO;
    [_menuButton addTarget:self action:@selector(openMenu) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:_menuButton];
    [NSLayoutConstraint activateConstraints:@[
        [_menuButton.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [_menuButton.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor constant:-24],
    ]];

    // The ImGui menu itself, on top. Taps outside its window fall through.
    _imguiView = [[TSImGuiView alloc] initWithFrame:bounds];
    _imguiView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:_imguiView];

    __weak TSEspView *weakEsp = _espView;
    _imguiView.espEnabledChanged = ^(BOOL enabled) {
        [weakEsp setEspEnabled:enabled];
    };
    __weak UIButton *weakButton = _menuButton;
    _imguiView.menuVisibilityChanged = ^(BOOL visible) {
        weakButton.hidden = visible;
    };

    [_imguiView setMenuVisible:YES];
}

- (void)openMenu
{
    [_imguiView setMenuVisible:YES];
}

- (BOOL)prefersStatusBarHidden
{
    return YES;
}

- (BOOL)prefersHomeIndicatorAutoHidden
{
    return YES;
}

@end

@interface IGAppDelegate : UIResponder <UIApplicationDelegate>
@property (nonatomic, strong) UIWindow *window;
@end

@implementation IGAppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    self.window.rootViewController = [[IGViewController alloc] init];
    [self.window makeKeyAndVisible];
    return YES;
}

@end

int main(int argc, char *argv[])
{
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([IGAppDelegate class]));
    }
}
