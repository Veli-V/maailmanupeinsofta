const request = require('supertest');
const app = require('../src/app');

describe('App', () => {
  it('should respond to GET /', async () => {
    const response = await request(app)
      .get('/')
      .expect(200);

    expect(response.body).toHaveProperty('message', 'Foobar Service API');
    expect(response.body).toHaveProperty('status', 'running');
  });

  it('should respond to health check', async () => {
    const response = await request(app)
      .get('/health')
      .expect(200);

    expect(response.body).toHaveProperty('status', 'healthy');
  });
});