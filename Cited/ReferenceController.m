//
//  ReferenceController.m
//  Cited
//
//  Created by Michael Spade on 8/7/17.
//  Copyright © 2017 Spade Apps, LLC. All rights reserved.
//

#import "ReferenceController.h"
#import "CustomBackground.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface ReferenceController ()<GADBannerViewDelegate>

@property (weak, nonatomic) IBOutlet UIView *cellView1;
@property (weak, nonatomic) IBOutlet UIView *cellView2;
@property (weak, nonatomic) IBOutlet UIView *cellView3;
@property (weak, nonatomic) IBOutlet UIView *cellView4;
@property (weak, nonatomic) IBOutlet UIView *cellView5;
@property (weak, nonatomic) IBOutlet UIView *cellView6;
@property (weak, nonatomic) IBOutlet UIView *cellView7;
@property (weak, nonatomic) IBOutlet UIView *cellView8;
@property (weak, nonatomic) IBOutlet UIView *cellView9;
@property (weak, nonatomic) IBOutlet UIView *cellView10;
@property (weak, nonatomic) IBOutlet UIView *cellView11;
@property (weak, nonatomic) IBOutlet UIView *cellView12;
@property (weak, nonatomic) IBOutlet UIView *cellView13;
@property (weak, nonatomic) IBOutlet UIView *cellView14;
@property (weak, nonatomic) IBOutlet UIView *cellView15;
@property (weak, nonatomic) IBOutlet UIView *cellView16;
@property (weak, nonatomic) IBOutlet UIView *cellView17;
@property (weak, nonatomic) IBOutlet UIView *cellView18;
@property (weak, nonatomic) IBOutlet UIView *cellView19;

@property(nonatomic, strong) IBOutlet DFPBannerView *bannerView;

@end

@implementation ReferenceController

