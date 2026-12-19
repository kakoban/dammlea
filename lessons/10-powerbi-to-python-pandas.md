# درسنامه ۱۰: معادل‌سازی عملیات `Power BI` در پایتون (`Power Query` و `DAX` به زبان `Pandas`)

> **مبحث:** پیش‌پردازش و تحلیل داده‌های مالی — نقشه تبدیل عملیات روزمره `Power BI` به کدهای پایتون
> **مخاطب این درسنامه:** اگر قبلاً با **Power BI** (یا `Power Query` در اکسل) گزارش ساخته‌اید و حالا می‌خواهید همان کارها را برای آماده‌سازی داده‌های هوش مصنوعی در پایتون انجام دهید، این درسنامه دقیقاً پل ارتباطی شماست.

---

## ۱. پیش‌نیازها: نصب کتابخانه‌ها و کار با فایل‌های روی کامپیوتر

### الف) تمام کتابخانه‌های مورد نیاز این درسنامه
برای اجرای تمام مثال‌های این درسنامه (خواندن اکسل و CSV، پاک‌سازی، فرمول‌های تحلیلی و رسم نمودار)، به این ۴ کتابخانه نیاز دارید:

| کتابخانه | کاربرد در این درسنامه |
| :--- | :--- |
| **`pandas`** | خواندن اکسل/CSV و انجام تمام عملیات جدول (جایگزین `Power Query` و `DAX`) |
| **`numpy`** | محاسبات عددی و شرط‌های سریع مثل `np.where` |
| **`matplotlib`** | رسم نمودارهای خطی و نقطه‌ای |
| **`openpyxl`** | موتور خواندن و نوشتن فایل‌های اکسل (`.xlsx`) — بدون آن `pd.read_excel()` خطا می‌دهد |

در **Anaconda Prompt**، محیط مجازی خودتان را فعال کنید (مثلاً `stock_ai`) و هر ۴ کتابخانه را با یک دستور نصب کنید:
```bash
conda activate stock_ai
pip install pandas numpy matplotlib openpyxl
```
*(اگر از قبل داخل Jupyter هستید، می‌توانید همین دستور را با علامت `!` در یک سلول اجرا کنید: `!pip install pandas numpy matplotlib openpyxl` — و در صورت نیاز به دریافت آنلاین داده بورس جهانی، `yfinance` را هم اضافه کنید.)*

در سلول اول نوت‌بوک، کتابخانه‌ها را فراخوانی کنید:
```python
import os
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
```

---

### ب) چطور روی یک فایل موجود در کامپیوتر خودتان کار کنید؟

برای اینکه پایتون فایل اکسل یا CSV روی سیستم شما (مثلاً در `Downloads`، `Desktop` یا پوشه پروژه) را پیدا کند و بخواند، **۲ روش ساده** دارید:

#### روش ۱: باز کردن Jupyter دقیقاً داخل پوشه پروژه (پیشنهادی)
در **Anaconda Prompt** قبل از اجرای Jupyter، اول به درایو و پوشه فایل‌هایتان بروید:
```bat
conda activate stock_ai
D:
cd D:\dammlea
jupyter lab
```
برای اینکه مطمئن شوید Jupyter الان داخل چه پوشه‌ای قرار دارد، در یک سلول بزنید:
```python
print(os.getcwd())
```
وقتی داخل پوشه پروژه باشید، فقط کافی است مسیر نسبی فایل را بدهید:
```python
df = pd.read_excel("data/petrochemical_utility_messy.xlsx", sheet_name="Daily_Progress_Raw", skiprows=3)
```

