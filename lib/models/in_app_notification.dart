class InAppNotification {
  const InAppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.createdAt,
    this.serviceId,
    this.referenceNumber,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String message;
  final DateTime createdAt;
  final String? serviceId;
  final String? referenceNumber;
  final bool isRead;

  InAppNotification copyWith({bool? isRead}) {
    return InAppNotification(
      id: id,
      title: title,
      message: message,
      createdAt: createdAt,
      serviceId: serviceId,
      referenceNumber: referenceNumber,
      isRead: isRead ?? this.isRead,
    );
  }
}
