/// SVG icons from [Phosphor Icons](https://phosphoricons.com/), under the MIT license.
enum CommonIcons {
  arrowClockwise('arrow-clockwise.svg'),
  arrowDown('arrow-down.svg'),
  arrowDownLeft('arrow-down-left.svg'),
  arrowLeft('arrow-left.svg'),
  arrowsLeftRight('arrows-left-right.svg'),
  arrowUp('arrow-up.svg'),
  arrowUpRight('arrow-up-right.svg'),
  bell('bell.svg'),
  bugBeetle('bug-beetle.svg'),
  cardholder('cardholder.svg'),
  check('check.svg'),
  clockCounterClockwise('clock-counter-clockwise.svg'),
  creditCard('credit-card.svg'),
  eye('eye.svg'),
  eyeClosed('eye-closed.svg'),
  house('house.svg'),
  listDashes('list-dashes.svg'),
  play('play.svg'),
  plus('plus.svg'),
  sealQuestion('seal-question.svg'),
  shieldCheck('shield-check.svg'),
  slidersHorizontal('sliders-horizontal.svg'),
  snowflake('snowflake.svg'),
  user('user.svg'),
  userCircleDashed('user-circle-dashed.svg'),
  userFocus('user-focus.svg'),
  warningCircle('warning-circle.svg'),
  cameraRotate('camera-rotate.svg'),
  x('x.svg');

  const CommonIcons(this.fileName);

  final String fileName;

  String get assetPath => 'assets/icons/$fileName';
}
