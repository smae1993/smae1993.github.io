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

const _resumeIcons = <String, String>{
  'mail': '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/>',
  'phone': '<path d="M22 16.9v3a2 2 0 0 1-2.2 2 18 18 0 0 1-7.9-2.8 18 18 0 0 1-5.5-5.5A18 18 0 0 1 3.6 5.7 2 2 0 0 1 5.6 3h3a2 2 0 0 1 2 1.7l.5 3a2 2 0 0 1-.6 2.1l-1.3 1.3a14 14 0 0 0 5.5 5.5l1.3-1.3a2 2 0 0 1 2.1-.6l3 .5a2 2 0 0 1 .9 1.7Z"/>',
  'github': '<path d="M9 19c-4.3 1.4-4.3-2.5-6-3m12 6v-3.9c0-1.1.1-1.5-.5-2.1 2.8-.3 5.7-1.4 5.7-6.2 0-1.4-.5-2.5-1.3-3.4.1-.3.6-1.6-.1-3.3 0 0-1.1-.3-3.5 1.3a12 12 0 0 0-6.3 0C6.6 2.7 5.5 3 5.5 3c-.7 1.7-.2 3-.1 3.3A4.8 4.8 0 0 0 4 9.8c0 4.8 2.9 5.9 5.7 6.2-.5.5-.6 1-.6 2.1V22"/>',
  'linkedin': '<rect x="3" y="8" width="4" height="13" rx=".5"/><path d="M11 21V8h4v2c1-3 6-3 6 2v9h-4v-7c0-2-2-2-2 0v7z"/><circle cx="5" cy="4" r="1.6"/>',
  'globe': '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3a15 15 0 0 1 0 18 15 15 0 0 1 0-18Z"/>',
  'print': '<path d="M6 9V3h12v6M6 17H4a2 2 0 0 1-2-2v-4a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v4a2 2 0 0 1-2 2h-2M6 14h12v7H6zM18 12h1"/>',
};

String _icon(String name) =>
    '<svg class="resume-icon" viewBox="0 0 24 24" aria-hidden="true">${_resumeIcons[name] ?? ''}</svg>';

