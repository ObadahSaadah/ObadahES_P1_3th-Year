import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/States/CampaignsStates.dart';
import 'package:project1/Models/Campaign.dart';

class CampaignCubit extends Cubit<CampaignsState> {
  CampaignCubit() : super(CampaignInitial());

  final Map<String, List<Campaign>> _cachedCampaigns = {};
  Future<void> getAllCampaigns({
    required String token,
    String? type,
    bool forceRefresh = false,
  }) async {
    final cacheKey = type ?? 'all';

    if (!forceRefresh && _cachedCampaigns.containsKey(cacheKey)) {
      emit(CampaignSuccess(_cachedCampaigns[cacheKey]!));
      return;
    }

    emit(CampaignLoading());

    final url = Uri.parse(
      type == null || type == 'all'
          ? 'http://10.0.2.2:8000/api/campaigns/donations'
          : 'http://10.0.2.2:8000/api/campaigns/donations?type=$type',
    );

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> campaignsJson = data;
        final List<Campaign> campaigns =
            campaignsJson.map((json) => Campaign.fromJson(json)).toList();

        _cachedCampaigns[cacheKey] = campaigns;
        emit(CampaignSuccess(campaigns));
      } else {
        emit(CampaignFailure());
      }
    } catch (e) {
      print("$e");
      emit(CampaignFailure());
    }
  }
}
