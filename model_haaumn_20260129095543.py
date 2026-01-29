"""
PyTorch Neural Network Model for Binary Classification
"""

import torch
import torch.nn as nn


class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    
    Args:
        input_size (int): Number of input features. Default is 10.
        hidden_size (int): Number of neurons in hidden layers. Default is 64.
    """
    def __init__(self, input_size=10, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        
        self.network = nn.Sequential(
            nn.Linear(input_size, hidden_size),
            nn.ReLU(),
            nn.Dropout(p=0.3),
            nn.Linear(hidden_size, hidden_size // 2),
            nn.ReLU(),
            nn.Dropout(p=0.3),
            nn.Linear(hidden_size // 2, 1),
            nn.Sigmoid()
        )
    
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
        
        Returns:
            torch.Tensor: Output predictions of shape (batch_size, 1)
        """
        return self.network(x)
    
    def predict_proba(self, x):
        """
        Get probability predictions.
        
        Args:
            x (torch.Tensor): Input tensor
        
        Returns:
            torch.Tensor: Probability of belonging to class 1
        """
        with torch.no_grad():
            return self.forward(x)
    
    def predict(self, x, threshold=0.5):
        """
        Get binary class predictions.
        
        Args:
            x (torch.Tensor): Input tensor
            threshold (float): Threshold for binary classification
        
        Returns:
            torch.Tensor: Binary predictions (0 or 1)
        """
        proba = self.predict_proba(x)
        return (proba >= threshold).float()


def count_parameters(model):
    """Count the number of trainable parameters in the model."""
    return sum(p.numel() for p in model.parameters() if p.requires_grad)


if __name__ == "__main__":
    # Example usage
    model = BinaryClassifier(input_size=10, hidden_size=64)
    print(f"Model architecture:\n{model}")
    print(f"\nNumber of trainable parameters: {count_parameters(model)}")
    
    # Create sample input
    batch_size = 5
    input_features = 10
    sample_input = torch.randn(batch_size, input_features)
    
    # Forward pass
    output = model(sample_input)
    print(f"\nSample input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output values:\n{output}")
