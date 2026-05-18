import '../models/story_event.dart';
import '../models/growth_value.dart';

// ========== 成长维度 ==========
List<GrowthDimension> initialGrowthDimensions = [
  GrowthDimension(id: 'trust', name: '信任', icon: '🤝', value: 10, description: '相信对方、愿意托付'),
  GrowthDimension(id: 'intimacy', name: '亲密', icon: '💞', value: 15, description: '情感亲近、分享内心'),
  GrowthDimension(id: 'courage', name: '勇气', icon: '🦁', value: 20, description: '敢于表达、面对冲突'),
  GrowthDimension(id: 'independence', name: '独立', icon: '🌱', value: 10, description: '各自成长也互相支持'),
  GrowthDimension(id: 'commitment', name: '承诺', icon: '💍', value: 5, description: '对关系的坚持与约定'),
  GrowthDimension(id: 'understanding', name: '理解', icon: '💡', value: 15, description: '不说也懂的默契'),
];

// ========== 场景定义 ==========
const Map<String, Map<String, dynamic>> scenes = {
  'school': {
    'name': '学校',
    'icon': '🏫',
    'bgColor': 0xFFE8F0FE,
    'description': '高中校园',
  },
  'canteen': {
    'name': '食堂',
    'icon': '🍜',
    'bgColor': 0xFFFFF3E0,
    'description': '一起吃饭的地方',
  },
  'park': {
    'name': '公园',
    'icon': '🌳',
    'bgColor': 0xFFE8F5E9,
    'description': '散步聊天的角落',
  },
  'home': {
    'name': '家里',
    'icon': '🏠',
    'bgColor': 0xFFFFF0F5,
    'description': '温暖的小窝',
  },
  'market': {
    'name': '商场',
    'icon': '🛒',
    'bgColor': 0xFFF3E5F5,
    'description': '逛街购物',
  },
  'farm': {
    'name': '农场',
    'icon': '🌾',
    'bgColor': 0xFFF1F8E9,
    'description': '我们的农场',
  },
};

// ========== 剧情数据（示例，改成你自己的回忆） ==========
List<StoryEvent> sampleStoryEvents = [
  StoryEvent(
    id: 's1',
    date: DateTime(2023, 9, 1),
    title: '开学第一天',
    sceneId: 'school',
    description: '高中的第一天，在教室里第一次见到TA',
    question: '要不要主动坐TA旁边？',
    yesOutcome: '你走过去坐在TA旁边，TA抬头对你笑了一下。\n获得【勇气+8】【信任+5】',
    noOutcome: '你犹豫了一下，座位被别人坐了。但放学时TA主动和你说了话。\n获得【被关注感+3】',
    yesGrowthEffects: {'courage': 8, 'trust': 5},
    noGrowthEffects: {'understanding': 3},
  ),
  StoryEvent(
    id: 's2',
    date: DateTime(2023, 10, 15),
    title: '食堂的第一次午饭',
    sceneId: 'canteen',
    description: '午饭时间，TA端着餐盘在找位置',
    question: '要不要叫TA过来一起吃？',
    yesOutcome: '你挥了挥手，TA笑着小跑过来。你们聊了一整个午饭时间。\n获得【亲密+10】',
    noOutcome: '你没出声，TA坐了另一桌。但TA经过时放了瓶牛奶在你桌上。\n获得【理解+5】',
    yesGrowthEffects: {'intimacy': 10},
    noGrowthEffects: {'understanding': 5},
  ),
  StoryEvent(
    id: 's3',
    date: DateTime(2023, 12, 25),
    title: '圣诞夜',
    sceneId: 'park',
    description: '放学后一起去公园，TA看起来有心事',
    question: '要不要问TA怎么了？',
    yesOutcome: '你问出口了，TA沉默了一会儿然后说了很多很多。你们在公园待到天黑。\n获得【信任+12】【亲密+8】',
    noOutcome: '你选择了沉默的陪伴。有时候不说破也是温柔。\n获得【理解+6】【默契+4】',
    yesGrowthEffects: {'trust': 12, 'intimacy': 8},
    noGrowthEffects: {'understanding': 6},
  ),
  StoryEvent(
    id: 's4',
    date: DateTime(2024, 3, 20),
    title: '春天来了',
    sceneId: 'park',
    description: '春暖花开，TA提议周末去郊游',
    question: '要不要和TA一起去？',
    yesOutcome: '你们一起去了郊外，拍了第一张合照。\n获得【亲密+8】【勇气+5】',
    noOutcome: '你说有事，但晚上TA还是给你发了途中的照片，说"下次一起"。\n获得【被挂念+4】',
    yesGrowthEffects: {'intimacy': 8, 'courage': 5},
    noGrowthEffects: {'intimacy': 3},
  ),
  StoryEvent(
    id: 's5',
    date: DateTime(2024, 6, 8),
    title: '毕业前夜',
    sceneId: 'home',
    description: '高考结束了，你们坐在TA家门口的台阶上',
    question: '要不要约好去同一个城市？',
    yesOutcome: '你们拉勾约定去同一个城市。夏夜的风吹过来，繁星满天。\n获得【承诺+15】【勇气+10】',
    noOutcome: '你没说出口。但TA填志愿那天发来消息问你怎么填的。\n获得【关心+5】',
    yesGrowthEffects: {'commitment': 15, 'courage': 10},
    noGrowthEffects: {'intimacy': 4},
  ),
  StoryEvent(
    id: 's6',
    date: DateTime(2024, 9, 10),
    title: '异地了',
    sceneId: 'home',
    description: '去了不同城市，今晚特别想TA',
    question: '要不要打视频电话？',
    yesOutcome: 'TA秒接了。你们聊到深夜，好像距离从不存在。\n获得【亲密+7】【承诺+5】',
    noOutcome: '你没打，但发了一条消息。TA回了很长很长的语音。\n获得【理解+4】',
    yesGrowthEffects: {'intimacy': 7, 'commitment': 5},
    noGrowthEffects: {'understanding': 4},
  ),
];
