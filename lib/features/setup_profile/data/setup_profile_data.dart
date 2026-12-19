import '../domain/setup_step.dart';

const _img = 'assets/images';

const setupProfileSteps = <SetupStep>[
  SetupStep(
    subtitle: 'Learn with Popin engaging educational materials',
    question: 'How old is your child',
    options: [
      SetupOption('2-3 Years', imageAsset: '$_img/setup_age_2_3.png'),
      SetupOption('3-4 Years', imageAsset: '$_img/setup_age_3_4.png'),
      SetupOption('4-5 Years', imageAsset: '$_img/setup_age_4_5.png'),
    ],
  ),
  SetupStep(
    question: 'What gender as your child',
    options: [
      SetupOption('Boy', imageAsset: '$_img/setup_boy.png'),
      SetupOption('Girl', imageAsset: '$_img/setup_girl.png'),
    ],
  ),
  SetupStep(
    question: 'Who are you to the child?',
    imageAsset: '$_img/setup_flower.png',
    options: [
      SetupOption('I am a parent'),
      SetupOption('I am a teacher/caregiver'),
      SetupOption('Other'),
    ],
  ),
  SetupStep(
    question:
        'Can your child name the color, shape and size of his/her toys?',
    imageAsset: '$_img/setup_shape_toys.png',
    options: [SetupOption('No'), SetupOption('Yes')],
  ),
  SetupStep(
    question: 'Can your child two similar objects in a group',
    imageAsset: '$_img/setup_objects.png',
    options: [SetupOption('No'), SetupOption('Yes')],
  ),
  SetupStep(
    question: 'Does your child recognize letters on shop signs or book cover',
    imageAsset: '$_img/setup_letters.png',
    options: [SetupOption('No'), SetupOption('Yes')],
  ),
  SetupStep(
    question: 'Can your child count up to 10 while climbing stairs?',
    imageAsset: '$_img/setup_count_stairs.png',
    options: [SetupOption('No'), SetupOption('Yes')],
  ),
  SetupStep(
    question: 'Can your child count the toys after adding one more?',
    imageAsset: '$_img/setup_count_toy.png',
    options: [SetupOption('No'), SetupOption('Yes')],
  ),
  SetupStep(
    question: 'Can your child explain why their favorite toy is special?',
    imageAsset: '$_img/setup_special_toy.png',
    options: [SetupOption('No'), SetupOption('Yes')],
  ),
  SetupStep(
    question: 'Can your child list the seven colors found in a rainbow?',
    imageAsset: '$_img/setup_rainbow.png',
    options: [SetupOption('No'), SetupOption('Yes')],
  ),
  SetupStep(
    question: 'Does your child take part in learning activities with you?',
    imageAsset: '$_img/setup_flower_clusters.png',
    options: [
      SetupOption('Yes Regularly'),
      SetupOption('All times we do'),
      SetupOption('Not yet About to start'),
    ],
  ),
  SetupStep(
    question: "What are your child's favorite ways to play?",
    imageAsset: '$_img/setup_flower_clusters.png',
    options: [
      SetupOption('By themselves'),
      SetupOption('With other children'),
    ],
  ),
  SetupStep(
    question: "What matters most to you in your child's learning?",
    options: [
      SetupOption('Confidence & happiness'),
      SetupOption('Curiosity & creativity'),
      SetupOption('Learning & thinking skills'),
      SetupOption('Strong academics'),
      SetupOption('Social skills'),
      SetupOption('All of the above'),
    ],
  ),
];
