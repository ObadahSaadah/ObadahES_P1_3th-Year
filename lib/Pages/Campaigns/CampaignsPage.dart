import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/Cubits/AuthCubit.dart';
import 'package:project1/Bloc/Cubits/CampaignCubit.dart';
import 'package:project1/Bloc/States/CampaignsStates.dart';
import 'package:project1/Widgets/CampaignCard.dart';
import 'package:project1/Widgets/drawer.dart';

class CampaignsPage extends StatefulWidget {
  CampaignsPage({super.key});
  static String id = "CampaignsPage";

  @override
  State<CampaignsPage> createState() => _CampaignsPageState();
}

class _CampaignsPageState extends State<CampaignsPage>
    with TickerProviderStateMixin {
  final List<String> tabs = [
    'All Campaigns',
    'Education',
    'Seasonal',
    'Health'
  ];
  final List<String?> apiTypes = [null, 'education', 'seasonal', 'health'];


  late TabController _tabController;
  late String token;

  int selectedIndex = 0;
  int bottomIndex = 0;

  @override
  void initState() {
    super.initState();

    token = context.read<AuthenticationCubit>().state.token;

    _tabController = TabController(length: tabs.length, vsync: this);
    _tabController.addListener(_onTabChanged);
 
    _fetchCampaignsByType(apiTypes[0]);
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging)
      return;

    final type = apiTypes[_tabController.index];
    _fetchCampaignsByType(type);
  }

  void _fetchCampaignsByType(String? type) {
    if (token.isNotEmpty) {
      context.read<CampaignCubit>().getAllCampaigns(token: token, type: type);
    }
  }

  void _onBottomTapped(int index) {
    setState(() {
      bottomIndex = index;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          title: Text('Campaigns', style: TextStyle(fontSize: 20)),
          leading: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5),
            child: Icon(Icons.view_list, color: Colors.blue),
          ),
          bottom: TabBar(
            tabAlignment: TabAlignment.start,
            indicatorSize: TabBarIndicatorSize.label,
            controller: _tabController,
            isScrollable: true,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: tabs.map((tab) => Tab(text: tab)).toList(),
          ),
        ),
        body: BlocBuilder<CampaignCubit, CampaignsState>(
          builder: (context, state) {
            if (state is CampaignLoading) {
              return Center(
                child: CircularProgressIndicator(color: Colors.blue),
              );
            } else if (state is CampaignSuccess) {
              if (state.campaigns.isEmpty) {
                return Center(child: Text("No campaigns found."));
              }
              return ListView(
                children: state.campaigns
                    .map((campaign) => CampaignCard(campaign: campaign))
                    .toList(),
              );
            } else if (state is CampaignFailure) {
              return Center(child: Text("Failed to load campaigns"));
            } else {
              return Center(child: Text("Campaigns not found"));
            }
          },
        ),
        drawer: DrawerApp(selectedIndex: selectedIndex),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: bottomIndex,
          onTap: _onBottomTapped,
          selectedItemColor: Colors.blue,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
                icon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      ),
    );
  }
}
