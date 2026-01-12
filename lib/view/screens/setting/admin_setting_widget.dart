// Models for Security & Audit
class LoginActivity {
  final DateTime timestamp;
  final String device;
  final String location;
  final String ipAddress;
  final String status;

  LoginActivity({
    required this.timestamp,
    required this.device,
    required this.location,
    required this.ipAddress,
    required this.status,
  });
}