String _renderResume(bool fa) => '''
<nav class="resume-toolbar" aria-label="${fa ? 'ابزارهای رزومه' : 'Resume controls'}">
  <a class="resume-control" href="${fa ? '/fa/' : '/'}">${fa ? 'بازگشت به سایت' : 'Back to portfolio'}</a>
  <div class="resume-controls">
    <a class="resume-control" href="${fa ? '/resume/' : '/fa/resume/'}" lang="${fa ? 'en' : 'fa'}" hreflang="${fa ? 'en' : 'fa'}">${_icon('globe')}${fa ? 'English' : 'فارسی'}</a>
    <button class="resume-control resume-print" type="button" data-resume-print>${_icon('print')}${fa ? 'چاپ / ذخیره PDF' : 'Print / Save PDF'}</button>
  </div>
</nav>
<main class="resume-paper" aria-labelledby="resume-name">
  <div class="resume-sheet">
    <header class="resume-heading">
      <div class="resume-identity">
        <img class="resume-portrait" src="/resume-photo.webp" width="220" height="220" alt="${fa ? 'تصویر سید محمد امین عمرانی' : 'Portrait of Sayed Mohammad Amin Emrani'}">
        <div>
          <p class="resume-kicker">${fa ? 'رزومه حرفه‌ای' : 'PROFESSIONAL RESUME'}</p>
          <h1 id="resume-name">${fa ? 'سید محمد امین عمرانی' : 'Sayed Mohammad Amin Emrani'}</h1>
          <p class="resume-role">${fa ? 'مهندس بک‌اند و توسعه‌دهنده Go | مدیریت نرم‌افزار' : 'Go Developer · Backend Engineer · Software Management'}</p>
          <p class="resume-location">${fa ? 'کرمان، ایران' : 'Kerman, Iran'}</p>
        </div>
      </div>
      <address class="resume-contacts" dir="ltr">
        <a href="mailto:smae1993@gmail.com">${_icon('mail')}smae1993@gmail.com</a>
        <a href="tel:+989136336002">${_icon('phone')}${fa ? '09136336002' : '+98 913 633 6002'}</a>
        <a href="https://github.com/smae1993">${_icon('github')}github.com/smae1993</a>
        <a href="https://www.linkedin.com/in/smae1993/">${_icon('linkedin')}linkedin.com/in/smae1993</a>
      </address>
    </header>

    <section class="resume-section" aria-labelledby="resume-summary">
      <h2 id="resume-summary">${fa ? 'خلاصه حرفه‌ای' : 'Professional Summary'}</h2>
      <p>${fa
          ? 'توسعه‌دهنده نرم‌افزار با سابقه حرفه‌ای از سال ۱۳۹۵ در توسعه بک‌اند، وب، موبایل و سیستم‌های مرتبط با سخت‌افزار. دارای تجربه مدیریت بخش نرم‌افزار و همکاری در پروژه‌های سازمانی و بین‌المللی. تمرکز اصلی بر توسعه بک‌اند با Go، با دو سال فعالیت تمام‌وقت در این حوزه؛ همراه با تجربه Laravel و توسعه محصولات نرم‌افزاری کسب‌وکار.'
          : 'Software developer with professional experience since 2016 across backend, web, mobile and hardware-related systems. Experienced in software department management and contributions to enterprise and international projects. Focused on Go backend engineering, including two years of full-time Go development, with additional experience in Laravel and business software products.'}</p>
    </section>

    <section class="resume-section" aria-labelledby="resume-experience">
      <h2 id="resume-experience">${fa ? 'سوابق کاری و مدیریتی' : 'Professional Experience'}</h2>
      <article class="resume-entry">
        <div class="resume-entry-heading">
          <h3>${fa ? 'شرکت تراشه هوشمند ماهان (نیوالکترون)' : 'Tarasheh Hooshmand Mahan (New Electron)'}</h3>
          <span class="resume-date">${fa ? '۱۳۹۷ – تاکنون' : '2018 – Present'}</span>
        </div>
        <div class="resume-entry-heading resume-meta">
          <p class="resume-position">${fa ? 'توسعه‌دهنده نرم‌افزار | مدیریت بخش نرم‌افزار' : 'Software Developer · Software Department Management'}</p>
          <a class="resume-project-link" href="https://newelectron.ir/" dir="ltr">newelectron.ir</a>
        </div>
        <ul>
          <li>${fa ? 'مدیریت بخش نرم‌افزار شرکت و فعالیت در توسعه محصولات نرم‌افزاری.' : 'Management of the software department and contribution to software product development.'}</li>
          <li>${fa ? 'دو سال اخیر: توسعه‌دهنده تمام‌وقت Go.' : 'Past two years: full-time Go developer.'}</li>
          <li>${fa ? 'توسعه نرم‌افزار با Go، Android، Flutter، Laravel و React.' : 'Software development with Go, Android, Flutter, Laravel and React.'}</li>
        </ul>
      </article>
      <article class="resume-entry">
        <div class="resume-entry-heading">
          <h3>${fa ? 'آسان‌دارو' : 'Asandaroo'}</h3>
          <span class="resume-date">${fa ? '۱۴۰۳ – تاکنون' : '2024 – Present'}</span>
        </div>
        <div class="resume-entry-heading resume-meta">
          <p class="resume-position">${fa ? 'توسعه‌دهنده بک‌اند Laravel | دورکاری، پاره‌وقت' : 'Laravel Backend Developer · Remote, Part-time'}</p>
          <a class="resume-project-link" href="https://asandaroo.com/" dir="ltr">asandaroo.com</a>
        </div>
        <p>${fa ? 'توسعه بک‌اند پلتفرم آنلاین آسان‌دارو با Laravel.' : 'Laravel backend development for the Asandaroo online platform.'}</p>
      </article>
      <article class="resume-entry">
        <div class="resume-entry-heading">
          <h3>${fa ? 'شرکت نگین اختر نیرو (نانیک)' : 'Negin Akhtar Niroo (Nanik)'}</h3>
          <span class="resume-date">${fa ? '۱۳۹۵ – ۱۳۹۷' : '2016 – 2018'}</span>
        </div>
        <p class="resume-position">${fa ? 'توسعه‌دهنده Android و Laravel' : 'Android &amp; Laravel Developer'}</p>
        <p>${fa ? 'همکاری در پروژه زیرساختی نگین GIS برای شرکت برق منطقه‌ای کرمان.' : 'Contributed to Negin GIS, an infrastructure project for Kerman Regional Electricity Company.'}</p>
      </article>
      <article class="resume-entry">
        <h3>${fa ? 'همکاری با شرکت دارا معدن' : 'Project Collaboration — Dara Madan'}</h3>
        <p class="resume-position">${fa ? 'توسعه‌دهنده بک‌اند Go' : 'Go Backend Developer'}</p>
        <p>${fa ? 'همکاری در توسعه بک‌اند اپلیکیشن پایش آلودگی محیط اطراف معادن. به دلایل حقوقی از ارائه جزئیات بیشتر درباره این پروژه خودداری می‌کنم.' : 'Contributed to the Go backend of an application for monitoring pollution around mining sites. Further project details are withheld for legal reasons.'}</p>
      </article>
    </section>

    <section class="resume-section" aria-labelledby="resume-leadership">
      <h2 id="resume-leadership">${fa ? 'آموزش و فعالیت‌های اجرایی' : 'Teaching &amp; Leadership'}</h2>
      <article class="resume-entry">
        <h3>${fa ? 'آموزشگاه فان‌بایت' : 'Fun Byte Academy'}</h3>
        <p>${fa ? 'تدریس برنامه‌نویسی به نوجوانان در حوزه React، Laravel، Flutter و Go.' : 'Taught programming to teenagers, covering React, Laravel, Flutter and Go.'}</p>
      </article>
      <article class="resume-entry">
        <div class="resume-entry-heading">
          <h3>${fa ? 'دبیر انجمن رباتیک دانشگاه دریانوردی چابهار' : 'Secretary, Robotics Association — Chabahar Maritime University'}</h3>
          <span class="resume-date">${fa ? '۱۳۹۲ – ۱۳۹۴' : '2013 – 2015'}</span>
        </div>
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
    <footer class="resume-sheet-footer"><span>${fa ? 'سید محمد امین عمرانی' : 'Sayed Mohammad Amin Emrani'}</span><span>${fa ? '۱ / ۲' : '1 / 2'}</span></footer>
  </div>

  <div class="resume-sheet resume-sheet-secondary">
    <header class="resume-continuation">
      <span>${fa ? 'سید محمد امین عمرانی' : 'Sayed Mohammad Amin Emrani'}</span>
      <span>${fa ? 'پروژه‌ها و تخصص‌ها' : 'Projects &amp; Expertise'}</span>
    </header>
    <section class="resume-section" aria-labelledby="resume-projects">
      <h2 id="resume-projects">${fa ? 'پروژه‌های منتخب' : 'Selected Projects'}</h2>
      <article class="resume-entry resume-featured">
        <p class="resume-kicker">${fa ? 'پروژه شاخص · توسعه محصول' : 'FLAGSHIP PROJECT · PRODUCT DEVELOPMENT'}</p>
        <div class="resume-entry-heading">
          <h3>${fa ? 'کارمانیا — اکوسیستم نرم‌افزارهای کسب‌وکار' : 'Karmania — Business Software Ecosystem'}</h3>
          <a class="resume-project-link" href="https://karmania.net" dir="ltr">karmania.net</a>
        </div>
        <p>${fa ? 'طراحی و توسعه اکوسیستم نرم‌افزاری برای دیجیتال‌سازی و مدیریت یکپارچه فرایندهای کسب‌وکار. این اکوسیستم بر معماری ماژولار، یکپارچگی محصولات و توسعه بک‌اند با Go متمرکز است و حوزه‌هایی مانند مدیریت فروش، مشتریان و عملیات کسب‌وکار را هدف قرار می‌دهد.' : 'Design and development of a software ecosystem for digitizing and managing business workflows. The project focuses on modular architecture, connected products and Go backend development, targeting areas such as sales, customer management and business operations.'}</p>
        <p class="resume-stack" dir="ltr">Go · Jaspr · Flutter · Dart</p>
      </article>
      <article class="resume-entry">
        <div class="resume-entry-heading">
          <h3>DrivePeak <span class="resume-project-subtitle">— ${fa ? 'کانادا' : 'Canada'}</span></h3>
          <a class="resume-project-link" href="https://drivepeak.io/" dir="ltr">drivepeak.io</a>
        </div>
        <p>${fa ? 'توسعه اپلیکیشن موبایل با Flutter برای آمادگی آزمون تئوری گواهینامه رانندگی در کانادا و آمریکا، با امکانات مطالعه منابع، آزمون‌های آزمایشی و فلش‌کارت. مسئولیت من توسعه اپلیکیشن Flutter بود؛ بک‌اند پروژه با NestJS پیاده‌سازی شده است.' : 'Developed the Flutter mobile application for driving knowledge test preparation in Canada and the United States, including study materials, mock exams and flashcards. My responsibility was the Flutter app; the project backend uses NestJS.'}</p>
        <p class="resume-stack" dir="ltr">Flutter · Dart · NestJS (project backend)</p>
        <p class="resume-links"><a href="https://apps.apple.com/ca/app/drivepeak/id6748588484" dir="ltr">App Store</a></p>
      </article>
      <article class="resume-entry">
        <div class="resume-entry-heading">
          <h3>${fa ? 'ودا (Vodda) — پروژه قرآنی' : 'Vodda — Quranic Project'}</h3>
          <a class="resume-project-link" href="https://vodda.ir/" dir="ltr">vodda.ir</a>
        </div>
        <p>${fa ? 'توسعه بک‌اند پروژه قرآنی ودا با زبان Go.' : 'Go backend development for Vodda, a Quran-focused software project.'}</p>
        <p class="resume-stack" dir="ltr">Go</p>
      </article>
      <article class="resume-entry">
        <h3>${fa ? 'برد امبدد — نیوالکترون' : 'Embedded Board — New Electron'}</h3>
        <p>${fa ? 'طراحی و توسعه نرم‌افزار برد امبدد نیوالکترون با زبان Go، در محیط Embedded Linux. نرم‌افزار بر بستر سیستم‌عامل مبتنی بر کرنل لینوکس اجرا می‌شود و بر توسعه نرم‌افزار برای سامانه‌های سخت‌افزاری تمرکز دارد.' : 'Design and development of Go software for New Electron’s embedded board, running on a Linux kernel-based embedded operating system, with a focus on software development for hardware platforms.'}</p>
        <p class="resume-stack" dir="ltr">Go · Embedded Linux · Linux Kernel · Embedded Systems</p>
      </article>
    </section>
    <section class="resume-section" aria-labelledby="resume-skills">
      <h2 id="resume-skills">${fa ? 'مهارت‌های فنی و زبان' : 'Technical &amp; Language Skills'}</h2>
      <dl class="resume-skills">
        <div><dt>${fa ? 'بک‌اند' : 'Backend'}</dt><dd><bdi>Go · Laravel · ASP.NET · NestJS</bdi><small>${fa ? 'Go و Laravel: خوب' : 'Go &amp; Laravel: Proficient'}</small></dd></div>
        <div><dt>${fa ? 'پایگاه داده' : 'Databases'}</dt><dd><bdi>PostgreSQL · MySQL · Redis</bdi><small>${fa ? 'آشنایی عملی' : 'Working knowledge'}</small></dd></div>
        <div><dt>${fa ? 'زیرساخت و ابزار توسعه' : 'Infrastructure &amp; Tools'}</dt><dd><bdi>Linux · Docker · Git</bdi><small>${fa ? 'خوب' : 'Proficient'}</small></dd></div>
        <div><dt>${fa ? 'توسعه موبایل' : 'Mobile Development'}</dt><dd><bdi>Flutter · Dart · Android</bdi><small>${fa ? 'Flutter: خوب' : 'Flutter: Proficient'}</small></dd></div>
        <div><dt>${fa ? 'فرانت‌اند' : 'Frontend'}</dt><dd><bdi>React · Next.js</bdi><small>${fa ? 'متوسط' : 'Intermediate'}</small></dd></div>
        <div><dt>${fa ? 'سخت‌افزار و امبدد' : 'Hardware &amp; Embedded'}</dt><dd>${fa ? 'متوسط' : 'Intermediate'}</dd></div>
        <div><dt>${fa ? 'زبان‌های برنامه‌نویسی دیگر' : 'Additional Languages'}</dt><dd><bdi>Python · Java · Kotlin</bdi><small>${fa ? 'متوسط رو به پایین' : 'Lower-intermediate'}</small></dd></div>
        <div><dt>${fa ? 'زبان انگلیسی' : 'English'}</dt><dd>${fa ? 'متوسط' : 'Intermediate'}</dd></div>
      </dl>
    </section>
    <footer class="resume-sheet-footer"><span>${fa ? 'سید محمد امین عمرانی' : 'Sayed Mohammad Amin Emrani'}</span><span>${fa ? '۲ / ۲' : '2 / 2'}</span></footer>
  </div>
</main>
''';