@synthesize cellView1,cellView2,cellView3,cellView4,cellView5,cellView6,cellView7,cellView8;
@synthesize cellView9,cellView10,cellView11,cellView12,cellView13,cellView14;
@synthesize cellView15,cellView16,cellView17,cellView18,cellView19;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    
    self.cellView1.layer.cornerRadius = 2;
    self.cellView1.layer.masksToBounds = NO;
    self.cellView1.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView1.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView1.layer.shadowOpacity = 0.2;
    self.cellView1.layer.shadowRadius = 5;
    
    self.cellView2.layer.cornerRadius = 2;
    self.cellView2.layer.masksToBounds = NO;
    self.cellView2.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView2.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView2.layer.shadowOpacity = 0.2;
    self.cellView2.layer.shadowRadius = 5;
    
    self.cellView3.layer.cornerRadius = 2;
    self.cellView3.layer.masksToBounds = NO;
    self.cellView3.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView3.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView3.layer.shadowOpacity = 0.2;
    self.cellView3.layer.shadowRadius = 5;
    
    self.cellView4.layer.cornerRadius = 2;
    self.cellView4.layer.masksToBounds = NO;
    self.cellView4.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView4.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView4.layer.shadowOpacity = 0.2;
    self.cellView4.layer.shadowRadius = 5;
    
    self.cellView5.layer.cornerRadius = 2;
    self.cellView5.layer.masksToBounds = NO;
    self.cellView5.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView5.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView5.layer.shadowOpacity = 0.2;
    self.cellView5.layer.shadowRadius = 5;
    
    self.cellView6.layer.cornerRadius = 2;
    self.cellView6.layer.masksToBounds = NO;
    self.cellView6.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView6.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView6.layer.shadowOpacity = 0.2;
    self.cellView6.layer.shadowRadius = 5;
    
    self.cellView7.layer.cornerRadius = 2;
    self.cellView7.layer.masksToBounds = NO;
    self.cellView7.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView7.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView7.layer.shadowOpacity = 0.2;
    self.cellView7.layer.shadowRadius = 5;
    
    self.cellView8.layer.cornerRadius = 2;
    self.cellView8.layer.masksToBounds = NO;
    self.cellView8.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView8.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView8.layer.shadowOpacity = 0.2;
    self.cellView8.layer.shadowRadius = 5;
    
    self.cellView9.layer.cornerRadius = 2;
    self.cellView9.layer.masksToBounds = NO;
    self.cellView9.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView9.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView9.layer.shadowOpacity = 0.2;
    self.cellView9.layer.shadowRadius = 5;
    
    self.cellView10.layer.cornerRadius = 2;
    self.cellView10.layer.masksToBounds = NO;
    self.cellView10.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView10.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView10.layer.shadowOpacity = 0.2;
    self.cellView10.layer.shadowRadius = 5;
    
    self.cellView11.layer.cornerRadius = 2;
    self.cellView11.layer.masksToBounds = NO;
    self.cellView11.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView11.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView11.layer.shadowOpacity = 0.2;
    self.cellView11.layer.shadowRadius = 5;
    
    self.cellView12.layer.cornerRadius = 2;
    self.cellView12.layer.masksToBounds = NO;
    self.cellView12.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView12.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView12.layer.shadowOpacity = 0.2;
    self.cellView12.layer.shadowRadius = 5;
    
    self.cellView13.layer.cornerRadius = 2;
    self.cellView13.layer.masksToBounds = NO;
    self.cellView13.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView13.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView13.layer.shadowOpacity = 0.2;
    self.cellView13.layer.shadowRadius = 5;
    
    self.cellView14.layer.cornerRadius = 2;
    self.cellView14.layer.masksToBounds = NO;
    self.cellView14.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView14.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView14.layer.shadowOpacity = 0.2;
    self.cellView14.layer.shadowRadius = 5;
    
    self.cellView15.layer.cornerRadius = 2;
    self.cellView15.layer.masksToBounds = NO;
    self.cellView15.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView15.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView15.layer.shadowOpacity = 0.2;
    self.cellView15.layer.shadowRadius = 5;
    
    self.cellView16.layer.cornerRadius = 2;
    self.cellView16.layer.masksToBounds = NO;
    self.cellView16.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView16.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView16.layer.shadowOpacity = 0.2;
    self.cellView16.layer.shadowRadius = 5;
    
    self.cellView17.layer.cornerRadius = 2;
    self.cellView17.layer.masksToBounds = NO;
    self.cellView17.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView17.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView17.layer.shadowOpacity = 0.2;
    self.cellView17.layer.shadowRadius = 5;
    
    self.cellView18.layer.cornerRadius = 2;
    self.cellView18.layer.masksToBounds = NO;
    self.cellView18.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView18.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView18.layer.shadowOpacity = 0.2;
    self.cellView18.layer.shadowRadius = 5;
    
    self.cellView19.layer.cornerRadius = 2;
    self.cellView19.layer.masksToBounds = NO;
    self.cellView19.layer.shadowOffset = CGSizeMake(1, 2);
    self.cellView19.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView19.layer.shadowOpacity = 0.2;
    self.cellView19.layer.shadowRadius = 5;
    
    self.tableView.separatorColor = [UIColor clearColor];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
    if (@available(iOS 13.0, *)) {
        self.cellView1.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView2.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView3.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView4.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView5.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView6.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView7.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView8.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView9.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView10.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView11.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView12.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView13.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView14.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView15.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView16.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView17.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView18.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView19.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
    
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/3163118545";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;    
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
}

-(void)viewWillAppear:(BOOL)animated
{
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.Cited.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
}

-(void)viewWillDisappear:(BOOL)animated
{
    self.bannerView.hidden = YES;
}

- (void)adViewDidReceiveAd:(GADBannerView *)bannerView
{
    self.bannerView.hidden = NO;
}

- (void)adView:(GADBannerView *)adView didFailToReceiveAdWithError:(GADRequestError *)error
{
    NSLog(@"adView:didFailToReceiveAdWithError: %@", error.localizedDescription);
    self.bannerView.hidden = YES;
}

-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

@end
