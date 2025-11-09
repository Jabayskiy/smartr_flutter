import 'package:flutter/material.dart';
import '../widgets/tag_chip.dart';

class ListingScreen extends StatelessWidget {
  static const route = '/listing';
  const ListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Junior UX Designer'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border))
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CompanyHeader(),
          const SizedBox(height: 16),
          _Meta(),
          const SizedBox(height: 16),
          _Description(),
          const SizedBox(height: 16),
          _Responsibilities(),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16))),
            child: const Text('Apply'),
          ),
        ),
      ),
    );
  }
}

class _CompanyHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: const Color(0xFF2BD0AD),
            child: const Text('C',
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    fontSize: 24)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Junior UX Designer',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                SizedBox(height: 2),
                Text('Canva', style: TextStyle(color: Colors.black54)),
                SizedBox(height: 2),
                Text('Posted on 3 March',
                    style: TextStyle(color: Colors.black45, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: const [
              Expanded(
                  child: _MetaTile(
                      title: 'APPLY BEFORE', value: '03 June, 2022')),
              Expanded(child: _MetaTile(title: 'JOB NATURE', value: 'Full-time')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(
                  child: _MetaTile(title: 'SALARY RANGE', value: '40k - 60k/yearly')),
              Expanded(
                  child: _MetaTile(
                      title: 'JOB LOCATION', value: 'Work from anywhere')),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaTile extends StatelessWidget {
  final String title;
  final String value;
  const _MetaTile({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .labelSmall!
                .copyWith(color: Colors.black54)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _Description extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('JOB DESCRIPTION',
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: Colors.black87)),
          const SizedBox(height: 10),
          const Text(
              'Can you bring creative human-centered ideas to life and make great things happen beyond what meets the eye? '
              'We believe in teamwork, fun, complex projects, diverse perspectives, and simple solutions.'),
          const SizedBox(height: 8),
          Row(
            children: const [
              TagChip('See more'),
            ],
          ),
        ],
      ),
    );
  }
}

class _Responsibilities extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bullets = [
      'Drive the design process with cross-functional partners and design leads.',
      'Design new experiences and patterns in a complex ecosystem across platforms.',
      'Partner with UX Research and Content Strategists through the design process.',
      'Work closely with Product and Engineering to ship high-quality experiences.'
    ];
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ROLES AND RESPONSIBILITIES',
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: Colors.black87)),
          const SizedBox(height: 10),
          ...bullets.map((t) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 6.0),
                      child: Icon(Icons.circle, size: 6, color: Colors.black87),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(t)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}