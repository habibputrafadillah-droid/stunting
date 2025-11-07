import 'package:flutter/material.dart';

class MenuUtama extends StatefulWidget {
  const MenuUtama({super.key});

  @override
  MenuUtamaState createState() => MenuUtamaState();
}

class MenuUtamaState extends State<MenuUtama> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          constraints: const BoxConstraints.expand(),
          color: const Color(0xFFFFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: IntrinsicHeight(
                  child: Container(
                    color: const Color(0xFFFFF6F6),
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTopSection(),
                          _buildMiddleSection(),
                          _buildBottomSection(),
                          _buildFooterGradient(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopSection() {
    return IntrinsicHeight(
      child: Container(
        color: const Color(0xFFD9D9D9),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IntrinsicWidth(
              child: IntrinsicHeight(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 91, left: 13),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 12, right: 5),
                        width: 32,
                        height: 32,
                        child: Image.network(
                          "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/de704d07-b8b2-4c7c-99d4-a5b1a0a246b5",
                          fit: BoxFit.fill,
                        ),
                      ),
                      _buildImageStack(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageStack() {
    return IntrinsicWidth(
      child: IntrinsicHeight(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 285,
                  height: 285,
                  child: Image.network(
                    "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/650b2da7-1467-4329-bedf-c9a2167b9405",
                    fit: BoxFit.fill,
                  ),
                ),
              ],
            ),
            Positioned(
              top: 12,
              left: 21,
              child: _buildWelcomeCard(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return IntrinsicWidth(
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(53),
            boxShadow: const [
              BoxShadow(
                color: Color(0x40000000),
                blurRadius: 4,
                offset: Offset(0, 4),
              ),
            ],
            gradient: const LinearGradient(
              begin: Alignment(-1, -1),
              end: Alignment(1, 1),
              colors: [
                Color(0xFFF02B2B),
                Color(0xFFB20000),
              ],
            ),
          ),
          padding: const EdgeInsets.only(top: 8, bottom: 8, left: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "SELAMAT DATANG",
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 13),
              Text(
                "AYO KITA CEGAH STUNTING ",
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMiddleSection() {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 32),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCardWithImage(
              imageUrl: "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/1f71a8d1-83db-424d-9af0-c6eeb78afba6",
              title: "Dosen UM Surabaya Bagikan \nTips Cegah Stunting pada Anak",
              readMoreText: "baca selengkapnya",
            ),
            _buildCardWithImage(
              imageUrl: "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/b615adc3-d551-4e9e-8a99-1596944f39e9",
              title: "Ciri-ciri Stunting pada Anak 2 Tahun dan Vitamin yang Dibutuhkan",
              readMoreText: "baca selengkapnya",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardWithImage({required String imageUrl, required String title, required String readMoreText}) {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 32, left: 11, right: 11),
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 17, bottom: 56, left: 7),
              width: 210,
              child: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 11,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 5),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 14),
                    child: Text(
                      readMoreText,
                      style: const TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSection() {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(bottom: 32),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBottomCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomCard() {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(33),
          color: const Color(0xFFFFFBFB),
          boxShadow: const [
            BoxShadow(
              color: Color(0x40000000),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 17, bottom: 23, left: 22, right: 22),
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        print('Pressed');
                      },
                      child: IntrinsicHeight(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: const LinearGradient(
                              begin: Alignment(1, -1),
                              end: Alignment(1, 1),
                              colors: [
                                Color(0xFFF02B2B),
                                Color(0xFF8A1919),
                              ],
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          margin: const EdgeInsets.only(right: 25),
                          width: double.infinity,
                          child: Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(bottom: 7),
                                width: 48,
                                height: 48,
                                child: Image.network(
                                  "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/d4b5f1ae-531b-477d-bda4-d748409c8222",
                                  fit: BoxFit.fill,
                                ),
                              ),
                              const Text(
                                "Jadwal",
                                style: TextStyle(
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        print('Pressed');
                      },
                      child: IntrinsicHeight(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: const LinearGradient(
                              begin: Alignment(1, -1),
                              end: Alignment(1, 1),
                              colors: [
                                Color(0xFFF02B2B),
                                Color(0xFF8A1919),
                              ],
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          margin: const EdgeInsets.only(right: 25),
                          width: double.infinity,
                          child: Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(bottom: 11),
                                width: 49,
                                height: 43,
                                child: Image.network(
                                  "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/928166d1-8b32-47d2-837e-a7550798e18c",
                                  fit: BoxFit.fill,
                                ),
                              ),
                              const Text(
                                "Konsultasi",
                                style: TextStyle(
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterGradient() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(1, -1),
          end: Alignment(-1, 1),
          colors: [
            Color(0xFFF02B2B),
            Color(0xFF8A1919),
          ],
        ),
      ),
      height: 64,
      width: double.infinity,
      child: const SizedBox(),
    );
  }
}
