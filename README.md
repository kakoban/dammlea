# یادگیری عمیق برای پیش‌بینی قیمت سهام و معاملات الگوریتمی

مجموعه درسنامه‌های فارسی، نوت‌بوک‌ها و داده‌های تمرینی برای **یادگیری عمیق در پیش‌بینی قیمت سهام و معاملات الگوریتمی**.  
تمام درسنامه‌ها به زبان ساده و قدم‌به‌قدم برای یادگیری از صفر (حتی بدون پیش‌زمینه برنامه‌نویسی) نوشته شده‌اند.

---

## ساختار مخزن

```text
dammlea/
├── README.md
├── 07-exploratory-data-analysis.md          # درسنامه ۷: تحلیل اکتشافی داده‌ها (EDA)
├── lessons/                                 # درسنامه‌های ۱ تا ۶ و ۸ تا ۱۰
│   ├── 01-environment-setup.md
│   ├── 02-gpu-setup-and-cpu-vs-gpu-test.md
│   ├── 03-python-basics-numpy.md
│   ├── 04-python-basics-pandas.md
│   ├── 05-python-basics-matplotlib.md
│   ├── 06-data-preprocessing-and-sources.md
│   ├── 08-feature-engineering-in-python.md
│   ├── 09-feature-engineering-function.md
│   ├── 10-powerbi-to-python-pandas.md
│   ├── 11-notebook-03-amateur-guide.md
│   └── 12-ann-building-blocks.md
├── ch10/                                    # نوت‌بوک‌ها و فایل‌های CSV تمرینی
│   ├── SJ_Deep_For_Algo_Trading_02.ipynb
│   ├── SJ_Deep_For_Algo_Trading_03.ipynb
│   └── *_D1.csv                             # داده‌های روزانه فارکس و رمزارزها
└── data/                                    # دیتاست‌های تمرینی اکسل
    └── petrochemical_utility_messy.xlsx     # داده بهم‌ریخته پروژه یوتیلیتی پتروشیمی (۱۰۰۰ رکورد)
```

---

## فهرست درسنامه‌ها

### بخش ۱: راه‌اندازی محیط و مفاهیم پایه
| شماره | عنوان | فایل |
| :---: | --- | --- |
| ۱ | آشنایی از صفر با پایتون، محیط مجازی، Conda و Jupyter | [01-environment-setup.md](lessons/01-environment-setup.md) |
| ۲ | فعال‌سازی GPU و مقایسه سرعت CPU و GPU در عمل | [02-gpu-setup-and-cpu-vs-gpu-test.md](lessons/02-gpu-setup-and-cpu-vs-gpu-test.md) |

### بخش ۲: مقدمات پایتون مورد نیاز
| شماره | عنوان | فایل |
| :---: | --- | --- |
| ۳ | مقدمات پایتون و کار با جدول اعداد (`NumPy`) | [03-python-basics-numpy.md](lessons/03-python-basics-numpy.md) |
| ۴ | کار با جدول‌های مالی و اکسل در پایتون (`Pandas`) | [04-python-basics-pandas.md](lessons/04-python-basics-pandas.md) |
| ۵ | رسم نمودار و بصری‌سازی داده‌ها در پایتون (`Matplotlib`) | [05-python-basics-matplotlib.md](lessons/05-python-basics-matplotlib.md) |

### بخش ۳: پیش‌پردازش داده‌های مالی برای یادگیری عمیق
| شماره | عنوان | فایل | نوت‌بوک مرتبط |
| :---: | --- | --- | --- |
| ۶ | پیش‌پردازش داده‌ها و دریافت قیمت از فایل، Yahoo Finance و بورس تهران | [06-data-preprocessing-and-sources.md](lessons/06-data-preprocessing-and-sources.md) | [SJ_Deep_For_Algo_Trading_02.ipynb](ch10/SJ_Deep_For_Algo_Trading_02.ipynb) |
| ۷ | تحلیل اکتشافی داده‌ها (`EDA`) و ساخت فیچرهای سهام | [07-exploratory-data-analysis.md](07-exploratory-data-analysis.md) | — |
| ۸ | ساخت فیچرهای سهام در پایتون (`SMA`، نوسان `MSD` و `RSI`) | [08-feature-engineering-in-python.md](lessons/08-feature-engineering-in-python.md) | [SJ_Deep_For_Algo_Trading_03.ipynb](ch10/SJ_Deep_For_Algo_Trading_03.ipynb) |
| ۹ | ساخت تابع خودکار `feature_engineering` برای پیش‌پردازش سهام | [09-feature-engineering-function.md](lessons/09-feature-engineering-function.md) | [SJ_Deep_For_Algo_Trading_03.ipynb](ch10/SJ_Deep_For_Algo_Trading_03.ipynb) |
| ۱۰ | معادل‌سازی عملیات `Power BI` در پایتون (`Power Query` و `DAX` تا `Pandas`) | [10-powerbi-to-python-pandas.md](lessons/10-powerbi-to-python-pandas.md) | [petrochemical_utility_messy.xlsx](data/petrochemical_utility_messy.xlsx) |
| ۱۱ | آموزش کاملاً ساده ساخت ویژگی‌های سهام (مخصوص مبتدی‌ها) | [11-notebook-03-amateur-guide.md](lessons/11-notebook-03-amateur-guide.md) | [SJ_Deep_For_Algo_Trading_03_Teaching.ipynb](ch10/SJ_Deep_For_Algo_Trading_03_Teaching.ipynb) |

### بخش ۴: شبکه‌های عصبی مصنوعی (`ANN`)
| شماره | عنوان | فایل |
| :---: | --- | --- |
| ۱۲ | شبکه عصبی مصنوعی (`ANN`) و بلوک‌های سازنده آن | [12-ann-building-blocks.md](lessons/12-ann-building-blocks.md) |

---

## داده‌ها و نوت‌بوک‌های پوشه `ch10`

- **نوت‌بوک‌ها:**
  - [SJ_Deep_For_Algo_Trading_02.ipynb](ch10/SJ_Deep_For_Algo_Trading_02.ipynb) — خواندن CSV، دریافت داده از `yfinance` و `finpy_tse`
  - [SJ_Deep_For_Algo_Trading_03.ipynb](ch10/SJ_Deep_For_Algo_Trading_03.ipynb) — محاسبه `SMA`، `MSD`، `RSI` و ساخت تابع `feature_engineering` (درسنامه‌های ۸ و ۹)
- **دیتاست‌های روزانه (`D1`):**  
  `AUDCAD_D1.csv`, `AUDUSD_D1.csv`, `BTCUSD_D1.csv`, `ETCUSD_D1.csv`, `ETHUSD_D1.csv`, `EURGBP_D1.csv`, `EURUSD_D1.csv`, `GBPUSD_D1.csv`, `LTCUSD_D1.csv`

---

## شروع سریع

برای راه‌اندازی محیط پایتون، نصب کتابخانه‌ها (`numpy`, `pandas`, `matplotlib`, `yfinance`, `finpy_tse`, `ta`) و اجرای نوت‌بوک‌ها، از [درسنامه ۱](lessons/01-environment-setup.md) شروع کنید.
