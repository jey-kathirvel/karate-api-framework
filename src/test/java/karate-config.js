// =============================================================
// karate-config.js - Global Configuration for Karate Framework
// =============================================================

function fn() {

  // ─── Environment Detection ────────────────────────────────
  var env = karate.env;
  karate.log('Karate environment:', env);

  if (!env) {
    env = 'dev'; // Default to dev if not specified
  }

  // ─── Base Configuration ───────────────────────────────────
  var config = {
    env: env,
    connectTimeout: 30000,
    readTimeout: 60000,
    retryCount: 3,
    retryInterval: 2000
  };

  // ─── Environment-Specific Config ──────────────────────────
  if (env === 'dev') {
    config.baseUrl       = 'https://jsonplaceholder.typicode.com';
    config.authUrl       = 'https://jsonplaceholder.typicode.com/auth';
    config.adminUser     = 'admin@dev.com';
    config.adminPassword = 'dev_password';

  } else if (env === 'qa') {
    config.baseUrl       = 'https://qa.yourapi.com';
    config.authUrl       = 'https://qa.yourapi.com/auth';
    config.adminUser     = 'admin@qa.com';
    config.adminPassword = 'qa_password';

  } else if (env === 'prod') {
    config.baseUrl       = 'https://api.yourapi.com';
    config.authUrl       = 'https://api.yourapi.com/auth';
    config.adminUser     = karate.properties['PROD_USER'];
    config.adminPassword = karate.properties['PROD_PASS'];
  }

  // ─── Global HTTP Configuration ────────────────────────────
  karate.configure('connectTimeout', config.connectTimeout);
  karate.configure('readTimeout',    config.readTimeout);
  karate.configure('ssl', true);

  // ─── Global Default Headers ──────────────────────────────
  karate.configure('headers', {
    'Content-Type': 'application/json',
    'Accept':       'application/json',
    'X-App-Name':   'karate-api-framework',
    'X-Env':        env
  });

  // ─── Shared Utility Functions ─────────────────────────────
  var utils = Java.type('com.api.config.KarateUtils');
  config.utils = utils;

  return config;
}
