import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = [
    Story(
      storyTitle:
      'Bạn đang lái xe trong rừng giữa đêm khuya, đột nhiên thấy một người lạ xin đi nhờ. Bạn sẽ làm gì?',
      choice1: 'Cho người đó đi nhờ.',
      choice2: 'Phớt lờ và lái xe đi tiếp.',
    ),
    Story(
      storyTitle:
      'Người đó cảm ơn bạn và kể về một ngôi làng bị nguyền rủa gần đây. Bạn muốn ghé qua không?',
      choice1: 'Có, nghe hấp dẫn đấy!',
      choice2: 'Không, tôi không muốn dính líu gì.',
    ),
    Story(
      storyTitle:
      'Bạn tiếp tục lái xe thì phát hiện xe hết xăng giữa rừng tối. Bạn có muốn quay lại chỗ người lạ không?',
      choice1: 'Quay lại tìm giúp.',
      choice2: 'Cố đi bộ ra khỏi rừng.',
    ),
    Story(
      storyTitle:
      'Bạn đến ngôi làng, nhưng bị mắc kẹt trong vòng lặp thời gian! Trò chơi kết thúc.',
      choice1: 'Chơi lại từ đầu',
      choice2: '',
    ),
    Story(
      storyTitle:
      'Bạn thoát khỏi khu rừng an toàn. Có vẻ như bạn đã đưa ra lựa chọn đúng!',
      choice1: 'Chơi lại từ đầu',
      choice2: '',
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;
  String getChoice1() => _storyData[_storyNumber].choice1;
  String getChoice2() => _storyData[_storyNumber].choice2;

  void nextStory(int choiceNumber) {
    if (_storyNumber == 0 && choiceNumber == 1) {
      _storyNumber = 1;
    } else if (_storyNumber == 0 && choiceNumber == 2) {
      _storyNumber = 2;
    } else if (_storyNumber == 1 && choiceNumber == 1) {
      _storyNumber = 3;
    } else if (_storyNumber == 1 && choiceNumber == 2) {
      _storyNumber = 4;
    } else if (_storyNumber >= 3) {
      restart();
    }
  }

  void restart() {
    _storyNumber = 0;
  }

  bool buttonShouldBeVisible() {
    return _storyNumber < 3;
  }
}
