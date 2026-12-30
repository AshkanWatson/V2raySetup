<div align="center" dir="rtl">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/branding/logo-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/branding/logo-light.svg">
  <img src="assets/branding/logo-light.svg" alt="V2raySetup" width="420">
</picture>

**Deploy smarter. Configure faster.**&lrm;

نصب‌کنندهٔ تعاملی مبتنی بر Bash برای پنل‌های V2Ray، Xray و sing-box روی سرورهای لینوکسی.<br>
سرور را بررسی می‌کند، نصب‌کنندهٔ پنل را اجرا می‌کند و سپس SSL، فایروال، فیلتر IP ایران و بهینه‌سازی را انجام می‌دهد.

[![License](https://img.shields.io/github/license/AshkanWatson/V2raySetup?style=flat-square)](LICENSE)
[![Stars](https://img.shields.io/github/stars/AshkanWatson/V2raySetup?style=flat-square)](https://github.com/AshkanWatson/V2raySetup)
[![Forks](https://img.shields.io/github/forks/AshkanWatson/V2raySetup?style=flat-square)](https://github.com/AshkanWatson/V2raySetup/forks)
[![Issues](https://img.shields.io/github/issues/AshkanWatson/V2raySetup?style=flat-square)](https://github.com/AshkanWatson/V2raySetup/issues)
![Bash 4+](https://img.shields.io/badge/Bash-4%2B-4EAA25?style=flat-square&logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/Platform-Linux-555?style=flat-square&logo=linux&logoColor=white)

[English](README.md) · **فارسی**

[شروع سریع](#شروع-سریع) · [پنل‌ها](#انتخاب-پنل) · [استفاده](#استفاده) · [SSL](#گواهی-ssl) · [فیلتر IP ایران](#فیلتر-ip-ایران) · [امنیت](#امنیت) · [رفع اشکال](#رفع-اشکال)

<img src="assets/demo/v2raysetup-demo.gif" alt="اجرای V2raySetup در حالت dry-run: باز کردن منوی اصلی، مرور فهرست پنل‌ها، انتخاب گزینه‌های SSL، فیلتر ایران و بهینه‌سازی سرور و سپس بازبینی برنامهٔ کار" width="800">

<sub>ضبط‌شده از رابط واقعی در حالت &lrm;<code>--dry-run</code>&lrm;. در پایان، برنامهٔ کار تأیید نمی‌شود؛ بنابراین چیزی نصب نشده است. کنار پنل‌ها &lrm;<code>▲ check</code>&lrm; دیده می‌شود، چون کانتینر ضبط systemd ندارد.</sub>

</div>

<div dir="rtl">

## شروع سریع

تا جای ممکن از یک سرور تازه استفاده کنید و ابتدا وارد **شل root** شوید (`sudo -i`). دستور یک‌خطی زیر با افزودن `sudo` به ابتدای آن کار نمی‌کند.

### روش پیشنهادی

<div dir="ltr">

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/AshkanWatson/V2raySetup/main/install.sh)
```

</div>

این دستور شاخهٔ `main` را در &lrm;`/opt/v2raysetup` دانلود می‌کند، دستور `v2raysetup` را می‌سازد و منو را باز می‌کند. برای به‌روزرسانی، همین دستور را دوباره اجرا کنید؛ محتوای &lrm;`/opt/v2raysetup` جایگزین می‌شود.

### اول بررسی، بعد اجرا

اسکریپت با دسترسی root اجرا می‌شود، پس بهتر است اول آن را بخوانید. مخزن را clone کنید، کد را مرور کنید و کل روند را بدون اعمال تغییر ببینید:

<div dir="ltr">

```bash
git clone https://github.com/AshkanWatson/V2raySetup.git
cd V2raySetup
less v2raysetup.sh lib/*.sh
bash v2raysetup.sh install --dry-run
```

</div>

اجرای آزمایشی به root نیاز ندارد. وقتی آماده بودید، در همان پوشه و با کاربر root اجرا کنید:

<div dir="ltr">

```bash
bash v2raysetup.sh
```

</div>

در این روش دستور `v2raysetup` ساخته نمی‌شود. هر جای این صفحه که `v2raysetup` آمده، به‌جای آن از `bash v2raysetup.sh` استفاده کنید.

### ثابت نگه داشتن نسخه

هنوز نسخهٔ تگ‌دار منتشر نشده است. برای ماندن روی کدی که بررسی کرده‌اید، در clone خود یک commit مشخص را checkout کنید:

<div dir="ltr">

```bash
git checkout <commit-sha>
bash v2raysetup.sh
```

</div>

این کار فقط نسخهٔ V2raySetup را ثابت می‌کند. نصب‌کنندهٔ پنل‌ها همیشه هنگام اجرا از پروژهٔ خودشان دانلود می‌شود.

## معرفی

راه‌اندازی دستی یک پنل پروکسی معمولاً یعنی پیدا کردن نصب‌کنندهٔ درست، بررسی سازگاری سرور، گرفتن گواهی، باز کردن پورت‌ها و تنظیم کرنل؛ و هر کدام هم دستورهای خودش را دارد.

V2raySetup همهٔ این مراحل را در یک راهنمای گام‌به‌گام ترمینالی جمع کرده است. پنل را انتخاب می‌کنید، به چند پرسش پاسخ می‌دهید، برنامهٔ کار را می‌بینید و تأیید می‌کنید. پیش از این تأیید، چیزی نصب یا پیکربندی نمی‌شود.

این ابزار برای کسانی است که سرور خودشان را مدیریت می‌کنند: کاربران لینوکس، مدیران سیستم، توسعه‌دهندگان و هر کسی که به کاربران داخل ایران سرویس می‌دهد.

| | راه‌اندازی دستی | V2raySetup |
|---|---|---|
| پیش‌نیازها | خواندن مستندات تک‌تک پروژه‌ها | بررسی سیستم‌عامل، CPU، رم، دیسک و پورت‌ها برای هر پنل |
| نصب‌کنندهٔ پنل | خودتان پیدا و اجرا می‌کنید | اسکریپت پروژهٔ اصلی را دانلود و در ترمینال شما اجرا می‌کند |
| گواهی | صدور، کپی و تنظیم دستی | صدور در یک مسیر ثابت و اعمال روی بیشتر پنل‌ها |
| فایروال و بهینه‌سازی | دستورهای جداگانه برای هر توزیع | یک فهرست انتخابی، با `ufw`، `firewalld` یا `iptables` |
| پیش‌نمایش | ندارد | &lrm;`--dry-run` مراحل را بدون اعمال نشان می‌دهد |

V2raySetup جای پنل‌ها را نمی‌گیرد و رفتارشان را تغییر نمی‌دهد. کاربران و inboundها را همچنان در خود پنل مدیریت می‌کنید.

## امکانات

**رابط تعاملی ترمینال**
- منو با کلیدهای جهت‌نما، انتخاب چندتایی، اعتبارسنجی ورودی و نمایش پیشرفت
- در نبود ترمینال تعاملی، پرسش‌ها به شکل شماره‌دار نمایش داده می‌شوند

**نصب پنل**
- ۱۳ گزینه: ۱۲ پنل به‌علاوهٔ Xray-core بدون پنل
- بررسی زندهٔ پیش‌نیازها: &lrm;`✔ ready`، &lrm;`▲ check` یا &lrm;`✖ unsupported`
- شناسایی پنل‌هایی که از قبل نصب شده‌اند

**SSL و گواهی‌ها**
- Let's Encrypt با acme.sh (روش HTTP یا Cloudflare DNS) یا Certbot
- گواهی self-signed برای دامنه یا IP
- بررسی اینکه دامنه به سرور اشاره می‌کند

**مدیریت ترافیک مرتبط با ایران**
- مسدود کردن اتصال‌های خروجی جدید از سرور به IPهای ایران
- به‌روزرسانی روزانهٔ فهرست، قوانین مسیریابی Xray و راهنمای تنظیم کلاینت (اختیاری)

**فایروال و بهینه‌سازی سرور**
- پیکربندی `ufw`، `firewalld` یا `iptables`
- BBR و تنظیمات TCP، فایل swap، محدودیت فایل‌های باز و fail2ban برای SSH

**خودکارسازی و عیب‌یابی**
- اجرای آزمایشی، پاسخ‌های ازپیش‌تعیین‌شده با متغیر محیطی، لاگ دستورها و صفحهٔ وضعیت

## انتخاب پنل

| پنل | شناسه | هسته | روش نصب | توضیحات |
|---|---|---|---|---|
| [3x-ui](https://github.com/MHSanaei/3x-ui) | `3x-ui` | Xray | اسکریپت پروژهٔ اصلی | Reality، VLESS، VMess، Trojan، Shadowsocks و ربات تلگرام |
| [x-ui (alireza0)](https://github.com/alireza0/x-ui) | `x-ui` | Xray | اسکریپت پروژهٔ اصلی | فورک چندکاربرهٔ x-ui |
| [S-UI](https://github.com/alireza0/s-ui) | `s-ui` | sing-box | اسکریپت پروژهٔ اصلی | Hysteria2، TUIC، Reality، ShadowTLS و Naive. پنل روی پورت 2095 و اشتراک روی 2096 |
| [Marzban](https://github.com/Gozargah/Marzban) | `marzban` | Xray | اسکریپت پروژهٔ اصلی، Docker | چندنودی، دارای REST API. با SQLite، MySQL یا MariaDB |
| [PasarGuard](https://github.com/PasarGuard/panel) | `pasarguard` | Xray | اسکریپت پروژهٔ اصلی، Docker | جانشین مرزبان، چندنودی. با SQLite، TimescaleDB، PostgreSQL، MySQL یا MariaDB |
| [Marzneshin](https://github.com/marzneshin/Marzneshin) | `marzneshin` | Xray، sing-box، Hysteria2 | اسکریپت پروژهٔ اصلی، Docker | فورک مرزبان با نودهای جداگانه. با SQLite، MySQL یا MariaDB |
| [Hiddify Manager](https://github.com/hiddify/Hiddify-Manager) | `hiddify` | Xray، sing-box | اسکریپت پروژهٔ اصلی | SSL و فایروال را خودش مدیریت می‌کند و از پورت‌های 80 و 443 استفاده می‌کند |
| [Remnawave](https://github.com/remnawave/panel) | `remnawave` | Xray | فایل Compose پروژهٔ اصلی، Docker | چندنودی. با داشتن دامنه و گواهی، V2raySetup یک پروکسی HTTPS با Nginx جلوی آن می‌گذارد |
| [H-UI](https://github.com/jonssonyan/h-ui) | `h-ui` | Hysteria2 | اسکریپت پروژهٔ اصلی | مبتنی بر UDP. پنل روی پورت 8081 |
| [Xray-core](https://github.com/XTLS/Xray-core) | `xray-core` | Xray | اسکریپت رسمی XTLS | بدون پنل؛ فایل `config.json` را خودتان ویرایش می‌کنید |
| [Npanel](https://github.com/Leiren/Npanel) | `npanel` | Trojan-go، Gost | اسکریپت پروژهٔ اصلی | **قدیمی.** فایل &lrm;`/etc/resolv.conf` را بازنویسی می‌کند |
| [x-ui (FranzKafkaYu)](https://github.com/FranzKafkaYu/x-ui) | `x-ui-franz` | Xray | اسکریپت پروژهٔ اصلی | **قدیمی.** مخزن اصلی آن بایگانی شده است |
| [x-ui (vaxilu)](https://github.com/vaxilu/x-ui) | `x-ui-vaxilu` | Xray | اسکریپت پروژهٔ اصلی | در این ابزار **قدیمی** محسوب می‌شود: نسخهٔ اصلی x-ui که برای سازگاری نگه داشته شده است |

**کدام را انتخاب کنم؟**

- یک سرور و ساده‌ترین شروع: **3x-ui**
- پروتکل‌های sing-box مانند Hysteria2 و TUIC:&rlm; **S-UI**؛ یا **H-UI** اگر فقط Hysteria2 می‌خواهید
- چند سرور یا نیاز به API:&rlm; **PasarGuard** یا **Remnawave**
- پروتکل‌های متنوع روی یک Ubuntu تازه: **Hiddify Manager**

در پنل‌های چندنودی، V2raySetup فقط پنل اصلی را نصب می‌کند. برای افزودن نود، مستندات همان پنل را دنبال کنید.

## پیش‌نیازها

- **دسترسی:** root. فقط &lrm;`--help`، &lrm;`--version` و &lrm;`--dry-run` بدون آن کار می‌کنند.
- **شل:** Bash نسخهٔ 4 یا جدیدتر. در Alpine ابتدا `bash` و `curl` را نصب کنید.
- **ابزارها:** `curl` و `tar` برای نصب‌کننده. ابزارهای دیگر مانند `openssl`، `socat`، `ipset` و Docker در صورت نیاز هر مرحله نصب می‌شوند.
- **شبکه:** دسترسی خروجی HTTPS به GitHub، و برای پنل‌های مبتنی بر Docker به Docker Hub.
- **دامنه:** برای بیشتر پنل‌ها اختیاری و برای Let's Encrypt لازم است. Remnawave بدون دامنه فقط از طریق تونل SSH در دسترس است.
- **systemd:** اکیداً توصیه می‌شود. بدون آن هشدار می‌گیرید و ممکن است بعضی سرویس‌ها اجرا نشوند.

| پنل | سیستم‌عامل پیشنهادی | معماری | رم حداقل / پیشنهادی | فضای خالی |
|---|---|---|---|---|
| 3x-ui، x-ui (alireza0) | Ubuntu 20+، Debian 11+، خانوادهٔ RHEL 8+، Fedora، Arch، Alpine | amd64، arm64، armv7، armv6، 386، s390x | 256 MB / 1 GB | 1 GB |
| S-UI | Ubuntu 20+، Debian 11+، CentOS 8+، Fedora، Arch | amd64، arm64، armv7، armv6، 386، s390x | 256 MB / 1 GB | 1 GB |
| Marzban، PasarGuard | Ubuntu 20+، Debian 11+، خانوادهٔ RHEL 8+ | amd64، arm64 | 1 GB / 2 GB | 5 GB |
| Marzneshin | Ubuntu 20+، Debian 11+ | amd64، arm64 | 1 GB / 2 GB | 5 GB |
| Hiddify Manager | **فقط Ubuntu 22.04 یا 24.04** | amd64، arm64 | 1 GB / 2 GB | 10 GB |
| Remnawave | Ubuntu 22+، Debian 12+ | amd64، arm64 | 2 GB / 4 GB | 10 GB |
| H-UI | Ubuntu 20+، Debian 11+، CentOS 8+ | amd64، arm64 | 256 MB / 512 MB | 1 GB |
| Xray-core | هر توزیع دارای systemd که در فهرست ابزار باشد | amd64، arm64، armv7، armv6، 386، s390x | 128 MB / 256 MB | 1 GB |
| Npanel | Ubuntu 20، Debian (فقط `apt`) | amd64 | 256 MB / 512 MB | 1 GB |
| x-ui (FranzKafkaYu، vaxilu) | Ubuntu 16+، Debian 8+، CentOS 7+ | amd64، arm64، s390x | 256 MB / 512 MB | 1 GB |

**چه چیزی آزمایش شده است؟** مجموعه‌تست dry-run در کانتینرهای Ubuntu 24.04 و Debian 12 (معماری amd64) با موفقیت اجرا می‌شود. این تست‌ها منطق برنامه را می‌سنجند، نه نصب واقعی پنل‌ها را. جدول بالا بر اساس فهرست پنل‌ها در کد است و نتیجهٔ آزمون سازگاری نیست. مقدار رم و دیسک راهنمای عملی است. *نسخهٔ* سیستم‌عامل فقط برای Hiddify کنترل می‌شود؛ برای بقیهٔ پنل‌ها فقط نوع توزیع بررسی می‌شود.

## استفاده

### مراحل نصب

| مرحله | کاری که انجام می‌شود |
|---|---|
| 1. سرور | نمایش سیستم‌عامل، CPU، رم، دیسک، مجازی‌سازی، IP عمومی، پورت SSH، فایروال و پنل‌های نصب‌شده |
| 2. پنل | منوی پنل‌ها با بررسی پیش‌نیازها، و پرسش دربارهٔ نسخه، پایگاه داده یا کانال انتشار |
| 3. دامنه و SSL | دامنهٔ اختیاری، بررسی DNS و روش دریافت گواهی |
| 4. ایران | مسدودسازی خروجی، به‌روزرسانی روزانه، قوانین Xray و راهنمای کلاینت |
| 5. فایروال و بهینه‌سازی | به‌روزرسانی سیستم، فایروال، BBR، swap، محدودیت فایل، fail2ban و پورت‌های اضافه |
| 6. بازبینی | نمایش برنامهٔ کار و درخواست تأیید |

پس از تأیید، نصب‌کنندهٔ خود پنل کنترل ترمینال را در دست می‌گیرد و پرسش‌های خودش را مطرح می‌کند. سپس V2raySetup ادامه می‌دهد و خلاصه‌ای را در &lrm;`/root/v2raysetup-summary.txt` ذخیره می‌کند.

### دستورها

| دستور | کاربرد |
|---|---|
| `v2raysetup` | منوی تعاملی |
| `v2raysetup install` | نصب گام‌به‌گام |
| `v2raysetup panels` | فهرست پنل‌ها و سازگاری این سرور با آن‌ها |
| `v2raysetup ssl` | دریافت یا تمدید گواهی |
| `v2raysetup iran` | گزینه‌های فیلتر ایران |
| `v2raysetup iran-remove` | برداشتن مسدودسازی ایران |
| `v2raysetup optimize` | BBR، swap، محدودیت فایل، fail2ban و به‌روزرسانی سیستم |
| `v2raysetup firewall` | باز کردن پورت‌ها |
| `v2raysetup status` | وضعیت سیستم، گواهی‌ها، مسدودسازی ایران و پورت‌های فعال پنل |

| گزینه | کاربرد |
|---|---|
| &lrm;`-n`, &lrm;`--dry-run` | نمایش مراحل بدون اعمال آن‌ها |
| &lrm;`-y`, &lrm;`--yes` | پذیرش پاسخ پیش‌فرض در پرسش‌های بله/خیر |
| &lrm;`--panel <id>`&lrm; | انتخاب پنل با شناسه |
| &lrm;`--non-interactive` | استفاده از پرسش‌های ساده و مقادیر `V2S_ANSWER_*`&lrm; به‌جای منو |
| &lrm;`--no-color` | خاموش کردن رنگ‌ها |
| &lrm;`-v`, &lrm;`--version` | نمایش نسخه |
| &lrm;`-h`, &lrm;`--help` | نمایش راهنما |

چند مثال:

<div dir="ltr">

```bash
# Can this server run each panel?
v2raysetup panels

# Preview a PasarGuard installation
v2raysetup install --panel pasarguard --dry-run

# Only issue a certificate
v2raysetup ssl
```

</div>

اجرای آزمایشی همچنان لاگ می‌نویسد، IP عمومی شما را پیدا می‌کند و نصب‌کنندهٔ پنل را در یک فایل موقت دانلود می‌کند، اما آن را اجرا نمی‌کند.

### پاسخ‌های ازپیش‌تعیین‌شده

به هر پرسش V2raySetup می‌توان از قبل با متغیر `V2S_ANSWER_<KEY>`&lrm; پاسخ داد:

<div dir="ltr">

```bash
V2S_ANSWER_PANEL=3x-ui V2S_ANSWER_VERSION= \
V2S_ANSWER_DOMAIN=vpn.example.com V2S_ANSWER_SSL_METHOD=0 V2S_ANSWER_EMAIL= \
V2S_ANSWER_IRAN=1,2 V2S_ANSWER_IRAN_ALLOW= \
V2S_ANSWER_EXTRAS=1,2,3,5 V2S_ANSWER_PORTS="443 8443" \
V2S_ANSWER_GO=y V2S_ANSWER_OPEN_DETECTED=y \
v2raysetup install --non-interactive
```

</div>

این روش نصب کاملاً خودکار نیست: نصب‌کنندهٔ خود پنل ممکن است همچنان سؤال بپرسد. همچنین اگر پرسشی پاسخ ازپیش‌تعیین‌شده نداشته باشد، V2raySetup حتی با &lrm;`--non-interactive` منتظر ورودی می‌ماند.

<details>
<summary><b>همهٔ کلیدهای پاسخ</b></summary>

| کلید | پرسش | مقدار |
|---|---|---|
| `MENU` | منوی اصلی | شماره (از صفر) یا عنوان گزینه |
| `PANEL` | پنل | شناسهٔ پنل |
| `FORCE` | ادامه با وجود برآورده نشدن پیش‌نیازها | `y` / `n` |
| `VERSION` | نسخهٔ 3x-ui، x-ui یا S-UI | تگ نسخه، یا خالی برای آخرین نسخه |
| `DB` | پایگاه دادهٔ Marzban، Marzneshin یا PasarGuard | نام، مانند `sqlite` یا `mariadb` |
| `CHANNEL` | کانال Hiddify | `release` / `beta` |
| `DOMAIN` | دامنه | دامنه یا خالی |
| `SSL_METHOD` | روش گواهی در صورت داشتن دامنه | `0` acme.sh با HTTP، `1` acme.sh با Cloudflare، `2` Certbot، `3` self-signed، `4` رد شدن |
| `SSL_IP` | HTTPS بدون دامنه | `0` رد شدن، `1` self-signed |
| `SERVER_IP` | IPv4 عمومی، اگر شناسایی نشود | IPv4 |
| `EMAIL` | ایمیل Let's Encrypt | ایمیل یا خالی |
| `CF_TOKEN` | توکن API کلودفلر | توکن |
| `IRAN` | گزینه‌های ایران | `1` مسدودسازی، `2` به‌روزرسانی روزانه، `3` قوانین Xray، `4` راهنمای کلاینت؛ یا `none` / `default` |
| `IRAN_ALLOW` | IPهای ایرانی که باید در دسترس بمانند | IP یا CIDR، یا خالی |
| `EXTRAS` | آماده‌سازی سرور در مراحل نصب | `1` به‌روزرسانی، `2` فایروال، `3` BBR، `4` swap، `5` محدودیت فایل، `6` fail2ban؛ یا `none` / `default` |
| `PORTS` | پورت‌های اضافهٔ فایروال | مانند `443 8443`، یا خالی |
| `GO` | شروع نصب | `y` / `n` |
| `OPEN_DETECTED` | باز کردن پورت‌هایی که پنل روی آن‌ها فعال است | `y` / `n` |
| `CONTINUE_AFTER_FAIL` | ادامه در صورت خطای نصب‌کنندهٔ پنل | `y` / `n` |
| `APPLY_SSL` | اعمال گواهی جدید روی پنل نصب‌شده (دستور `ssl`) | `y` / `n` |

کلیدهای `IRAN` و `EXTRAS` چند شماره را با ویرگول انگلیسی می‌پذیرند. دستور `optimize` هم از `EXTRAS` استفاده می‌کند، اما با ترتیبی متفاوت: `1` BBR، `2` swap، `3` محدودیت فایل، `4` fail2ban، `5` به‌روزرسانی.

</details>

### گواهی SSL

گواهی‌ها در مسیر ثابتی قرار می‌گیرند:

<div dir="ltr">

```text
/root/cert/<domain-or-ip>/fullchain.pem
/root/cert/<domain-or-ip>/privkey.pem
```

</div>

| روش | چه زمانی مناسب است |
|---|---|
| Let's Encrypt با HTTP (acme.sh) | پیش‌فرض. دامنه به این سرور اشاره می‌کند و پورت 80 در دسترس است |
| Let's Encrypt با Cloudflare DNS (acme.sh) | دامنه پشت پروکسی Cloudflare است یا پورت 80 بسته است. به توکن API با دسترسی `Zone.DNS:Edit` نیاز دارد |
| Let's Encrypt با Certbot | اگر Certbot را ترجیح می‌دهید. این روش هم به پورت 80 نیاز دارد |
| self-signed | وقتی گواهی معتبر عمومی لازم نیست. مرورگر هشدار می‌دهد؛ اعتبار آن 10 سال است |

اگر Nginx، Apache، Caddy یا HAProxy پورت 80 را در اختیار داشته باشد، هنگام اعتبارسنجی HTTP برای مدت کوتاهی متوقف می‌شود.

گواهی چگونه به پنل می‌رسد:

| پنل | اعمال خودکار | پس از تمدید |
|---|---|---|
| خانوادهٔ x-ui | بله | فایل‌ها به‌روز می‌شوند؛ اگر هنوز گواهی قبلی ارائه می‌شود، `systemctl restart x-ui` را اجرا کنید |
| Marzban، PasarGuard، Marzneshin | بله، با `UVICORN_SSL_*`&lrm; در &lrm;`.env` | گواهی کپی و پنل بازراه‌اندازی می‌شود |
| Remnawave | بله، از طریق Nginx | Nginx دوباره بارگذاری می‌شود |
| Hiddify Manager | لازم نیست | خود Hiddify مدیریت می‌کند |
| S-UI، H-UI، Xray-core، Npanel | خیر، مسیرها را خودتان وارد کنید | در صورت نیاز سرویس را خودتان بازراه‌اندازی کنید |

برای Remnawave روش **Cloudflare DNS** بهتر است. پس از نصب، Nginx پورت 80 را اشغال می‌کند و ممکن است تمدید بعدی با روش HTTP ناموفق باشد.

### فیلتر IP ایران

وقتی کاربران سایت‌های ایرانی را از طریق سرور خارجی باز می‌کنند، آن سایت‌ها IP سرور را می‌بینند و ممکن است آن را شناسایی یا مسدود کنند. V2raySetup چهار گزینه دارد:

1. **مسدود کردن مسیر سرور به ایران.** با `ipset` و `iptables` اتصال‌های *جدید* خروجی و عبوری به IPهای ایران را رد می‌کند. کاربران داخل ایران همچنان می‌توانند به سرور وصل شوند.
2. **به‌روزرسانی روزانه.** فهرست IPها را با تایمر systemd، یا در نبود آن با cron، تازه می‌کند.
3. **قوانین مسیریابی Xray.** قوانین `geoip:ir` و دامنه‌های &lrm;`.ir` را در &lrm;`/etc/v2raysetup/xray-iran-routing.json` می‌نویسد. افزودن آن‌ها به پنل با خودتان است.
4. **راهنمای کلاینت.** فایل &lrm;`/etc/v2raysetup/client-iran-direct.md` را می‌سازد که توضیح می‌دهد چطور در کلاینت‌های رایج، سایت‌های ایرانی بدون پروکسی باز شوند.

محدوده‌های IP خصوصی مسدود نمی‌شوند. اگر IP شناسایی‌شدهٔ خود سرور ایرانی باشد، مسدودسازی اعمال نمی‌شود.

<div dir="ltr">

```bash
v2s-iran-guard status            # current state and number of ranges
v2s-iran-guard check 2.144.0.1   # is this IPv4 address in the list?
v2s-iran-guard refresh           # download the latest list and apply it
v2raysetup iran-remove           # remove the block permanently
```

</div>

دستور `v2s-iran-guard remove` فقط قوانین فعلی را پاک می‌کند و این قوانین با راه‌اندازی مجدد یا به‌روزرسانی زمان‌بندی‌شده برمی‌گردند. برای غیرفعال کردن دائمی از `v2raysetup iran-remove` استفاده کنید.

می‌توانید فهرست‌های زیر را در &lrm;`/etc/v2raysetup/`&lrm; ویرایش کنید و سپس `v2s-iran-guard refresh` را اجرا کنید:

| فایل | محتوا |
|---|---|
| `iran-domains.txt` | دامنه‌هایی که IP آن‌ها هم مسدود می‌شود |
| `iran-extra.txt` | IPها یا CIDRهای اضافه برای مسدودسازی |
| `iran-allow.txt` | IPهای ایرانی که باید در دسترس بمانند، مانند سرور واسط. با هر بار تنظیم مسدودسازی از نو نوشته می‌شود |

## معماری

<div dir="ltr">

```text
V2raySetup/
├── install.sh           # Bootstrap: downloads the app to /opt/v2raysetup
├── v2raysetup.sh        # Entry point: commands, menu, wizard, summary
├── lib/
│   ├── ui.sh            # Terminal interface
│   ├── core.sh          # Command runner, dry run, downloads, validation
│   ├── system.sh        # OS and hardware detection, packages, ports
│   ├── panels.sh        # Panel catalog, requirement checks, installers
│   ├── ssl.sh           # acme.sh, Certbot, self-signed certificates
│   ├── server.sh        # Firewall, BBR, swap, limits, fail2ban
│   ├── iran.sh          # Iran filtering setup, Xray rules, client guide
│   └── iran-guard.sh    # Installed as /usr/local/sbin/v2s-iran-guard
├── tests/
│   ├── run.sh           # Dry-run test suite
│   └── pty_drive.py     # Drives the interactive UI in tests
├── assets/              # Logo, icon and terminal demo
├── installapt.sh        # Legacy v1 script (also InstallApt.sh)
└── installyum.sh        # Legacy v1 script (also InstallYum.sh)
```

</div>

<div dir="ltr">

```mermaid
flowchart TD
    A[بررسی سرور] --> B[پرسش‌های پنل، SSL، ایران و بهینه‌سازی]
    B --> C{تأیید برنامه؟}
    C -- خیر --> X[خروج بدون نصب]
    C -- بله --> D[ابزارهای پایه، به‌روزرسانی، بهینه‌سازی، فایروال]
    D --> E[صدور گواهی]
    E --> F[اجرای نصب‌کنندهٔ پنل]
    F --> G[اعمال گواهی روی پنل]
    G --> H[اعمال فیلتر ایران]
    H --> I[پیشنهاد باز کردن پورت‌های پنل]
    I --> J[خلاصه]
```

</div>

گواهی پیش از نصب پنل صادر می‌شود، چون در آن زمان احتمال آزاد بودن پورت 80 بیشتر است.

اسکریپت‌های نسخهٔ 1 یعنی `installapt.sh` و `installyum.sh` فقط برای مراجعه نگه داشته شده‌اند و `v2raysetup` جایگزین آن‌هاست. `installapt.sh` را از طریق SSH اجرا نکنید: این اسکریپت `ufw` را پیش از باز کردن پورت 22 فعال می‌کند.

## امنیت

V2raySetup با دسترسی root اجرا می‌شود و کد پروژه‌های دیگر را هم اجرا می‌کند. این ابزار ممیزی امنیتی مستقل نشده است. پیش از اجرا روی سروری که برایتان مهم است، کد را بررسی کنید و از &lrm;`--dry-run` کمک بگیرید.

### چه چیزهایی ممکن است تغییر کند

| بخش | تغییرات |
|---|---|
| فایل‌ها | &lrm;`/opt/v2raysetup`، &lrm;`/usr/local/bin/v2raysetup`، &lrm;`/etc/v2raysetup/`&lrm;، &lrm;`/root/cert/`&lrm;، &lrm;`/var/log/v2raysetup.log`، &lrm;`/root/v2raysetup-summary.txt` |
| بسته‌ها | نصب ابزارهای لازم؛ ارتقای بسته‌های سیستم در صورت انتخاب |
| کرنل و محدودیت‌ها | فایل `99-v2raysetup.conf` در &lrm;`/etc/sysctl.d/`&lrm;، &lrm;`/etc/security/limits.d/`&lrm; و &lrm;`/etc/systemd/system.conf.d/`&lrm; |
| Swap | فایل &lrm;`/swapfile` و یک خط در &lrm;`/etc/fstab` |
| سرویس‌ها | واحدهای systemd با نام `v2s-iran-guard` و `v2s-iran-update` یا معادل آن‌ها در cron، تنظیمات fail2ban و سایت Nginx برای Remnawave |

بهینه‌سازی، swap، فایروال و fail2ban فقط در صورت انتخاب شما اعمال می‌شوند. نصب‌کنندهٔ پنل‌ها نیز تغییرات خودشان را ایجاد می‌کنند.

### رفتار فایروال

پورت SSH شناسایی‌شده همیشه اول باز می‌شود. هر پورت انتخابی برای هر دو پروتکل TCP و UDP باز می‌شود.

| فایروال | رفتار |
|---|---|
| `ufw` | سایر ترافیک ورودی را می‌بندد، ترافیک خروجی را مجاز می‌کند و فایروال را فعال می‌کند |
| `firewalld` | سرویس را فعال و قوانین دائمی پورت‌ها را اضافه می‌کند |
| `iptables` | فقط قانون مجاز اضافه می‌کند. بقیهٔ ترافیک را **نمی‌بندد** و قوانین پس از راه‌اندازی مجدد باقی نمی‌مانند |

پورت‌هایی که Docker منتشر می‌کند ممکن است قوانین `ufw` را دور بزنند. هنگام تغییر فایروال، یک نشست SSH دوم یا کنسول ارائه‌دهندهٔ سرور را باز نگه دارید.

### کد پروژه‌های دیگر

نصب‌کنندهٔ پنل‌ها، [acme.sh](https://github.com/acmesh-official/acme.sh) و اسکریپت نصب Docker از طریق HTTPS از پروژهٔ خودشان دانلود و با دسترسی root اجرا می‌شوند. V2raySetup نسخهٔ آن‌ها را ثابت نمی‌کند و checksum را بررسی نمی‌کند.

### محافظت از اطلاعات محرمانه

- **توکن API کلودفلر به‌صورت متن ساده در &lrm;`/var/log/v2raysetup.log` نوشته می‌شود** و acme.sh هم آن را برای تمدید ذخیره می‌کند. دسترسی توکن را به یک zone محدود کنید، با `chmod 600 /var/log/v2raysetup.log` دسترسی به لاگ را ببندید و بعد توکن را از آن پاک کنید.
- نام کاربری و رمز پیش‌فرض پنل را بلافاصله پس از نصب تغییر دهید.
- پیش از ارسال لاگ برای دیگران، توکن‌ها، دامنه‌ها و IPها را حذف کنید.

### گزارش آسیب‌پذیری

لطفاً جزئیات آسیب‌پذیری را در issue عمومی منتشر نکنید. [یک issue باز کنید](https://github.com/AshkanWatson/V2raySetup/issues/new) و بدون ذکر جزئیات، یک راه ارتباطی خصوصی بخواهید.

## رفع اشکال

از صفحهٔ وضعیت و لاگ شروع کنید:

<div dir="ltr">

```bash
v2raysetup status
tail -n 50 /var/log/v2raysetup.log
```

</div>

لاگ فقط دستورهای خود V2raySetup را پوشش می‌دهد. خروجی نصب‌کننده‌های تعاملی پنل‌ها فقط در ترمینال شما دیده می‌شود.

| مشکل | راه‌حل |
|---|---|
| **نصب‌کنندهٔ پنل دانلود نمی‌شود** | مطمئن شوید سرور به `raw.githubusercontent.com` دسترسی دارد. اگر نشانی نمایش‌داده‌شده خطای 404 می‌دهد، محل نصب‌کننده در پروژهٔ اصلی تغییر کرده است؛ لطفاً issue باز کنید |
| **خطای "Failed to fetch x-ui version"** | معمولاً به‌خاطر محدودیت API گیت‌هاب است. V2raySetup سعی می‌کند آخرین نسخه را از راه دیگری پیدا کند؛ می‌توانید تگ نسخه را هم خودتان وارد کنید |
| **اعتبارسنجی HTTP در Let's Encrypt ناموفق است** | دامنه را به این سرور وصل کنید، پروکسی Cloudflare را خاموش کنید و پورت 80 را در پنل ارائه‌دهندهٔ سرور باز کنید، یا از روش Cloudflare DNS استفاده کنید. سپس `v2raysetup ssl` را اجرا کنید |
| **خطای Docker با پیام "429 Too Many Requests"** | Docker Hub برای IPهای مشترک محدودیت دارد. دانلود Remnawave خودکار تکرار می‌شود؛ برای پنل‌های دیگر چند دقیقه صبر کنید و نصب را دوباره اجرا کنید |
| **Marzban، PasarGuard یا Marzneshin روی لاگ زنده می‌ماند** | یک بار **Ctrl+C** بزنید. V2raySetup مراحل باقی‌مانده را ادامه می‌دهد |
| **پنل باز نمی‌شود** | پورت آن را با `v2raysetup status` ببینید، با `v2raysetup firewall` بازش کنید و فایروال ارائه‌دهندهٔ سرور را هم بررسی کنید |
| **سرور باید به یک IP ایرانی دسترسی داشته باشد** | آن را به &lrm;`/etc/v2raysetup/iran-allow.txt` اضافه کنید و `v2s-iran-guard refresh` را اجرا کنید |
| **BBR یا swap رد شد** | هیچ‌کدام در کانتینرهای OpenVZ و LXC قابل تغییر نیستند. BBR به کرنل 4.9 یا جدیدتر هم نیاز دارد |

### حذف V2raySetup

دستور جداگانه‌ای برای حذف وجود ندارد. دستورهای زیر مسدودسازی ایران و خود ابزار را حذف می‌کنند:

<div dir="ltr">

```bash
v2raysetup iran-remove
rm -rf /opt/v2raysetup
rm -f /usr/local/bin/v2raysetup /usr/local/sbin/v2s-iran-guard
```

</div>

پنل‌ها، گواهی‌ها، قوانین فایروال و فایل‌های بهینه‌سازی باقی می‌مانند. پنل‌ها را با ابزار خودشان حذف کنید.

## مشارکت

از گزارش باگ، پیشنهاد قابلیت، اصلاح مستندات و pull request به فارسی یا انگلیسی استقبال می‌شود. گزارش نصب‌های واقعی بسیار مفید است، چون مجموعه‌تست فقط اجرای آزمایشی را پوشش می‌دهد.

- **باگ و پیشنهاد:** [یک issue باز کنید](https://github.com/AshkanWatson/V2raySetup/issues). برای باگ، نام و نسخهٔ توزیع، معماری، پنل، نسخهٔ V2raySetup و خطوط مرتبط لاگ را بدون اطلاعات محرمانه بنویسید.
- **کد:** تغییرات را متمرکز نگه دارید و پیش از ارسال pull request تست‌ها را اجرا کنید.
- **پنل جدید:** مشخصات و نشانی نصب‌کننده را در `lib/panels.sh` اضافه کنید. مجموعه‌تست، شناسهٔ جدید را خودکار پوشش می‌دهد.

تست‌ها تغییری در سیستم ایجاد نمی‌کنند. آن‌ها را با کاربر root در کانتینر یا ماشین مجازی اجرا کنید:

<div dir="ltr">

```bash
chmod +x v2raysetup.sh
bash tests/run.sh
bash tests/run.sh --pty   # also tests the interactive UI, needs python3
```

</div>

اگر ShellCheck نصب باشد، به‌عنوان بخشی از تست‌ها اجرا می‌شود.

## مجوز و قدردانی

این پروژه با [مجوز MIT](LICENSE) منتشر شده و سازندهٔ آن [AshkanWatson](https://github.com/AshkanWatson) است.

V2raySetup بر پایهٔ کار این پروژه‌ها ساخته شده است:

- پنل‌ها و هسته‌های معرفی‌شده در [پنل‌های پشتیبانی‌شده](#انتخاب-پنل)، هر کدام با مجوز خودش
- [Chocolate4U/Iran-v2ray-rules](https://github.com/Chocolate4U/Iran-v2ray-rules) و [ipverse](https://github.com/ipverse/rir-ip) برای محدوده‌های IP ایران
- [acme.sh](https://github.com/acmesh-official/acme.sh) و [Certbot](https://certbot.eff.org/) برای گواهی‌ها
- فونت [Geist](https://github.com/vercel/geist-font) با مجوز SIL Open Font License برای نوشتهٔ لوگو
- Claude Code و OpenCode که الهام‌بخش رابط ترمینالی بودند

لطفاً قوانینی را که بر شما و سرورتان حاکم است رعایت کنید.

## حمایت از پروژه

اگر V2raySetup در وقتتان صرفه‌جویی کرد، با یک ستاره به دیده شدنش کمک کنید. بازخورد دربارهٔ آنچه درست کار کرد، و آنچه نکرد، به همان اندازه ارزشمند است.

</div>
