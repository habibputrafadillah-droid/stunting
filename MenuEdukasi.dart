import 'package:flutter/material.dart';

class MenuEdukasi extends StatefulWidget {
  const MenuEdukasi({super.key});

  @override
  MenuEdukasiState createState() => MenuEdukasiState();
}

class MenuEdukasiState extends State<MenuEdukasi> {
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
                          _buildHeader(),
                          _buildContentCard(),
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

  Widget _buildHeader() {
    return IntrinsicHeight(
      child: Container(
        color: const Color(0xFFD9D9D9),
        width: double.infinity,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IntrinsicHeight(
                  child: Container(
                    margin: const EdgeInsets.only(top: 176, bottom: 34),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildGradientCard(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 17,
              left: 58,
              width: 201,
              height: 24,
              child: const Text(
                "LAMAN EDUKASI",
                style: TextStyle(
                  color: Color(0xFFF02B2B),
                  fontSize: 20,
                ),
              ),
            ),
            Positioned(
              top: 7,
              left: 79,
              right: 79,
              height: 231,
              child: Container(
                height: 231,
                width: double.infinity,
                child: Image.network(
                  "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/bc60c765-8545-495d-a9a2-5cf5a8dea3d5",
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientCard() {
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
        padding: const EdgeInsets.only(left: 13, right: 13),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGradientCardContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientCardContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildGradientSection(),
        _buildGradientSection(),
        _buildGradientSection(),
        _buildGradientSection(),
      ],
    );
  }

  Widget _buildGradientSection() {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: const LinearGradient(
            begin: Alignment(1, -1),
            end: Alignment(-1, 1),
            colors: [
              Color(0xFFF02B2B),
              Color(0xFF8A1919),
            ],
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12),
        margin: const EdgeInsets.only(bottom: 30),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 10, left: 13),
              child: const Text(
                "PENYEBAB, GEJALA ,DAN CARA CEGAH",
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 12,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 30, left: 13),
              width: 287,
              child: const Text(
                "Stunting ditandai dengan tinggi anak yang lebih pendek daripada \nstandar usianya. Jumlah kasus\u00A0stunting\u00A0di Indonesia masih tergolong tinggi, \nyaitu sekitar 3 dari 10 anak. Oleh karena itu, stunting masih menjadi masalah \nyang harus segera ditangani dan dicegah.",
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 6,
                ),
              ),
            ),
            _buildReadMoreText(),
          ],
        ),
      ),
    );
  }

  Widget _buildReadMoreText() {
    return IntrinsicHeight(
      child: Container(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: const [
            Padding(
              padding: EdgeInsets.only(right: 15),
              child: Text(
                "BACA SELENGKAPNYA ",
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentCard() {
    // For brevity, reuse _buildGradientCardContent or similar structure
    return Container();
  }

  Widget _buildFooterGradient() {
    return IntrinsicHeight(
      child: Container(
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
        padding: const EdgeInsets.symmetric(vertical: 16),
        width: double.infinity,
        child: Column(
          children: [
            IntrinsicWidth(
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 199),
                      width: 36,
                      height: 32,
                      child: Image.network(
                        "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/c8130b45-1159-475e-b9e0-743b56dc3946",
                        fit: BoxFit.fill,
                      ),
                    ),
                    Container(
                      width: 32,
                      height: 32,
                      child: Image.network(
                        "https://figma-alpha-api.s3.us-west-2.amazonaws.com/images/fdbf1d1a-5b5c-4b5f-b2a6-63c97c60f4dc",
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
