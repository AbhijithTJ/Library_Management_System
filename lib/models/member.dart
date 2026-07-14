class Member {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String address;
  final String membershipNumber;
  final DateTime joinedDate;
  final String photo;
  final String status; // Active, Suspended

  const Member({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.membershipNumber,
    required this.joinedDate,
    required this.photo,
    required this.status,
  });
}

final List<Member> mockMembers = [
  Member(
    id: 'm1',
    name: 'Eleanor Shellstrop',
    phone: '+1 555-0101',
    email: 'eleanor@example.com',
    address: '123 Fake St, Phoenix, AZ',
    membershipNumber: 'MEM-2023-001',
    joinedDate: DateTime(2023, 1, 15),
    photo: '',
    status: 'Active',
  ),
  Member(
    id: 'm2',
    name: 'Chidi Anagonye',
    phone: '+1 555-0102',
    email: 'chidi@example.com',
    address: '456 University Ave, Sydney, NSW',
    membershipNumber: 'MEM-2023-002',
    joinedDate: DateTime(2023, 2, 20),
    photo: '',
    status: 'Active',
  ),
  Member(
    id: 'm3',
    name: 'Tahani Al-Jamil',
    phone: '+1 555-0103',
    email: 'tahani@example.com',
    address: '789 Mansion Ln, London, UK',
    membershipNumber: 'MEM-2023-003',
    joinedDate: DateTime(2023, 3, 10),
    photo: '',
    status: 'Active',
  ),
];
