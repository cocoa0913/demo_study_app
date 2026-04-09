import 'package:flutter/material.dart';
import '../models/models.dart';

final List<StudyPackage> samplePackages = [
  StudyPackage(
    id: 'taehyung',
    authorName: 'Taehyung님의 패키지',
    title: '영어 숙어로 배우는 학창시절',
    description: '영어 관련 문제를 푸는 패키지',
    icon: Icons.translate,
    color: const Color(0xFF6C5CE7),
    type: PackageType.taehyung,
    episodes: const [
      Episode(
        number: 1,
        title: 'EP.01  하이파이브 사건',
        subtitle: '중학교 때 있었던 실화...',
        locked: false,
      ),
      Episode(
        number: 2,
        title: 'EP.02  급식실 대참사',
        subtitle: '곧 공개됩니다',
        locked: true,
      ),
      Episode(
        number: 3,
        title: 'EP.03  체육시간의 비밀',
        subtitle: '곧 공개됩니다',
        locked: true,
      ),
    ],
  ),
  StudyPackage(
    id: 'foo',
    authorName: 'Foo님의 패키지',
    title: '만화로 배우는 네트워크',
    description: '네트워크 관련 문제를 푸는 패키지',
    icon: Icons.lan_outlined,
    color: const Color(0xFF00B894),
    type: PackageType.foo,
    episodes: const [
      Episode(
        number: 1,
        title: 'EP.01  패킷의 여행',
        subtitle: '데이터는 어떻게 움직일까?',
        locked: false,
      ),
      Episode(
        number: 2,
        title: 'EP.02  TCP vs UDP',
        subtitle: '곧 공개됩니다',
        locked: true,
      ),
      Episode(
        number: 3,
        title: 'EP.03  DNS의 비밀',
        subtitle: '곧 공개됩니다',
        locked: true,
      ),
    ],
  ),
];

/// Story for Taehyung Episode 1 — messenger style with one quiz in the middle.
final List<StoryStep> taehyungEp1Story = const [
  MessageStep('이건 내가 중학교 때 겪었던 실화인데'),
  MessageStep('그때 우리학교 선배들이 정말 무서웠거든'),
  MessageStep('그래서 복도에서 마주치기만 해도'),
  MessageStep('위압감에 몸이 얼어붙는 거 있지.'),
  MessageStep('그러던 어느날이었어'),
  MessageStep('친구랑 내가 복도에서 장난을 치고 있었다?'),
  MessageStep('그러다 친구가 나를 밀쳤는데'),
  MessageStep('그만 내가 3학년 선배랑 부딪혀버린거야.'),
  MessageStep('3학년 선배가 짜증이 났나봐'),
  MessageStep('나를 때릴려고 손바닥을 들어올린거지.'),
  MessageStep('너무 당황한 나는 어떻게 했는지 알아?'),
  QuizStep(
    question: "다음 보기 중 '딱 들어맞다'에 해당하는 영어 숙어를 고르시오",
    options: [
      'break the ice',
      'hit the nail on the head',
      'spill the beans',
      'under the weather',
    ],
    correctIndex: 1,
  ),
  MessageStep('내가 그만 그 선배가 들어올린 손바닥에'),
  MessageStep('하이파이브를'),
  MessageStep('짜-악 쳐버렸지 뭐야'),
  MessageStep('그날 이후로 별명도 하이파이브 남이 되고'),
  MessageStep('그대로 찍혀버렸지 뭐야ㅠㅠ'),
];

/// Quiz for Foo Episode 1 — appears between cut1 and cut2.
const QuizStep fooEp1Quiz = QuizStep(
  question: 'OSI 7계층에서 IP 주소를 사용하여 라우팅을 담당하는 계층은?',
  options: [
    '데이터 링크 계층 (Data Link)',
    '네트워크 계층 (Network)',
    '전송 계층 (Transport)',
    '응용 계층 (Application)',
  ],
  correctIndex: 1,
);
