import { describe, it, expect, vi } from 'vitest';
import { fetchNui } from '../utils/fetchNui';

vi.mock('../utils/misc', () => ({
  isEnvBrowser: () => true
}));

describe('fetchNui', () => {
  it('returns mockData in browser environment', async () => {
    const mock = { value: 'test' };
    const result = await fetchNui('someEvent', {}, mock);
    expect(result).toBe(mock);
  });
});