#### روش ۲: خواندن فایل از هر جای کامپیوتر (`Desktop`، `Downloads` و...) با `Copy as path`
اگر نمی‌خواهید فایل را جابه‌جا کنید:
1. در ویندوز روی فایل اکسل یا CSV مورد نظر **کلیک راست** کنید و **`Copy as path`** را بزنید *(در ویندوز ۱۰ گاهی لازم است `Shift + کلیک راست` بگیرید)*.
2. مسیر کپی‌شده را داخل `pd.read_excel(...)` بگذارید و **حتماً قبل از `"` حرف `r` بنویسید** تا بک‌اسلش‌های ویندوز (`\`) خطا ایجاد نکنند:
```python
df = pd.read_excel(r"C:\Users\YourName\Downloads\my_report.xlsx")
```
> **نکته ریز:** `Copy as path` خودش دو طرف مسیر `"` می‌گذارد؛ مراقب باشید موقع Paste کردن دو جفت کوتیشن پشت سر هم (`r""C:\...""`) نشود! شکل درست همیشه `r"C:\..."` است.

#### ۳ ترفند کاربردی برای فایل‌های اکسل واقعی روی سیستم:
- **دیدن اسم تمام شیت‌های فایل اکسل:**
  ```python
  xl = pd.ExcelFile("data/petrochemical_utility_messy.xlsx")
  print(xl.sheet_names)
  ```
- **رد کردن سطرهای توضیحی بالای جدول:** با `skiprows=3` (تعداد سطرهای اضافه بالای سرستون).
- **ذخیره جدول تمیزشده دوباره به اکسل روی کامپیوتر:**
  ```python
  df.to_excel("cleaned_output.xlsx", index=False)
  ```

---

## ۲. دید کلی: هر بخش `Power BI` در پایتون چه نام دارد؟

در `Power BI` معمولاً با ۳ لایه کار می‌کنید: آماده کردن جدول (`Power Query`)، نوشتن فرمول و محاسبه (`DAX`) و کشیدن نمودار (`Report View`). در پایتون همه این‌ها با دو ابزار اصلی یعنی **`Pandas`** (مطابق [درسنامه ۴](04-python-basics-pandas.md)) و **`Matplotlib`** (مطابق [درسنامه ۵](05-python-basics-matplotlib.md)) انجام می‌شود:

| کار در `Power BI` | ابزار در `Power BI` | معادل مستقیم در پایتون |
| :--- | :--- | :--- |
| خواندن فایل CSV، Excel یا وب | `Get Data` | `pd.read_csv()` / `pd.read_excel()` / `yf.download()` |
| تمیزکاری جدول (حذف، فیلتر، تغییر نام) | `Power Query Editor` | متدهای `Pandas` روی `DataFrame` |
| لیست مراحل تمیزکاری (`Applied Steps`) | `Refresh` در Power Query | نوشتن تابع (`def preprocessing(...)`) |
| ساخت ستون محاسباتی (`Calculated Column`) | فرمول `DAX` | ساخت مستقیم ستون: `df["col"] = ...` |
| مقایسه با روز قبل و بازه متحرک | `Time Intelligence` (`PREVIOUSDAY` / `DATESINPERIOD`) | `.shift(1)` و `.rolling(n)` |
| ترکیب دو جدول (`Merge` / `Append`) | `Merge` و `Append Queries` | `pd.merge()` و `pd.concat()` |
| رسم نمودار خطی و نقطه‌ای | `Visualizations` | `df.plot()` و `Matplotlib` |

---

## ۳. معادل‌های `Power Query` (تمیزکاری و آماده‌سازی جدول)

در این بخش فرض می‌کنیم یکی از فایل‌های واقعی پوشه `ch10` (مثل `EURUSD_D1.csv`) یا جدول سهام را باز کرده‌ایم.

### ۱) `Get Data` (خواندن فایل با جداکننده `Tab`)
- **در Power BI:** `Get Data → Text/CSV → انتخاب Delimiter روی Tab`
- **در پایتون:**
```python
import pandas as pd

df = pd.read_csv("ch10/EURUSD_D1.csv", delimiter="\t", index_col="<DATE>", parse_dates=True)
```

### ۲) `Remove Columns` و `Rename Columns` (حذف و تغییر نام ستون‌ها)
- **در Power BI:** کلیک راست روی ستون‌ها → `Remove` و دوبار کلیک برای `Rename`
- **در پایتون:**
```python
# حذف دو ستون آخر (دقیقاً مثل Remove Columns)
df = df.iloc[:, :-2]

# یا حذف با اسم ستون‌ها
# df.drop(columns=["<VOL>", "<SPREAD>"], inplace=True)

# تغییر نام ستون‌ها
df.columns = ["open", "high", "low", "close", "volume"]
df.index.name = "time"
```

### ۳) `Remove Empty` و `Fill Down` (مدیریت خانه‌های خالی)
- **در Power BI:** فیلتر ستون و حذف `null` یا `Transform → Fill → Down`
- **در پایتون:**
```python
df = df.dropna()     # حذف ردیف‌های خالی (Remove Empty)
# df = df.ffill()    # پر کردن جای خالی با مقدار ردیف بالایی (Fill Down)
# df = df.fillna(0)  # جایگزینی مقدار خالی با صفر (Replace Values: null -> 0)
```

### ۴) `Filter Rows` (فیلتر شرطی و بازه تاریخی)
- **در Power BI:** کلیک روی فلش کنار نام ستون و گذاشتن شرط عددی یا تاریخی
- **در پایتون:**
```python
# فیلتر عددی (مثلاً روزهایی که قیمت بسته شدن بالای ۱.۱۰ بوده)
high_days = df[df["close"] > 1.10]

# فیلتر دو شرطی همزمان (مثل AND در فیلتر Power BI)
active_days = df[(df["close"] > 1.10) & (df["volume"] > 50000)]

# فیلتر تاریخ (فقط سال ۲۰۲۰، یا یک بازه مشخص)
df_2020 = df.loc["2020"]
df_range = df.loc["2020-01-01":"2021-06-30"]
```

### ۵) `Change Type` و `Sort` (تغییر نوع داده و مرتب‌سازی)
- **در Power BI:** کلیک روی آیکون `1.2` یا تقویم کنار اسم ستون، و `Sort Ascending / Descending`
- **در پایتون:**
```python
df["close"] = df["close"].astype(float)   # تبدیل نوع به عدد اعشاری
df = df.sort_index(ascending=True)        # مرتب‌سازی زمانی از قدیم به جدید
```

### ۶) `Group By` و تبدیل تایم‌فریم (`Resample`)
- **در Power BI:** `Transform → Group By` (مثلاً میانگین یا مجموع بر اساس یک ستون)
- **در پایتون:**
```python
# گروه‌بندی بر اساس هر ستون دسته‌بندی (مثل نماد سهم)
# df.groupby("Symbol")["close"].mean()

# گروه‌بندی هوشمند روی تاریخ: تبدیل داده‌های روزانه به میانگین ماهانه
monthly_close = df["close"].resample("ME").mean()
```

### ۷) `Merge Queries` و `Append Queries` (وصل کردن دو جدول)
- **در Power BI:**
  - `Merge`: آوردن ستون از جدول دوم با یک کلید مشترک (مثل `Date` یا `Symbol`)
  - `Append`: چسباندن ردیف‌های دو جدول هم‌شکل زیر هم
- **در پایتون:**
```python
# Merge (مثلاً چسباندن قیمت EURUSD و GBPUSD بر اساس تاریخ مشترک)
merged = pd.merge(df_eur[["close"]], df_gbp[["close"]], on="time", suffixes=("_eur", "_gbp"))

# Append (چسباندن جدول سال ۲۰۲۲ و ۲۰۲۳ زیر هم)
combined = pd.concat([df_2022, df_2023])
```

---

## ۴. معادل‌های `DAX` (ستون محاسباتی، شرط و بازه متحرک)

در `Power BI` برای ساخت ستون‌های تحلیلی سراغ زبان `DAX` می‌روید؛ در پایتون این کارها خیلی کوتاه‌تر و خواناتر هستند (و برای جلوگیری از **لو رفتن آینده** در مدل‌های هوش مصنوعی، با `.shift(1)` کنترل می‌شوند).

### ۱) ستون محاسباتی ساده (`Calculated Column`)
- **در DAX:** `Range = Market[High] - Market[Low]`
- **در پایتون:**
```python
df["range"] = df["high"] - df["low"]
```

### ۲) شرط (`IF` در `DAX`)
- **در DAX:** `Trend = IF(Market[returns] > 0, "Up", "Down")`
- **در پایتون (با `NumPy`):**
```python
import numpy as np

df["returns"] = df["close"].pct_change(1)
df["trend"] = np.where(df["returns"] > 0, "Up", "Down")
```

### ۳) مقدار روز قبل (`PREVIOUSDAY` در `DAX`)
در `DAX` گرفتن مقدار ردیف قبلی وقتی روزهای تعطیل بورس وسط تاریخ‌ها می‌افتد خیلی دردسرساز است (`PREVIOUSDAY` روی روزهای غیرمعاملاتی خالی برمی‌گرداند!).  
- **در پایتون:** `.shift(1)` بدون دردسر **ردیف معاملاتی قبلی** را می‌آورد:
```python
df["prev_close"] = df["close"].shift(1)
```

### ۴) میانگین و نوسان متحرک (`DATESINPERIOD` در `DAX`)
در `DAX` برای میانگین ۱۵ روزه متحرک مجبورید فرمولی شبیه `CALCULATE(AVERAGE(...), DATESINPERIOD(...))` بنویسید.  
- **در پایتون:** فقط یک متد `.rolling(...)` کافی است (مطابق [درسنامه ۸](08-feature-engineering-in-python.md)):
```python
df["SMA 15"] = df["close"].rolling(15).mean().shift(1)
df["MSD 10"] = df["returns"].rolling(10).std().shift(1)
```

### ۵) کارت‌های خلاصه آمار (`Card Visuals` / `SUMMARIZE`)
- **در Power BI:** ساخت چند کارت جدا برای `Min`، `Max`، `Average` و `Median`
- **در پایتون:** یک دستور همه‌چیز را یک‌جا می‌دهد:
```python
df.describe()
```

---

## ۵. معادل `Visualizations` و دکمه `Refresh` (`Applied Steps`)

### ۱) نمودار خطی و نقطه‌ای (`Line Chart` / `Scatter Chart`)
- **در Power BI:** کشیدن فیلد `Date` روی `X-axis` و فیلدهای `close` و `SMA 15` روی `Y-axis`
- **در پایتون:**
```python
df[["close", "SMA 15"]].loc["2020"].plot(figsize=(15, 7))
```
و برای نمودار نقطه‌ای (`Scatter`):
```python
import matplotlib.pyplot as plt
plt.scatter(df["returns"], df["MSD 10"])
```

### ۲) راز `Applied Steps` و `Refresh` در پایتون چیست؟
در `Power BI` هر تغییری در `Power Query` بدهید، داخل لیست **Applied Steps** ضبط می‌شود تا دفعه بعد با زدن **`Refresh`** روی داده جدید، تمام مراحل خودکار تکرار شوند.

در پایتون، دقیقاً **توابعی مثل `preprocessing` و `feature_engineering`** که در [درسنامه ۶](06-data-preprocessing-and-sources.md) و [درسنامه ۹](09-feature-engineering-function.md) ساختیم، همان نقش **Applied Steps + Refresh** را دارند: یک بار منطق تمیزکاری را می‌نویسید و هر بار فایل جدید دادید، فقط تابع را صدا می‌زنید!

---

## ۶. مثال کامل: کل یک پایپ‌لاین `Power BI` در ۱۰ خط پایتون

کد زیر تمام کارهای `Get Data` + `Power Query` + `DAX` + `Line Chart` را روی فایل `EURUSD_D1.csv` یک‌جا انجام می‌دهد:

```python
import pandas as pd
import numpy as np

# ۱) Get Data + Power Query (خواندن، حذف ستون اضافی، تغییر نام و حذف خالی‌ها)
df = pd.read_csv("ch10/EURUSD_D1.csv", delimiter="\t", index_col="<DATE>", parse_dates=True).dropna()
df = df.iloc[:, :-2]
df.columns = ["open", "high", "low", "close", "volume"]

# ۲) DAX Equivalents (بازده، میانگین متحرک و شرط صعود/نزول)
df["returns"] = df["close"].pct_change(1)
df["SMA 15"] = df["close"].rolling(15).mean().shift(1)
df["trend"] = np.where(df["returns"] > 0, "Up", "Down")

# ۳) Filter + Visualization (فیلتر سال ۲۰۲۰ و رسم نمودار)
df[["close", "SMA 15"]].loc["2020"].plot(figsize=(14, 6))
```

---

## ۷. کارگاه عملی: پاک‌سازی فایل اکسل به‌هم‌ریخته پروژه یوتیلیتی پتروشیمی (`1000` رکورد)

برای اینکه تمام عملیات بالا را روی یک سناریوی واقعی و شلوغ تمرین کنید، فایل اکسل [petrochemical_utility_messy.xlsx](../data/petrochemical_utility_messy.xlsx) آماده شده است. این فایل **۲ شیت** دارد:

1. **شیت `Daily_Progress_Raw`:** گزارش روزانه پیشرفت و هزینه‌های ساخت واحدهای یوتیلیتی پتروشیمی شامل **۱۰۰۰ رکورد عملیاتی** به همراه تمام خطاهای رایج گزارش‌های کارگاهی:
   - **۳ سطر توضیحی اضافه در بالای جدول** و **۱ سطر خلاصه در پایین جدول** (`skiprows=3`, `skipfooter=1` در پانداس / `Remove Top & Bottom Rows` در Power Query)
   - **۲ ستون اضافه و بی‌استفاده** (`Temp_Notes_DEL` و `Reviewer_Flag_UNUSED`)
   - **۸ سطر کاملاً خالی** و **۱۲ رکورد تکراری (`Duplicates`)**
   - **نام ستون‌ها با فاصله اضافی** (`"Record_ID "`)
   - **تاریخ‌های ناهماهنگ** (`2024-09-05`، `2024/11/22`، `15-03-2024` و فاصله اطراف متن)
   - **اسم واحدهای نامرتب** (`"cooling tower"`، `"COOLING-TOWER"`، `"RO/DM Water "` و...)
   - **اعداد قاطی‌شده با متن و علامت دلار/درصد** (`"$46,682"`، `"12500 USD"`، `"N/A"`، `"TBD"`، `"61.9%"`)
   - **داده‌های پرت و خطای تایپی (`Outliers`)** مثل هزینه `99999999` یا پیشرفت بالای `100%`
2. **شیت `Unit_Budget_Ref`:** جدول مرجع تمیز **۶ واحد یوتیلیتی** (`Boiler & Steam`، `Cooling Tower`، `Water Treatment (RO/DM)`، `Power Gen (GTG)`، `Instrument Air` و `Tank Farm & Piping`) برای تمرین **`Merge Queries`** یا **`pd.merge()`**.

### هدف عملیات روی این فایل (در `Power BI` یا `Pandas`):
1. حذف ۳ سطر بالا، ۱ سطر پایین، سطرهای خالی، رکوردهای تکراری و ۲ ستون اضافی.
2. مرتب‌سازی متن و حروف بزرگ/کوچک (`Trim` + استانداردسازی نام واحدها و دیسیپلین‌ها).
3. تمیز کردن هزینه‌ها (`Planned_Cost_USD`, `Actual_Cost_USD`) و پیشرفت (`Progress_Pct`) و تبدیل آن‌ها به عدد واقعی (`float`) و حذف/اصلاح داده‌های پرت.
4. وصل کردن (`Merge`) شیت تمیزشده به شیت `Unit_Budget_Ref` بر اساس نام واحد تا بودجه مصوب (`Total_Baseline_Budget_USD`) و مهندس مسئول هر واحد کنار گزارش روزانه قرار بگیرد.
5. محاسبه ستون **انحراف هزینه (`Cost_Variance = Actual_Cost_USD - Planned_Cost_USD`)** و گزارش مجموع هزینه واقعی به تفکیک هر واحد (`Group By`)!

---

## جمع‌بندی و تمرین پایان درس

- **`Power Query`** در پایتون همان متدهای پاک‌سازی `Pandas` است (`read_csv`, `drop`, `rename`, `dropna`, `loc`, `merge`, `concat`).
- فرمول‌های **`DAX`** در پایتون با عملیات مستقیم روی ستون‌ها (`+`, `-`, `np.where`, `.shift(1)`, `.rolling()`) خیلی کوتاه‌تر و سریع‌تر نوشته می‌شوند.
- **`Applied Steps` و `Refresh`** در پایتون معادل نوشتن یک تابع تمیز (`def`) و صدا زدن آن روی داده‌های جدید است.

**تمرین شما:**
1. فایل `ch10/BTCUSD_D1.csv` را بخوانید، دو ستون آخرش را حذف کنید و اسم ستون‌ها را استاندارد بگذارید (`Get Data + Power Query`).
2. یک ستون جدید به نام `daily_range` برابر با `high - low` و یک ستون `is_green` با `np.where(df["close"] > df["open"], 1, 0)` بسازید (`DAX Calculated Column + IF`).
3. با `.resample("ME").mean()` میانگین ماهانه قیمت `close` بیت‌کوین را حساب کنید و روی نمودار رسم کنید (`Group By + Line Chart`).
