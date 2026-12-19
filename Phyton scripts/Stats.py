from statsmodels.stats.proportion import proportion_effectsize, proportions_ztest
from statsmodels.stats.power import NormalIndPower
import matplotlib.pyplot as plt
import numpy as np


samples = [100, 500, 1000, 1500, 2000, 3000]
d = len(samples)
p1 = 0.54
p2 = 0.59

alpha = 0.05
n1 = 85
n2 = 100
ratio = n2/n1
i=proportion_effectsize(p1,p2)
res = []
klass = NormalIndPower()
for n in samples:
    w = klass.solve_power(i, nobs1 = n, alpha = alpha,ratio = ratio, power = None)
    res.append(w)
plt.xlabel('samples')
plt.ylabel('effectsize')
plt.plot(samples, res)
plt.grid()
plt.legend('power')
plt.show()
# Мы выяснили, что для обнаружения различия
# в 5 процентных пунктов при мощности 80% необходимо приблизительно
# 1400-1500 независимых партий на каждый гамбит





