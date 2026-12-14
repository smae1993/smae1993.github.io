import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr/server.dart' show Document;

class ResumePage extends StatelessComponent {
  final bool isFa;

  const ResumePage({required this.isFa, super.key});

  @override
  Component build(BuildContext context) {
    final path = isFa ? '/fa/resume/' : '/resume/';
    final alternate = isFa ? '/resume/' : '/fa/resume/';
    final title = isFa
        ? 'رزومه سید محمد امین عمرانی'
        : 'Resume | Sayed Mohammad Amin Emrani';
    return Component.fragment([
      Document.html(attributes: {
        'lang': isFa ? 'fa' : 'en',
        'dir': isFa ? 'rtl' : 'ltr',
        'data-theme': 'light',
        'data-page': 'resume',
      }),
      Document.head(
        title: title,
        meta: {
          'description': isFa
              ? 'سوابق کاری، تحصیلات و مهارت‌های سید محمد امین عمرانی، توسعه‌دهنده بک‌اند و Go.'
              : 'Professional experience, education and technical skills of Sayed Mohammad Amin Emrani, Go and backend developer.',
          'color-scheme': 'light',
        },
        children: [
          RawText('''
<link rel="stylesheet" href="/styles/resume.css">
<link rel="canonical" href="https://smae1993.github.io$path">
<link rel="alternate" hreflang="${isFa ? 'en' : 'fa'}" href="https://smae1993.github.io$alternate">
<link rel="alternate" hreflang="x-default" href="https://smae1993.github.io/resume/">
'''),
        ],
      ),
      RawText(_renderResume(isFa)),
    ]);
  }
}

