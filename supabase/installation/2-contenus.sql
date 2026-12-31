-- SUNU ÉDUC : installation 2 sur 2 (programmes et méthodes). Rejouable.
begin;
-- Données de départ (rejouable : on remplace les lignes des mêmes sources).
delete from public.referentiel where source in ('distribution-annuelle-franco-arabe', 'progression-arabe-moyen-secondaire-2017');
insert into public.referentiel (cycle, univers, niveau, discipline, mois, ordre, axe, contenu, objectif, evaluation, source) values
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 10, 1, '', 'سورة الفاتحة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 11, 2, '', 'سورة الفاتحة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 11, 3, '', 'سورة الفاتحة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 12, 4, '', 'سورة الناس', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 1, 5, '', 'سورة الفلق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 2, 6, '', 'سورة الفلق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 2, 7, '', 'سورة الفلق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 3, 8, '', 'سورة الإخلاص', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 3, 9, '', 'سورة الإخلاص', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 4, 10, '', 'سورة المسد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 5, 11, '', 'سورة النّصر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القرآن الكريم', 6, 12, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 10, 1, '', 'التمهيد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 11, 2, '', 'نظافة الجسم ( الإسلام ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 11, 3, '', 'نظافة الجسم ( الإسلام ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 12, 4, '', 'آداب الملبس (لعن رسول...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 1, 5, '', 'نظافة المأكل (إذا ولغ ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 2, 6, '', 'نظافة المحيط (نهى أن يبال...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 2, 7, '', 'نظافة المحيط (نهى أن يبال...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 3, 8, '', 'آداب الأكل (يا غلام...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 3, 9, '', 'آداب الأكل (يا غلام...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 4, 10, '', 'آداب الشرب (نهى أن يتنفّس...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 5, 11, '', 'آداب الطريق (إماطة الأذى ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الحديث', 6, 12, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 10, 1, '', 'التمهيد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 11, 2, '', 'الوضوء عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 11, 3, '', 'الوضوء عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 12, 4, '', 'الوضوء عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 1, 5, '', 'الوضوء عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 2, 6, '', 'الصلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 2, 7, '', 'الصلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 3, 8, '', 'الصلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 3, 9, '', 'الصلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 4, 10, '', 'الصلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 5, 11, '', 'الصلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'العبادات', 6, 12, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 10, 1, '', 'التمهيد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 11, 2, '', 'التّعارف التّحيّة -تحيّة المعلّم والمدير -تحيّة الزّميل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 11, 3, '', 'التّعارف التّحيّة -تحيّة المعلّم والمدير -تحيّة الزّميل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 12, 4, '', 'أجزاء المدرسة -المدرسة -الفصل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 1, 5, '', 'السّاحة -الإدارة -الاستئذان للذهاب إلى دورة المياه', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 2, 6, '', 'السّاحة -الإدارة -الاستئذان للذهاب إلى دورة المياه', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 2, 7, '', 'أدوات التلميذ (كتاب، كراسة، قلم، لوح، قلم رصاص، محفظة ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 3, 8, '', 'أدوات التلميذ (كتاب، كراسة، قلم، لوح، قلم رصاص، محفظة ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 3, 9, '', 'طلب شيء في يد زميل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 4, 10, '', 'دعوة زميل للّعب معه', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 5, 11, '', 'أجزاء المنزل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'المحادثة', 6, 12, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 10, 1, '', 'التمهيد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 11, 2, '', 'ب – ك', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 11, 3, '', 'ر – ل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 12, 4, '', 'ر – ل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 1, 5, '', 'م – ن', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 2, 6, '', 'ج – د', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 2, 7, '', 'ج – د', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 3, 8, '', 'س – ت – ة - ة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 3, 9, '', 'س – ت – ة - ة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 4, 10, '', 'ع - و', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 5, 11, '', 'ه - ي', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'القراءة', 6, 12, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 10, 1, '', 'التمهيد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 11, 2, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 11, 3, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 12, 4, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 1, 5, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 2, 6, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 2, 7, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 3, 8, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 3, 9, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 4, 10, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 5, 11, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الخط', 6, 12, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 10, 1, '', 'التمهيد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 11, 2, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 11, 3, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 12, 4, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 1, 5, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 2, 6, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 2, 7, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 3, 8, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 3, 9, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 4, 10, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 5, 11, '', 'موضوعات الإملاء تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الإملاء', 6, 12, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 10, 1, '', 'التمهيد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 11, 2, '', 'نشيد المدرسة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 11, 3, '', 'نشيد المدرسة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 12, 4, '', 'نشيد المدرسة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 1, 5, '', 'وطني', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 2, 6, '', 'وطني', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 2, 7, '', 'وطني', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 3, 8, '', 'وطني', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 3, 9, '', 'وطني', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 4, 10, '', 'الوالدان', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 5, 11, '', 'الوالدان', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CI', 'الأناشيد والمحفوظات', 6, 12, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 11, 2, '', 'سورة الكافرون', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 12, 3, '', 'سورة الكافرون', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 1, 4, '', 'سورة الكوثر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 2, 5, '', 'سورة الماعون', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 2, 6, '', 'سورة الماعون', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 3, 7, '', 'سورة قريش', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 3, 8, '', 'سورة قريش', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 4, 9, '', 'سورة الفيل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 5, 10, '', 'سورة الهمزة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القرآن الكريم', 6, 11, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 11, 2, '', 'آداب المسجد (إذا دخل...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 12, 3, '', 'آداب المسجد (إذا دخل ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 1, 4, '', 'آداب السوق (رحم الله...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 2, 5, '', 'طاعة الوالدين (رضا الله...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 2, 6, '', 'طاعة الوالدين (رضا الله...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 3, 7, '', 'طاعة الوالدين (من الكبائر...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 3, 8, '', 'طاعة الوالدين (من الكبائر...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 4, 9, '', 'فضل العلم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 5, 10, '', 'فضل العمل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الحديث', 6, 11, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 11, 2, '', 'الوضوء', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 12, 3, '', 'نواقض الوضوء', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 1, 4, '', 'نواقض الوضوء', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 2, 5, '', 'التيمّم عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 2, 6, '', 'التيمّم عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 3, 7, '', 'الصّلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 3, 8, '', 'الصّلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 4, 9, '', 'الصّلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 5, 10, '', 'الصّلاة عمليا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'العبادات', 6, 11, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 11, 2, '', 'المحيط العائليّ أفراد الأسرة (الأب، الأمّ، الإخوة)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 12, 3, '', 'الوداع وداع الوالدين للذّهاب إلى المدرسة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 1, 4, '', 'السّؤال إلى أين يذهب شخص معيّن', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 2, 5, '', 'الأمر بفعل شيء معيّن', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 2, 6, '', 'الأمر بفعل شيء معيّن', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 3, 7, '', 'المنع من فعل شيء معيّن', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 3, 8, '', 'المنع من فعل شيء معيّن', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 4, 9, '', 'إرسال شخص إلى مكان معيّن', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 5, 10, '', 'المدينة والقرية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'المحادثة', 6, 11, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 11, 2, '', 'أ – ز', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 12, 3, '', 'ف – ق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 1, 4, '', 'ذ – ث', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 2, 5, '', 'ح - خ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 2, 6, '', 'ح - خ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 3, 7, '', 'ط – ظ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 3, 8, '', 'ط – ظ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 4, 9, '', 'ص – ض', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 5, 10, '', 'ش – غ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'القراءة', 6, 11, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 11, 2, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 12, 3, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 1, 4, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 2, 5, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 2, 6, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 3, 7, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 3, 8, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 4, 9, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 5, 10, '', 'موضوعات الخطّ تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الخط', 6, 11, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 11, 2, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 12, 3, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 1, 4, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 2, 5, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 2, 6, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 3, 7, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 3, 8, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 4, 9, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 5, 10, '', 'موضوعات الإملاء تستمدّ من محاور درروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الإملاء', 6, 11, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 11, 2, '', 'آداب الطريق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 12, 3, '', 'آداب الطريق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 1, 4, '', 'آداب الطريق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 2, 5, '', 'آداب الطريق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 2, 6, '', 'الطفل المؤدّب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 3, 7, '', 'الطفل المؤدّب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 3, 8, '', 'نشيد الوالدين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 4, 9, '', 'نشيد الوالدين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 5, 10, '', 'نشيد الوالدين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CP', 'الأناشيد والمحفوظات', 6, 11, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 11, 2, '', 'سورة العصر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 12, 3, '', 'سورة التكاثر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 1, 4, '', 'سورة القارعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 2, 5, '', 'سورة العاديات', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 3, 6, '', 'سورة العاديات', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 4, 7, '', 'سورة الزّلزلة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 5, 8, '', 'سورة البيّنة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القرآن الكريم', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 11, 2, '', 'حسن الخلق (أكمل المؤمنين...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 12, 3, '', 'حسن الخلق (البرّ حسن...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 1, 4, '', 'حسن المعاملة (المسلم من ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 2, 5, '', 'احترام الغير (لا يؤمن ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 3, 6, '', 'حسن الجوار (من كان...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 4, 7, '', 'حسن الجوار (ما زال ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 5, 8, '', 'حسن الجوار (حقّ المسلم...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الحديث', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 11, 2, '', 'معنى الطهارة:', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 12, 3, '', 'أنواع المياه', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 1, 4, '', 'الماء الطهور - الماء الطّاهر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 2, 5, '', 'الماء النّجس', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 3, 6, '', 'الصلوات المفروضة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 4, 7, '', 'عدد ركعاتها', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 5, 8, '', 'الصّوم(تعريفه، حكمه)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'العبادات', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 11, 2, '', 'مولد النّبيّ صلّى الله عليه وسلّم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 12, 3, '', 'والداه', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 1, 4, '', 'رضاعته', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 2, 5, '', 'عودته إلى أمّه ووفاة أمّه', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 3, 6, '', 'كفالة جدّه عبد المطلّب وعمّه له', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 4, 7, '', 'رعيه للغنم -تجارته لخديجة وزواجه', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 5, 8, '', 'أولاده', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'السيرة', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 11, 2, '', 'المحيط المدرسيّ: -الذّهاب إلى المدرسة - الاستراحة - النّزول من المدرسة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 12, 3, '', 'المحيط العائليّ: -الأسرة في الصباح -الأسرة في الإجازة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 1, 4, '', 'المحيط العائليّ:الأسرة في العيد/سفر الأخ -مايقوم به أفراد العائلة كلّ يوم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 2, 5, '', 'المحيط الاجتماعي - التنزّه في المدينة - التنزّه في القرية مكوّنات المنزل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 3, 6, '', 'الرّياضة كرة القدم المصارعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 4, 7, '', 'الرّياضة كرة السّلّة الحرف والمهن: الزّراعة،', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 5, 8, '', 'الحرف والمهن: التّجارة الصّناعة الطّب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القراءة والتعبير', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 11, 2, '', 'أقسام الكلمة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 12, 3, '', 'أقسام الكلمة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 1, 4, '', 'الجملة الاسمية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 2, 5, '', 'الجملة الاسمية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 3, 6, '', 'الجملة الفعلية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 4, 7, '', 'الجملة الفعلية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 5, 8, '', 'أسماء الإشارة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'القواعد', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 11, 2, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 12, 3, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 1, 4, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 2, 5, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 3, 6, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 4, 7, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 5, 8, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الخط', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 11, 2, '', 'الكلمات المدروسة في القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 12, 3, '', 'الكلمات المدروسة في القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 1, 4, '', '(ال) القمرية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 2, 5, '', '(ال) القمرية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 3, 6, '', '(ال) الشّمسية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 4, 7, '', '(ال) الشّمسية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 5, 8, '', 'التّاء المربوطة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الإملاء', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 10, 1, '', 'مراجعة عامّة (الطّور الأوّل)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 11, 2, '', 'الكتاب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 12, 3, '', 'الكتاب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 1, 4, '', 'الكتاب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 2, 5, '', 'النّظافة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 3, 6, '', 'النّظافة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 4, 7, '', 'النّظافة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 5, 8, '', 'النّظافة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE1', 'الأناشيد والمحفوظات', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 11, 2, '', 'سورة القدر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 12, 3, '', 'سورة العلق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 1, 4, '', 'سورة التين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 2, 5, '', 'سورة التين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 3, 6, '', 'سورة الشرح', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 4, 7, '', 'سورة الضّحى', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 4, 8, '', 'سورة الضّحى', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 5, 9, '', 'سورة الليل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القرآن الكريم', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 11, 2, '', 'الأمانة (آية المنافق...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 12, 3, '', 'الأمانة (آية المنافق...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 1, 4, '', 'الأمانة (الأمانة تجلب...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 2, 5, '', 'الأمانة (من حمل ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 3, 6, '', 'العدالة (من حسن إسلام..)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 4, 7, '', 'العدالة (الظّلم..)/(اتّقوا الله)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 4, 8, '', 'العدالة (الظّلم..)/(اتّقوا الله)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 5, 9, '', 'العدالة من اقتطع ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الحديث', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 11, 2, '', 'الطهارة / طهارة الحدث', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 12, 3, '', 'طهارة الخبث', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 1, 4, '', 'ما يقال في الرّكوع/ في السّجود/بين السّجدتين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 2, 5, '', 'التّشهّد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 3, 6, '', 'التّشهّد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 4, 7, '', 'الصّلاة الإبراهيمية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 4, 8, '', 'الصّلاة الإبراهيمية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 5, 9, '', 'الصوم (فرائضه، سننه ومبطلاته)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'العبادات', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 11, 2, '', 'بعثته', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 12, 3, '', 'الدعوة السرية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 1, 4, '', 'أوّل من استجابوا', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 2, 5, '', 'الجهر بالدعوة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 3, 6, '', 'إيذاء المسلمين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 4, 7, '', 'الهجرة إلى الحبشة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 4, 8, '', 'الهجرة إلى الحبشة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 5, 9, '', 'المؤامرة لقتله', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'السيرة', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 11, 2, '', 'المحيط المدرسيّ: افتتاح السنة الدراسية تقسيم الأعمال في المدرسة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 12, 3, '', 'التلميذ المجتهد -التلميذ الكسول', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 1, 4, '', 'الأعياد الدينية: عيد الفطر، عيد الأضحى', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 2, 5, '', 'الأعياد الوطنية: عيد الاستقلال جسم الإنسان', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 3, 6, '', 'وسائل النّقل البرّية والبحرية والجوّية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 4, 7, '', 'الرّياضة:كرة القدم، المصارعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 4, 8, '', 'الرّياضة:كرة القدم، المصارعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 5, 9, '', 'الحيوانات الأليفة -حفلة نهاية السّنة وتوزيع الجوائز', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القراءة والتعبير', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 11, 2, '', 'الجملة الاسمية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 12, 3, '', 'الجملة الفعلية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 1, 4, '', 'الفاعل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 2, 5, '', 'المفعول به', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 3, 6, '', 'حروف الجرّ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 4, 7, '', 'الضّمائر المنفصلة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 4, 8, '', 'الضّمائر المنفصلة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 5, 9, '', 'المبتدأ والخبر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'القواعد', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 11, 2, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 12, 3, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 1, 4, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 2, 5, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 3, 6, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 4, 7, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 4, 8, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 5, 9, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الخط', 6, 10, '', 'موضوعات الخطّ تستمدّ من محاور دروس القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 11, 2, '', 'الكلمات المدروسة في القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 12, 3, '', 'الكلمات المدروسة في القراءة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 1, 4, '', '(ال) الشّمسية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 2, 5, '', '(ال) الشّمسية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 3, 6, '', '(ال) القمرية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 4, 7, '', '(ال) القمرية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 4, 8, '', 'التّاء المربوطة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 5, 9, '', 'التّاء المربوطة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الإملاء', 6, 10, '', 'التّاء المربوطة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 11, 2, '', 'الترحيب بالضيف القادم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 12, 3, '', 'الترحيب بالضيف القادم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 1, 4, '', 'الترحيب بالضيف القادم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 2, 5, '', 'الترحيب بالضيف القادم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 3, 6, '', 'الجهات الأربعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 4, 7, '', 'الجهات الأربعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 4, 8, '', 'الجهات الأربعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 5, 9, '', 'الجهات الأربعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CE2', 'الأناشيد والمحفوظات', 6, 10, '', 'الجهات الأربعة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 11, 2, '', 'سورة الشّمس', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 12, 3, '', 'سورة الشّمس', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 1, 4, '', 'سورة البلد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 2, 5, '', 'سورة الفجر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 3, 6, '', 'سورة الفجر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 4, 7, '', 'سورة الغاشية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 5, 8, '', 'سورة الأعلى', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القرآن الكريم', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 11, 2, '', 'الصّبر (ليس ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 12, 3, '', 'الاعتماد على النّفس (لأن يحتطب ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 1, 4, '', 'الأخوّة الإسلامية (المؤمن...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 2, 5, '', 'الأخوّة الإسلامية (لا تحاسدوا ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 3, 6, '', 'الأخوّة الإسلامية (لا تحاسدوا ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 4, 7, '', 'الأخوّة الإسلامية (لَا تَدْخُلُوا ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 5, 8, '', 'الرفق بالحيوانات (عذّبت امرأة ...)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الحديث', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 11, 2, '', 'أركان الإسلام', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 12, 3, '', 'أركان الإيمان', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 1, 4, '', 'أركان الإيمان', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 2, 5, '', 'معنى لا إله إلا الله', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 3, 6, '', 'معنى أنّ محمّدا رسول', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 4, 7, '', 'القرءان كلام الله', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 5, 8, '', 'الإيمان بالرّسل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'التوحيد', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 11, 2, '', 'الوضوء', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 12, 3, '', 'التيمّم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 1, 4, '', 'الصّلوات الخمسة وعدد ركعاتها', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 2, 5, '', 'الصّلوات الخمسة وعدد ركعاتها', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 3, 6, '', 'كيفية الصلاة (الصّلاة وأدعيتها)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 4, 7, '', 'كيفية الصلاة (الصّلاة وأدعيتها)', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 5, 8, '', 'الصّوم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'العبادات', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 11, 2, '', 'الهجرة إلى المدينة وصوله إلى المدينة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 12, 3, '', 'الاستقبال في المدينة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 1, 4, '', 'بناؤه للمسجد المؤاخاة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 2, 5, '', 'غزوة بدر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 3, 6, '', 'غزوة أحد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 4, 7, '', 'صلح الحديبية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 5, 8, '', 'فتح مكّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'السيرة', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 11, 2, '', 'الحيوانات الوحشية: الأسد والفيل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 12, 3, '', 'البريد الرّسالة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 1, 4, '', 'البريد: الهاتف الرّياضة:', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 2, 5, '', 'الرّياضة: السّباحة، الملاكمة وكرة اليد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 3, 6, '', 'الوطن', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 4, 7, '', 'العلاقات الإنسانية: -التّعاون بين الإخوة --التعاون بين الزملاء', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 5, 8, '', 'مساعدة المحتاجين -الوفاء بالعهد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القراءة والتعبير', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 11, 2, '', 'الفعل الماضي', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 12, 3, '', 'الفعل المضارع', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 1, 4, '', 'فعل الأمر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 2, 5, '', 'النّكرة والمعرفة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 3, 6, '', 'المفرد', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 4, 7, '', 'المثنّى', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 5, 8, '', 'الجمع : المذكّر والمؤنّث', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'القواعد', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 11, 2, '', 'دخول لام الجرّ في الاسم المبدوء ب "ال" وباللام', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 12, 3, '', 'دخول لام الجرّ في الاسم المبدوء ب "ال" وباللام', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 1, 4, '', 'دخول لام الجرّ في الاسم المبدوء ب "ال" وباللام', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 2, 5, '', 'علامات التّرقيم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 3, 6, '', 'علامات التّرقيم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 4, 7, '', 'علامات التّرقيم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 5, 8, '', 'علامات التّرقيم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الإملاء', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 11, 2, '', 'احترام الغير', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 12, 3, '', 'احترام الغير', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 1, 4, '', 'احترام الغير', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 2, 5, '', 'احترام الغير', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 3, 6, '', 'الترحيب بالضّيف القادم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 4, 7, '', 'الترحيب بالضّيف القادم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 5, 8, '', 'الترحيب بالضّيف القادم', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM1', 'الأناشيد والمحفوظات', 6, 9, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 11, 2, '', 'سورة الطّارق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 11, 3, '', 'سورة الطّارق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 12, 4, '', 'سورة الطّارق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 1, 5, '', 'سورة البروج', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 2, 6, '', 'سورة الانشقاق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 3, 7, '', 'سورة المطففين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 4, 8, '', 'سورة المطففين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 5, 9, '', 'سورة الانفطار', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القرآن الكريم', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 11, 2, '', 'المحافظة على البيئة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 11, 3, '', 'المحافظة على البيئة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 12, 4, '', 'المحافظة على البيئة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 1, 5, '', 'العناية بالمرافق العامة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 2, 6, '', 'العناية بالمرافق العامة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 3, 7, '', 'الرّوح الوطنية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 4, 8, '', 'الرّوح الوطنية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 5, 9, '', 'مساعدة المحتاجين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الحديث', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 11, 2, '', 'الإيمان باليوم الآخر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 11, 3, '', 'الإيمان باليوم الآخر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 12, 4, '', 'الإيمان باليوم الآخر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 1, 5, '', 'الإيمان بالبعث', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 2, 6, '', 'الكتب السّماوية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 3, 7, '', 'القضاء والقدر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 4, 8, '', 'القضاء والقدر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 5, 9, '', 'الإحسان', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'التوحيد', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 11, 2, '', 'تعريف الزّكاة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 11, 3, '', 'حكم الزّكاة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 12, 4, '', 'حكم الزّكاة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 1, 5, '', 'فوائد الزّكاة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 2, 6, '', 'على من تجب الزكاة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 3, 7, '', 'مستحقّوا الزكاة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 4, 8, '', 'تعريف الحجّ وحكمه', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 5, 9, '', 'أركان الحجّ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'العبادات', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 11, 2, '', 'غزوة حنين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 11, 3, '', 'غزوة حنين', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 12, 4, '', 'غزوة الطّائف', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 1, 5, '', 'غزوة الطّائف', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 2, 6, '', 'غزوة تبوك', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 3, 7, '', 'حجّة الوداع', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 4, 8, '', 'مرض النّبيّ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 5, 9, '', 'وفاة النّبيّ', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'السيرة', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 11, 2, '', 'المحافظة على الممتلكات العامّة: المدرسة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 11, 3, '', 'المحافظة على الممتلكات العامّة: المدرسة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 12, 4, '', 'المحافظة على البيئة: التّشجير', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 1, 5, '', 'حماية الغابات المحيط البيئيّ: نظافة الشّوارع', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 2, 6, '', 'المحيط البيئيّ: نظافة الشّواطئ نظافة الأسواق', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 3, 7, '', 'نظافة البيوت', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 4, 8, '', 'نظافة المدينة والقرية', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 5, 9, '', 'وسائل الإعلام: الصّحافة، الرّاديو التّلفزيون', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القراءة والتعبير', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 11, 2, '', 'الجملة الاسمية كان وأخواتها', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 11, 3, '', 'الجملة الاسمية كان وأخواتها', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 12, 4, '', 'إنّ وأخواتها', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 1, 5, '', 'الإضافة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 2, 6, '', 'تصريف الفعل الثّلاثيّ الصّحيح في الماضي', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 3, 7, '', 'تصريف الفعل الثّلاثيّ الصّحيح في المضارع', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 4, 8, '', 'تصريف الفعل الثّلاثيّ الصّحيح في الأمر', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 5, 9, '', 'جمع التكسير', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'القواعد', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 11, 2, '', 'همزة القطع', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 11, 3, '', 'همزة القطع', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 12, 4, '', 'همزة القطع', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 1, 5, '', 'همزة الوصل', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 2, 6, '', 'الهمزة في أوّل الكلمة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 3, 7, '', 'الهمزة في وسط الكلمة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 4, 8, '', 'الهمزة في آخر الكلمة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 5, 9, '', 'الهمزة في آخر الكلمة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الإملاء', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 10, 1, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 11, 2, '', 'الأمومة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 11, 3, '', 'الأمومة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 12, 4, '', 'الأمومة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 1, 5, '', 'الأمومة', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 2, 6, '', 'الشّباب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 3, 7, '', 'الشّباب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 4, 8, '', 'الشّباب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 5, 9, '', 'الشّباب', '', '', 'distribution-annuelle-franco-arabe'),
('elementaire', 'franco-arabe', 'CM2', 'الأناشيد والمحفوظات', 6, 10, '', 'مراجعة عامّة', '', '', 'distribution-annuelle-franco-arabe'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 10, 1, 'المدرسة', 'التعبير (المدرسة)
القراءة: ب – ك – د – س', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 11, 2, 'المدرسة', 'التعبير
القراءة: هـ – م – ر – ج
التعبير: أدوات التلميذ
القراءة: ت – ل – ف – و – ا – ي – ن – ذ
تثبيت المكتسبات السابقة
واجب شهري أول', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 12, 3, 'المنزل', 'التعبير: المنزل
القراءة: ق – ح – ز – ش – ث
التعبير: منزل مصطفى
القراءة: ص – خ – ض – ع
التعبير: منزل محفوظ
القراءة: ظ – ط – غ', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 1, 4, 'الأسرة', 'التعبير: أسرتي
القراءة: الشدة والتنوين
واجب شهري ثان
التعبير: بابكر وزميلته
القراءة: الحروف الشمسية والحروف القمرية
القراءة: الأسرة
القواعد: الضمائر المنفصلة والمتصلة', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 2, 5, 'القرية', 'مراجعة
اختبار الفترة الأولى
القراءة: في القرية
القراءة: قرية إبراهيم
القواعد: الجملة الاسمية (المبتدأ والخبر)', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 3, 6, 'المدينة', 'القراءة: المدينة
واجب شهري أول للفترة الثانية
القواعد: أدوات الاستفهام – الجملة الفعلية – الفعل الصحيح (متروك للأستاذ)', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 4, 7, 'المواصلات', 'القراءة: مدينتي
القراءة: المواصلات
القراءة: وسائل النقل
القواعد: تصريف الأفعال الصحيحة – اسم الإشارة', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 5, 8, 'الرياضة – الحيوان – السوق', 'القراءة: الرياضة
واجب شهري ثان للفترة الثانية
القراءة: الألعاب الرياضية
القراءة: حديقة الحيوانات
القراءة: في السوق
القواعد: حروف الجر، الإضافة – ظرف مكان وظرف زمان', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '4e', 'اللغة العربية', 6, 9, '', 'الألوان
القراءة: أيام الأسبوع
مراجعة واختبارات
القواعد: العدد من 1 إلى 10', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 10, 1, 'مراجعة عامة', 'الجملة الاسمية
الجملة الفعلية
الفعل من حيث الصحة والاعتلال
أسماء الإشارة
العدد من 2 – 21
أيام الأسبوع', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 11, 2, 'الزراعة – التجارة', 'الفلاح
أغنية الموسم
في السوق
في المكتبة
القواعد: الفاعل – المفعول به', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 12, 3, 'المعلوماتية', 'الواجب الأول
في درس المعلوماتية
الإنترنت
القواعد: إنّ وأخواتها', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 1, 4, 'العمل الإداري – المهن', 'في المدرسة
في المطار
الحلاق المجنون
القواعد: المثنّى – تصريف الفعل المعتل – النعت – الواجب الثاني', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 2, 5, 'البحر وصيد الأسماك', 'على شاطئ البحر
صيد السمك
القواعد: أنواع الجمع – (الاختبار الفصليّ)', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 3, 6, 'النظافة', 'النظافة
بين القرية والمدينة
القواعد: كان وأخواتها (كان – أصبح – صار – ليس) – ظرفا الزمان والمكان – (الواجب الأول)', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 4, 7, 'السفر والسياحة', 'الرحلة إلى زيغينشور
الرحلة المدرسية
العطلة الأعياد في السنغال
القواعد: الاسم الموصول (المفرد والمثنّى) – العدد من 22 إلى – المضارع المنصوب (أن – لن)', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 5, 8, 'الصحة – المناسبات الاجتماعية', 'في المستشفى
مرض أحمد
حفلة الزفاف
العقيقة
القواعد: أدوات النفي (ما – لا – ليس) – الواجب الثاني – جزم المضارع (لم – لا)', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '3e', 'اللغة العربية', 6, 9, '', 'تكملة ما لم يتم القيام به
مراجعة
اختبارات الفصل الثاني', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 10, 1, 'مراجعة وتمارين لها علاقة بمقرر الفصل الرابع الإعداديّ', 'مراجعة وتمارين لها علاقة بمقرر الفصل الرابع الإعداديّ', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 11, 2, 'الحرّيّة', 'الحرّيّة
للحرية حدود
القواعد: الجمل: الاسمية والفعلية', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 12, 3, 'الشجاعة', 'ولد جبان
الواجب الأول
القواعد: تقسيم الفعل إلى: ماض ومضارع وأمر', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 1, 4, 'الذكاء', 'الذئب والحصان
حيلة لم تنفع
الواجب الثاني
القواعد: تقسيم الفعل إلى صحيح ومعتلّ', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 2, 5, 'الوفاء', 'وفاء السموأل
تمارين مكثفة وتطبيقية حول الموضوعات والقواعد المدروسة
استعدادًا لاختبارات الفصل الأول
القواعد: تقسيم الفعل إلى مجرد ومزيد', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 3, 6, 'حبّ العمل – المؤسسات الإدارية', 'العمل والراحة
في مكتب البريد
الواجب الأول
القواعد: الاسم الموصول – اسما الفاعل والمفعول', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 4, 7, 'الادخار', 'الصرار والنملة
مصروف الجيب
القواعد: تقسيم الاسم إلى: المفرد والمثنى والجمع', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 5, 8, 'الحكم والأمثال', 'أمثال عربية
حكم عربية
أبيات شعرية
القواعد: تطبيقات على دروس القواعد – الواجب الثاني', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '2nde', 'اللغة العربية', 6, 9, 'أبو القاسم الشابي', 'التعريف بالشاعر
تكملة ما تبقى
اختبار الفصل الثاني', '', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '1re', 'اللغة العربية', 10, 1, '', 'مراجعة تصريف الأفعال الصحيحة والمعتلة في الماضي والمضارع
مراجعة الفعل المزيد الثلاثي', 'أن يتذكر التلاميذ تصريف الأفعال الصحيحة والمعتلة في الماضي والمضارع مع جميع الضمائر.', 'تدريبات متنوعة (شفهية – كتابية) لقياس مدى تمكن التلاميذ من تصريف هذه الأفعال التي تم تدريسها.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '1re', 'اللغة العربية', 11, 2, 'وصف معركة', 'غزوة بدر الكبرى
(الواجب الأول)
تمييز العدد', 'أن يقدر التلاميذ على: قراءة النص واستخدام مفرداته (شفهيا وكتابيا). ذكر أهم أنواع الأسلحة التي استخدمت في غزوة بدر. ذكر أهم نتائج غزوة بدر. أن يميزوا تمييز العدد وإعرابه وكيفية استعماله.', 'قياس مدى قدرة التلاميذ على استخدام مفردات النص (شفهيا – كتابيا). قياس مدى قدرة التلاميذ على وصف غزوة بدر. قياس مدى قدرة التلاميذ على استعمال تمييز العدد بأنواعه المختلفة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '1re', 'اللغة العربية', 12, 3, 'النوادر', 'سيارة تؤكل
فقه جحا
الأفعال الرباعية المجردة والمزيدة
فعل الأمر للأفعال الثلاثية', 'أن يقدر التلاميذ على: قراءة النص واستخدام مفرداتها (شفهيا – كتابيا). تمييز الأفعال الرباعية المجردة والمزيدة. تمييز فعل الأمر وصياغته مع الضمائر.', 'قياس مدى قدرة التلاميذ على توظيف مفردات النصين (شفهيا – كتابيا). قياس مدى قدرة التلاميذ على تمييز الأفعال الرباعية المجردة والمزيدة مع بيان أوزانها وتحويل المجرد إلى المزيد والعكس. قياس مدى قدرتهم على صياغة فعل الأمر: مع الفعل الصحيح – مع الفعل المعتل.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '1re', 'اللغة العربية', 1, 4, 'تمجيد المواهب والكفاءات', 'الصناعات اليدوية
(الواجب الثاني)
ذكاء ضابط
أدوات نصب المضارع', 'أن يقدر التلاميذ على: قراءة النصين واستخدام مفرداتها (شفهيا – كتابيا). ذكر بعض المهن اليدوية. تمييز الفعل المضارع المنصوب وأدواتها وتوظيفها في جمل مفيدة.', 'قياس مدى قدرة على: توظيف مفردات النصين. إنتاج نص قصير حول عمل الضابط. قياس مدى قدرتهم على تمييز أدوات النصب والفعل المضارع المنصوب وعلامات النصب ومدى توظيف الأدوات في جمل مفيدة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '1re', 'اللغة العربية', 2, 5, 'اليتيم', '(الاختبار الأول)
يتيم في العيد
أدوات جزم المضارع', 'أن يقدر التلاميذ على: قراءة النص وتوظيف مفرداتها (شفهيا – كتابيا). تمييز أدوات الجزم وفعل المضارع المجزوم وعلامات الجزم وتوظيفها في جمل مفيدة.', 'تدريبات تقوم على إنتاج نص قصير يصف حالة يتيم. قياس مدى قدرة التلاميذ على استخدام أدوات الجزم في جمل مفيدة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '1re', 'اللغة العربية', 3, 6, 'الصبر', '(الواجب الأول)
الصبر سر النجاح
درس من النملة
المصدر
المفعول المطلق', 'أن يقدر التلاميذ على: قراءة النصين قراءة صحيحة وتوظيف مفرداتهما في جمل مفيدة. تمييز المصدر وصياغته صياغة صحيحة. تمييز المفعول المطلق وصياغته صياغة صحيحة.', 'قياس مدى قدرة التلاميذ على استخدام مفردات النصين (شفهيا – كتابيا). قياس مدى قدرتهم على تحويل الفعل إلى المصدر والعكس. قياس مدى قدرتهم على صياغة المفعول المطلق واستعماله في جمل مفيدة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '1re', 'اللغة العربية', 4, 7, 'التواضع – الزواج', 'من تواضع النبي (صلى الله عليه وسلم)
(الواجب الثاني)
زواج زينب
اسم الموصول
الجملة الشرطية (إن – إذا – لو)', 'أن يقدر التلاميذ على: قراءة النصين مع توظيف مفرداتها في جمل مفيدة. تمييز اسم الموصول وصلة الموصول والعائد واستعمال اسم الموصول بأنواعه المختلفة في جمل مفيدة. تمييز مكونات الجملة الشرطية (أداة الشرط وفعل الشرط وجوابه). توظيف أدوات الشرط غير جازمة في جمل مفيدة.', 'تدريبات تقود إلى إنتاج نص يتكلم عن زواج حضرته. قياس مدى قدرتهم على استخدام مفردات النص في تواضع النبي (صلى الله عليه وسلم). قياس مدى قدرتهم على استعمال الأسماء الموصولة. قياس مدى قدرتهم على استعمال أدوات الشرط غير جازمة في جمل مفيدة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', '1re', 'اللغة العربية', 6, 9, '', 'تكملة ما لم يتم القيام به
مراجعة عامة
الاختبار النهائي', 'تنبيهات: تحديد الأسماء الموصولة – تحديد أدوات النصب والجزم – تجزئة الدروس في العدد (العدد الأصلي، العدد التركيبي – تمييز العدد).', '', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 10, 1, 'مراجعة', 'مراجعة الجملة الفعلية والاسمية والمثنى والنداء والجملة الشرطية – مراجعة الأفعال المزيدة الثلاثية والرباعية', 'أن يتذكر التلاميذ هذه القواعد التي تمت دراستها سابقا.', 'تدريبات متنوعة لقياس مدى تمكن التلاميذ من هذه القواعد.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 11, 2, 'المواصلات', 'وسائل النقل والاتصال
الواجب الأول وتقويم لما تمت دراسته في شهر نوفمبر', 'أن يقدر التلاميذ على ذكر أهم وسائل النقل والاتصال القديمة والحديثة. أن يقدر التلاميذ على قراءة النص واستخدام مفرداتها شفهيا وكتابيا. تمييز وتوظيف كان وأخواتها في جمل صحيحة.', 'قياس مدى قدرة التلاميذ على استخدام مفردات النص شفهيا وكتابيا. قياس مدى قدرة التلاميذ على توظيف كان وأخواتها في جمل صحيحة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 12, 3, 'الهجرة', 'الهجرة الريفية', 'أن يقدر التلاميذ على ذكر أسباب الهجرة الريفية. أن يقدروا على قراءة النص واستخدام مفرداتها شفهيا وكتابيا. المقارنة بين وظيفة كان وأخواتها وإن وأخواتها من خلال جمل صحيحة.', 'تدريبات تقود إلى إنتاج نص قصير عن الهجرة وأسبابها. تدريبات لاستخدام كان وأخواتها وإن وأخواتها شفهيا وكتابيا.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 1, 4, 'التكافل الاجتماعي – الرياضة', 'في التعاون سعادة المجتمع
الفريق الوطني لكرة القدم
الواجب الثاني وتقويم إجمالي لما تمت دراسته', 'أن يقدر التلاميذ على قراءة النص واستخدام مفرداتها شفهيا. أن يقدر التلاميذ على تحويل الفعل المبني للمعلوم على المبني للمجهول. أن يقدر التلاميذ على صياغة اسم الفاعل واسم المفعول واستخدامهما في جمل مفيدة.', 'تدريبات تقود التلاميذ على التعبير شفهيا وكتابيا عن التكافل الاجتماعي. قياس مدى قدرة التلاميذ على تحويل الفعل المبني للمعلوم على المبني للمجهول. تدريبات ترشد إلى استخدام مفردات النص في جمل صحيحة. قياس مدى قدرة التلاميذ على التعبير شفهيا عن مباراة كرة قدم. قياس مدى قدرة التلاميذ على توظيف اسم الفاعل واسم المفعول في جمل صحيحة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 2, 5, 'التلوث البيئي', 'من يحمي البيئة ومن يفسدها
اختبار شامل للفصل الأول', 'أن يقدر التلاميذ على: قراءة النص واستخدام مفرداتها شفهيا. أن يقدر التلاميذ على صياغة فعل الأمر واستخدامه مع مختلف الضمائر في جمل مفيدة.', 'تدريبات تقود إلى إنتاج نص قصير عن التلوث وأسبابه. قياس مدى قدرة التلاميذ على صياغة فعل الأمر واستخدامه في جمل مفيدة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 3, 6, 'الديموقراطية – احترام الممتلكات العامة', 'الانتخابات النزيهة
في الحرم الجامعي
الواجب الأول وتقويم إجمالي لما تمت دراسته في شهر مارس', 'أن يقدر التلاميذ على قراءة النص واستخدام مفرداتها شفهيا. أن يقدر التلاميذ على استخدام أدوات النصب والجزم في جمل مفيدة. أن يقدر التلاميذ على قراءة النص واستخدام مفرداتها شفهيا وكتابيا. مراجعة المبني للمجهول مع التركيز على نائب الفاعل.', 'تدريبات ترشد إلى استخدام مفردات النص في جمل صحيحة. قياس مدى قدرة التلاميذ على التعبير شفهيا وكتابيا عن الانتخابات. قياس مدى قدرة التلاميذ على توظيف أدوات النصب والجزم. أسئلة مختلفة لقياس مدى فهم التلاميذ لمفردات النص ومحتواه. أسئلة لتحويل جمل مبنية للمعلوم إلى جمل مبنية للمجهول مع تشكيل أواخر نائب الفاعل.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 4, 7, 'التبذير في المناسبات العائلية', 'عاقبة التبذير
(تدريبات مكثفة على كتابة الإنشاء في الموضوعات المقررة)
الواجب الثاني وتقويم إجمالي لما تمت دراسته في شهر أبريل', 'أن يقدر التلاميذ على قراءة النص واستخدام مفرداتها شفهيا وكتابيا. أن يقدر التلاميذ على صياغة المصدر وخاصة من الأفعال المزيدة. أن يتمكن التلاميذ من الكتابة في الموضوعات المقررة.', 'قياس القدرة التعبيرية للتلاميذ بأسئلة تقود إلى إنتاج نص حواري بين تلميذين في مشكلة التبذير. تدريبات لقياس مدى قدرة التلاميذ على تمييز وصياغة مصادر واستخدامها في جمل مفيدة. قياس مدى قدرة التلاميذ على كتابة موضوعات إنشائية في الموضوعات المقررة.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 5, 8, 'المنظمات – شخصيات أدبية معاصرة', 'الحروب في الدول العربية
جبران خليل جبران
الاختبار الشامل لنهاية السنة', 'أن يقدر التلاميذ على قراءة النص واستخدام مفرداتها شفهيا وكتابيا. أن يقدر التلاميذ على استخدام العدد استخداما صحيحا. أن يقدروا على تمييز المصادر الموجودة في النص مع بيان أفعالها.', 'قياس مدى قدرة التلاميذ على استخدام مفردات النصين شفهيا وكتابيا، وعلى توظيف العدد في جمل مفيدة، وكذلك المصادر.', 'progression-arabe-moyen-secondaire-2017'),
('moyen-secondaire', 'public', 'Terminale', 'اللغة العربية', 6, 9, '', 'مراجعات واستعدادات للامتحان', '', '', 'progression-arabe-moyen-secondaire-2017');
-- SUNU ÉDUC — collection « Méthodes pédagogiques, anciennes et nouvelles — collection SUNU ÉDUC ». Généré par generer.py ; rejouable.
-- À exécuter après la migration 20261205_bibliotheque.sql : Supabase > SQL Editor > coller > Run.
delete from public.ressources where id = 'd96b0d7c-30ee-5595-b61c-c8cab2c452e0';
insert into public.ressources (id, titre, type, cycle, niveau, discipline, langue, origine, fichier, methode, pages) values ('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 'Méthodes pédagogiques, anciennes et nouvelles — collection SUNU ÉDUC', 'guide', '', '', 'Pédagogie', 'fr', 'SUNU ÉDUC — texte original', '', 'texte', 21);
insert into public.ressources_pages (ressource_id, page, texte) values
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 1, 'Texte original rédigé pour SUNU ÉDUC (décembre 2026). Synthèse de connaissances générales sur les méthodes ; à faire relire par un inspecteur ou un formateur avant de le présenter comme référence officielle.

Sommaire et tableau d''ensemble

Cette collection présente les grandes méthodes d''enseignement, des plus anciennes aux plus récentes, et dit quand chacune est utile dans une classe sénégalaise (élémentaire, moyen, franco-arabe, daara).

Méthodes anciennes ou traditionnelles
2. Méthode magistrale (exposé du maître)
3. Mémorisation et récitation (école coranique, daara)
4. Lecture : méthode syllabique
5. Lecture : méthode globale
6. Lecture : méthode mixte
7. Pédagogie par objectifs (PPO)
8. Éducation nouvelle et méthodes actives (Freinet, Montessori, Decroly)

Méthodes actuelles
9. Approche par les compétences (APC) et curriculum de l''éducation de base (CEB)
10. Pédagogie de l''intégration
11. Enseignement explicite
12. Pédagogie différenciée
13. Démarche d''investigation (sciences)
14. Pédagogie de projet
15. Classe inversée
16. Enseigner au bon niveau (TaRL) et remédiation par groupes
17. Lecture en langues nationales et approche bilingue
18. Mathématiques : concret, imagé, abstrait (méthode dite « de Singapour »)
19. Grands groupes et classes multigrades
20. Évaluation formative et remédiation
21. طرائق التدريس (résumé en arabe pour les classes franco-arabes)

Comment choisir ? Aucune méthode n''est bonne pour tout. Un bon enseignant combine : un temps d''exposé court et clair (explicite), un temps où les élèves cherchent (actif, investigation), un temps d''entraînement, puis une évaluation suivie d''une remédiation. Le curriculum sénégalais (CEB) demande de viser des compétences et de les intégrer dans des situations de la vie courante.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 2, 'Méthode magistrale (exposé du maître)

Époque : la plus ancienne forme d''enseignement scolaire ; dominante en Afrique francophone jusqu''aux années 1980.

Principe : le maître détient le savoir et l''expose ; les élèves écoutent, prennent note, répètent. On l''appelle aussi méthode transmissive, expositive ou dogmatique ; en arabe الطريقة الإلقائية.

Déroulement type : rappel de la leçon précédente ; exposé du maître au tableau ; questions de contrôle ; résumé copié ; exercices d''application.

Avantages : rapide ; adaptée à une grande quantité d''informations ; utile pour présenter une notion nouvelle que les élèves ne peuvent pas découvrir seuls ; facile dans les classes pléthoriques.

Limites : élèves passifs ; l''attention baisse après 10 à 15 minutes ; le maître ne sait pas qui a compris ; peu de place pour la pratique.

Bon usage aujourd''hui : garder des exposés courts (moins de 10 minutes), illustrés, suivis tout de suite d''une activité des élèves et de questions à toute la classe (ardoise levée). C''est la base de l''« enseignement explicite » (page 11), qui en corrige les défauts.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 3, 'Mémorisation et récitation (école coranique, daara)

Époque : tradition séculaire de l''enseignement islamique, encore vivante dans les daaras et les classes de Coran.

Principe : l''élève apprend par cœur un texte (le Coran, des poèmes, des règles) par répétition, à voix haute, sous le contrôle du maître (serigne, oustaz). Le texte est écrit sur la tablette (alluha), récité, puis effacé quand il est su.

Déroulement type : le maître lit ou fait lire le passage ; l''élève répète par petites parties ; récitation devant le maître qui corrige la prononciation (tajwid) ; révision régulière des passages anciens.

Avantages : mémoire très entraînée ; rigueur de la prononciation ; progression individuelle (chacun avance à son rythme) ; lien fort entre maître et élève.

Limites : risque de réciter sans comprendre le sens ; peu de travail d''écriture libre et de raisonnement si on s''arrête là.

Bon usage aujourd''hui : garder la force de la répétition et de la révision espacée, et y ajouter l''explication du sens, des questions de compréhension et l''utilisation du vocabulaire appris. Dans les écoles franco-arabes, la récitation se combine avec les autres méthodes de cette collection.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 4, 'Lecture : méthode syllabique

Époque : méthode la plus ancienne d''apprentissage de la lecture (le « b-a, ba »).

Principe : partir des lettres et des sons, les combiner en syllabes, puis en mots et en phrases. On va de la plus petite unité au sens : lettre → son → syllabe → mot → phrase. On l''appelle aussi méthode synthétique ou alphabétique.

Déroulement type : présentation d''un son et de sa lettre (étude du son) ; reconnaissance du son dans des mots dits à l''oral ; lecture de syllabes au tableau ; lecture de mots puis de petites phrases construits avec les sons déjà appris ; écriture.

Avantages : très efficace pour le décodage ; l''élève peut lire seul des mots nouveaux ; adaptée aux langues écrites comme elles se prononcent (wolof, pulaar, arabe vocalisé).

Limites : au début, les textes lus ont peu de sens ; risque d''une lecture lente, ânonnée, sans compréhension si l''on ne travaille pas aussi le sens.

Bon usage aujourd''hui : les recherches sur la lecture montrent que l''enseignement systématique du lien entre lettres et sons est indispensable. On le complète par la compréhension orale, le vocabulaire et la lecture de vrais petits textes dès que possible.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 5, 'Lecture : méthode globale

Époque : proposée au début du 20e siècle (Ovide Decroly, Belgique), très répandue en France dans les années 1960–1980.

Principe : partir du sens. L''enfant reconnaît d''abord des mots et des phrases entières, comme des images, à partir de textes qui l''intéressent ; l''analyse des lettres et des sons vient plus tard, ou se fait d''elle-même.

Déroulement type : un texte court lié à la vie de la classe est lu par le maître ; les élèves le mémorisent et reconnaissent des mots ; on compare des mots qui se ressemblent ; on reconstitue des phrases avec des étiquettes.

Avantages : motivation ; lecture tout de suite porteuse de sens ; place à l''expression des élèves.

Limites : les élèves qui ne découvrent pas seuls le code n''arrivent pas à lire des mots nouveaux ; mémoire saturée ; difficultés en orthographe. La méthode globale « pure » est aujourd''hui abandonnée par la plupart des systèmes éducatifs.

Bon usage aujourd''hui : en garder l''idée que lire, c''est comprendre, et quelques mots-outils fréquents appris globalement (et, est, le, la…), mais toujours avec un enseignement explicite du code.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 6, 'Lecture : méthode mixte

Époque : à partir des années 1970–1980 ; c''est la démarche de la plupart des manuels de lecture de l''élémentaire.

Principe : commencer par une phrase ou un petit texte compris (temps global), en extraire un mot puis un son (temps d''analyse), étudier ce son, puis le réutiliser dans de nouveaux mots et phrases (temps de synthèse). On l''appelle aussi méthode analytico-synthétique.

Déroulement type d''une leçon de lecture :
1. Phase orale : image ou situation, phrase-clé dite par les élèves.
2. Phase globale : lecture de la phrase écrite.
3. Phase analytique : on isole le mot, puis la syllabe, puis le son étudié.
4. Phase synthétique : nouvelles syllabes et nouveaux mots formés avec ce son.
5. Lecture de phrases, puis écriture.

Avantages : équilibre entre le sens et le code ; démarche connue des maîtres et des manuels.

Limites : si la phase globale dure trop longtemps, on retombe dans les défauts de la méthode globale.

Bon usage aujourd''hui : faire vite la phase globale et donner la plus grande place au code (sons, syllabes, mots nouveaux), avec beaucoup de lecture à voix haute par les élèves eux-mêmes.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 7, 'Pédagogie par objectifs (PPO)

Époque : née aux États-Unis dans les années 1950–1960 (Ralph Tyler, Benjamin Bloom, Robert Mager) ; base des programmes sénégalais avant le passage aux compétences dans les années 2000.

Principe : découper ce qu''il faut apprendre en objectifs précis et observables. Un objectif opérationnel dit ce que l''élève saura faire, dans quelles conditions et avec quel niveau de réussite. Exemple : « À la fin de la séance, l''élève doit pouvoir écrire sans erreur 4 nombres sur 5 dictés entre 100 et 999. »

Outils connus : la taxonomie de Bloom (connaître, comprendre, appliquer, analyser, synthétiser, évaluer) ; les verbes d''action (identifier, calculer, écrire…) au lieu de verbes flous (savoir, comprendre).

Avantages : séances bien préparées ; évaluation claire ; l''objectif spécifique de la fiche de préparation vient de cette pédagogie.

Limites : savoirs en miettes ; l''élève réussit chaque petit objectif sans savoir les mobiliser ensemble dans une situation réelle.

Bon usage aujourd''hui : garder la formulation précise des objectifs de séance (ce que demande encore la fiche de préparation), mais les relier à une compétence et à une situation d''intégration (pages 9 et 10).'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 8, 'Éducation nouvelle et méthodes actives (Freinet, Montessori, Decroly)

Époque : fin du 19e et première moitié du 20e siècle, en Europe ; influence durable sur la formation des maîtres.

Principe commun : l''enfant apprend en agissant, en manipulant, en cherchant ; le maître organise le milieu et accompagne plutôt qu''il n''expose. On parle de méthodes actives.

Maria Montessori (Italie) : matériel concret à manipuler, conçu pour que l''enfant se corrige lui-même ; liberté de choisir son activité ; très connue pour le préscolaire.

Célestin Freinet (France) : la classe produit de vrais écrits (texte libre, journal scolaire, correspondance avec une autre école) ; plans de travail individuels ; coopérative de classe.

Ovide Decroly (Belgique) : centres d''intérêt tirés de la vie de l''enfant ; observation, association, expression ; à l''origine de la méthode globale.

Avantages : motivation, autonomie, sens des apprentissages.

Limites : demande du matériel, du temps et des effectifs raisonnables ; les élèves les plus faibles peuvent se perdre sans guidage.

Bon usage au Sénégal : matériel local (cailloux, capsules, bâtonnets, bouteilles), correspondance entre classes, journal de classe affiché, coins de lecture ; et toujours un temps de synthèse guidé par le maître.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 9, 'Approche par les compétences (APC) et curriculum de l''éducation de base (CEB)

Époque : adoptée par de nombreux pays d''Afrique francophone dans les années 2000 ; au Sénégal, le curriculum de l''éducation de base (CEB) organise l''élémentaire selon cette approche.

Principe : une compétence est la capacité de mobiliser un ensemble de savoirs, savoir-faire et savoir-être pour résoudre une situation de la vie réelle. On ne vise plus seulement des objectifs séparés, mais leur utilisation ensemble.

Organisation du CEB : le programme est découpé en domaines (langue et communication ; mathématiques ; éducation à la science et à la vie sociale ; éducation physique, sportive et artistique), en compétences de base, en paliers et en objectifs d''apprentissage. L''élémentaire est organisé en étapes (CI–CP, CE1–CE2, CM1–CM2).

Démarche d''une séance APC :
1. Mise en situation : un problème proche de la vie des élèves.
2. Recherche par les élèves (seuls ou en groupes).
3. Mise en commun et confrontation.
4. Synthèse et institutionnalisation par le maître (ce qu''il faut retenir).
5. Application et entraînement.
6. Évaluation.

Avantages : apprentissages utiles et durables ; élèves actifs.

Limites : demande du temps et des maîtres formés ; dans les grandes classes, risque que seuls quelques élèves cherchent vraiment.

Conseil : SUNU ÉDUC prépare les fiches selon cette démarche ; vérifiez toujours la compétence et le palier dans le guide pédagogique officiel.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 10, 'Pédagogie de l''intégration

Époque : développée à partir des années 1990–2000 (Xavier Roegiers, Bureau d''ingénierie en éducation et en formation, BIEF) ; c''est une forme de l''APC utilisée dans plusieurs pays d''Afrique francophone.

Principe : après une série d''apprentissages ponctuels, on prévoit des moments où l''élève doit les intégrer, c''est-à-dire les mobiliser ensemble pour résoudre une situation complexe et nouvelle : la situation d''intégration.

Organisation : plusieurs semaines d''apprentissages, puis une semaine (ou des séances) d''intégration ; ensuite évaluation de la compétence et remédiation.

Une bonne situation d''intégration comporte : un contexte (une histoire proche de la vie de l''élève), des supports (texte, image, tableau, document), une consigne claire, et elle demande plusieurs savoirs à la fois.

Évaluation par critères : on note selon des critères (pertinence de la production, utilisation correcte des outils de la discipline, cohérence, présentation) ; la « règle des deux tiers » consiste à donner à l''élève trois occasions de montrer chaque critère et à considérer le critère maîtrisé s''il en réussit deux.

Avantages : sens des apprentissages ; évaluation de vraies compétences ; remédiation ciblée.

Limites : préparer de bonnes situations prend du temps ; SUNU ÉDUC peut en proposer, à adapter par le maître.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 11, 'Enseignement explicite

Époque : issu de recherches menées surtout aux États-Unis et au Canada depuis les années 1970–1980 (Barak Rosenshine et d''autres) ; très recommandé aujourd''hui pour les élèves en difficulté et pour les apprentissages de base (lecture, calcul).

Principe : le maître rend visible ce qu''il faut faire et comment le faire, puis retire peu à peu son aide. Trois étapes :
1. Modelage : « Je fais » — le maître montre et dit à voix haute comment il raisonne.
2. Pratique guidée : « Nous faisons » — les élèves font avec le maître, qui vérifie et corrige tout de suite.
3. Pratique autonome : « Tu fais » — l''élève fait seul, une fois qu''il réussit en pratique guidée.

Autres règles : commencer par une courte révision ; présenter peu de choses nouvelles à la fois ; poser beaucoup de questions à tous (ardoise) ; viser un taux de réussite élevé avant de passer à la suite ; réviser chaque semaine et chaque mois.

Avantages : très efficace pour les savoirs de base ; adapté aux grandes classes ; facile à mettre en œuvre avec ardoise et tableau.

Limites : à combiner avec des moments de recherche et de projet pour développer l''autonomie et la créativité.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 12, 'Pédagogie différenciée

Époque : formalisée en France dans les années 1970 (Louis Legrand, Philippe Meirieu, Philippe Perrenoud).

Principe : les élèves d''une même classe n''ont ni le même niveau, ni le même rythme, ni les mêmes façons d''apprendre. Le maître varie donc ses moyens pour que tous atteignent l''objectif commun.

On peut différencier :
- les contenus (exercices de difficulté graduée, mêmes notions) ;
- les supports (oral, écrit, image, objets à manipuler) ;
- les groupes (groupes de besoin temporaires, tutorat entre élèves) ;
- le temps et l''aide (plus de temps ou d''aide pour certains, défis pour les plus rapides) ;
- les productions (dessin, oral ou écrit selon l''élève).

Dans une grande classe : trois niveaux d''exercices au tableau (une, deux, trois étoiles) ; élèves-tuteurs ; un groupe de besoin pris par le maître pendant que les autres travaillent seuls.

Avantages : moins d''élèves laissés derrière ; meilleure motivation.

Limites : préparation plus longue ; les groupes ne doivent pas devenir des groupes fixes de « faibles » et de « forts ».

SUNU ÉDUC : après une évaluation, la page de la classe propose une remédiation ; l''assistant peut préparer des exercices à trois niveaux.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 13, 'Démarche d''investigation (sciences)

Époque : promue en France par « La main à la pâte » (Georges Charpak, Académie des sciences, 1996) et dans de nombreux pays ; adaptée à l''ESVS à l''élémentaire et aux sciences au moyen.

Principe : l''élève fait comme un petit chercheur : il se pose une question, propose des hypothèses, les vérifie par une expérience ou une observation, puis conclut.

Étapes :
1. Situation de départ et question (Pourquoi la plante pousse-t-elle vers la fenêtre ?).
2. Hypothèses des élèves, notées sans les juger.
3. Expérience, observation ou recherche documentaire pour vérifier.
4. Résultats et comparaison avec les hypothèses.
5. Conclusion et trace écrite (cahier d''expériences).

Matériel : très simple et local (bouteilles, graines, eau, sable, sel, piles et ampoules).

Avantages : compréhension réelle ; langage scientifique ; esprit critique.

Limites : prend du temps ; le maître doit bien préparer la question et la conclusion pour que tous retiennent l''essentiel.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 14, 'Pédagogie de projet

Époque : idée lancée par John Dewey et William Kilpatrick (États-Unis, début du 20e siècle) ; reprise par l''Éducation nouvelle.

Principe : la classe réalise une production concrète (jardin scolaire, journal, exposition, pièce de théâtre, campagne d''hygiène, correspondance) ; les apprentissages des disciplines servent à la réussir.

Étapes : choisir le projet avec les élèves ; planifier (tâches, groupes, calendrier) ; réaliser en faisant les apprentissages nécessaires ; présenter la production ; faire le bilan.

Exemple : un jardin scolaire mobilise la mesure et le calcul (mathématiques), l''observation des plantes (ESVS), l''écriture d''affiches (langue), le travail en groupe (vie sociale).

Avantages : motivation forte ; lien avec la vie de l''école et du quartier ; travail en équipe.

Limites : risque d''oublier les apprentissages au profit de la seule production ; demande une bonne organisation.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 15, 'Classe inversée

Époque : popularisée aux États-Unis à partir de 2007 (Jonathan Bergmann et Aaron Sams).

Principe : la partie « exposé » se fait avant la classe, à la maison (vidéo, lecture, audio), et le temps de classe sert aux exercices, aux questions et au travail en groupe avec l''aide du maître.

Au Sénégal : elle est possible surtout au moyen et au secondaire, quand les élèves ont accès à un téléphone ou au texte de la leçon. Variante sans numérique : donner à lire la leçon du manuel ou un court texte la veille, puis commencer la séance par des questions sur ce texte.

Avantages : plus de temps en classe pour pratiquer et aider ceux qui en ont besoin.

Limites : inégalités d''accès au numérique et au calme à la maison ; ne convient pas aux petites classes de l''élémentaire.

SUNU ÉDUC : l''espace élève (révision, quiz, « explique-moi ») peut servir de préparation avant la séance.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 16, 'Enseigner au bon niveau (TaRL) et remédiation par groupes

Époque : approche développée en Inde par l''organisation Pratham depuis les années 2000, évaluée par des chercheurs (J-PAL) et expérimentée dans plusieurs pays d''Afrique.

Principe : pendant une partie de la journée ou de l''année, les élèves ne sont pas regroupés par classe mais par niveau réel en lecture et en calcul, mesuré par un test très court et oral. Chaque groupe travaille à son niveau avec des activités simples et ludiques, puis on refait le test pour changer les élèves de groupe.

Niveaux de lecture typiques : ne reconnaît pas les lettres ; lettres ; mots ; paragraphe ; histoire. En calcul : nombres à un chiffre, à deux chiffres, opérations.

Avantages : progrès rapides sur les bases ; très utile quand beaucoup d''élèves du CE ou du CM ne savent pas encore bien lire.

Limites : demande une organisation d''école (plusieurs maîtres, temps réservé) ; les tests doivent être refaits régulièrement.

Dans SUNU ÉDUC : la remédiation proposée après une évaluation et le directeur, avec sa vue d''école, peuvent organiser des groupes de niveau entre plusieurs classes.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 17, 'Lecture en langues nationales et approche bilingue

Principe : un enfant apprend à lire plus vite et comprend mieux dans la langue qu''il parle à la maison. Une fois le code de lecture acquis dans sa langue, il le transfère au français (ou à l''arabe), en s''appuyant sur ce qu''il sait déjà.

Au Sénégal : plusieurs programmes ont expérimenté l''enseignement de la lecture en langues nationales dans les premières classes de l''élémentaire, par exemple le programme « Lecture pour tous » (2016–2022, ministère de l''Éducation nationale avec l''appui de l''USAID) en wolof, pulaar et seereer, du CI au CE1. Des initiatives régionales comme ELAN-Afrique (Organisation internationale de la Francophonie) ont aussi développé l''approche bilingue.

Démarche typique d''une leçon : conscience phonologique (jeux sur les sons) ; étude d''une lettre et de son son ; lecture de syllabes et de mots ; lecture d''un petit texte décodable ; compréhension ; écriture. Le français oral est enseigné en parallèle, puis la lecture en français s''appuie sur les acquis.

Avantages : meilleure compréhension ; moins d''échecs au début ; lien école-famille.

Limites : demande des manuels et des maîtres formés dans chaque langue.

Pour approfondir : les guides « Lecture pour tous » sont publiés sous licence ouverte (CC BY) ; demandez à l''administrateur de SUNU ÉDUC de les ajouter à la bibliothèque.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 18, 'Mathématiques : concret, imagé, abstrait (méthode dite « de Singapour »)

Époque : approche des manuels de mathématiques de Singapour depuis les années 1980, inspirée de psychologues comme Jerome Bruner ; largement reprise dans le monde depuis les bons résultats de Singapour aux évaluations internationales.

Principe : toute notion passe par trois étapes :
1. Concret : manipuler de vrais objets (bâtonnets, capsules, graines, pièces de monnaie).
2. Imagé : représenter par un dessin, un schéma ; le « modèle en barres » sert à résoudre les problèmes (on dessine des barres pour les quantités connues et inconnues).
3. Abstrait : écrire les nombres et les opérations.

Autres points : peu de notions par année mais bien approfondies ; beaucoup de verbalisation (l''élève explique comment il a trouvé) ; problèmes au centre de l''apprentissage ; calcul mental quotidien.

Exemple (CE1) : « Awa a 35 mangues, Moussa en a 12 de plus. Combien ont-ils en tout ? » — on dessine une barre pour Awa, une barre plus longue pour Moussa, puis on calcule.

Avantages : compréhension profonde, résolution de problèmes.

Limites : demande du temps de manipulation, à prévoir dans l''emploi du temps.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 19, 'Grands groupes et classes multigrades

Les classes pléthoriques (plus de 60 élèves) et les classes multigrades (deux niveaux ou plus avec un seul maître) sont fréquentes, surtout en milieu rural. Des techniques simples permettent d''y enseigner efficacement.

Grands groupes :
- Ardoise : tous répondent en même temps ; le maître voit d''un coup qui a compris.
- Questions à toute la classe, puis tirage au sort de qui répond (bâtonnets nominatifs).
- Travail par deux (voisins de banc) : « Pensez seul, discutez à deux, partagez ».
- Chefs de rang ou élèves-tuteurs pour distribuer, ramasser, aider.
- Routines fixes (entrée, distribution, rangement) pour ne pas perdre de temps.

Classes multigrades :
- Alterner : pendant que le maître enseigne directement à un niveau, l''autre fait un travail autonome préparé (exercices, lecture, fiche).
- Thème commun pour les deux niveaux avec des tâches différentes (même texte, questions plus ou moins difficiles).
- Tableau divisé en deux ; emploi du temps qui décale les disciplines.
- Tutorat des grands envers les petits.

Dans SUNU ÉDUC : le type de classe « multigrade » ou « double flux » se choisit à la création de la classe ; l''assistant peut préparer une fiche à deux niveaux.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 20, 'Évaluation formative et remédiation

Trois sortes d''évaluation :
- Diagnostique : avant d''apprendre, pour savoir d''où partent les élèves.
- Formative : pendant l''apprentissage, pour corriger tout de suite ; elle n''est pas forcément notée.
- Sommative (ou certificative) : à la fin (devoir, composition, examen), pour faire le bilan et noter.

Évaluation formative au quotidien : ardoise ; questions de fin de séance (« billet de sortie ») ; observation des cahiers ; auto-évaluation (feux rouge, orange, vert).

Remédiation : après une évaluation, on analyse les erreurs pour comprendre leur cause, puis on propose une nouvelle façon d''apprendre (pas seulement refaire le même exercice).
Étapes : 1. Relever les erreurs fréquentes. 2. En chercher la cause (notion non comprise, distraction, consigne mal lue, prérequis manquant). 3. Former des groupes de besoin. 4. Réexpliquer autrement (manipulation, schéma, exemple). 5. Proposer de nouveaux exercices et vérifier.

Critères minimaux et de perfectionnement : dans la pédagogie de l''intégration, on distingue les critères indispensables pour dire qu''une compétence est maîtrisée et les critères de perfectionnement (présentation, originalité).

Dans SUNU ÉDUC : la correction par photo relève les erreurs ; la page de la classe propose une remédiation à partir des notes du devoir ou de la composition.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 21, 'طرائق التدريس — ملخص للمدارس الفرنسية العربية

هذه خلاصة لأهم طرائق التدريس، القديمة والحديثة، يستعين بها المعلم في إعداد مذكرته.

الطريقة الإلقائية: يعرض المعلم المعلومات ويستمع التلاميذ. مناسبة لتقديم معلومة جديدة بسرعة، لكن يجب أن يكون العرض قصيرا وأن يتبعه نشاط للتلاميذ.

الطريقة الحوارية (السقراطية): يطرح المعلم أسئلة متدرجة تقود التلاميذ إلى اكتشاف المعلومة بأنفسهم. مفيدة في القراءة والتربية الإسلامية والتعبير.

الطريقة الاستقرائية: الانتقال من الأمثلة الجزئية إلى القاعدة العامة. خطواتها: التمهيد، عرض الأمثلة، الموازنة والربط، استنباط القاعدة، التطبيق. شائعة في دروس النحو والصرف.

الطريقة القياسية: الانتقال من القاعدة العامة إلى الأمثلة: تقديم القاعدة ثم شرحها بالأمثلة ثم التطبيق. سريعة لكنها أقل إشراكا للتلاميذ.

طريقة التلقين والحفظ: الترديد والتكرار ثم التسميع، وهي أساس تحفيظ القرآن الكريم في الكتاتيب (الدارات). يحسن ربطها بشرح المعنى.

المقاربة بالكفايات: الهدف أن يوظف التلميذ معارفه ومهاراته لحل وضعية من الحياة اليومية. خطوات الحصة: وضعية انطلاق، بحث التلاميذ، عرض ومناقشة، استنتاج وخلاصة، تطبيق، تقويم.

التعليم الصريح: النمذجة (أنا أعمل)، الممارسة الموجهة (نعمل معا)، الممارسة المستقلة (أنت تعمل).

التعليم المتمايز: تنويع التمارين والوسائل والمجموعات حسب مستوى التلاميذ مع هدف مشترك.

التقويم والعلاج: تقويم تشخيصي قبل التعلم، وتكويني أثناءه، وإجمالي في نهايته؛ ثم تحليل الأخطاء وتنظيم حصص علاجية في مجموعات حسب الحاجة.');
commit;
select (select count(*) from public.referentiel) as programmes, (select count(*) from public.ressources_pages) as pages;
