import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

def create_random_filename():
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.py"

def save_model_to_random_file(input_size, hidden_size=64):
    """Create the model and save the code to a randomly named file."""
    # Generate random filename
    random_filename = create_random_filename()
    
    # Create the model code as a string
    model_code = f'''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification.
    Input size: {input_size}
    Hidden size: {hidden_size}
    """
    def __init__(self, input_size, hidden_size={hidden_size}):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage:
if __name__ == "__main__":
    # Create model instance
    model = BinaryClassifier(input_size={input_size}, hidden_size={hidden_size})
    
    # Example input tensor
    example_input = torch.randn(1, {input_size})
    output = model(example_input)
    print(f"Model output shape: {{output.shape}}")
    print(f"Model output (probability): {{output.item():.4f}}")
'''
    
    # Write the model code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classification model saved to: {random_filename}")
    return random_filename

# Create and save the model to a random file
if __name__ == "__main__":
    # Example with 10 input features
    random_file = save_model_to_random_file(input_size=10)
    print(f"Model created with 10 input features and saved to {random_file}")