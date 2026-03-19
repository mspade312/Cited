//
//  MultiTemplates.m
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "MultiTemplates.h"
#import "CustomBackground.h"
#import "TemplateCell.h"
#import "MultiCreateTemplateController.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface MultiTemplates ()<GADBannerViewDelegate,GADInterstitialDelegate>
{
    NSArray *sectionArray;
    NSArray *mlaArray1,*mlaArray2,*mlaArray3;
    NSArray *apaArray1,*apaArray2,*apaArray3;
    NSArray *chicagoArray1,*chicagoArray2,*chicagoArray3;
}

@property (strong, nonatomic) IBOutlet UISegmentedControl *templateSelect;
@property(nonatomic, strong) DFPInterstitial *interstitial;
@property(nonatomic, strong) IBOutlet DFPBannerView *bannerView;

@end

@implementation MultiTemplates

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        self.tableView.rowHeight = 66;
    }
    else
    {
        self.tableView.rowHeight = 66;
    }
    self.navigationItem.hidesBackButton = YES;
    self.tableView.separatorColor = [UIColor clearColor];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
    sectionArray = [NSArray arrayWithObjects:
                    NSLocalizedString(@"Web",@"Web"),
                    NSLocalizedString(@"Print",@"Print"),
                    NSLocalizedString(@"Other",@"Other"),
                    nil];
    
    mlaArray1 = [NSArray arrayWithObjects:
                 NSLocalizedString(@"E-Book Citation",@"E-Book Citation"),
                 NSLocalizedString(@"Magazine Article Citation (Web)",@"Magazine Article Citation (Web)"),
                 NSLocalizedString(@"Scholarly Journal Citation (Web)",@"Scholarly Journal Citation (Web)"),
                 NSLocalizedString(@"Webpage Citation – No Author",@"Webpage Citation – No Author"),
                 NSLocalizedString(@"Webpage Citation – One Author",@"Webpage Citation – One Author"),
                 NSLocalizedString(@"Website Citation – No Author",@"Website Citation – No Author"),
                 NSLocalizedString(@"Website Citation – One Author",@"Website Citation – One Author"),
                 nil];
    
    mlaArray2 = [NSArray arrayWithObjects:
                 NSLocalizedString(@"Book Citation - Multiple Authors",@"Book Citation - Multiple Authors"),
                 NSLocalizedString(@"Book Citation - No Authors",@"Book Citation - No Authors"),
                 NSLocalizedString(@"Book Citation - One Author",@"Book Citation - One Author"),
                 NSLocalizedString(@"Book Citation - Two Authors",@"Book Citation - Two Authors"),
                 NSLocalizedString(@"Encyclopedia Citation",@"Encyclopedia Citation"),
                 NSLocalizedString(@"Magazine Article Citation (Print)",@"Magazine Article Citation (Print)"),
                 NSLocalizedString(@"Newspaper Article Citation (Print)",@"Newspaper Article Citation (Print)"),
                 NSLocalizedString(@"Scholarly Journal Citation (Print)",@"Scholarly Journal Citation (Print)"),
                 nil];
    
    mlaArray3 = [NSArray arrayWithObjects:
                 NSLocalizedString(@"Film Citation",@"Film Citation"),
                 NSLocalizedString(@"Personal Interview Citation",@"Personal Interview Citation"),
                 NSLocalizedString(@"Podcast Citation",@"Podcast Citation"),
                 NSLocalizedString(@"Speech Citation",@"Speech Citation"),
                 NSLocalizedString(@"Work Of Art Citation",@"Work Of Art Citation"),
                 nil];
    
    apaArray1 = [NSArray arrayWithObjects:
                 NSLocalizedString(@"E-Book Citation - Multiple Authors",@"E-Book Citation - Multiple Authors"),
                 NSLocalizedString(@"E-Book Citation - One Author",@"E-Book Citation - One Author"),
                 NSLocalizedString(@"Facebook Post Citation",@"Facebook Post Citation"),
                 NSLocalizedString(@"Journal Citation (No DOI) - Multiple Authors",@"Journal Citation (No DOI) - Multiple Authors"),
                 NSLocalizedString(@"Journal Citation (No DOI) - One Author",@"Journal Citation (No DOI) - One Author"),
                 NSLocalizedString(@"Journal Citation (With DOI) - Multiple Authors",@"Journal Citation (With DOI) - Multiple Authors"),
                 NSLocalizedString(@"Journal Citation (With DOI) - One Author",@"Journal Citation (With DOI) - One Author"),
                 NSLocalizedString(@"Newspaper Article Citation (Web)",@"Newspaper Article Citation (Web)"),
                 NSLocalizedString(@"Tweet Citation",@"Tweet Citation"),
                 NSLocalizedString(@"Webpage Citation - No Author",@"Webpage Citation - No Author"),
                 NSLocalizedString(@"Webpage Citation - One Author",@"Webpage Citation - One Author"),
                 nil];
    
    apaArray2 = [NSArray arrayWithObjects:
                 NSLocalizedString(@"Book Citation - Multiple Authors",@"Book Citation - Multiple Authors"),
                 NSLocalizedString(@"Book Citation - One Author",@"Book Citation - One Author"),
                 NSLocalizedString(@"Dissertation Citation - Published",@"Dissertation Citation - Published"),
                 NSLocalizedString(@"Dissertation Citation - Unpublished",@"Dissertation Citation - Unpublished"),
                 NSLocalizedString(@"Encyclopedia Citation - No Author",@"Encyclopedia Citation - No Author"),
                 NSLocalizedString(@"Encyclopedia Citation - One Author",@"Encyclopedia Citation - One Author"),
                 NSLocalizedString(@"Journal Citation (Print) - Multiple Authors",@"Journal Citation (Print) - Multiple Authors"),
                 NSLocalizedString(@"Journal Citation (Print) - One Author",@"Journal Citation (Print) - One Author"),
                 NSLocalizedString(@"Magazine Article Citation (Print)",@"Magazine Article Citation (Print)"),
                 NSLocalizedString(@"Newspaper Article Citation (Multiple Pages)",@"Newspaper Article Citation (Multiple Pages)"),
                 NSLocalizedString(@"Newspaper Article Citation (Single Page)",@"Newspaper Article Citation (Single Page)"),
                 nil];
    
    apaArray3 = [NSArray arrayWithObjects:
                 NSLocalizedString(@"Motion Picture Citation",@"Motion Picture Citation"),
                 NSLocalizedString(@"Podcast Citation",@"Podcast Citation"),
                 NSLocalizedString(@"Television Citation",@"Television Citation"),
                 NSLocalizedString(@"YouTube Citation",@"YouTube Citation"),
                 nil];
    
    chicagoArray1 = [NSArray arrayWithObjects:
                     NSLocalizedString(@"Journal Citation (Web)",@"Journal Citation (Web)"),
                     NSLocalizedString(@"Magazine Citation (Web)",@"Magazine Citation (Web)"),
                     NSLocalizedString(@"Newspaper Citation (Web)",@"Newspaper Citation (Web)"),
                     NSLocalizedString(@"Webpage Citation",@"Webpage Citation"),
                     nil];
    
    chicagoArray2 = [NSArray arrayWithObjects:
                     NSLocalizedString(@"Article, Chapter, Essay Citation",@"Article, Chapter, Essay Citation"),
                     NSLocalizedString(@"Book Citation - Author & Editor",@"Book Citation - Author & Editor"),
                     NSLocalizedString(@"Book Citation - Multiple Authors",@"Book Citation - Multiple Authors"),
                     NSLocalizedString(@"Book Citation - One Author",@"Book Citation - One Author"),
                     NSLocalizedString(@"Journal Citation (Print)",@"Journal Citation (Print)"),
                     NSLocalizedString(@"Magazine Citation (Print)",@"Magazine Citation (Print)"),
                     NSLocalizedString(@"Newspaper Citation (Print)",@"Newspaper Citation (Print)"),
                     nil];
    
    chicagoArray3 = [NSArray arrayWithObjects:
                     NSLocalizedString(@"Film / TV Citation",@"Film / TV Citation"),
                     nil];
    
    if ([self.formatString hasPrefix:@"mla"])
    {
        [self.templateSelect setSelectedSegmentIndex:0];
    }
    else if ([self.formatString hasPrefix:@"apa"])
    {
        [self.templateSelect setSelectedSegmentIndex:1];
    }
    else if ([self.formatString hasPrefix:@"chicago"])
    {
        [self.templateSelect setSelectedSegmentIndex:2];
    }
    else
    {
        [self.templateSelect setSelectedSegmentIndex:0];
    }
    
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/3163118545";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;
    self.interstitial = [self createAndLoadInterstitial];    
}

