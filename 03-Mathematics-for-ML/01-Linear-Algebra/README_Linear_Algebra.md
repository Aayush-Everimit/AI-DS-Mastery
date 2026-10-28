# Linear Algebra for AI and Machine Learning

A hands-on notebook exploring how vectors, matrices, dot products, vector norms, and cosine similarity can represent and compare real-world data.

## Overview

This module focuses on practical linear algebra using Python and NumPy. The examples connect mathematical operations to simple prediction tasks, feature representations, similarity calculations, and a basic recommendation-system workflow.

The goal is to strengthen understanding and retention by implementing the operations and observing how they are used in AI-oriented problems.

## Concepts Covered

- **Vector operations:** Addition, subtraction, and scalar multiplication.
- **Dot product:** Combining feature vectors with weights to calculate a score or prediction.
- **Weighted features:** Applying weights to car features, customer data, and other example inputs.
- **Vector norms:** Measuring vector magnitude with `numpy.linalg.norm`.
- **Unit vectors:** Normalizing vectors to unit length.
- **Cosine similarity:** Comparing the direction of two vectors.
- **Matrix multiplication:** Combining compatible matrices using `@`.
- **Transpose:** Changing matrix orientation with `.T`.
- **User-item rating matrices:** Representing user preferences as a matrix.
- **Similarity-based recommendations:** Using cosine similarity to identify a similar user and suggest an item.

## Practical Examples

The notebook explores these concepts through small, illustrative scenarios:

- Combining sales vectors and applying weights.
- Calculating weighted scores from car features.
- Using a weighted feature vector for a simple email classification score.
- Comparing vectors that represent different interests.
- Measuring vector lengths and normalizing vectors.
- Multiplying matrices and examining their shapes.
- Building a small user-movie rating matrix.
- Computing user-to-user cosine similarity and producing a basic movie recommendation.

These examples are educational demonstrations, not trained or production-ready prediction systems.

## Learning Objectives

By working through this notebook, I aim to:

1. Understand vector and matrix operations in NumPy.
2. Explain how a dot product combines features and weights.
3. Understand vector magnitude and unit-vector normalization.
4. Calculate and interpret cosine similarity.
5. Use matrix multiplication and transpose while respecting array shapes.
6. Connect linear algebra operations to feature scoring and recommendation systems.
7. Build a foundation for understanding machine learning algorithms and embedding-based similarity.

## Repository Structure

```text
03-Mathematics-for-ML/
└── 01-Linear-Algebra/
    ├── Python-Linear-Algebra-Practice.ipynb
    └── README.md
```

## Tools

- Python
- NumPy
- Matplotlib (imported in the notebook)

## Learning Approach

This is a practice notebook intended to build mathematical intuition through code. The examples use small, manually defined datasets so that the calculations and relationships remain inspectable.

Possible future improvements include adding written explanations for matrix shapes, testing zero-vector edge cases during normalization, and comparing the numerical results with hand-calculated examples.

## Status

**In progress:** Linear algebra practice for AI and machine learning.
