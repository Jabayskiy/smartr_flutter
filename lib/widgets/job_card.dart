import 'package:flutter/material.dart';
import 'tag_chip.dart';

enum JobStatus { none, applied, expiresSoon }

class JobCard extends StatelessWidget {
  final String title;
  final String company;
  final String platform;
  final String salary;
  final JobStatus status;

  const JobCard.company({
    super.key,
    required this.title,
    required this.company,
    required this.salary,
    required this.platform,
    this.status = JobStatus.none,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFF2BD0AD),
            child: const Text('C',
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    fontSize: 18)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 2),
                Text(company,
                    style: const TextStyle(color: Colors.black54, fontSize: 12)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    TagChip(platform),
                    const SizedBox(width: 8),
                    if (status == JobStatus.applied) const TagChip('Applied', tone: TagTone.positive),
                    if (status == JobStatus.expiresSoon) const TagChip('Expires Soon', tone: TagTone.warning),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            salary,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}