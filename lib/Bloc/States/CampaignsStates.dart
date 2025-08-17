import 'package:project1/Models/Campaign.dart';

abstract class CampaignsState {}

class CampaignInitial extends CampaignsState {}

class CampaignLoading extends CampaignsState {}

class CampaignSuccess extends CampaignsState {
  final List<Campaign> campaigns;
  CampaignSuccess(this.campaigns);
}

class CampaignFailure extends CampaignsState {}
