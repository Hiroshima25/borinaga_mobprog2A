import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
 
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
 
class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbNx6clAd5w9PzaM8zuR2t5TnXtb_SHULkHkZhmeIKRg&s=10',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
 
                  Positioned(
                    bottom: -50,
                    left: 20,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOm14l7FyuPIsn7ZtnWNAelss-9ZRT_Piyq9md2oLk9Q&s=10',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey,
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
 
              SizedBox(height: ScreenUtil().setHeight(55)),
 
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Karl Christian Borinaga',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
 
                    SizedBox(height: ScreenUtil().setHeight(10)),
 
                    Row(
                      children: const [
                        Text(
                          '69K',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text('Followers'),
                        SizedBox(width: 5),
                        Icon(
                          Icons.circle,
                          size: 5,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 5),
                        Text(
                          '500',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text('Following'),
                      ],
                    ),
 
                    SizedBox(height: ScreenUtil().setHeight(10)),
 
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text('Follow'),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: () {},
                          child: const Text('Message'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
 
              SizedBox(height: ScreenUtil().setHeight(10)),
 
              const TabBar(
                tabs: [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'PUTOS'),
                ],
              ),
 
              SizedBox(
                height: 2000,
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
 
  Widget _posts() {
    return Column(
      children: const [
        ListTile(
          title: Text('Karl Christian Borinaga'),
          subtitle: Text(
            'Explore ko mundo hihi.',
          ),
        ),
        ListTile(
          title: Text('Karl Christian Borinaga'),
          subtitle: Text(
            'Hello World!',
          ),
        ),
        ListTile(
          title: Text('Karl Christian Borinaga'),
          subtitle: Text(
            'Master the mystic arts.',
          ),
        ),
      ],
    );
  }
 
  Widget _about() {
    return Column(
      children: const [
        ListTile(
          title: Text('Works'),
          subtitle: Text('Professional Tambay'),
        ),
        ListTile(
          title: Text('Education'),
          subtitle: Text('Doctorate in SAIYANS'),
        ),
        ListTile(
          title: Text('Hobbies'),
          subtitle: Text('CODING'),
        ),
      ],
    );
  }
 
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        Image.network(
          'https://picsum.photos/seed/photo1/200/300',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/seed/photo2/200/300',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/seed/photo3/200/300',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/seed/photo4/200/300',
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}