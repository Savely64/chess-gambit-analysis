import pandas as pd
from scipy.stats import chi2_contingency

table = [[53, 2, 30],
         [54, 4, 42]]


chi2, p_value, dof, expected = chi2_contingency(table)

print(f'Chi-square: {chi2:.4f}')
print(f'P-value: {p_value:.4f}')
print(f'Degrees of freedom: {dof}')
count = (expected<5).sum()
print(count)
total = expected.size

print(total)
suma = expected.sum()
print(suma)
minim = expected.min()
print(minim)