String _renderResume(bool fa) => '''
<nav class="resume-toolbar" aria-label="${fa ? 'ابزارهای رزومه' : 'Resume controls'}">
  <a class="resume-control" href="${fa ? '/fa/' : '/'}">${fa ? 'بازگشت به سایت' : 'Back to portfolio'}</a>
  <div class="resume-controls">
    <a class="resume-control" href="${fa ? '/resume/' : '/fa/resume/'}" lang="${fa ? 'en' : 'fa'}" hreflang="${fa ? 'en' : 'fa'}">${fa ? 'English' : 'فارسی'}</a>
    <button class="resume-control resume-print" type="button" data-resume-print>
      <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 9V3h12v6M6 17H4a2 2 0 0 1-2-2v-4a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v4a2 2 0 0 1-2 2h-2M6 14h12v7H6zM18 12h1"></path></svg>
      ${fa ? 'چاپ / ذخیره PDF' : 'Print / Save PDF'}
    </button>
  </div>
</nav>
<main class="resume-paper" aria-labelledby="resume-name">
  <header class="resume-heading">
    <h1 id="resume-name">${fa ? 'سید محمد امین عمرانی' : 'Sayed Mohammad Amin Emrani'}</h1>
    <p class="resume-role">${fa ? 'توسعه‌دهنده بک‌اند و گولنگ' : 'Go Developer · Backend Engineer'}</p>
    <p class="resume-location">${fa ? 'کرمان، ایران' : 'Kerman, Iran'}</p>
    <address class="resume-contacts" dir="ltr">
      <a href="mailto:smae1993@gmail.com">smae1993@gmail.com</a>
      <a href="tel:+989136336002">${fa ? '09136336002' : '+98 913 633 6002'}</a>
      <a href="https://github.com/smae1993">github.com/smae1993</a>
      <a href="https://www.linkedin.com/in/smae1993/">linkedin.com/in/smae1993</a>
    </address>
  </header>

  <section class="resume-section" aria-labelledby="resume-summary">
    <h2 id="resume-summary">${fa ? 'خلاصه حرفه‌ای' : 'Professional Summary'}</h2>
    <p>${fa
        ? 'توسعه‌دهنده نرم‌افزار با سابقه توسعه بک‌اند، وب و اپلیکیشن موبایل و تحصیلات مهندسی الکترونیک. دارای تجربه مدیریت بخش نرم‌افزار، با تمرکز فعلی بر توسعه بک‌اند و دو سال فعالیت تمام‌وقت با Go.'
        : 'Software developer with experience in backend, web and mobile application development and an academic background in electronics engineering. Experienced in software department management, with a current focus on backend engineering and two years of full-time Go development.'}</p>
  </section>

  <section class="resume-section" aria-labelledby="resume-experience">
    <h2 id="resume-experience">${fa ? 'سوابق کاری و اجرایی' : 'Professional &amp; Leadership Experience'}</h2>
    <article class="resume-entry">
      <div class="resume-entry-heading">
        <h3>${fa ? 'شرکت تراشه هوشمند ماهان (نیوالکترون)' : 'Tarasheh Hooshmand Mahan (New Electron)'}</h3>
        <span class="resume-date">${fa ? '۱۳۹۷ – تاکنون' : '2018 – Present'}</span>
      </div>
      <p class="resume-position">${fa ? 'توسعه‌دهنده نرم‌افزار' : 'Software Developer'}</p>
      <ul>
        <li>${fa ? 'مدیریت بخش نرم‌افزار شرکت.' : 'Management of the software department.'}</li>
        <li>${fa ? 'دو سال اخیر: توسعه‌دهنده تمام‌وقت Go.' : 'Past two years: full-time Go developer.'}</li>
        <li>${fa ? 'توسعه نرم‌افزار با Android، Flutter، Laravel و React.' : 'Software development with Android, Flutter, Laravel and React.'}</li>
      </ul>
    </article>
    <article class="resume-entry">
      <div class="resume-entry-heading">
        <h3>${fa ? 'شرکت نگین اختر نیرو (نانیک)' : 'Negin Akhtar Niroo (Nanik)'}</h3>
        <span class="resume-date">${fa ? '۱۳۹۵ – ۱۳۹۷' : '2016 – 2018'}</span>
      </div>
      <p class="resume-position">${fa ? 'توسعه‌دهنده اندروید و لاراول' : 'Android &amp; Laravel Developer'}</p>
    </article>
    <article class="resume-entry">
      <div class="resume-entry-heading">
        <h3>${fa ? 'دانشگاه دریانوردی چابهار' : 'Chabahar Maritime University'}</h3>
        <span class="resume-date">${fa ? '۱۳۹۲ – ۱۳۹۴' : '2013 – 2015'}</span>
      </div>
      <p class="resume-position">${fa ? 'دبیر انجمن رباتیک دانشگاه' : 'Secretary, University Robotics Association'}</p>
    </article>
  </section>

  <section class="resume-section" aria-labelledby="resume-projects">
    <h2 id="resume-projects">${fa ? 'پروژه‌های منتخب Go' : 'Selected Go Projects'}</h2>
    <article class="resume-entry">
      <div class="resume-entry-heading">
        <h3>${fa ? 'کارمانیا — اکوسیستم نرم‌افزارهای کسب‌وکار' : 'Karmania — Business Software Ecosystem'}</h3>
        <a class="resume-project-link" href="https://karmania.net" dir="ltr">karmania.net</a>
      </div>
      <p>${fa ? 'توسعه اکوسیستم نرم‌افزاری با Go برای دیجیتال‌سازی و مدیریت یکپارچه فرایندهای کسب‌وکار.' : 'Development of a Go-based software ecosystem for digitizing and managing business workflows.'}</p>
    </article>
    <article class="resume-entry">
      <div class="resume-entry-heading">
        <h3>${fa ? 'برد امبدد — نیوالکترون' : 'Embedded Board — New Electron'}</h3>
      </div>
      <p>${fa ? 'توسعه نرم‌افزار برد امبدد با Go؛ پروژه هنوز وارد مرحله فروش نشده است.' : 'Go software development for an embedded board; the project has not yet reached commercial release.'}</p>
    </article>
  </section>

  <section class="resume-section" aria-labelledby="resume-education">
    <h2 id="resume-education">${fa ? 'تحصیلات' : 'Education'}</h2>
    <article class="resume-entry">
      <div class="resume-entry-heading">
        <h3>${fa ? 'کارشناسی مهندسی الکترونیک' : 'B.Sc. in Electronics Engineering'}</h3>
        <span class="resume-date">${fa ? '۱۳۹۰ – ۱۳۹۴' : '2011 – 2015'}</span>
      </div>
      <p class="resume-position">${fa ? 'دانشگاه دریانوردی چابهار' : 'Chabahar Maritime University'}</p>
    </article>
  </section>

  <section class="resume-section" aria-labelledby="resume-skills">
    <h2 id="resume-skills">${fa ? 'مهارت‌های فنی و زبان' : 'Technical &amp; Language Skills'}</h2>
    <dl class="resume-skills">
      <div><dt>${fa ? 'بک‌اند — Go و Laravel' : 'Backend — Go, Laravel'}</dt><dd>${fa ? 'خوب' : 'Proficient'}</dd></div>
      <div><dt>${fa ? 'پایگاه داده — PostgreSQL، MySQL و Redis' : 'Databases — PostgreSQL, MySQL, Redis'}</dt><dd>${fa ? 'آشنایی عملی' : 'Working knowledge'}</dd></div>
      <div><dt>${fa ? 'زیرساخت و ابزار توسعه — Linux، Docker و Git' : 'Infrastructure &amp; Tools — Linux, Docker, Git'}</dt><dd>${fa ? 'خوب' : 'Proficient'}</dd></div>
      <div><dt>${fa ? 'توسعه موبایل — Flutter' : 'Mobile Development — Flutter'}</dt><dd>${fa ? 'خوب' : 'Proficient'}</dd></div>
      <div><dt>${fa ? 'فرانت‌اند — React' : 'Frontend — React'}</dt><dd>${fa ? 'متوسط' : 'Intermediate'}</dd></div>
      <div><dt>${fa ? 'سخت‌افزار و سیستم‌های امبدد' : 'Hardware &amp; Embedded Systems'}</dt><dd>${fa ? 'متوسط' : 'Intermediate'}</dd></div>
      <div><dt>${fa ? 'زبان انگلیسی' : 'English'}</dt><dd>${fa ? 'متوسط' : 'Intermediate'}</dd></div>
    </dl>
  </section>
</main>
''';
