import 'package:flutter/material.dart';
import '../widgets/job_card.dart';

class ArchiveScreen extends StatelessWidget {
  static const route = '/archive';
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Archive', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            _Header(),
            const SizedBox(height: 12),
            const _SectionTitle('DESIGNER'),
            const SizedBox(height: 8),
            JobCard.company(
              title: 'Junior UX Designer',
              company: 'Canva',
              salary: '\$40–60k/yearly',
              platform: 'Paystack',
              status: JobStatus.none,
            ),
            const SizedBox(height: 12),
            JobCard.company(
              title: 'Junior Product Designer',
              company: 'Canva',
              salary: '\$40–60k/yearly',
              platform: 'Paystack',
              status: JobStatus.applied,
            ),
            const SizedBox(height: 12),
            JobCard.company(
              title: 'Middle motion Designer',
              company: 'Canva',
              salary: '\$40–60k/yearly',
              platform: 'Paystack',
              status: JobStatus.expiresSoon,
            ),
            const SizedBox(height: 18),
            const _SectionTitle('ANDROID'),
            const SizedBox(height: 8),
            JobCard.company(
              title: 'Junior Android developer',
              company: 'Kotlin, Java',
              salary: '\$40–60k/yearly',
              platform: 'Paystack',
              status: JobStatus.none,
            ),
            const SizedBox(height: 12),
            JobCard.company(
              title: 'Middle Android developer',
              company: 'Kotlin, Java',
              salary: '\$40–60k/yearly',
              platform: 'Paystack',
              status: JobStatus.expiresSoon,
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage('assets/images/avatar.png'),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelMedium!.copyWith(
              color: Colors.black54,
              letterSpacing: 1.0,
            ),
      ),
    );
  }
}