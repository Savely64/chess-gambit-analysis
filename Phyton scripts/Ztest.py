from statsmodels.stats.proportion import proportions_ztest

nobs = [85, 100]
win = [30,42]

zstat, p_value = proportions_ztest(count = win,nobs = nobs,value = 0)

if p_value < 0.05:
    print('отвергаем нулевую гипотезу')
else: print('нет оснований отверганть нулевую гипотезу')