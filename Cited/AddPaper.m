//
//  AddPaper.m
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "AddPaper.h"
#import "CustomBackground.h"
#import "AppDelegate.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface AddPaper ()<GADBannerViewDelegate>

@property (strong, nonatomic) IBOutlet UITextField *nameText;
@property (strong, nonatomic) IBOutlet UISegmentedControl *templateSelect;
@property(nonatomic, strong) IBOutlet DFPBannerView *bannerView;

@end

@implementation AddPaper

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    [self.tableView setSeparatorColor:[UIColor clearColor]];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
    self.nameText.delegate = self;
    [self.nameText becomeFirstResponder];
    
    self.nameText.layer.cornerRadius = 2;
    self.nameText.layer.masksToBounds = NO;
    self.nameText.layer.shadowOffset = CGSizeMake(1, 2);
    self.nameText.layer.shadowColor = [UIColor blackColor].CGColor;
    self.nameText.layer.shadowOpacity = 0.2;
    self.nameText.layer.shadowRadius = 5;
    
    if (@available(iOS 13.0, *)) {
        self.nameText.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
    
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/3163118545";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;    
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

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
}

- (BOOL)textFieldShouldReturn:(UITextField *)theTextField {
    
    if (theTextField == theTextField)
    {
        [theTextField resignFirstResponder];
    }
    return NO;
}

- (IBAction)save:(id)sender
{
    Citation *notes = [NSEntityDescription insertNewObjectForEntityForName:@"Citation"
                                                 inManagedObjectContext:self.managedObjectContext];
    notes.name = self.nameText.text;
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"MM-dd-yyyy"];
    NSDate *date = [NSDate date];
    NSString *formattedDateString = [dateFormatter stringFromDate:date];
    notes.date = formattedDateString;
    
    if (self.templateSelect.selectedSegmentIndex == 0)
    {
        notes.format = @"mla";
    }
    else if (self.templateSelect.selectedSegmentIndex == 1)
    {
        notes.format = @"apa";
    }
    else if (self.templateSelect.selectedSegmentIndex == 2)
    {
        notes.format = @"chicago";
    }
    else
    {
    }
    notes.type = @"Paper";
    
    [self.managedObjectContext save:nil];
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

@end
