import 'altcha';
import Pbkdf2Worker from 'altcha/workers/pbkdf2?worker';

$altcha.defaults.set({
  challenge: '/captcha',
  hideLogo: true,
  hideFooter: true,
  auto: 'onsubmit',
});

$altcha.algorithms.set('PBKDF2/SHA-256', () => new Pbkdf2Worker());
