import React from 'react';
import { render, screen } from '@testing-library/react';
import SimpleComponent from './SimpleComponent';

describe('SimpleComponent', () => {
  test('renders title and children correctly', () => {
    const title = 'Test Title';
    const children = 'Test Content';
    
    render(<SimpleComponent title={title}>{children}</SimpleComponent>);
    
    // Check that the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check that the children content is rendered
    expect(screen.getByText(children)).toBeInTheDocument();
  });

  test('renders different content when props change', () => {
    const title = 'Another Title';
    const children = 'Different Content';
    
    render(<SimpleComponent title={title}>{children}</SimpleComponent>);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(children)).toBeInTheDocument();
  });

  test('handles empty children properly', () => {
    const title = 'Empty Children Test';
    
    render(<SimpleComponent title={title}>{''}</SimpleComponent>);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    // Verify that only the title is present, not any undefined/null text
    expect(screen.queryByText('')).not.toBeInTheDocument();
  });
});