- (DFPInterstitial *)createAndLoadInterstitial {
    DFPInterstitial *interstitial = [[DFPInterstitial alloc] initWithAdUnitID:@"ca-app-pub-2206256185891076/2872183924"];
    interstitial.delegate = self;
    
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    [interstitial loadRequest:[DFPRequest request]];
    return interstitial;
}

- (void)interstitialDidDismissScreen:(DFPInterstitial *)interstitial {
    self.interstitial = [self createAndLoadInterstitial];
    [self cancelButton];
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

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    
}

-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return [sectionArray count];
}

-(NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    return [sectionArray objectAtIndex:section];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    if (section == 0)
    {
        if (self.templateSelect.selectedSegmentIndex == 0)
        {
            return [mlaArray1 count];
        }
        else if (self.templateSelect.selectedSegmentIndex == 1)
        {
            return [apaArray1 count];
        }
        else if (self.templateSelect.selectedSegmentIndex == 2)
        {
            return [chicagoArray1 count];
        }
        else
        {
            return [mlaArray1 count];
        }
    }
    else if (section == 1)
    {
        if (self.templateSelect.selectedSegmentIndex == 0)
        {
            return [mlaArray2 count];
        }
        else if (self.templateSelect.selectedSegmentIndex == 1)
        {
            return [apaArray2 count];
        }
        else if (self.templateSelect.selectedSegmentIndex == 2)
        {
            return [chicagoArray2 count];
        }
        else
        {
            return [mlaArray2 count];
        }
    }
    else if (section == 2)
    {
        if (self.templateSelect.selectedSegmentIndex == 0)
        {
            return [mlaArray3 count];
        }
        else if (self.templateSelect.selectedSegmentIndex == 1)
        {
            return [apaArray3 count];
        }
        else if (self.templateSelect.selectedSegmentIndex == 2)
        {
            return [chicagoArray3 count];
        }
        else
        {
            return [mlaArray3 count];
        }
    }
    else
    {
        if (self.templateSelect.selectedSegmentIndex == 0)
        {
            return [mlaArray1 count];
        }
        else if (self.templateSelect.selectedSegmentIndex == 1)
        {
            return [apaArray1 count];
        }
        else if (self.templateSelect.selectedSegmentIndex == 2)
        {
            return [chicagoArray1 count];
        }
        else
        {
            return [mlaArray1 count];
        }
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *simpleTableIdentifier = @"multiTemplateCell";
    TemplateCell *cell = [tableView dequeueReusableCellWithIdentifier:simpleTableIdentifier];
    
    if (cell == nil) {
        cell = [[TemplateCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:simpleTableIdentifier];
    }
    
    if (self.templateSelect.selectedSegmentIndex == 0)
    {
        switch (indexPath.section)
        {
            case 0:
                cell.nameLabel.text = [mlaArray1 objectAtIndex:indexPath.row];
                break;
                
            case 1:
                cell.nameLabel.text = [mlaArray2 objectAtIndex:indexPath.row];
                break;
            case 2:
                cell.nameLabel.text = [mlaArray3 objectAtIndex:indexPath.row];
                break;
        }
    }
    else if (self.templateSelect.selectedSegmentIndex == 1)
    {
        switch (indexPath.section)
        {
            case 0:
                cell.nameLabel.text = [apaArray1 objectAtIndex:indexPath.row];
                break;
                
            case 1:
                cell.nameLabel.text = [apaArray2 objectAtIndex:indexPath.row];
                break;
            case 2:
                cell.nameLabel.text = [apaArray3 objectAtIndex:indexPath.row];
                break;
        }
    }
    else if (self.templateSelect.selectedSegmentIndex == 2)
    {
        switch (indexPath.section)
        {
            case 0:
                cell.nameLabel.text = [chicagoArray1 objectAtIndex:indexPath.row];
                break;
                
            case 1:
                cell.nameLabel.text = [chicagoArray2 objectAtIndex:indexPath.row];
                break;
            case 2:
                cell.nameLabel.text = [chicagoArray3 objectAtIndex:indexPath.row];
                break;
        }
    }
    else
    {
        switch (indexPath.section)
        {
            case 0:
                cell.nameLabel.text = [mlaArray1 objectAtIndex:indexPath.row];
                break;
                
            case 1:
                cell.nameLabel.text = [mlaArray2 objectAtIndex:indexPath.row];
                break;
            case 2:
                cell.nameLabel.text = [mlaArray3 objectAtIndex:indexPath.row];
                break;
        }
    }
    
    cell.templateCellView.layer.cornerRadius = 2;
    cell.templateCellView.layer.masksToBounds = NO;
    cell.templateCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.templateCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.templateCellView.layer.shadowOpacity = 0.2;
    cell.templateCellView.layer.shadowRadius = 5;
    
    return cell;
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
}

- (IBAction)cancel:(id)sender
{
    if (self.interstitial.isReady)
    {
        if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.Cited.RemoveAds"])
        {
            [self cancelButton];
        }
        else
        {
            [self.interstitial presentFromRootViewController:self];
        }
    }
    else
    {
        [self cancelButton];
    }
}

-(void)cancelButton
{
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([segue.identifier isEqualToString:@"MultiTemplate Segue"])
    {
        NSIndexPath *selectedRowIndex = [self.tableView indexPathForSelectedRow];
        MultiCreateTemplateController *detailTemplateController = segue.destinationViewController;
        
        detailTemplateController.titleStringCreate = self.titleString;
        if (self.templateSelect.selectedSegmentIndex == 0)
        {
            detailTemplateController.templateTypeString = @"mla";
            switch (selectedRowIndex.section)
            {
                case 0:
                    detailTemplateController.templateNameString = [mlaArray1 objectAtIndex:selectedRowIndex.row];
                    break;
                case 1:
                    detailTemplateController.templateNameString = [mlaArray2 objectAtIndex:selectedRowIndex.row];
                    break;
                case 2:
                    detailTemplateController.templateNameString = [mlaArray3 objectAtIndex:selectedRowIndex.row];
                    break;
            }
            
        }
        else if (self.templateSelect.selectedSegmentIndex == 1)
        {
            detailTemplateController.templateTypeString = @"apa";
            
            switch (selectedRowIndex.section)
            {
                case 0:
                    detailTemplateController.templateNameString = [apaArray1 objectAtIndex:selectedRowIndex.row];
                    break;
                case 1:
                    detailTemplateController.templateNameString = [apaArray2 objectAtIndex:selectedRowIndex.row];
                    break;
                case 2:
                    detailTemplateController.templateNameString = [apaArray3 objectAtIndex:selectedRowIndex.row];
                    break;
            }
        }
        else if (self.templateSelect.selectedSegmentIndex == 2)
        {
            detailTemplateController.templateTypeString = @"chicago";
            switch (selectedRowIndex.section)
            {
                case 0:
                    detailTemplateController.templateNameString = [chicagoArray1 objectAtIndex:selectedRowIndex.row];
                    break;
                case 1:
                    detailTemplateController.templateNameString = [chicagoArray2 objectAtIndex:selectedRowIndex.row];
                    break;
                case 2:
                    detailTemplateController.templateNameString = [chicagoArray3 objectAtIndex:selectedRowIndex.row];
                    break;
            }
        }
        else
        {
            detailTemplateController.templateTypeString = @"mla";
            switch (selectedRowIndex.section)
            {
                case 0:
                    detailTemplateController.templateNameString = [mlaArray1 objectAtIndex:selectedRowIndex.row];
                    break;
                case 1:
                    detailTemplateController.templateNameString = [mlaArray2 objectAtIndex:selectedRowIndex.row];
                    break;
                case 2:
                    detailTemplateController.templateNameString = [mlaArray3 objectAtIndex:selectedRowIndex.row];
                    break;
            }
        }
    }
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}

-(void)updateView
{
    [self viewDidLoad];
}

-(IBAction)changeTemplate:(id)sender
{
    [self updateView];
    [self.tableView reloadData];
}

@end
