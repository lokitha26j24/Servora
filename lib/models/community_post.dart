class CommunityPost {
  const CommunityPost({
    required this.id,
    required this.title,
    required this.body,
    required this.authorName,
    required this.authorRole,
    required this.category,
    required this.postedAtLabel,
    required this.replyCount,
    required this.helpfulCount,
  });

  final String id;
  final String title;
  final String body;
  final String authorName;
  final String authorRole;
  final String category;
  final String postedAtLabel;
  final int replyCount;
  final int helpfulCount;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'author_name': authorName,
      'author_role': authorRole,
      'category': category,
      'posted_at_label': postedAtLabel,
      'reply_count': replyCount,
      'helpful_count': helpfulCount,
    };
  }

  factory CommunityPost.fromMap(Map<String, Object?> map) {
    return CommunityPost(
      id: map['id'] as String,
      title: map['title'] as String,
      body: map['body'] as String,
      authorName: map['author_name'] as String,
      authorRole: map['author_role'] as String,
      category: map['category'] as String,
      postedAtLabel: map['posted_at_label'] as String,
      replyCount: map['reply_count'] as int,
      helpfulCount: map['helpful_count'] as int,
    );
  }

  static const List<String> categories = [
    'All',
    'Identity',
    'Certificates',
    'Welfare',
    'Local Issues',
  ];

  static const List<CommunityPost> samples = [
    CommunityPost(
      id: 'post-1',
      title: 'How long did your Aadhaar address update take?',
      body: 'Submitted my address update with a utility bill yesterday. Curious how many days others waited for confirmation.',
      authorName: 'Asha Rao',
      authorRole: 'Verified Citizen',
      category: 'Identity',
      postedAtLabel: '2h ago',
      replyCount: 12,
      helpfulCount: 24,
    ),
    CommunityPost(
      id: 'post-2',
      title: 'Tips for downloading a signed Birth Certificate PDF',
      body: 'Make sure the hospital registration number matches the municipal record exactly to avoid manual verification delays.',
      authorName: 'Rohan Mehta',
      authorRole: 'Ward Volunteer',
      category: 'Certificates',
      postedAtLabel: '5h ago',
      replyCount: 8,
      helpfulCount: 31,
    ),
    CommunityPost(
      id: 'post-3',
      title: 'Senior Welfare Grant documents checklist',
      body: 'Sharing what worked for my parents: keep a scanned age proof and bank passbook front page ready before starting the guide.',
      authorName: 'Meera Nair',
      authorRole: 'Community Guide',
      category: 'Welfare',
      postedAtLabel: '1d ago',
      replyCount: 15,
      helpfulCount: 47,
    ),
    CommunityPost(
      id: 'post-4',
      title: 'Streetlight outage reported near Ward 14 park',
      body: 'Filed a civic grievance ticket this morning. Others in the neighborhood can reference the same park entrance landmark.',
      authorName: 'Karthik Iyer',
      authorRole: 'Resident',
      category: 'Local Issues',
      postedAtLabel: '2d ago',
      replyCount: 6,
      helpfulCount: 19,
    ),
  ];
}
