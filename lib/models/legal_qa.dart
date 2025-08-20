class LegalQuestion {
  final String id;
  final String question;
  final String answer;
  final String category;

  LegalQuestion({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
  });
}

// Predefined categories for legal questions
enum LegalCategory {
  civilLaw,
  criminalLaw,
  commercialLaw,
  constitutionalLaw,
  administrativeLaw,
  laborLaw,
  taxLaw,
  intellectualPropertyLaw,
  familyLaw,
  internationalLaw,
  consumerLaw,
  insuranceLaw,
  healthLaw,
  sportsLaw,
  environmentalLaw,
  cyberLaw,
}

// Sample questions and answers
final List<LegalQuestion> legalQuestions = [
  // Temel Hukuk Kavramları
  LegalQuestion(
    id: 'basic_1',
    question: 'Hukuk nedir?',
    answer: 'Hukuk, toplumsal yaşamı düzenleyen ve uyulması devlet gücüyle desteklenmiş kurallar bütünüdür.\n\nTemel Özellikleri:\n1. Toplumsal düzeni sağlar\n2. Bağlayıcıdır\n3. Devlet gücüyle desteklenir\n4. Yaptırımı vardır\n\nHukukun İşlevleri:\n- Toplumsal düzeni koruma\n- Adaleti sağlama\n- Hakları koruma\n- Uyuşmazlıkları çözme\n- Toplumsal değişime uyum sağlama',
    category: 'civilLaw',
  ),
  LegalQuestion(
    id: 'basic_2',
    question: 'Ceza hukuku nedir?',
    answer: 'Ceza hukuku, suç teşkil eden fiilleri ve bunlara uygulanacak yaptırımları düzenleyen hukuk dalıdır.\n\nTemel İlkeler:\n1. Kanunilik İlkesi (Suçta ve cezada kanunilik)\n2. Şahsilik İlkesi\n3. Kusur İlkesi\n4. Masumiyet Karinesi\n\nCeza Hukukunun Kapsamı:\n- Suç teorisi\n- Yaptırım teorisi\n- Ceza muhakemesi\n- İnfaz hukuku\n\nÖnemli Kavramlar:\n- Suçun unsurları\n- Ceza sorumluluğu\n- Ceza türleri\n- Güvenlik tedbirleri',
    category: 'criminalLaw',
  ),
  LegalQuestion(
    id: 'basic_3',
    question: 'Medeni hukuk nedir?',
    answer: 'Medeni hukuk, kişilerin özel hayatlarındaki ilişkilerini düzenleyen hukuk dalıdır.\n\nKapsadığı Alanlar:\n1. Kişiler Hukuku:\n- Gerçek kişiler\n- Tüzel kişiler\n- Kişilik hakları\n\n2. Aile Hukuku:\n- Evlilik\n- Boşanma\n- Velayet\n\n3. Miras Hukuku:\n- Yasal mirasçılık\n- Vasiyetname\n- Miras paylaşımı\n\n4. Eşya Hukuku:\n- Mülkiyet hakkı\n- Sınırlı ayni haklar\n- Zilyetlik',
    category: 'civilLaw',
  ),
  LegalQuestion(
    id: 'basic_4',
    question: 'Borçlar hukuku nedir?',
    answer: 'Borçlar hukuku, kişiler arasındaki borç ilişkilerini düzenleyen hukuk dalıdır.\n\nTemel Kavramlar:\n1. Borç İlişkisi:\n- Alacaklı\n- Borçlu\n- Edim\n\n2. Borç Kaynakları:\n- Sözleşme\n- Haksız fiil\n- Sebepsiz zenginleşme\n\n3. Sözleşme Türleri:\n- Satış sözleşmesi\n- Kira sözleşmesi\n- Hizmet sözleşmesi\n\n4. Borçların Sona Ermesi:\n- İfa\n- İbra\n- Takas\n- Zamanaşımı',
    category: 'civilLaw',
  ),
  LegalQuestion(
    id: 'basic_5',
    question: 'Hukuk sisteminde yargı kolları nelerdir?',
    answer: 'Türk hukuk sisteminde yargı kolları:\n\n1. Adli Yargı:\n- Hukuk mahkemeleri\n- Ceza mahkemeleri\n- Yargıtay\n\n2. İdari Yargı:\n- İdare mahkemeleri\n- Vergi mahkemeleri\n- Danıştay\n\n3. Anayasa Yargısı:\n- Anayasa Mahkemesi\n- Bireysel başvuru\n- Norm denetimi\n\n4. Uyuşmazlık Yargısı:\n- Uyuşmazlık Mahkemesi\n- Görev ve yetki uyuşmazlıkları',
    category: 'constitutionalLaw',
  ),
  LegalQuestion(
    id: '1',
    question: 'Türk Borçlar Hukukunda sözleşmenin kurulması için gerekli unsurlar nelerdir?',
    answer: 'Sözleşmenin kurulması için gerekli temel unsurlar:\n\n1. Tarafların karşılıklı ve birbirine uygun irade beyanları (öneri ve kabul)\n2. Sözleşmenin esaslı unsurları üzerinde anlaşma\n3. Şekil şartlarına uygunluk (şekle bağlı sözleşmelerde)\n4. Ehliyet\n5. Sözleşme konusunun imkansız olmaması',
    category: 'civilLaw',
  ),
  LegalQuestion(
    id: '2',
    question: 'Ceza hukukunda suçun manevi unsurları nelerdir?',
    answer: 'Ceza hukukunda suçun manevi unsurları:\n\n1. Kast\n- Doğrudan kast\n- Olası kast\n\n2. Taksir\n- Bilinçli taksir\n- Bilinçsiz taksir\n\nKast, suçun kanuni tanımındaki unsurların bilerek ve istenerek gerçekleştirilmesidir. Taksir ise, dikkat ve özen yükümlülüğüne aykırılık dolayısıyla suçun gerçekleşmesidir.',
    category: 'criminalLaw',
  ),
  LegalQuestion(
    id: '3',
    question: 'Anonim şirketlerde pay sahiplerinin hakları nelerdir?',
    answer: 'Anonim şirket pay sahiplerinin temel hakları:\n\n1. Mali Haklar\n- Kar payı alma hakkı\n- Tasfiye payı alma hakkı\n- Rüçhan hakkı\n\n2. Yönetimsel Haklar\n- Genel kurula katılma hakkı\n- Oy kullanma hakkı\n- Bilgi alma ve inceleme hakkı\n- İptal davası açma hakkı',
    category: 'commercialLaw',
  ),
  LegalQuestion(
    id: '4',
    question: 'Anayasa değişikliği süreci nasıl işler?',
    answer: 'Anayasa değişikliği süreci şu aşamalardan oluşur:\n\n1. Teklif: TBMM üye tamsayısının en az 1/3\'ü (200 milletvekili)\n2. Görüşme: İki defa görüşülme zorunluluğu\n3. Kabul: TBMM üye tamsayısının en az 3/5\'i (360 milletvekili)\n4. Onay süreci:\n- 360-400 arası oy: Cumhurbaşkanı referanduma götürebilir\n- 400 ve üzeri oy: Cumhurbaşkanı dilerse doğrudan onaylayabilir',
    category: 'constitutionalLaw',
  ),
  LegalQuestion(
    id: '5',
    question: 'İdari işlemin unsurları nelerdir?',
    answer: 'İdari işlemin 5 temel unsuru:\n\n1. Yetki: İşlemi yapan makamın yetkili olması\n2. Şekil: İşlemin yapılış usulü ve biçimi\n3. Sebep: İşlemin yapılmasını gerektiren hukuki ve fiili nedenler\n4. Konu: İşlemle ortaya çıkan hukuki sonuç\n5. Amaç: Kamu yararının gerçekleştirilmesi',
    category: 'administrativeLaw',
  ),
  LegalQuestion(
    id: '6',
    question: 'Medeni hukukta ayırt etme gücü (temyiz kudreti) nedir?',
    answer: 'Ayırt etme gücü, kişinin akla uygun biçimde davranma, fiillerinin sebep ve sonuçlarını anlayabilme yeteneğidir. Unsurları:\n\n1. Akıl sağlığı\n2. Yaş küçüklüğü olmaması\n3. Sarhoşluk olmaması\n4. Akla uygun biçimde davranabilme\n\nAyırt etme gücüne sahip olmayan kişilerin hukuki işlemleri geçersizdir.',
    category: 'civilLaw',
  ),
  LegalQuestion(
    id: '7',
    question: 'Ceza hukukunda meşru müdafaa  şartları nelerdir?',
    answer: 'Meşru müdafaanın şartları:\n\n1. Saldırıya İlişkin Şartlar:\n- Haksız bir saldırı olmalı\n- Saldırı devam ediyor olmalı\n- Saldırı bir hakka yönelik olmalı\n\n2. Savunmaya İlişkin Şartlar:\n- Saldırıyı defetme zorunluluğu bulunmalı\n- Savunma saldırıyla orantılı olmalı\n- Saldırıya karşı savunma yapma iradesi bulunmalı',
    category: 'criminalLaw',
  ),
  LegalQuestion(
    id: '8',
    question: 'Limited şirket ile anonim şirket arasındaki temel farklar nelerdir?',
    answer: 'Limited ve anonim şirket arasındaki temel farklar:\n\n1. Ortak Sayısı\n- Limited: 1-50 ortak\n- Anonim: En az 1 ortak, üst sınır yok\n\n2. Sermaye\n- Limited: Min. 10.000 TL\n- Anonim: Min. 50.000 TL\n\n3. Payların Devri\n- Limited: Daha sıkı şartlara bağlı\n- Anonim: Daha kolay devredilebilir\n\n4. Yönetim\n- Limited: Müdür veya müdürler kurulu\n- Anonim: Yönetim kurulu',
    category: 'commercialLaw',
  ),
  LegalQuestion(
    id: '9',
    question: 'Temel hak ve özgürlüklerin sınırlandırılmasının şartları nelerdir?',
    answer: 'Temel hak ve özgürlüklerin sınırlandırılması şartları (AY md.13):\n\n1. Kanunla sınırlama\n2. Anayasanın ilgili maddelerinde belirtilen sebeplere bağlı olma\n3. Anayasanın sözüne ve ruhuna uygun olma\n4. Demokratik toplum düzeninin gereklerine uygun olma\n5. Ölçülülük ilkesine uygun olma\n6. Hakkın özüne dokunmama',
    category: 'constitutionalLaw',
  ),
  LegalQuestion(
    id: '10',
    question: 'İdari yargıda iptal davası açma süreleri nelerdir?',
    answer: 'İdari yargıda iptal davası açma süreleri:\n\n1. Genel Dava Açma Süresi: 60 gün\n\n2. Özel Süreler:\n- İmar planları: 30 gün\n- Vergi mahkemelerinde: 30 gün\n- Yurtdışında olanlar için: 90 gün\n\nSüreler:\n- Yazılı bildirim tarihinden\n- İlanı gereken durumlarda ilan tarihinden\n- Öğrenme tarihinden\nitibaren başlar.',
    category: 'administrativeLaw',
  ),
  LegalQuestion(
    id: '11',
    question: 'İş hukukunda işçinin haklı nedenle derhal fesih hakkı hangi durumlarda ortaya çıkar?',
    answer: 'İş Kanunu md. 24 uyarınca işçinin haklı nedenle derhal fesih hakkı:\n\n1. Sağlık Sebepleri:\n- İşin işçinin sağlığı için tehlikeli olması\n- İşyerinde diğer bir işçi veya üçüncü kişilerin bulaşıcı hastalığa tutulması\n\n2. Ahlak ve İyi Niyet Kurallarına Uymayan Haller:\n- İşverenin işçiyi yanıltması\n- İşverenin işçinin veya ailesinin şeref ve namusuna dokunacak sözler söylemesi\n- İşverenin işçiye cinsel tacizde bulunması\n- İşverenin ücret ödeme yükümlülüğünü yerine getirmemesi\n\n3. Zorlayıcı Sebepler:\n- İşyerinde işin bir haftadan fazla süre durmasını gerektiren zorlayıcı sebeplerin ortaya çıkması',
    category: 'laborLaw',
  ),
  LegalQuestion(
    id: '12',
    question: 'Vergi hukukunda mükellef ve vergi sorumlusu arasındaki farklar nelerdir?',
    answer: 'Vergi hukukunda mükellef ve vergi sorumlusu arasındaki temel farklar:\n\n1. Mükellef:\n- Vergi kanunlarına göre üzerine vergi borcu düşen kişi\n- Verginin asıl borçlusu\n- Vergiyi kendi mal varlığından öder\n- Vergi ile ilgili maddi ve şekli ödevleri yerine getirmekle yükümlü\n\n2. Vergi Sorumlusu:\n- Verginin ödenmesi bakımından alacaklı vergi dairesine karşı sorumlu olan üçüncü kişi\n- Başkasının vergisini ödemekle yükümlü\n- Vergiyi kendi mal varlığından geçici olarak öder\n- Asıl mükellefe rücu hakkı vardır',
    category: 'taxLaw',
  ),
  LegalQuestion(
    id: '13',
    question: 'Patent başvurusunda bulunmak için aranan şartlar nelerdir?',
    answer: 'Patent başvurusu için aranan temel şartlar:\n\n1. Yenilik:\n- Buluşun tekniğin bilinen durumuna dahil olmaması\n- Daha önce kamuya açıklanmamış olması\n\n2. Buluş Basamağı:\n- Tekniğin bilinen durumundan aşikar bir şekilde çıkarılamaması\n- Uzman kişi için belirgin olmaması\n\n3. Sanayiye Uygulanabilirlik:\n- Buluşun sanayinin herhangi bir dalında üretilebilir veya kullanılabilir olması\n\n4. Patent Verilemeyecek Konular Kapsamında Olmaması:\n- Keşifler, bilimsel teoriler, matematiksel yöntemler\n- Zihni faaliyetler, iş faaliyetleri veya oyunlar\n- Bilgisayar programları\n- İnsan veya hayvan vücuduna uygulanacak teşhis ve tedavi yöntemleri',
    category: 'intellectualPropertyLaw',
  ),
  LegalQuestion(
    id: '14',
    question: 'Boşanma davalarında mal paylaşımı nasıl yapılır?',
    answer: 'Boşanmada mal paylaşımı (Edinilmiş Mallara Katılma Rejimi):\n\n1. Kişisel Mallar:\n- Evlilik öncesi edinilen mallar\n- Miras yoluyla edinilen mallar\n- Kişisel kullanıma özgülenen eşyalar\n- Manevi tazminat alacakları\n\n2. Edinilmiş Mallar:\n- Çalışmanın karşılığı olan edinimler\n- Sosyal güvenlik veya sosyal yardım kurum ve kuruluşlarının yaptığı ödemeler\n- Çalışma gücünün kaybı nedeniyle ödenen tazminatlar\n- Kişisel malların gelirleri\n\n3. Paylaşım Esasları:\n- Edinilmiş mallar eşit paylaşılır\n- Kişisel mallar paylaşıma tabi değildir\n- Eklenecek değerler hesaba katılır\n- Denkleştirme yapılır\n\n4. Artık Değerin Hesaplanması:\n- Edinilmiş malların toplam değeri\n- Borçların çıkarılması\n- Kalan değerin yarı yarıya paylaşılması',
    category: 'familyLaw',
  ),
  LegalQuestion(
    id: '15',
    question: 'Uluslararası hukukta devletlerin tanınması ve tanınma türleri nelerdir?',
    answer: 'Uluslararası hukukta devlet tanıma:\n\n1. Tanıma Türleri:\n\nA. De Facto Tanıma:\n- Geçici nitelikte\n- Geri alınabilir\n- Sınırlı ilişkiler kurulur\n- Tam diplomatik ilişkiler kurulmaz\n\nB. De Jure Tanıma:\n- Kesin nitelikte\n- Geri alınamaz\n- Tam diplomatik ilişkiler kurulur\n- Tüm hukuki sonuçlar doğar\n\n2. Tanımanın Şartları:\n- Sürekli nüfus\n- Belirli bir ülke\n- Hükümet\n- Diğer devletlerle ilişki kurma kapasitesi\n\n3. Tanımanın Etkileri:\n- Diplomatik ilişkilerin kurulması\n- Uluslararası anlaşmalar yapabilme\n- Yargı bağışıklığından yararlanma\n- Uluslararası örgütlere üyelik imkanı',
    category: 'internationalLaw',
  ),
  LegalQuestion(
    id: '16',
    question: 'Tüketici haklarında ayıplı mal ve hizmetlerde tüketicinin seçimlik hakları nelerdir?',
    answer: 'Tüketicinin seçimlik hakları (6502 sayılı Kanun):\n\n1. Satılanı Geri Vermeye Hazır Olduğunu Bildirerek Sözleşmeden Dönme:\n- Bedel iadesi talep edilebilir\n- Malı iade etme yükümlülüğü\n\n2. Satılanı Alıkoyup Ayıp Oranında Satış Bedelinden İndirim:\n- Orantılı bedel indirimi\n- Malı kullanmaya devam etme hakkı\n\n3. Ücretsiz Onarım:\n- Makul sürede tamir talep etme\n- Masrafların satıcıya ait olması\n\n4. Misli ile Değişim:\n- Aynı maldan yenisini isteme\n- Eşdeğer özelliklerde ürün talep etme\n\nÖnemli Notlar:\n- Bu haklar 2 yıllık zamanaşımına tabidir\n- Ticari amaçlı alımlarda geçerli değildir\n- Seçimlik haklar birlikte kullanılamaz',
    category: 'consumerLaw',
  ),
  LegalQuestion(
    id: '17',
    question: 'Sigorta sözleşmelerinde sigorta ettirenin yükümlülükleri nelerdir?',
    answer: 'Sigorta ettirenin yükümlülükleri:\n\n1. Sözleşme Öncesi Yükümlülükler:\n- Beyan yükümlülüğü (rizikoyu etkileyebilecek tüm bilgileri doğru beyan)\n- İlk prim ödemesi\n- Sigortalanabilir menfaatin varlığı\n\n2. Sözleşme Süresi İçindeki Yükümlülükler:\n- Prim ödeme yükümlülüğü\n- Riziko değişikliklerini bildirme\n- Rizikonun gerçekleşmesini önleme ve azaltma\n- Sigortalanan menfaatin devri halinde bildirme\n\n3. Rizikonun Gerçekleşmesi Halinde:\n- Gecikmeksizin sigortacıya bildirim\n- Zararı önleme ve azaltma\n- Sigortacının inceleme yapmasına izin verme\n- Belge ve bilgileri temin etme',
    category: 'insuranceLaw',
  ),
  LegalQuestion(
    id: '18',
    question: 'Hasta hakları nelerdir ve nasıl korunur?',
    answer: 'Hasta hakları ve korunması:\n\n1. Temel Hasta Hakları:\n- Sağlık hizmetlerinden yararlanma\n- Bilgilendirilme ve rıza\n- Mahremiyete saygı\n- Tedaviyi reddetme ve durdurma\n- Güvenlik ve hijyen\n\n2. Bilgilendirilme Hakkının Kapsamı:\n- Teşhis ve tedavi yöntemleri\n- Muhtemel riskler\n- Alternatif tedavi yöntemleri\n- Tedavinin reddi halinde sonuçlar\n\n3. Mahremiyet Hakkı:\n- Tıbbi bilgilerin gizliliği\n- Muayene ortamının uygunluğu\n- Kişisel verilerin korunması\n\n4. Hukuki Koruma Yolları:\n- Hasta Hakları Birimine başvuru\n- Sağlık Bakanlığına şikayet\n- Tazminat davası\n- Ceza şikayeti',
    category: 'healthLaw',
  ),
  LegalQuestion(
    id: '19',
    question: 'Çevre hukukunda çevresel etki değerlendirmesi (ÇED) nedir ve hangi projeler için gereklidir?',
    answer: 'Çevresel Etki Değerlendirmesi (ÇED):\n\n1. ÇED Nedir:\n- Projelerin çevreye olabilecek olumlu ve olumsuz etkilerinin belirlenmesi\n- Olumsuz etkilerin önlenmesi veya azaltılması\n- Alternatif çözümlerin değerlendirilmesi\n\n2. ÇED Gerektiren Projeler:\n- Termik ve nükleer santraller\n- Petrokimya tesisleri\n- Büyük barajlar ve göletler\n- Otoyollar ve demiryolları\n- Havalimanları\n- Madencilik projeleri\n\n3. ÇED Süreci:\n- Başvuru ve eleme\n- Kapsam belirleme\n- ÇED raporu hazırlama\n- Halkın katılımı toplantısı\n- Komisyon incelemesi\n- Nihai karar\n\n4. Hukuki Sonuçları:\n- "ÇED Olumlu" kararı olmadan proje başlatılamaz\n- İdari yargıda iptal davası açılabilir\n- Çevresel zararlardan sorumluluk',
    category: 'environmentalLaw',
  ),
  LegalQuestion(
    id: '20',
    question: 'Siber hukukta kişisel verilerin korunması için alınması gereken temel önlemler nelerdir?',
    answer: 'Kişisel Verilerin Korunması İçin Temel Önlemler (KVKK):\n\n1. İdari Tedbirler:\n- Kişisel veri işleme envanteri hazırlama\n- Kurum içi politika ve prosedürler oluşturma\n- Çalışan eğitimleri düzenleme\n- Gizlilik taahhütnameleri alma\n\n2. Teknik Tedbirler:\n- Veri güvenliği için uygun yazılım ve donanım kullanma\n- Erişim yetkilendirme ve şifreleme\n- Düzenli yedekleme\n- Güvenlik duvarı ve antivirüs sistemleri\n\n3. Veri İşleme İlkeleri:\n- Hukuka ve dürüstlük kuralına uygun olma\n- Doğru ve güncel olma\n- Belirli, açık ve meşru amaçlar için işleme\n- İşlendikleri amaçla bağlantılı ve sınırlı olma\n\n4. Veri Sahibi Hakları:\n- Bilgi talep etme\n- Düzeltme ve silme\n- İşleme faaliyetine itiraz\n- Zararın giderilmesini talep',
    category: 'cyberLaw',
  ),
  // Medeni Hukuk (Civil Law) Additional Questions
  LegalQuestion(
    id: 'civil_1',
    question: 'Medeni hukukta ehliyet türleri nelerdir?',
    answer: 'Medeni hukukta ehliyet türleri:\n\n1. Hak Ehliyeti:\n- Sağ ve tam doğmak şartıyla ana rahmine düştüğü andan itibaren başlar\n- Tüm insanlar eşit olarak sahiptir\n\n2. Fiil Ehliyeti:\n- Ayırt etme gücüne sahip\n- Ergin olmak (18 yaş)\n- Kısıtlı olmamak\n\n3. Sınırlı Ehliyet:\n- Ayırt etme gücüne sahip küçükler\n- Ayırt etme gücüne sahip kısıtlılar\n\n4. Tam Ehliyetsizler:\n- Ayırt etme gücü olmayanlar\n- Yasal temsilci aracılığıyla işlem yapabilirler',
    category: 'civilLaw',
  ),
  LegalQuestion(
    id: 'civil_2',
    question: 'Medeni hukukta vesayet ve kayyımlık arasındaki farklar nelerdir?',
    answer: 'Vesayet ve Kayyımlık Farkları:\n\n1. Vesayet:\n- Tam ve sürekli koruma\n- Kişinin tüm işlemlerini kapsar\n- Vasi atanır\n- Vesayet makamı denetler\n\n2. Kayyımlık:\n- Geçici veya belirli işler için koruma\n- Sadece belirli işlemleri kapsar\n- Kayyım atanır\n- Daha sınırlı yetki\n\n3. Atanma Sebepleri:\n- Vesayet: Küçüklük, akıl hastalığı, savurganlık\n- Kayyımlık: Belirli bir işin yapılması, çıkar çatışması',
    category: 'civilLaw',
  ),

  // Ceza Hukuku (Criminal Law) Additional Questions
  LegalQuestion(
    id: 'criminal_1',
    question: 'Ceza hukukunda suçun maddi unsurları nelerdir?',
    answer: 'Suçun Maddi Unsurları:\n\n1. Hareket:\n- İcrai hareket (yapma)\n- İhmali hareket (yapmama)\n- Nedensellik bağı\n\n2. Netice:\n- Dış dünyada değişiklik\n- Zarar veya tehlike\n\n3. Fail:\n- Suçu işleyen kişi\n- Gerçek veya tüzel kişi\n\n4. Mağdur:\n- Suçtan zarar gören\n- Gerçek veya tüzel kişi\n\n5. Konu:\n- Suçun üzerinde işlendiği şey\n- Maddi veya manevi değer',
    category: 'criminalLaw',
  ),
  LegalQuestion(
    id: 'criminal_2',
    question: 'Ceza hukukunda hukuka uygunluk sebepleri nelerdir?',
    answer: 'Hukuka Uygunluk Sebepleri:\n\n1. Meşru Müdafaa:\n- Haksız saldırıya karşı savunma\n- Orantılı karşılık\n\n2. Zorunluluk Hali:\n- Ağır ve muhakkak tehlike\n- Başka çare olmaması\n\n3. Hakkın Kullanılması:\n- Kanundan doğan hak\n- Sınırların aşılmaması\n\n4. İlgilinin Rızası:\n- Kişinin kendi üzerinde tasarruf yetkisi\n- Açık rıza beyanı\n\n5. Kanun Hükmünün Yerine Getirilmesi:\n- Görev gereği\n- Yetkili merciin emri',
    category: 'criminalLaw',
  ),

  // Borçlar Hukuku Additional Questions
  LegalQuestion(
    id: 'contract_1',
    question: 'Borçlar hukukunda sözleşmenin sona erme halleri nelerdir?',
    answer: 'Sözleşmenin Sona Erme Halleri:\n\n1. İfa (Borcun Yerine Getirilmesi):\n- Tam ve doğru ifa\n- Alacaklının kabulü\n\n2. İbra:\n- Alacaklının vazgeçmesi\n- Karşılıklı anlaşma\n\n3. Yenileme (Tecdit):\n- Eski borcun yerine yenisinin getirilmesi\n\n4. Takas:\n- Karşılıklı borçların mahsubu\n\n5. Zamanaşımı:\n- Kanunda belirtilen sürelerin geçmesi\n\n6. Fesih ve Dönme:\n- Tek taraflı irade beyanı\n- Haklı sebeplerin varlığı',
    category: 'civilLaw',
  ),

  // İdare Hukuku Additional Questions
  LegalQuestion(
    id: 'admin_1',
    question: 'İdare hukukunda idarenin sorumluluğu türleri nelerdir?',
    answer: 'İdarenin Sorumluluğu:\n\n1. Kusur Sorumluluğu:\n- Hizmet kusuru\n- Kişisel kusur\n\n2. Kusursuz Sorumluluk:\n- Risk ilkesi\n- Kamu külfetleri karşısında eşitlik\n\n3. Sosyal Risk:\n- Toplumsal olaylardan doğan zararlar\n- Terör olayları\n\n4. İdarenin Gözetim ve Denetim Sorumluluğu:\n- Kamu görevlilerinin eylemleri\n- Denetim eksikliği',
    category: 'administrativeLaw',
  ),

  // İş Hukuku Additional Questions
  LegalQuestion(
    id: 'labor_1',
    question: 'İş hukukunda işverenin yönetim hakkının sınırları nelerdir?',
    answer: 'İşverenin Yönetim Hakkının Sınırları:\n\n1. Anayasal Sınırlar:\n- Temel hak ve özgürlükler\n- Eşitlik ilkesi\n\n2. Kanuni Sınırlar:\n- İş Kanunu hükümleri\n- İşçi sağlığı ve güvenliği\n\n3. Toplu İş Sözleşmesi:\n- TİS hükümleri\n- Sendikal haklar\n\n4. İş Sözleşmesi:\n- Sözleşme hükümleri\n- İşçinin rızası\n\n5. Dürüstlük Kuralı:\n- Makul ve ölçülü olma\n- Keyfi uygulamalardan kaçınma',
    category: 'laborLaw',
  ),

  // Ticaret Hukuku Additional Questions
  LegalQuestion(
    id: 'commercial_1',
    question: 'Ticaret hukukunda tacir olmanın hüküm ve sonuçları nelerdir?',
    answer: 'Tacir Olmanın Sonuçları:\n\n1. Haklar:\n- Ticaret unvanı kullanma\n- Ticari işletmeyi devir\n- Ticari temsilci atama\n\n2. Yükümlülükler:\n- Ticari defter tutma\n- Basiretli iş adamı gibi davranma\n- Ticaret siciline kayıt\n\n3. İflas:\n- İflasa tabi olma\n- Konkordato talep edebilme\n\n4. Ticari Örf ve Adet:\n- Ticari teamüllere uyma\n- Ticari örf ve adeti bilme',
    category: 'commercialLaw',
  ),

  // Anayasa Hukuku Additional Questions
  LegalQuestion(
    id: 'constitutional_1',
    question: 'Anayasa Mahkemesine bireysel başvuru şartları nelerdir?',
    answer: 'Bireysel Başvuru Şartları:\n\n1. Başvuru Konusu:\n- Temel hak ihlali\n- Anayasal hakların ihlali\n\n2. Başvuru Süresi:\n- 30 gün içinde\n- Son kararın tebliğinden itibaren\n\n3. Başvuru Yolu:\n- Diğer kanun yollarının tüketilmesi\n- Doğrudan başvuru yapılamaması\n\n4. Başvuru Şekli:\n- Yazılı başvuru\n- Delillerin sunulması\n\n5. Başvuru Ücreti:\n- Harç ödenmesi\n- Adli yardım imkanı',
    category: 'constitutionalLaw',
  ),

  // Medeni Hukuk - Yeni Sorular
  LegalQuestion(
    id: 'civil_3',
    question: 'Evlat edinmenin şartları nelerdir?',
    answer: 'Evlat Edinme Şartları:\n\n1. Evlat Edinecek Kişi İçin:\n- En az 30 yaşını doldurmuş olmak\n- Evlat edinilenden en az 18 yaş büyük olmak\n- Evli çiftlerin birlikte evlat edinmesi\n\n2. Evlat Edinilecek Çocuk İçin:\n- Küçüğün yararına olması\n- Diğer çocukların yararlarının hakkaniyete aykırı zedelenmemesi\n- Rızaların alınması (anne-baba, vesayet makamı)\n\n3. Bakım ve Eğitim İlişkisi:\n- En az bir yıl süreyle bakım ve eğitim ilişkisinin kurulmuş olması\n\n4. Evli Çiftler İçin:\n- En az 5 yıldır evli olmaları veya 30 yaşını doldurmuş olmaları\n\n5. Tek Başına Evlat Edinme:\n- Evli olmayan kişinin tek başına evlat edinebilmesi için 30 yaşını doldurmuş olması',
    category: 'civilLaw',
  ),
  LegalQuestion(
    id: 'civil_4',
    question: 'Kişilik haklarına saldırı halinde hangi davalar açılabilir?',
    answer: 'Kişilik Haklarına Saldırı Davaları:\n\n1. Tespit Davası:\n- Saldırının varlığının tespiti\n- Hukuka aykırılığın belirlenmesi\n\n2. Önleme Davası:\n- Saldırı tehlikesinin önlenmesi\n- Muhtemel zararın engellenmesi\n\n3. Durdurma Davası:\n- Devam eden saldırının durdurulması\n- İhlâlin sonlandırılması\n\n4. Maddi Tazminat Davası:\n- Malvarlığı zararlarının giderilmesi\n- Kazanç kaybının tazmini\n\n5. Manevi Tazminat Davası:\n- Kişilik değerlerinde oluşan eksilmenin giderilmesi\n- Manevi acıların dindirilmesi\n\n6. Vekaletsiz İş Görme Davası:\n- Saldırı yoluyla elde edilen kazancın iadesi',
    category: 'civilLaw',
  ),

  // Ceza Hukuku - Yeni Sorular
  LegalQuestion(
    id: 'criminal_3',
    question: 'Ceza hukukunda zamanaşımı süreleri nelerdir?',
    answer: 'Ceza Hukukunda Zamanaşımı:\n\n1. Dava Zamanaşımı:\n- Ağırlaştırılmış müebbet: 30 yıl\n- Müebbet hapis: 25 yıl\n- 20 yıl ve üzeri hapis: 20 yıl\n- 5-20 yıl hapis: 15 yıl\n- 5 yıla kadar hapis: 8 yıl\n- Diğer cezalar: 4 yıl\n\n2. Ceza Zamanaşımı:\n- Ağırlaştırılmış müebbet: 40 yıl\n- Müebbet hapis: 30 yıl\n- 20 yıl ve üzeri hapis: 24 yıl\n- 5-20 yıl hapis: 20 yıl\n- 5 yıla kadar hapis: 10 yıl\n\n3. Özel Durumlar:\n- Zimmet ve rüşvet suçları\n- Cinsel dokunulmazlığa karşı suçlar\n- Zamanaşımının durması ve kesilmesi halleri',
    category: 'criminalLaw',
  ),
  LegalQuestion(
    id: 'criminal_4',
    question: 'Ceza hukukunda iştirak türleri nelerdir?',
    answer: 'İştirak Türleri:\n\n1. Faillik:\n- Doğrudan faillik\n- Müşterek faillik\n- Dolaylı faillik\n\n2. Azmettirme:\n- Suç işleme kararı verdirme\n- Manevi unsurlar\n- Cezalandırma\n\n3. Yardım Etme:\n- Maddi yardım\n- Manevi yardım\n- Suçun işlenmesini kolaylaştırma\n\n4. Bağlılık Kuralı:\n- Suça katılma\n- Şahsi cezasızlık sebepleri\n- Etkin pişmanlık\n\n5. Cezalandırma:\n- Azmettiren: Fail gibi cezalandırılır\n- Yardım eden: Cezada indirim yapılır',
    category: 'criminalLaw',
  ),

  // Borçlar Hukuku - Yeni Sorular
  LegalQuestion(
    id: 'contract_2',
    question: 'Haksız fiil sorumluluğunun şartları nelerdir?',
    answer: 'Haksız Fiil Sorumluluğu Şartları:\n\n1. Hukuka Aykırı Fiil:\n- Yazılı veya yazısız hukuk kurallarına aykırılık\n- Hukuka uygunluk sebeplerinin bulunmaması\n\n2. Zarar:\n- Maddi zarar\n- Manevi zarar\n- Yansıma zarar\n\n3. İlliyet Bağı:\n- Fiil ile zarar arasında nedensellik\n- Uygun illiyet bağı\n\n4. Kusur:\n- Kast\n- İhmal\n- Kusur ehliyeti\n\n5. İstisnalar:\n- Kusursuz sorumluluk halleri\n- Tehlike sorumluluğu\n- Özen sorumluluğu',
    category: 'civilLaw',
  ),
  LegalQuestion(
    id: 'contract_3',
    question: 'Kira sözleşmesinin sona erme nedenleri nelerdir?',
    answer: 'Kira Sözleşmesinin Sona Ermesi:\n\n1. Normal Sona Erme:\n- Belirli süreli sözleşmelerde sürenin dolması\n- Fesih bildirimi\n- Tarafların anlaşması\n\n2. Olağanüstü Fesih:\n- Önemli sebepler\n- Kiracının iflası\n- Kiracının ölümü\n\n3. Kiracıdan Kaynaklanan Sebepler:\n- Kira bedelinin ödenmemesi\n- Kiralananın özenle kullanılmaması\n- Tahliye taahhüdü\n\n4. Kiraya Verenden Kaynaklanan Sebepler:\n- Gereksinim\n- Yeniden inşa ve imar\n- Tamirat\n\n5. Tahliye Davası:\n- Dava şartları\n- Süre sınırlamaları\n- İspat yükü',
    category: 'civilLaw',
  ),

  // İdare Hukuku - Yeni Sorular
  LegalQuestion(
    id: 'admin_2',
    question: 'İdari yargıda dava açma süreleri ve ehliyet şartları nelerdir?',
    answer: 'İdari Yargıda Dava:\n\n1. Dava Açma Süreleri:\n- Genel süre: 60 gün\n- Vergi davalarında: 30 gün\n- İmar planlarında: 30 gün\n- Yurtdışındakiler için: 90 gün\n\n2. Ehliyet Şartları:\n- Menfaat ihlali\n- Meşru, kişisel ve güncel menfaat\n- İptal davalarında subjektif ehliyet\n\n3. Sürenin Başlangıcı:\n- Tebliğ tarihi\n- İlan tarihi\n- Öğrenme tarihi\n\n4. Görevli Mahkeme:\n- İdare mahkemeleri\n- Vergi mahkemeleri\n- Bölge idare mahkemeleri\n\n5. Yürütmenin Durdurulması:\n- Telafisi güç zarar\n- Açıkça hukuka aykırılık',
    category: 'administrativeLaw',
  ),
  LegalQuestion(
    id: 'admin_3',
    question: 'Kamu görevlilerinin disiplin ve ceza sorumluluğu nedir?',
    answer: 'Kamu Görevlileri Sorumluluğu:\n\n1. Disiplin Sorumluluğu:\n- Uyarma\n- Kınama\n- Aylıktan kesme\n- Kademe ilerlemesinin durdurulması\n- Devlet memurluğundan çıkarma\n\n2. Disiplin Cezası Verme Yetkisi:\n- Amirler\n- Disiplin kurulları\n- Yüksek disiplin kurulu\n\n3. Ceza Sorumluluğu:\n- Görevi kötüye kullanma\n- Zimmet\n- Rüşvet\n- İrtikap\n\n4. Soruşturma Usulü:\n- İzin sistemi\n- 4483 sayılı kanun\n- Özel soruşturma usulleri\n\n5. Savunma Hakkı:\n- Süre verilmesi\n- Delillerin gösterilmesi\n- İtiraz yolları',
    category: 'administrativeLaw',
  ),

  // Anayasa Hukuku - Yeni Sorular
  LegalQuestion(
    id: 'constitutional_2',
    question: 'Yasama dokunulmazlığı ve yasama sorumsuzluğu nedir?',
    answer: 'Yasama Dokunulmazlığı ve Sorumsuzluğu:\n\n1. Yasama Sorumsuzluğu:\n- Oy ve sözlerden sorumsuzluk\n- Meclis çalışmalarındaki beyanlar\n- Mutlak ve sürekli nitelik\n\n2. Yasama Dokunulmazlığı:\n- Tutulamama\n- Sorguya çekilememe\n- Tutuklanamama\n\n3. İstisnalar:\n- Ağır ceza gerektiren suçüstü hali\n- Seçimden önce soruşturmasına başlanmış suçlar\n- Dokunulmazlığın kaldırılması\n\n4. Dokunulmazlığın Kaldırılması:\n- TBMM kararı\n- Karma komisyon incelemesi\n- Genel Kurul kararı\n\n5. Yargı Yolu:\n- Anayasa Mahkemesine başvuru\n- İptal davası\n- Yürürlüğün durdurulması',
    category: 'constitutionalLaw',
  ),
  LegalQuestion(
    id: 'constitutional_3',
    question: 'Cumhurbaşkanının görev ve yetkileri nelerdir?',
    answer: 'Cumhurbaşkanının Görev ve Yetkileri:\n\n1. Yürütme Yetkileri:\n- Cumhurbaşkanlığı kararnamesi çıkarma\n- Üst düzey kamu yöneticilerini atama\n- Bakanlıkları belirleme ve düzenleme\n\n2. Yasama ile İlgili Yetkiler:\n- Kanunları yayımlama veya geri gönderme\n- TBMM seçimlerinin yenilenmesine karar verme\n- Bütçe kanununu sunma\n\n3. Yargı ile İlgili Yetkiler:\n- Yüksek mahkeme üyelerini seçme\n- HSK üyelerini seçme\n- Af yetkisi\n\n4. Dış Politika Yetkileri:\n- Devleti temsil\n- Uluslararası anlaşmaları onaylama\n- Büyükelçileri atama\n\n5. Güvenlik ve Savunma:\n- Başkomutanlık\n- MGK başkanlığı\n- Olağanüstü hal ilan etme',
    category: 'constitutionalLaw',
  ),

  // Ticaret Hukuku - Yeni Sorular
  LegalQuestion(
    id: 'commercial_2',
    question: 'Anonim şirketlerde yönetim kurulunun görev ve yetkileri nelerdir?',
    answer: 'Yönetim Kurulu Görev ve Yetkileri:\n\n1. Temsil ve Yönetim:\n- Şirketi temsil\n- Stratejik kararlar alma\n- İç yönerge çıkarma\n\n2. Mali Konular:\n- Finansal tabloları hazırlama\n- Yıllık faaliyet raporu\n- Kar dağıtımı teklifi\n\n3. Genel Kurul ile İlgili:\n- Toplantıya çağırma\n- Gündem belirleme\n- Kararları uygulama\n\n4. Diğer Görevler:\n- Pay defteri tutma\n- Sermaye artırımı işlemleri\n- Şirket politikalarını belirleme\n\n5. Sorumluluk:\n- Özen ve bağlılık yükümlülüğü\n- Rekabet yasağı\n- Şirket sırrını saklama',
    category: 'commercialLaw',
  ),
  LegalQuestion(
    id: 'commercial_3',
    question: 'Çek ve senet arasındaki farklar nelerdir?',
    answer: 'Çek ve Senet Farkları:\n\n1. Nitelik:\n- Çek: Ödeme aracı\n- Senet: Kredi aracı\n\n2. Vade:\n- Çek: Görüldüğünde ödenir\n- Senet: Vadeli olabilir\n\n3. Muhatap:\n- Çek: Sadece bankalar\n- Senet: Herhangi bir kişi\n\n4. Şekil Şartları:\n- Çek: Kanunda belirtilen zorunlu unsurlar\n- Senet: Daha esnek şekil şartları\n\n5. Cezai Yaptırım:\n- Çek: Karşılıksız çek suçu\n- Senet: Dolandırıcılık kapsamında değerlendirme\n\n6. İbraz Süreleri:\n- Çek: 10 gün (yurt içi)\n- Senet: Vade tarihinde',
    category: 'commercialLaw',
  ),

  // İş Hukuku - Yeni Sorular
  LegalQuestion(
    id: 'labor_2',
    question: 'İş sözleşmesinin fesih türleri ve sonuçları nelerdir?',
    answer: 'İş Sözleşmesi Fesih Türleri:\n\n1. Süreli Fesih:\n- Bildirim süreleri\n- İhbar tazminatı\n- Çalışma süresine göre süreler\n\n2. Haklı Nedenle Fesih:\n- İşçinin haklı nedenleri\n- İşverenin haklı nedenleri\n- Derhal fesih hakkı\n\n3. Toplu İşçi Çıkarma:\n- 30 günde en az 10 işçi\n- Bildirim yükümlülüğü\n- İşkur\'a bildirim\n\n4. Feshin Sonuçları:\n- Kıdem tazminatı\n- İhbar tazminatı\n- İşsizlik sigortası\n\n5. Fesih Yasağı:\n- Hastalık\n- Askerlik\n- Hamilelik durumu',
    category: 'laborLaw',
  ),
  LegalQuestion(
    id: 'labor_3',
    question: 'İşçinin fazla çalışma ve fazla sürelerle çalışma hakları nelerdir?',
    answer: 'Fazla Çalışma Hakları:\n\n1. Fazla Çalışma:\n- Haftalık 45 saati aşan çalışma\n- %50 zamlı ücret\n- Yıllık 270 saat sınırı\n\n2. Fazla Sürelerle Çalışma:\n- Part-time işçiler için\n- %25 zamlı ücret\n- Tam süreye kadar olan çalışma\n\n3. İşçinin Rızası:\n- Yazılı onay\n- Her yıl başında alınması\n- Red hakkı\n\n4. İstisnalar:\n- Zorunlu nedenler\n- Olağanüstü haller\n- Ulusal bayram ve genel tatiller\n\n5. Hesaplama:\n- Saat ücreti\n- Yüzdelik zam\n- Serbest zaman kullanımı',
    category: 'laborLaw',
  )
]; 