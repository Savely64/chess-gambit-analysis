import csv
from pathlib import Path
from statistics import mean
from scipy.stats import ttest_ind

file = Path(__file__).resolve().parents[1] / 'data/Ready/ready_forcreate.csv'
king = []
queen = []

# Смотрим, сколько рейтинга набрали или потеряли белые
with open(file, encoding='utf-8-sig') as f:
    for game in csv.DictReader(f):
        if game['Debut'] == '1.e2e4 2.e7e5 3.f2f4':
            king.append(float(game['WhiteRatingDiff']))
        elif game['Debut'] == '1.d2d4 2.d7d5 3.c2c4':
            queen.append(float(game['WhiteRatingDiff']))

print(f'Королевский гамбит: {len(king)} партий, в среднем {mean(king):+.2f}')
print(f'Ферзевый гамбит: {len(queen)} партий, в среднем {mean(queen):+.2f}')

t, p_value = ttest_ind(king, queen, equal_var=False)
print(f't = {t:.4f}, p-value = {p_value:.4f}')

if p_value < 0.05:
    print('Разница в среднем изменении рейтинга статистически значима')
else:
    print('Статистически значимой разницы не нашли')
