import VerifiedJudgeKr.Basic

/-!
# 저작권 침해: 어휘와 규칙 (저작권법)

결론 술어는 **충분조건의 모음**(귀납 술어)이다. 조문이나 판결문에 적힌 일반 법리마다 생성자 하나를 둔다.
생성자에 없는 길로는 결론이 나오지 않는다. 설계 이유와 전제를 받는 기준은 `docs/copyright/rules_notes.md`.

`World`의 필드는 둘로 나뉜다.
* 원자 사실: 판결문의 인정사실 구절만 근거로 쓴다(`findings`).
* 평가적 원시 술어(`rules.json`의 `evaluative`): 법원의 판단을 전제로 받는 것(`assessments`)으로만 쓴다.

조문 위치의 "구법"은 2006. 12. 28. 법률 제8101호(2007. 6. 29. 시행)로 전부개정되기 전, "현행"은 그 뒤의 번호다.
-/

namespace VJK.Copyright.Ledger

structure World where
  -- 문제된 이용행위의 날짜
  actDate : Option Date
  -- ## 대상(저작물)에 관한 원자 사실
  -- 권리를 주장하는 대상(도면·곡·글)이 먼저 있던 다른 것과 실제로 같은 것이다
  identicalToPrior : Prop
  -- 권리를 주장하는 표현의 전부나 일부가 먼저 있던 것과 동일·유사하다(먼저 있던 것을 단순하게 옮긴 것도 든다)
  partsInEarlierWorks : Prop
  -- 사용한 프로그램이 제공하는 정형화된 그림 가운데 하나를 고른 것이다
  stockShapesFromSoftware : Prop
  -- ## 권리 귀속에 관한 원자 사실
  -- 권리를 주장하는 쪽에 저작재산권을 신탁·관리하게 하는 계약이 있다(또는 그쪽이 관리한다)
  managedByClaimant : Prop
  -- 문제된 저작물을 구체적으로 작성한 사람은 권리를 주장하는 법인 등의 직원이 아니다
  makerNotEmployee : Prop
  -- 그 사람이 받은 것은 간략한 그림·지시뿐이고 구체적 모양은 그 사람이 만들었다
  makerGaveConcreteForm : Prop
  -- ## 이용행위에 관한 원자 사실
  copiedAndDistributed : Prop
  -- 자기가 경영하는 노래방에서 고객에게 노래반주기로 부르게·재생하게 했다
  karaokeRoomPlayed : Prop
  -- 저작물을 녹화해 인터넷방송으로 송신했다
  sentByInternetBroadcast : Prop
  -- ## 허락에 관한 원자 사실
  -- 이 이용에 권리자(저작권자·신탁관리자)의 허락이 있다. 권리자에게서 허락할 권한을 받은 사람을 거친 허락도 든다
  holderLicense : Prop
  -- 이용한 사람이 권리자에게서 직접 허락을 받지는 않았다(다른 사람을 거친 허락이 있는지는 말하지 않는다)
  noDirectLicense : Prop
  -- 노래방 기기 제작업자가 받은 허락이 영업자의 공중 재생에까지 미치는 특별한 사정이 있다. 판결이 말하지 않으면 none
  makerLicenseCoversPlay : Option Bool
  -- 음반제작자에게서 원반(저작인접물) 이용허락만 받았다
  producerLicenseOnly : Prop
  -- 파일 공유(올리기·내려받기) 서비스를 운영·제공했다
  providedSharingService : Prop
  -- 국내에 배포할 목적으로 물건을 수입했다
  importedToDistribute : Prop
  -- 권리를 주장하는 저작물이 번역물이다
  claimIsTranslation : Prop
  -- 대비되는 두 저작물의 닮은 부분(줄거리·인물·일화 등)은 번역 전 원저작물에 있던 것이다
  similarPartsFromOriginal : Prop
  -- 촬영자가 원하는 장면이 보이는 시간대와 각도를 골라 촬영했다
  photographerChoseTimeAngle : Prop
  -- 저작물을 인터넷 홈페이지 등에 게시했다
  postedOnline : Prop
  -- 문제된 저작물은 이미 공표된 것이다
  publishedAlready : Prop
  -- 원본보다 훨씬 작은 축소 이미지로 게시했다
  reducedThumbnail : Prop
  -- 축소 이미지를 누르면 원 저작자의 홈페이지로 이어진다
  linkedToSource : Prop
  -- 타인의 저작물을 임의로 쓴다는 것을 알고 있었다
  usedWithoutAsking : Prop
  -- MP3 등 디지털 파일을 자기 컴퓨터(하드디스크)에 내려받아 저장했다
  savedDigitalFile : Prop
  -- 파일을 다른 이용자가 내려받을 수 있게 공유폴더에 담아 두었다
  placedInSharedFolder : Prop
  -- 이용자들의 무단 복제를 예견하면서 그 일을 했다(법원이 사실로 인정)
  foresawInfringingUse : Prop
  -- 권리를 주장하는 쪽이 편집저작물 작성권 침해를 주장한다
  claimsCompilationRight : Prop
  -- 권리를 주장하는 쪽은 저작자에게서 저작재산권을 (신탁으로) 넘겨받은 사람이다
  economicRightsAssigned : Prop
  -- 적용되는 저작권법이 전송을 공연·방송과 따로 정의한다(제2조 제9호의2, 2000. 7. 1. 시행 제6134호부터)
  transmissionDefined : Prop
  -- 적용되는 저작권법이 2000. 1. 12. 법률 제6134호(2000. 7. 1. 시행)로 개정되기 전의 것이다
  lawBefore6134 : Prop
  -- 적용되는 저작권법이 2006. 12. 28. 법률 제8101호(2007. 6. 29. 시행)로 전부개정되기 전의 것이다
  lawBefore8101 : Prop
  -- 원고 저작물의 핵심 표현 부분을 그대로 옮겨 실었다
  copiedCoreVerbatim : Prop
  -- 저작권자가 누구인지는 몰라도 저작권자가 있다는 것은 알고 있었다
  knewRightHolderExists : Prop
  -- 암호 해독 패치프로그램을 만들어 수신기에 장착했다(그것 없이는 시청할 수 없다)
  installedDecryptionPatch : Prop
  -- 저작물이 있는 곳의 인터넷 링크(URL·태그)를 걸거나 제공했다. 이름과 달리 다른 이용이 없었다고는 말하지 않는다
  -- (결론도 링크 행위에 관한 것뿐이다)
  providedLinkOnly : Prop
  -- 모바일 앱의 아이콘을 누르면 남이 만든 웹페이지로 이어지게 했다
  appOpensOthersPage : Prop
  -- 썸네일(과 원래 이미지의 주소)을 자기 서버에 저장해 두고 원래 이미지를 크게 보여 주었다. 이름과 달리 '그것만
  -- 저장했다'고 말하지 않는다(원래 이미지의 저장이 증명되었는지는 `serverStorageProven`)
  storedThumbAndAddressOnly : Prop
  -- 기존 프로그램의 소스코드를 일정한 규칙에 따라 다른 언어로 옮겨 작성했다
  translatedFromSource : Prop
  -- 대비되는 부분에 적힌 것은 역사·교통·위치·운영시간·전화번호·주소·입장료 같은 정보다(표현이 어떤지는 말하지 않는다)
  contentIsObjectiveFacts : Prop
  -- 지도에 적힌 것은 강 같은 자연적 현상과 도로·건물·지하철 같은 인문적 현상이다
  mapShowsRealWorld : Prop
  -- 업무용 컴퓨터에 프로그램을 복제해 사용했다
  copiedProgramToWorkComputer : Prop
  -- 침해 복제물을 직접 설치해 업무에 쓴 사람은 법인의 직원이다
  employeesUsedCopy : Prop
  -- 처벌 대상으로 된 대표자가 직접 설치하거나 업무상 사용했다
  accusedUsedDirectly : Prop
  -- 판매를 중단한 뒤에도 이미 구입한 이용자들이 그 서비스를 계속 이용할 수 있었다
  continuedServiceToBuyers : Prop
  -- 이용자가 내려받을 때 서비스 제공자의 서버에서 저장된 파일을 보내 준다
  serverSendsStoredFile : Prop
  -- 그 이용자들은 같은 파일을 공통으로 쓰는 다수의 사람이다
  buyersAreMany : Prop
  -- 적용되는 저작권법에 '공중'의 정의(제2조 제32호, 2007. 6. 29. 시행 제8101호에서 신설)가 있다
  publicDefinitionApplies : Prop
  -- 저작물을 이용하면서 저작자 이름을 다른 사람으로 표시하거나 표시하지 않았다
  misnamedAuthorInService : Prop
  -- 그 곡의 내려받기·미리듣기 같은 음원 서비스를 함께 제공한다
  providesSoundServices : Prop
  -- 같은 사이트의 가사보기 서비스에서 작곡자 이름을 다른 사람으로 표시했다
  misnamedInLyricsView : Prop
  -- 함께 제공하는 다른 서비스에서 작곡자를 제대로 표시했다(전체적으로 그 저작자로 인식되는 특별한 사정). 말하지 않으면 none
  authorShownElsewhere : Option Bool
  -- 제12조 제2항의 예외(저작자의 특별한 의사표시, 저작물의 성질·이용의 목적·형태에 비추어 부득이한 경우)가 있다.
  -- 판결이 말하지 않으면 none
  attributionExcused : Option Bool
  -- 링크는 이용자들이 자기 블로그 등에 건 것이고, 문제 된 사람은 그 링크의 대상 사이트를 운영한다
  onlyTargetOfUserLinks : Prop
  -- 원저작물의 일부 내용을 발췌한 것이다
  excerptOfPriorWork : Prop
  -- 원고의 허락 없이 원고의 이야기를 번역했다
  translatedWithoutLicense : Prop
  -- 행정청의 수정지시를 이행하려고 저작물을 고쳐 발행했다
  modifiedUnderOfficialOrder : Prop
  -- 권리를 신탁받지 않고 이용을 허락할 권한만 받았다
  rightNotTrusted : Prop
  -- 음반은 매장 배경음악 서비스를 제공하는 업체가 매장에서 틀 배경음악을 담아 공급한 것이다
  suppliedForStoreMusic : Prop
  -- 음반은 공급자가 준 재생기에서만 재생되고 계약기간이 끝나면 재생되지 않으며 폐기하거나 돌려주어야 한다
  playsOnlyOnSupplierDevice : Prop
  -- 적용되는 제29조 제2항의 문언이 '판매용 음반'이다(2016. 9. 23. 시행 제14083호가 '상업용 음반'으로 바꾸기 전)
  forSaleRecordClause : Prop
  -- 회원들이 그 서비스로 허락 없이 저작물을 공유했다
  usersSharedWithoutLicense : Prop
  -- 저작물 자체가 아니라 표지 사진·서지 표시·간략한 소개문만 게시했다
  postedOnlyCoverAndIntro : Prop
  -- 자기 영업장을 찾는 손님들에게 영상물을 틀어 주었다
  playedToCustomersInShop : Prop
  -- 피해자가 한 것은 수사기관 인터넷 홈페이지에 민원을 접수한 것이다
  complaintOnlyByWebPortal : Prop
  -- 이용자가 받은 허락은 신탁관리자가 신탁기간 중에 해 준 것이다
  licenseOnlyFromTrustee : Prop
  -- 저작권 신탁계약이 해지되어 권리가 위탁자에게 돌아왔다
  trustTerminated : Prop
  -- 저작물을 반주기·DVD 같은 제품 제조에 이용했다
  madeIntoMediaProducts : Prop
  -- 저작물의 일부를 발췌해 그 부분은 바꾸지 않고 이용했다
  usedPartUnchanged : Prop
  -- 그 이용방법은 널리 행해지는 통상의 방법(미리듣기)이다
  customaryPreviewUse : Prop
  -- 대상의 내용에 음란·부도덕한 부분이 있다
  obsceneContent : Prop
  -- 저작물 전체를 그대로 복사해 관청 제출 서류에 붙였다
  copiedWholeAsAttachment : Prop
  -- 회사가 파는 제품의 원료 인정을 받으려고 저작물 전체를 복제해 관청에 냈다
  copiedForProductApproval : Prop
  -- 그 인정을 받으면 원료를 써서 만든 제품의 판매에서 상당한 이익이 예상되었다
  approvalMeansSalesProfit : Prop
  -- 원저작물이 원래 모습을 온전히 또는 대부분 알아볼 크기로 사진 중심부에 찍혀 있다
  workProminentInPhoto : Prop
  -- 초벌 원고를 쓴 사람이 자기 원고가 다른 사람의 수정·보완으로 새로운 창작성을 갖게 되는 것을 받아들였다
  draftAuthorAcceptedRevision : Prop
  -- 고쳐 쓴 사람은 별개의 글을 쓰려던 것이 아니라 그 초벌 원고를 기초로 더 완성도 높은 글을 만들려고 참여했다
  reviserMeantToFinishDraft : Prop
  -- 고쳐 쓴 사람이 새로운 인물·장면·대사를 상당 부분 썼다
  reviserWroteScenesAndLines : Prop
  -- 독립적으로 만들었다는 등 의거 추정을 깨는 사정이 인정된다. 판결이 말하지 않으면 none
  relianceRebutted : Option Bool
  -- 두 저작물 사이에 유사성이 있다(의거 판단용. 보호받지 못하는 표현의 유사도 든다)
  similarityShownForReliance : Prop
  -- 먼저 쓴 사람에게는 자기 창작으로 하나의 완결된 저작물을 만들려는 의사만 있었다
  priorAuthorMeantOwnCompleteWork : Prop
  -- 노래의 가사는 한 사람이 새로 쓰고, 악곡은 다른 사람이 편곡했다
  lyricsAndTuneByDifferentPeople : Prop
  -- 설치한 프로그램을 약관이 정한 사용 방법·조건과 다르게 썼다(설치가 허락된 것인지는 말하지 않는다)
  usedBeyondUseTerms : Prop
  -- 프로그램을 실행할 때 통상의 작동과정으로 램에 일시 저장되었다
  ramCopyInNormalRun : Prop
  -- 침해 프로그램의 복제물을 남에게서 얻은 것이 아니라 스스로 개작해 만들었다
  madeInfringingCopyHimself : Prop
  -- 인증 보호조치를 무력화하는 장치를 써서 곡이 재생되게 했다
  usedCircumventionDevice : Prop
  -- 처벌 대상이 된 사람이 그 장치를 만들어 팔거나 공급했다
  suppliedCircumventionDevice : Prop
  -- 공연을 한 영업자는 그 장치가 쓰인 사정을 몰랐다
  performersUnawareOfDevice : Prop
  -- 프로그램이 실행되어 램에 일시적으로 복제된다(문제 된 이용이 그 복제다)
  ramCopyMadeByRunning : Prop
  -- 약정한 최대 수를 넘는 복제가 생기게 한다
  copiesExceedLicensedMaximum : Prop
  -- 라이선스 계약에 최대 수를 넘는 일시적 복제를 허락하는 내용이 없다
  licenseSilentOnExcess : Prop
  -- 도안을 따라 입체 조형물을 만들었다
  madeSculptureFromDrawing : Prop
  -- 이용한 사람은 권리를 주장하는 쪽에게서 그 저작물(에 관한 권리)을 넘겨받지 않았다
  notTransferredToUser : Prop
  -- 게시물은 회원이 올린 것이고 피고는 게시공간을 제공했다
  onlyHostedMemberPosts : Prop
  -- 삭제 요청에 게시물의 주소(URL)나 제목이 특정되지 않았다
  takedownRequestUnspecific : Prop
  -- 게시물의 성격 등에 비추어 그래도 삭제의무를 인정할 특별한 사정이 있다. 판결이 말하지 않으면 none
  takedownDutyAnyway : Option Bool
  -- 저작자가 아닌 사람을 저작자(공저자)로 표시했다
  nonAuthorListedAsAuthor : Prop
  -- 그 표시를 한 저작물을 발행·공표했다
  publishedAsBook : Prop
  -- 사회 통념에 비추어 저작자 명의에 관한 사회 일반의 신뢰가 손상되지 않는 특별한 사정이 있다. 판결이 말하지 않으면 none
  publicTrustUnharmed : Option Bool
  -- 다른 사람이 저작재산권자의 허락 없이 저작물을 인터넷 공유사이트에 올려 게시했다
  othersUploadedWithoutLicense : Prop
  -- 이용자들이 그 링크를 통해 올려진 저작물에 쉽게 접근할 수 있었다
  linkGaveEasyAccess : Prop
  -- 다른 사람이 허락 없이 올린 것임을 알면서 링크했다(법원이 인정한 인식)
  knewInfringementWhileLinking : Prop
  -- 광고로 수익을 얻는 자기 사이트에 그런 링크를 계속적으로 제공했다
  postedInfringingLinksForProfit : Prop
  -- 인쇄해 창고에 넣은 직후 압수되어 시중에 출고되지 않았다
  copiedButNeverReleased : Prop
  -- 권리를 주장하는 쪽이 자기 기획과 비용부담으로 음반을 제작했다
  claimantProducedRecording : Prop
  -- 음원 파일을 외장 저장장치에 내려받았다
  downloadedRecording : Prop
  -- 설계도서가 완성되어 건축주에게 교부(작성·제공)되었다
  designsDelivered : Prop
  -- 설계도서에 따른 건축공사가 상당한 정도로 진척되었다(진척 정도를 수치로 인정한 경우)
  constructionAdvanced : Prop
  -- 국내 수입자에게 판 사람은 외국 안에서만 판매할 수 있는 이용허락을 받았다
  sellerLicensedOnlyAbroad : Prop
  -- 그 물건은 외국에서 거래에 제공되지 않고 곧바로 국내로 수입되어 처분권이 넘어갔다
  soldIntoKoreaDirectly : Prop
  -- 아직 만들지 않았거나 공표하지 않은 저작물의 모든 권리를 상대방에게 귀속시키기로 약정했다
  rightsAssignedBeforePublication : Prop
  -- 저작자의 동의 없이 저작물의 내용을 더하거나 구성을 바꾸었다
  changedContentWithoutConsent : Prop
  -- 이용자들이 라이선스 구입 없이 제품키만 사서 그 키로 프로그램을 인증받았다
  usersBoughtOnlyKeys : Prop
  -- 이용자들이 프로그램을 내려받아 복제·사용했다
  usersDownloadedProgram : Prop
  -- 문제 된 사람이 그 제품키를 판매했다
  soldProductKeys : Prop
  -- 신탁계약이 위탁자의 제3자 이용허락을 금지한다
  trusterCannotLicense : Prop
  -- 그 이용에 대해 허락을 받고 사용료를 내는 시장이 이미 있었다
  licenseMarketExists : Prop
  -- 관련 기관에 질의하거나 법률전문가의 자문을 받지 않았다
  noInquiryOrLegalAdvice : Prop
  -- 실연자의 국적국에서 그 실연의 보호기간이 행위 당시 이미 만료되어 있었다
  protectionExpiredInPerformerCountry : Prop
  -- 공연에 쓰인 음원은 매장음악서비스 업체가 그 서비스를 위해 자기 서버에 저장한 것이다
  savedForStoreMusicService : Prop
  -- 그 업체가 서비스 대상 매장의 재생장치에서만 재생되도록 암호화 등의 조치를 했다
  encryptedForStoreDevices : Prop
  -- 매장에서 재생장치로 음악을 틀었다
  playedMusicInStore : Prop
  -- 도면은 특정 사무실의 실내 공간을 실측하고 요청을 반영해 작성한 것이다
  drawingFittedToClientSpace : Prop
  -- 다른 사람의 데이터베이스를 그대로 복제해 자기 프로그램에 썼다
  copiedDatabaseAsIs : Prop
  -- 판매 제품만을 흰 상자에 넣어 충실하게 촬영한 광고용 제품사진이다
  photographedProductOnly : Prop
  -- 문제된 이용행위가 모두 이 날까지 있었다(여러 해에 걸친 행위의 끝. 하루의 행위는 `actDate`)
  lastActBy : Option Date
  -- 침해된 것은 서로 다른 여러 저작물이다
  infringedWorksDiffer : Prop
  -- 적용되는 저작권법이 2011. 12. 2. 법률 제11110호(제35조의3 신설, 2012. 3. 15. 시행)로 개정되기 전의 것이다
  lawBefore11110 : Prop
  -- 저작물을 옮겨 적은 물건의 제작·설치를 이 날까지 마쳤다(그 물건이 그 뒤에도 남아 있는지는 말하지 않는다)
  copiesFixedBy : Option Date
  -- 이 음반은 이 날 전에 이미 공표되어 있었다
  recordReleasedBefore : Option Date
  -- 음반 제작의 비용을 대고 판매를 맡은 사람이 이 해나 그 뒤에 사망했다
  recordPlannerDiedInOrAfter : Option Nat
  -- 그 음반은 판매용으로 만들어 판매한 것이다
  recordSoldCommercially : Prop
  -- 아날로그 방식으로 녹음된 음원을 디지털 샘플링 기법으로 디지털화한 음반이다
  digitizedFromAnalog : Prop
  -- 그 작업은 실제 연주에 가깝게 하려고 잡음을 없애고 손상된 부분을 되살린 것이고, 연주의 속도·리듬·가락 등은 바꾸지 않았다
  digitizingOnlyCleanedSound : Prop
  -- ## 평가적 원시 술어
  -- 다툼 없는 요건: 법원이 대상을 저작물이라 부르고 저작물성은 다투어지지 않았다
  workUndisputed : Prop
  -- 다툼 없는 요건: 권리를 주장하는 쪽이 권리자임은 다투어지지 않았다
  holderUndisputed : Prop
  -- 대비되는 것 가운데 먼저 있던 것과 겹치지 않는 나머지도 통상적으로 쓰는 표현·작도법이거나 통용 기호의 약간 변형이다
  restCommonplace : Prop
  -- 지도의 표현방식과 내용의 취사선택이 종래의 통상적인 방식·일반적인 지도와 다르지 않다
  mapInCommonManner : Prop
  -- 저작권자가 음반제작자에게 처분권한·제3자 이용허락 권한을 주었다는 특별한 사정이 인정된다
  specialGrantRecognized : Prop
  -- 그 저장이 2000. 7. 1. 이후라고 단정할 수 있다
  shownAfter20000701 : Prop
  -- 편집저작물 작성권까지 이전하였다는 특약·자료가 인정된다
  compilationRightTransferred : Prop
  -- 두 저작물의 닮은 점은 먼저부터 흔히 쓰였거나 소재의 특성상 같아질 수밖에 없는 것이다
  sharedPartsCommonplace : Prop
  -- 원저작자의 개성이 드러난 부분은 서로 다르다
  distinctivePartsDiffer : Prop
  -- 이용자가 직접 관리하는 서버에 저작물을 저장했다고 단정할 수 있다
  serverStorageProven : Prop
  -- 게시물이 타인의 저작권을 침해하는지 쉽게 알 수 있었다
  infringementEasilyKnown : Prop
  -- 게시 사정을 구체적으로 인식했거나 존재를 인식할 수 있었음이 외관상 명백하다
  postingAwarenessApparent : Prop
  -- 가져다 쓴 원저작물에 새로 가미하거나 고친 구체적 표현이 거의 없다
  negligibleAddedExpression : Prop
  -- 권리자가 아닌 자에게 소송을 맡길 합리적 필요가 있다
  litigationTrustNeeded : Prop
  -- 위탁자가 수탁자의 이용허락을 승계하기로 한 약정 등 특별한 사정이 있다
  trusteeLicenseSucceeded : Prop
  -- 수요자가 그것이 저작물 일부의 이용임을 쉽게 알 수 있다
  partRecognizableAsPart : Prop
  -- 부분 이용으로 저작자의 사상·감정이 왜곡되거나 저작물의 내용·형식이 오인될 우려가 있다
  riskOfMisperception : Prop
  -- 창작적 표현형식을 담고 있다는 점은 다투어지지 않았다(내용을 이유로 한 보호 부정만 다투었다)
  creativityUndisputed : Prop
  -- 원저작물은 우연한 배경처럼 부수적으로 들어갔을 뿐이어서 비중·중요성이 경미하다
  onlyIncidentalInclusion : Prop
  -- 원저작물의 창조적 개성이 사진에 그대로 옮겨져 있다(창작적인 표현형식이 그대로 느껴진다)
  creativityCarriedOver : Prop
  -- 각자의 이바지한 부분을 분리하여 이용할 수 없다
  contributionsInseparable : Prop
  -- 상대 저작물에 접하였을 구체적 가능성이 있다
  accessOpportunity : Prop
  -- 설치(복제)는 권리자의 허락 아래 이루어졌다
  copyMadeWithHolderPermission : Prop
  -- 그 일시적 복제 자체가 독립한 경제적 가치를 가진다
  ramCopyHasOwnEconomicValue : Prop
  -- 받은 공연 허락은 보호조치를 통한 인증을 전제로 한 것이다
  licensePremisedOnProtection : Prop
  -- 이용한 사람이 넘겨받았다고 다투는 것을 빼면, 그 저작물은 권리를 주장하는 쪽의 것이었다는 데 다툼이 없다
  originallyClaimants : Prop
  -- 그 게시물을 기술적·경제적으로 관리·통제할 수 있었다
  manageControlFeasible : Prop
  -- 설계비 중 상당 부분이 지급되었다
  designFeeLargelyPaid : Prop
  -- 공사를 중단하면 중대한 사회적·경제적 손실이 생긴다
  stoppingCausesGreatLoss : Prop
  -- 완성된 부분이 건축주에게 이익이 된다
  completedPartBenefitsOwner : Prop
  -- 음반 제작의 비용을 대고 판매를 맡은 그 사람이 1957년 저작권법의 음반 저작자(전체를 기획하고 책임진 사람)다
  plannerIsRecordAuthor : Prop
  -- 그 음반의 성격상 전송권이 인정될 여지가 없다는 특별한 사정이 있다
  transmissionUnsuitable : Prop
  -- 개정판은 출판사 직원들이 피고인과 무관하게(승낙·용인 없이) 발행했다
  publishedByOthersWithoutDefendant : Prop

/-- 모든 원자 사실이 거짓이고 평가적 판단도 서지 않은 세계. `model`의 바탕이다. -/
def World.base : World where
  actDate := none
  identicalToPrior := False
  partsInEarlierWorks := False
  stockShapesFromSoftware := False
  managedByClaimant := False
  makerNotEmployee := False
  makerGaveConcreteForm := False
  copiedAndDistributed := False
  karaokeRoomPlayed := False
  sentByInternetBroadcast := False
  holderLicense := False
  noDirectLicense := False
  makerLicenseCoversPlay := none
  producerLicenseOnly := False
  workUndisputed := False
  holderUndisputed := False
  restCommonplace := False
  specialGrantRecognized := False
  providedSharingService := False
  importedToDistribute := False
  claimIsTranslation := False
  similarPartsFromOriginal := False
  photographerChoseTimeAngle := False
  postedOnline := False
  publishedAlready := False
  reducedThumbnail := False
  linkedToSource := False
  usedWithoutAsking := False
  savedDigitalFile := False
  placedInSharedFolder := False
  foresawInfringingUse := False
  claimsCompilationRight := False
  economicRightsAssigned := False
  transmissionDefined := False
  lawBefore6134 := False
  lawBefore8101 := False
  shownAfter20000701 := False
  compilationRightTransferred := False
  copiedCoreVerbatim := False
  knewRightHolderExists := False
  installedDecryptionPatch := False
  sharedPartsCommonplace := False
  distinctivePartsDiffer := False
  providedLinkOnly := False
  storedThumbAndAddressOnly := False
  translatedFromSource := False
  serverStorageProven := False
  infringementEasilyKnown := False
  postingAwarenessApparent := False
  contentIsObjectiveFacts := False
  mapShowsRealWorld := False
  mapInCommonManner := False
  copiedProgramToWorkComputer := False
  employeesUsedCopy := False
  accusedUsedDirectly := False
  continuedServiceToBuyers := False
  serverSendsStoredFile := False
  buyersAreMany := False
  publicDefinitionApplies := False
  misnamedAuthorInService := False
  providesSoundServices := False
  misnamedInLyricsView := False
  authorShownElsewhere := none
  attributionExcused := none
  onlyTargetOfUserLinks := False
  excerptOfPriorWork := False
  translatedWithoutLicense := False
  modifiedUnderOfficialOrder := False
  rightNotTrusted := False
  suppliedForStoreMusic := False
  playsOnlyOnSupplierDevice := False
  forSaleRecordClause := False
  usersSharedWithoutLicense := False
  negligibleAddedExpression := False
  litigationTrustNeeded := False
  postedOnlyCoverAndIntro := False
  playedToCustomersInShop := False
  complaintOnlyByWebPortal := False
  licenseOnlyFromTrustee := False
  trustTerminated := False
  madeIntoMediaProducts := False
  usedPartUnchanged := False
  customaryPreviewUse := False
  trusteeLicenseSucceeded := False
  partRecognizableAsPart := False
  riskOfMisperception := False
  obsceneContent := False
  copiedWholeAsAttachment := False
  copiedForProductApproval := False
  approvalMeansSalesProfit := False
  creativityUndisputed := False
  workProminentInPhoto := False
  onlyIncidentalInclusion := False
  draftAuthorAcceptedRevision := False
  reviserMeantToFinishDraft := False
  reviserWroteScenesAndLines := False
  relianceRebutted := none
  lyricsAndTuneByDifferentPeople := False
  appOpensOthersPage := False
  suppliedCircumventionDevice := False
  performersUnawareOfDevice := False
  notTransferredToUser := False
  takedownDutyAnyway := none
  publicTrustUnharmed := none
  othersUploadedWithoutLicense := False
  linkGaveEasyAccess := False
  lawBefore11110 := False
  copiesFixedBy := none
  recordPlannerDiedInOrAfter := none
  creativityCarriedOver := False
  originallyClaimants := False
  plannerIsRecordAuthor := False
  transmissionUnsuitable := False
  similarityShownForReliance := False
  contributionsInseparable := False
  accessOpportunity := False
  priorAuthorMeantOwnCompleteWork := False
  usedBeyondUseTerms := False
  ramCopyInNormalRun := False
  madeInfringingCopyHimself := False
  usedCircumventionDevice := False
  copyMadeWithHolderPermission := False
  ramCopyHasOwnEconomicValue := False
  licensePremisedOnProtection := False
  ramCopyMadeByRunning := False
  copiesExceedLicensedMaximum := False
  licenseSilentOnExcess := False
  madeSculptureFromDrawing := False
  onlyHostedMemberPosts := False
  takedownRequestUnspecific := False
  manageControlFeasible := False
  nonAuthorListedAsAuthor := False
  publishedAsBook := False
  knewInfringementWhileLinking := False
  postedInfringingLinksForProfit := False
  publishedByOthersWithoutDefendant := False
  copiedButNeverReleased := False
  claimantProducedRecording := False
  downloadedRecording := False
  designsDelivered := False
  constructionAdvanced := False
  sellerLicensedOnlyAbroad := False
  soldIntoKoreaDirectly := False
  rightsAssignedBeforePublication := False
  designFeeLargelyPaid := False
  stoppingCausesGreatLoss := False
  completedPartBenefitsOwner := False
  changedContentWithoutConsent := False
  usersBoughtOnlyKeys := False
  usersDownloadedProgram := False
  soldProductKeys := False
  trusterCannotLicense := False
  licenseMarketExists := False
  noInquiryOrLegalAdvice := False
  protectionExpiredInPerformerCountry := False
  savedForStoreMusicService := False
  encryptedForStoreDevices := False
  playedMusicInStore := False
  drawingFittedToClientSpace := False
  copiedDatabaseAsIs := False
  photographedProductOnly := False
  lastActBy := none
  infringedWorksDiffer := False
  recordReleasedBefore := none
  recordSoldCommercially := False
  digitizedFromAnalog := False
  digitizingOnlyCleanedSound := False

/-! ## 이용 행위 -/

/-- 침해 여부를 따로 판단하는 이용 행위. 정의와 권리는 저작권법 조문에서 가져왔고, 괄호 안은 그 문언의 시행일이다
(legalize-kr `kr/저작권법/법률.md`의 판별 원문으로 확인). 1987. 7. 1. 전의 법은 옮기지 않았다. 구 컴퓨터프로그램
보호법의 행위 정의(개작 등)는 원문을 확인하지 못했다. -/
inductive Act
  /-- 복제. 정의: 제2조 제14호(1987. 7. 1. '유형물로 다시 제작', 2000. 7. 1. '유형물에 고정' 추가), 2007. 6. 29.부터
  제22호, 2012. 3. 15.부터 '일시적 또는 영구적으로'. 권리: 제16조(1987. 7. 1.). -/
  | reproduction
  /-- 공연. 정의: 제2조 제3호(1987. 7. 1.). 권리: 제17조(1987. 7. 1.). -/
  | performance
  /-- 방송. 정의: 제2조 제8호(1987. 7. 1.), 2000. 7. 1.부터 '동시에 수신', 2007. 6. 29.부터 공중송신의 하나.
  권리: 제18조(1987. 7. 1. 방송권, 2007. 6. 29. 공중송신권). -/
  | broadcast
  /-- 전송. 정의: 제2조 제9호의2(2000. 7. 1.), 2007. 6. 29.부터 제10호(공중송신의 하나). 권리: 제18조의2
  (2000. 7. 1.), 2007. 6. 29.부터 제18조 공중송신권. -/
  | interactiveTransmission
  /-- 전시. 정의 규정 없음. 권리: 제19조(1987. 7. 1.). -/
  | exhibition
  /-- 배포. 정의: 제2조 제15호(1987. 7. 1.), 2007. 6. 29.부터 제23호(양도 또는 대여). 권리: 제20조(1987. 7. 1.). -/
  | distribution
  /-- 2차적저작물 작성. 권리: 제21조(1987. 7. 1.), 2007. 6. 29.부터 제22조. -/
  | derivativeWork
  /-- 편집저작물 작성. 구법 제21조(1987. 7. 1.). 2007. 6. 29. 전부개정 뒤의 작성권 조문(제22조)에는 없다. -/
  | compilationWork
  /-- 배포할 목적의 수입(침해로 보는 행위). 구법 제92조 제1항 제1호(1987. 7. 1.), 2007. 6. 29.부터 제124조. -/
  | importation
  /-- 링크. 조문의 이용 행위가 아니다. 법원이 '링크는 복제·전송·전시가 아니다'라고 판단하는 대상이 되는 행위다. -/
  | link
  /-- 남의 게시물에 게시 공간을 제공함. 조문의 이용 행위가 아니다. -/
  | hosting

/-! ## 대상: 저작물인가 -/

/-- 보호 대상임. 저작권법 제2조 제1호. 창작성에 다툼이 있는 사건을 원자 사실에서 끌어내는 생성자는 아직 없다. -/
inductive Protected (w : World) : Prop
  | undisputed : w.workUndisputed → Protected w
  /-- [법리 content_ethics] 창작적 표현형식이면 족하고 내용의 윤리성은 묻지 않는다(90다카8845, 2011도10872). -/
  | despiteContent : w.obsceneContent → w.creativityUndisputed → Protected w

/-- 창작적 표현이 아님(보호 대상이 아님). -/
inductive Unprotected (w : World) : Prop
  /-- [법리 prior_copy] 남의 것을 단순히 모방한 것은 창작물이 아니다(2002도965, 2002도446). 먼저 있던 것과 같은 것. -/
  | sameAsPrior : w.identicalToPrior → Unprotected w
  /-- [법리 prior_and_common] 먼저 있던 것과 겹치는 부분을 빼면 통상적인 표현뿐인 것은 작성자의 개성이 없다
  (2002도965 기능적 저작물, 2001다50586 지도, 일반론은 2010다70520 s15). -/
  | priorAndCommonplace : w.partsInEarlierWorks → w.restCommonplace → Unprotected w
  /-- [법리 reliance_presumption] 접근가능성과 유사성이 있으면 선행 저작물에 의거한 것으로 추정되고(추정을 깨는 사정이 인정되면
  서지 않는다), [법리 minor_change] 거기에 다소의 수정·증감을 가한 데 그쳐 새로운 창작성을 더하지 않은 부분은 창작성이 없다
  (99도863, 2013다14828). 겹치지 않는 나머지도 통상적이어야 한다([법리 prior_and_common] 2002도965). -/
  | copiedAndCommonplace : w.accessOpportunity → w.similarityShownForReliance → w.relianceRebutted ≠ some true →
      w.partsInEarlierWorks →
      w.negligibleAddedExpression → w.restCommonplace → Unprotected w
  /-- [법리 facts_not_protected] 사실·정보 자체는 보호대상이 아니다. 객관적 사실을 통상의 표현으로 적은 부분은 창작성이
  없다(2009도291, 2007다354). -/
  | factsInCommonForm : w.contentIsObjectiveFacts → w.restCommonplace → Unprotected w
  /-- [법리 minor_change] 원저작물에 다소의 수정·증감을 가한 것에 불과하면 2차적저작물이 아니다(제5조, 99도863, 2010다66637). -/
  | bareExcerpt : w.excerptOfPriorWork → w.negligibleAddedExpression → Unprotected w

/-- 한 쟁점이 서로 다른 까닭으로 판단한 표현 묶음. `World`는 대상이 하나라고 보므로, 묶음마다 까닭이 다르면 여기서 나눈다. -/
inductive Portion
  /-- 입찰시방서의 그림과 같은 도면 -/
  | sameAsSpecification
  /-- 같은 사람의 앞선 도면을 그대로 옮긴 도면 -/
  | sameAsEarlierDrawing
  /-- 역사·교통·전화번호 같은 정보를 적은 부분 -/
  | information
  /-- 지도 -/
  | map

/-- 그 묶음은 창작성이 없다. -/
inductive PortionUnprotected (w : World) : Portion → Prop
  /-- [법리 prior_copy] 먼저 있던 그림과 같은 것은 독자적인 창작물이 아니다(2002도965, 2002도446). -/
  | sameAsSpecification : w.identicalToPrior → PortionUnprotected w .sameAsSpecification
  /-- [법리 prior_and_common] 앞선 도면과 같고 그 도면도 통상적인 방법으로 그린 것이면 창작성이 없다(2002도965, 2010다70520). -/
  | sameAsEarlierDrawing : w.partsInEarlierWorks → w.restCommonplace → PortionUnprotected w .sameAsEarlierDrawing
  /-- [법리 facts_not_protected] 사실·정보를 통상의 표현형식으로 적은 부분은 창작성이 없다(2009도291, 2007다354). -/
  | information : w.contentIsObjectiveFacts → w.restCommonplace → PortionUnprotected w .information
  /-- [법리 map_creativity] 지도에 적힌 자연적·인문적 현상은 사실 그 자체여서 보호대상이 아니고, 새로운 방식으로 표현했는지와
  취사선택에 창작성이 있는지로 창작성을 가린다(2001다50586, 2009도291). -/
  | map : w.mapShowsRealWorld → w.mapInCommonManner → PortionUnprotected w .map

/-- 그 묶음을 이용한 행위 `a`는 침해가 아니다. -/
inductive PortionNotInfringed (w : World) (k : Portion) (a : Act) : Prop
  | noWork : PortionUnprotected w k → PortionNotInfringed w k a

/-- 그 묶음은 실질적 유사성을 가릴 때 대비대상이 아니다. -/
inductive PortionExcluded (w : World) (k : Portion) : Prop
  /-- [법리 compare_creative_only] 실질적 유사성은 창작적인 표현형식에 해당하는 것만 대비한다(98다46259, 2009도291). -/
  | unprotected : PortionUnprotected w k → PortionExcluded w k

/-! ## 권리 귀속 -/

inductive HasRight (w : World) : Act → Prop
  /-- 신탁·관리(구법 제78조, 현행 제105조). -/
  | managed {a} : w.managedByClaimant → HasRight w a
  | undisputed {a} : w.holderUndisputed → HasRight w a
  /-- 본래 권리를 주장하는 쪽의 저작물이고 이용한 사람이 넘겨받지 않았으면 권리는 그대로 그쪽에 있다(제10조, 제45조). -/
  | notTransferred {a} : w.originallyClaimants → w.notTransferredToUser → HasRight w a
  /-- 신탁이 끝나 권리가 위탁자에게 돌아왔다(2011다101148). -/
  | reverted {a} : w.trustTerminated → HasRight w a
  /-- 음반을 최초로 전체적으로 기획하고 책임지고 제작한 사람은 음반제작자의 저작인접권을 가진다. 복제·배포권은
  구법 제67조(1987. 7. 1.), 현행 제78조·제79조. 공연권은 없다. 전송권(2005. 1. 17.)은 시행일 조건이 필요해 넣지 않았다. -/
  | phonogramProducer {a} : w.claimantProducedRecording → (a = .reproduction ∨ a = .distribution) → HasRight w a

inductive NoRight (w : World) : Prop
  /-- 저작자는 창작한 자(제2조 제2호), 업무상저작물은 법인 등의 업무에 종사하는 자가 작성해야 한다
  (구법 제9조, 현행 제2조 제31호·제9조). 양도받았다는 사정은 별도의 예외다. -/
  | outsiderMade : w.makerNotEmployee → w.makerGaveConcreteForm → NoRight w

/-! ## 이용행위: 어떤 사실이 어떤 행위인가 -/

/-- 공중에 대한 전송이다. -/
inductive CommunicationToPublic (w : World) : Prop
  /-- 전송은 공중의 구성원이 개별적으로 선택한 때와 곳에서 접근할 수 있게 이용에 제공하는 것이고(제2조 제10호), 공중에는 특정
  다수인이 들어간다(제2조 제32호). 다수의 구입자에게 서버의 파일을 계속 보내 주는 것은 전송이다. -/
  | toBuyers : w.continuedServiceToBuyers → w.serverSendsStoredFile → w.buyersAreMany → w.publicDefinitionApplies →
      CommunicationToPublic w

inductive Uses (w : World) : Act → Prop
  /-- 복제·배포(제2조, 제16조·제20조). 인정사실 하나가 두 행위를 말한다. -/
  | copied : w.copiedAndDistributed → Uses w .reproduction
  | distributed : w.copiedAndDistributed → Uses w .distribution
  /-- [법리 karaoke_perf] 누구나 요금을 내면 이용하는 노래방에서 기기의 음악을 재생해 이용하게 한 것은 공연이다
  (2001도4100, 95도1288, 제2조 제3호). -/
  | karaoke : w.karaokeRoomPlayed → Uses w .performance
  /-- [법리 net_broadcast] 전송의 정의(제2조 제9호의2)가 생기기 전, 곧 제6134호로 개정되기 전의 저작권법에서 방송에는
  인터넷방송과 같은 전송도 포함된다(2002다66946). 그 뒤의 법에는 쓰지 않는다. -/
  | internetBroadcast : w.sentByInternetBroadcast → w.lawBefore6134 → Uses w .broadcast
  /-- 국내 배포 목적의 침해물 수입은 침해로 본다(구법 제92조 제1항 제1호, 현행 제124조 제1항 제1호). -/
  | importToDistribute : w.importedToDistribute → Uses w .importation
  /-- 인터넷 게시(전송). -/
  | posted : w.postedOnline → Uses w .interactiveTransmission
  /-- 공중에 대한 전송(제2조 제10호, 제18조). -/
  | sentToBuyers : CommunicationToPublic w → Uses w .interactiveTransmission
  /-- 핵심 표현을 그대로 옮겨 싣는 것은 복제다(제2조, 제16조). -/
  | verbatim : w.copiedCoreVerbatim → Uses w .reproduction
  /-- [법리 source_translation] 원프로그램의 소스코드를 일정한 규칙에 따라 다른 언어로 옮겨 새 프로그램을 만드는 것은
  개작이다(2009다52304). 구 컴퓨터프로그램 보호법 제29조 제1항이 개작·번역을 침해의 방법으로 든다(2015도1877 s9가 옮긴 문언). -/
  | translatedSource : w.translatedFromSource → Uses w .derivativeWork
  /-- 업무용 컴퓨터에 복제해 쓰는 것(복제, 구 컴퓨터프로그램 보호법 제29조 제1항. 2015도1877 s9가 옮긴 문언). -/
  | programCopy : w.copiedProgramToWorkComputer → Uses w .reproduction
  /-- 번역(2차적저작물 작성, 제5조·제22조). -/
  | translation : w.translatedWithoutLicense → Uses w .derivativeWork
  /-- 손님에게 영상물을 틀어 주는 것은 공연(상영·재생)이다(제2조 제3호). -/
  | shopScreening : w.playedToCustomersInShop → Uses w .performance
  /-- 제품 제조에 저작물을 담는 것은 복제다(제2조, 제16조). -/
  | mediaProducts : w.madeIntoMediaProducts → Uses w .reproduction
  /-- 램에 일시적으로 고정하는 것도 복제다(제2조 제22호). -/
  | temporaryRam : w.ramCopyMadeByRunning → Uses w .reproduction
  /-- [법리 sculpture_copy] 도안·도면의 저작물을 입체 조형물로 다시 제작하는 것은 복제다(제2조 제22호, 2016도15974). -/
  | sculpture : w.madeSculptureFromDrawing → Uses w .reproduction
  | downloaded : w.downloadedRecording → Uses w .reproduction
  | downloadedProgram : w.usersDownloadedProgram → Uses w .reproduction
  /-- 매장에서 음악을 재생해 공중에게 들려주는 것은 공연이다(제2조 제3호). -/
  | storeMusic : w.playedMusicInStore → Uses w .performance

/-! ## 허락 -/

inductive Unpermitted (w : World) : Act → Prop
  /-- 이 이용에 권리자의 허락이 없다(제46조, 구법 제42조). 다른 사람을 거친 허락이 있는지 다투는 사건에서는 아래 규칙을 쓴다. -/
  | noLicense {a} : ¬ w.holderLicense → Unpermitted w a
  /-- [법리 producer_scope] 음반제작자에 대한 이용허락은 원반 제작과 보통 음반의 복제·판매에 한정되어, 편집음반을 만드는
  자는 저작권자의 허락도 받아야 한다. 저작권자가 음반제작자에게 처분권한이나 제3자 이용허락 권한을 주었다는 등의 특별한
  사정이 인정되면 다르다(2001다60682, 2004다10756, 2005다74894). 이용한 사람이 권리자에게서 직접 받은 허락이 없다는
  사실만으로는 무권한이 되지 않고, 이 법리로 음반제작자의 허락이 모자란다는 것까지 말해야 선다. -/
  | producerOnly {a} : w.producerLicenseOnly → ¬ w.specialGrantRecognized → w.noDirectLicense →
      (a = .reproduction ∨ a = .distribution) → Unpermitted w a
  /-- [법리 machine_scope] 노래방 기기 제작업자에 대한 허락은 특별한 사정이 없는 한 기기에 수록해 판매하는 범위에 한정되고,
  영업자의 공중 재생에 미치지 않는다(95도1288, 94도690, 2001도4100). 특별한 사정이 있다는 판단이 있으면 서지 않는다. -/
  | karaokeOperator : w.karaokeRoomPlayed → w.noDirectLicense → w.makerLicenseCoversPlay ≠ some true →
      Unpermitted w .performance
  /-- [법리 trustee_license] 수탁자의 이용허락은 채권이어서, 승계 약정 등 특별한 사정이 없으면 신탁 종료 뒤의 이용에 대해
  위탁자에게 대항할 수 없다(2011다101148). -/
  | trusteeLicenseEnded {a} : w.licenseOnlyFromTrustee → w.trustTerminated → ¬ w.trusteeLicenseSucceeded →
      Unpermitted w a
  /-- [법리 circumvented_license] 보호조치를 통한 인증을 전제로 한 공연 허락은 무력화 장치를 쓴 재생에는 미치지 않는다(2015도3352).
  허락의 조건은 허락받은 이용에만 걸리므로(구 저작권법 제46조 제2항) 공연에만 쓴다. -/
  | circumvented : w.licensePremisedOnProtection → w.usedCircumventionDevice → Unpermitted w .performance
  /-- [법리 licensed_count] 허락을 받은 사람은 허락받은 이용 방법 및 조건의 범위 안에서만 이용할 수 있으므로, 약정한 최대 수를
  넘고 그것을 허락하는 내용도 계약에 없는 복제는 허락이 없는 것이다(제46조 제2항, 2016다20916). -/
  | beyondCount : w.ramCopyMadeByRunning → w.copiesExceedLicensedMaximum → w.licenseSilentOnExcess →
      Unpermitted w .reproduction

/-! ## 침해를 용이하게 함(방조의 객관적 행위) -/

inductive Facilitates (w : World) : Prop
  /-- [법리 facilitation] 방조는 타인의 침해를 용이하게 하는 직접·간접의 모든 행위다(2005다11626, 2017도19025 s84).
  이용자들이 저작물 파일을 주고받게 하는 서비스의 운영이 여기에 든다(2005도872, 2010도14475). 책임이 서려면
  고의·과실이 따로 있어야 한다. -/
  | sharingService : w.providedSharingService → Facilitates w
  /-- 복제를 용이하게 하는 제품키의 배포(2001도2900, 2021다303134). -/
  | productKeySale : w.soldProductKeys → Facilitates w

/-! ## 유사성 판단의 대비 대상에서 빠지는 부분 -/

inductive ExcludedFromComparison (w : World) : Prop
  /-- [법리] 번역저작권 침해는 번역자가 새로 부가한 창작적 표현만 대비한다(2005다44138). -/
  | originalsExpression : w.claimIsTranslation → w.similarPartsFromOriginal → ExcludedFromComparison w

/-! ## 디지털 저장·공유와 복제·배포·방조 -/

/-- 디지털 저장이 복제인가. 법률 제6134호(2000. 7. 1. 시행) 제2조 제14호의 '유형물에 고정'. -/
inductive IsReproduction (w : World) : Prop
  /-- [법리 digital_save] 파일을 컴퓨터의 저장장치에 전자적으로 저장하는 것은 2000. 7. 1.부터의 저작권법 제2조 제14호
  '유형물에 고정하는 것'이어서 복제다(2005도872 s11, 2023다290386 s42). 그 전의 '유형물로 다시 제작하는 것'은 아니다. -/
  | digitalSave (d : Date) : w.savedDigitalFile → w.actDate = some d → 20000701 ≤ d → IsReproduction w

/-- 복제가 아님. -/
inductive NoReproduction (w : World) : Prop

inductive NotDistribution (w : World) : Prop
  /-- [법리 sharing_not_distribution] 배포는 원작품이나 복제물을 유형물의 형태로 양도·대여하는 것이다(제2조 제15호). 파일을
  공유폴더에 담아 둔 것은 배포가 아니다(2005도872). -/
  | sharedFolder : w.placedInSharedFolder → NotDistribution w

/-- [법리 aiding_reproduction] 복제권 침해의 방조(사적이용 같은 제한사유는 말하지 않는다): 정범의 침해를 용이하게 하고, 장래의 침해를 예상하면서 한 경우도 포함하며
미필적 고의로 충분하다(2005도872, 2017도19025 s85·s86). 정범의 침해는 복제이고 허락이 없어야 한다. -/
def AidingOffense (w : World) : Prop :=
  Facilitates w ∧ w.foresawInfringingUse ∧ IsReproduction w ∧ ¬ w.holderLicense

/-! ## 제한 사유가 적용되지 않음 -/

/-- 영리를 목적으로 하지 않는 공연·방송의 자유이용(구법 제26조 제1항, 현행 제29조 제1항)이 적용되지 않음. -/
inductive NonProfitExemptionInapplicable (w : World) : Prop
  /-- 구법 제26조 제1항(현행 제29조 제1항)은 '공연 또는 방송'만 허용한다. 홈페이지 게시는 전송(구법 제2조 제9호의2)이고, 법이
  공연(제2조 제3호)·방송(제2조 제8호)과 따로 정의한 행위라 들어가지 않는다(2006도4334). 전송의 정의가 생기기 전의 법에는 쓰지 않는다. -/
  | transmission : w.postedOnline → w.transmissionDefined → NonProfitExemptionInapplicable w

/-- 시험문제로서의 복제(제32조)에 따른 자유이용이 적용되지 않음. -/
inductive ExamExemptionInapplicable (w : World) : Prop
  /-- 제32조가 허용한 행위는 2007. 6. 29. 시행 법률 제8101호에서 '복제', 2009. 7. 23. 시행 제9625호부터 '복제·배포'뿐이었고,
  '공중송신'은 2020. 8. 5. 시행 제16933호(2020. 2. 4. 공포)에서 들어갔다. 그 전에 끝난 인터넷 게시(전송)는 이 조문이
  허용하는 행위가 아니다. 공연·방송만 적은 구법 제26조 제1항에 전송이 들지 않는다는 2006도4334와 같은 읽기다. -/
  | transmissionBefore20200805 (d : Date) : w.postedOnline → w.lastActBy = some d → d < 20200805 →
      ExamExemptionInapplicable w

/-! ## 실질적 유사성의 부정 -/

inductive NotSimilar (w : World) : Prop
  /-- [법리 compare_creative_only] 실질적 유사성은 창작적 표현만 대비한다(2007다63409, 98다46259). 닮은 점은 흔하거나 불가피한 표현이고
  개성이 드러난 부분은 다르면 실질적으로 유사하지 않다. -/
  | onlyCommonShared : w.sharedPartsCommonplace → w.distinctivePartsDiffer → NotSimilar w

/-! ## 이용행위가 아닌 것 -/

inductive NoUse (w : World) : Act → Prop
  /-- [법리 link_no_use] 심층링크·직접링크는 웹 위치 정보나 경로를 나타낸 것에 불과해 복제·전송이 아니다(2008다77405,
  2009다4343). [법리 link_no_exhibition] 유형물을 진열하거나 게시하는 것이 아니어서 전시도 아니다(2009다4343, 2015도16701). -/
  | link : w.providedLinkOnly → NoUse w .link
  /-- 성명표시·출처명시의무의 전제인 '이용'은 복제·전송 등이다(구법 제12조 제2항, 제34조 제1항의 해석).
  [법리 stored_image_needed] 링크로도 보여 줄 수 있어 서버에 저장했다고 단정할 수 없으면 직접 이용으로 인정되지
  않는다(2009다4343). -/
  | notShownStored : w.storedThumbAndAddressOnly → ¬ w.serverStorageProven → NoUse w .link
  /-- [법리 link_target_no_use] 이용자들이 건 링크의 대상 사이트를 운영한다는 사정만으로는, 자기 서버의 송신에 의한 침해와
  별도로 복제·전송을 한 것이 되지 않는다(2008다77405 s13·s14, 2010다57497). -/
  | linkTarget : w.onlyTargetOfUserLinks → NoUse w .link
  /-- [법리 app_link] 모바일 앱의 아이콘이 인터넷 링크와 유사하게 남의 웹페이지로 이어 주는 것도 링크와 같아([법리 link_no_use])
  복제도, 전시([법리 link_no_exhibition])도, 2차적저작물 작성도 아니다(2015도16701). -/
  | appLink : w.appOpensOthersPage → NoUse w .link

/-- 성명표시권(제12조 제2항) 침해가 아니다. -/
inductive NoAttributionBreach (w : World) : Prop
  /-- [법리 attribution_needs_use] 제12조 제2항의 '저작물을 이용'하는 것은 복제·전송·전시처럼 저작자의 권리로 보호되는
  방식으로 이용하는 것이다(2009다4343, 2009다5643, 2009다80637). 링크나 저장이 증명되지 않은 이미지 표시에는 그런 이용이 없다. -/
  | noUse : NoUse w .link → NoAttributionBreach w

/-- 출처명시의무(구법 제34조 제1항, 현행 제37조 제1항) 위반이 아니다. -/
inductive NoSourceDutyBreach (w : World) : Prop
  /-- [법리 attribution_needs_use] 출처명시의무의 '저작물을 이용'하는 것도 같다(2009다4343 s24). -/
  | noUse : NoUse w .link → NoSourceDutyBreach w

/-! ## 온라인서비스제공자의 삭제·차단의무 -/

inductive NoTakedownDuty (w : World) : Prop
  /-- [법리 osp_duty] 삭제·차단의무는 게시물의 불법성이 명백하고, 삭제 요구를 받았거나 게시 사정을 인식했거나 인식할 수 있었음이
  외관상 명백하며, 관리·통제가 가능해야 생긴다(2008다53812 전원합의체, 2009다4343). 앞의 두 요건이 없는 경우. -/
  | notApparent : ¬ w.infringementEasilyKnown → ¬ w.postingAwarenessApparent → NoTakedownDuty w
  /-- [법리 osp_specific_notice] 구체적·개별적 삭제 요구를 받지 않아 게시를 구체적으로 인식하지 못했거나 관리·통제를 할 수
  없으면, 게시물의 성격 등에 비추어 삭제의무를 인정할 특별한 사정이 없는 한 삭제·차단의무가 없다(2016다271608, 2009다4343).
  여기서는 두 사정이 다 있는 경우만 둔다. 특별한 사정이 드러나 있으면 서지 않는다. -/
  | unspecifiedAndUncontrollable : w.takedownRequestUnspecific → ¬ w.manageControlFeasible →
      w.takedownDutyAnyway ≠ some true → NoTakedownDuty w

/-- 회원이 올린 저작권 침해 게시물을 그대로 둔 데 대한 (부작위) 방조책임이 없다. 직접 침해 여부와 작위에 의한 방조는
말하지 않는다. -/
inductive NoOmissionAiding (w : World) : Prop
  /-- [법리 osp_duty] 게시공간을 제공했다는 것만으로는 책임이 없고, 삭제·차단의무가 있는데 위반해 게시자의 침해를 용이하게 해야
  방조가 된다(2009다4343, 2009다5643, 2009다80637, 2016다271608). 그 의무가 없으면 방조책임도 없다. 의무가 없다는 것은
  `NoTakedownDuty`의 요건별 판단에서 나온다. -/
  | noDuty : w.onlyHostedMemberPosts → NoTakedownDuty w → NoOmissionAiding w

/-! ## 직접 침해: 링크로 보여 준 상세보기 이미지 -/

/-- 상세보기 이미지에 관해 행위 `a`의 직접 침해가 아니다. 같은 서비스의 다른 복제물(썸네일 등)은 말하지 않는다. -/
inductive LinkedImageNotDirectlyInfringed (w : World) : Act → Prop
  /-- [법리 stored_image_needed] 상세보기 이미지를 직접 침해했다고 하려면 원본이나 상세보기 이미지를 자기 서버에 저장해야 한다
  (2009다4343). 썸네일과 원본 주소만 저장했을 수 있고 서버 저장이 증명되지 않으면 복제권·전송권·전시권의 직접
  침해가 아니다. -/
  | notShownStored {a} : w.storedThumbAndAddressOnly → ¬ w.serverStorageProven →
      (a = .reproduction ∨ a = .interactiveTransmission ∨ a = .exhibition) → LinkedImageNotDirectlyInfringed w a

/-! ## 형사: 행위자가 누구인가 -/

inductive NotSolePrincipal (w : World) : Prop
  /-- [법리 actual_user_only] 침해 복제물을 직접 취득해 업무상 사용한 사람만 그 죄의 행위자다. 대표자가 알고 방치했다는 것으로는
  단독정범이 되지 않는다(2009도6256, 구 컴퓨터프로그램 보호법 제46조 제1항 제2호). -/
  | employeeActed : w.employeesUsedCopy → ¬ w.accusedUsedDirectly → NotSolePrincipal w

/-! ## 공중에 대한 송신, 성명표시, 원고적격, 음반 재생 면책, 공유 서비스 방조 -/

inductive AttributionBreach (w : World) : Prop
  /-- 저작물을 이용하는 자는 저작자가 표시한 바에 따라 성명을 표시해야 한다(제12조 제2항). 저작자의 특별한 의사표시가 있거나
  부득이한 경우(같은 항)가 드러나 있으면 서지 않는다. -/
  | misnamed : w.misnamedAuthorInService → w.attributionExcused ≠ some true → AttributionBreach w
  /-- [법리 misnamed_in_lyrics_view] 음원 서비스를 제공하는 사이트의 가사보기에서 작곡자를 잘못 표시하면, 다른 서비스에서
  제대로 표시해 전체적으로 그 작곡자로 인식되는 등의 특별한 사정이 없는 한 성명표시권 침해다(2010다57497 s16, 제12조 제2항). -/
  | misnamedInLyrics : w.providesSoundServices → w.misnamedInLyricsView → w.authorShownElsewhere = some false →
      w.attributionExcused ≠ some true → AttributionBreach w

inductive LacksStanding (w : World) : Prop
  /-- [법리 standing_trust] 당사자적격은 관리처분권자에게 있고, 임의적 소송신탁은 합리적 필요가 있을 때만 된다(2010다87474). -/
  | licensingAgentOnly : w.rightNotTrusted → ¬ w.litigationTrustNeeded → LacksStanding w

inductive RecordExemptionInapplicable (w : World) : Prop
  /-- [법리 commercial_record] 제29조 제2항의 '판매용 음반'은 시중에 판매할 목적으로 제작된 음반이다(2010다87474, 2016다204653).
  매장 배경음악 서비스를 위해 공급되어 공급자의 재생기에서만 재생되는 음반은 공연하려는 자에게 제공하려고 만든 것이어서 판매용
  음반이 아니다(2023다290386 s37·s44). 문언이 '상업용 음반'으로 바뀐 2016. 9. 23. 뒤에는 쓰지 않는다. -/
  | notForMarket : w.suppliedForStoreMusic → w.playsOnlyOnSupplierDevice → w.forSaleRecordClause →
      RecordExemptionInapplicable w
  /-- [법리 record_for_sale_meaning] 판매용 음반인지는 공연하려는 자에게 제공된 음반을 대상으로 그 음이 고정된 때를 기준으로
  판단한다. 매장음악서비스 업체가 그 서비스를 위해 서버에 저장하고 대상 매장의 재생장치에서만 재생되게 한 음원은, 시중에서
  판매되는 음원의 복제물이어도 판매용 음반이 아니다(2023다290386, 2023다300443, 2016다204653). 문언이 '상업용 음반'으로
  바뀐 2016. 9. 23. 뒤에는 쓰지 않는다. -/
  | storeService : w.savedForStoreMusicService → w.encryptedForStoreDevices → w.forSaleRecordClause →
      RecordExemptionInapplicable w

/-- [법리 aiding_reproduction] 침해를 예상하면서 용이하게 한 것은 방조다(2005도872, 2017도19025 s85·s86). 공유 서비스 회원의
침해가 정범이다. -/
def AidingSharing (w : World) : Prop :=
  Facilitates w ∧ w.foresawInfringingUse ∧ w.usersSharedWithoutLicense

/-! ## 전시, 저작자 아닌 자의 표시·공표, 고소, 부분 이용과 동일성 -/

inductive NoExhibitionInfringement (w : World) : Prop
  /-- [법리 exhibition_scope] 전시권은 미술·건축·사진저작물에만 있다(제11조 제3항, 제19조, 2010도4468). 번역본은
  어문저작물이다. -/
  | translatedText : w.claimIsTranslation → NoExhibitionInfringement w

inductive NoFalseAttributionPublication (w : World) : Prop
  /-- 죄의 요건은 저작자 아닌 자를 저작자로 표시해 '저작물'을 공표하는 것이고(제137조 제1호), 공표는 저작물을 공중에게 공개하거나
  발행하는 것이다(제2조 제25호). 표지 사진과 소개문만 게시한 것은 저작물 자체를 공개한 것이 아니다. -/
  | introOnly : w.postedOnlyCoverAndIntro → NoFalseAttributionPublication w
  /-- 벌하는 것은 저작자 아닌 자를 저작자로 표시해 저작물을 '공표한 자'다(제137조 제1항 제1호, 2012. 3. 15. 전에는 제137조
  제1호). 피고인과 무관하게 남이 발행한 것은 피고인의 공표행위가 아니다. -/
  | othersPublished : w.publishedByOthersWithoutDefendant → NoFalseAttributionPublication w
  /-- [법리 publication_needs_distribution] 발행은 '복제하여 배포'하는 것이어서 복제만으로는 공표가 아니다(2017도18230, 제2조 제24호·제25호). -/
  | copyOnly : w.copiedButNeverReleased → NoFalseAttributionPublication w

inductive NoIdentityBreach (w : World) : Prop
  /-- [법리 partial_use_identity] 일부를 그대로 통상의 방법으로 이용하고, 일부임을 쉽게 알 수 있으며 왜곡·오인 우려가 없으면
  동일성유지권 침해가 아니다(2011다101148). -/
  | partialUse : w.usedPartUnchanged → w.customaryPreviewUse → w.partRecognizableAsPart →
      ¬ w.riskOfMisperception → NoIdentityBreach w

/-! ## 저작재산권 제한 사유(인용, 사적 복제, 일반 공정이용)의 배제 -/

inductive QuotationInapplicable (w : World) : Prop
  /-- [법리 quotation_subordinate] 인용은 인용저작물이 주이고 피인용저작물이 종이어야 한다(90다카8845, 2021다272001).
  [법리 whole_attachment] 저작물 전체를 그대로 복사해 신청서에 첨부한 것은 인용이 아니다(제28조, 2011도5835 s20). -/
  | wholeAttachment : w.copiedWholeAsAttachment → QuotationInapplicable w

inductive PrivateCopyInapplicable (w : World) : Prop
  /-- [법리 approval_copy_for_profit] 제30조는 '영리를 목적으로 하지 아니하고 개인적으로 이용하거나 가정 및 이에 준하는 한정된 범위 안에서 이용하는 경우'만
  허용한다. 회사 제품의 원료 인정을 받아 판매 이익을 얻으려고 복제해 관청에 낸 것은 영리를 목적으로 하지 않은 개인적·가정적
  이용이 아니다(2011도5835 s25). -/
  | forProductApproval : w.copiedForProductApproval → w.approvalMeansSalesProfit → PrivateCopyInapplicable w

inductive NoGeneralFairUse (w : World) : Prop
  /-- [법리 no_general_fair_use] 일반조항(제35조의3, 법률 제11110호, 2012. 3. 15. 시행)이 신설되기 전의 저작권법에서는 일반적
  공정이용 법리가 인정되지 않는다(2011도5835, 2021다216872). -/
  | oldLaw : w.lawBefore11110 → NoGeneralFairUse w
  /-- [법리 copying_ends_at_fixing] 복제는 유형물에 고정하거나 유형물로 다시 제작함으로써 끝나므로(제2조 제22호), 그 물건이 뒤에
  남아 있어도 이용행위는 제작·설치 때 끝난 것이다(2021다216872 s37·s38). 2012. 3. 15. 전에 끝난 복제에는 위 법리가 그대로 쓰인다
  ([법리 no_general_fair_use]). -/
  | fixedBefore (d : Date) : w.copiesFixedBy = some d → d < 20120315 → NoGeneralFairUse w

/-! ## 촬영에 의한 실질적 유사성 -/

inductive SimilarByPhotographing (w : World) : Prop
  /-- [법리 photographed_similarity] 촬영으로 원저작물이 담긴 경우, 부수적 이용에 그치지 않고 창작적 표현형식이 그대로 느껴지면
  실질적으로 유사하다(2012도10777, 2012도10786). 세 요건을 모두 요구한다. -/
  | prominent : w.workProminentInPhoto → w.creativityCarriedOver → ¬ w.onlyIncidentalInclusion →
      SimilarByPhotographing w

/-! ## 링크와 방조, 공동저작물, 의거관계 -/

/-- 시기를 달리해 이어 쓴 두 사람에게 공동창작의 의사가 있다. -/
inductive JointIntent (w : World) : Prop
  /-- [법리 successive_joint_intent] 먼저 쓴 사람에게는 뒷사람의 수정·증감을 거쳐 하나의 완결된 저작물을 완성한다는 의사가, 뒷사람에게는
  앞의 창작 부분을 기초로 수정·증감해 하나의 완결된 저작물을 완성한다는 의사가 있으면 공동창작의 의사가 있다
  (2014도16517 s11, 2012도16066). -/
  | successive : w.draftAuthorAcceptedRevision → w.reviserMeantToFinishDraft → JointIntent w

inductive JointAuthors (w : World) : Prop
  /-- [법리 joint_creation] 공동창작의 의사로 창작적 표현형식에 함께 기여해 분리 이용할 수 없는 하나의 저작물을 만들면
  공동저작자다(2012도16066, 2014도16517, 제2조 제21호). 초벌 원고를 쓴 사람과 거기에 인물·장면·대사를 상당 부분 새로 쓴 사람은
  모두 표현형식에 기여한 것이다. -/
  | jointCreation : JointIntent w → w.reviserWroteScenesAndLines → w.contributionsInseparable → JointAuthors w

inductive Reliance (w : World) : Prop
  /-- [법리 reliance_presumption] 접근가능성과 유사성이 인정되면 의거관계가 추정된다(2016다227625, 2012다55068, 2013다14378).
  추정을 깨는 사정이 인정되면 서지 않는다. -/
  | presumed : w.accessOpportunity → w.similarityShownForReliance → w.relianceRebutted ≠ some true → Reliance w

/-! ## 공동저작 부정, 취득 간주침해의 부정 -/

inductive NotJointWork (w : World) : Prop
  /-- [법리 prior_author_intent] 선행 저작자에게 자기 창작으로 완결된 저작물을 만들려는 의사만 있으면 공동창작의 의사가 없어
  공동저작물이 아니다(2014도16517). -/
  | noJointIntent : w.priorAuthorMeantOwnCompleteWork → NotJointWork w
  /-- [법리 separable_contributions] 각자의 이바지한 부분을 분리하여 이용할 수 있으면 공동저작물이 아니라 결합저작물이다
  (구법 제2조 제13호, 현행 제2조 제21호의 정의, 2004마639). [법리 lyrics_and_tune] 서로 다른 사람이 만든 가사와 악곡은 분리하여
  이용할 수 있다(2004마639, 2013다58460). -/
  | lyricsAndTune : w.lyricsAndTuneByDifferentPeople → NotJointWork w

inductive NotAcquiredCopyUse (w : World) : Prop
  /-- [법리 maker_not_acquirer] 침해 프로그램을 만든 사람은 그 복제물을 '취득한 자'가 아니다(2015도1877, 2019도10086, 구 컴퓨터프로그램 보호법 제29조 제4항 제2호). -/
  | maker : w.madeInfringingCopyHimself → NotAcquiredCopyUse w

/-! ## 일시적 복제 면책의 배제 -/

inductive TemporaryCopyExemptionInapplicable (w : World) : Prop
  /-- [법리 temporary_copy] 일시적 복제 자체가 독립한 경제적 가치를 가지면 제35조의2의 면책 범위 밖이다(2015다1017, 2016다20916). -/
  | independentValue : w.ramCopyHasOwnEconomicValue → TemporaryCopyExemptionInapplicable w

/-! ## 저작자 허위표시 공표, 링크에 의한 방조(변경 법리) -/

inductive FalseAttributionPublication (w : World) : Prop
  /-- 저작자 아닌 자를 저작자로 표시해 저작물을 공표한 죄(제137조 제1항 제1호)의 객관적 요건. [법리 false_attribution] 저작자 아닌
  자와 실제 저작자의 동의가 있었거나 전에 공표된 저작물이어도 같다. 사회 일반의 신뢰가 손상되지 않는 특별한 사정이 드러나
  있으면 서지 않는다(2016도16031, 2018도144). 고의·공모는 말하지 않는다. -/
  | listed : w.nonAuthorListedAsAuthor → w.publishedAsBook → w.publicTrustUnharmed ≠ some true →
      FalseAttributionPublication w

/-- 공유사이트에 올린 사람(정범)의 공중송신권 침해가 링크할 때 아직 끝나지 않았다. -/
inductive PrincipalInfringementOngoing (w : World) : Prop
  /-- [법리 upload_ongoing] 허락 없이 저작물을 올려 공중이 접근할 수 있게 하면 공중송신권 침해이고(제2조 제7호·제10호, 제18조),
  게시를 철회하지 않으면 그 범죄행위는 끝나지 않는다(2017도19025 s75·s76, 2021도10903). 링크를 통해 그 저작물에 접근할 수
  있었다는 것은 게시가 철회되지 않았다는 말이다. -/
  | stillPosted : w.othersUploadedWithoutLicense → w.linkGaveEasyAccess → PrincipalInfringementOngoing w

inductive AidingByLink (w : World) : Prop
  /-- [법리 link_aiding] 정범의 침해를 충분히 알면서 침해 게시물 링크를 영리적·계속적으로 게시해 공중이 쉽게 접근할 수 있게 하면
  공중송신권 침해의 방조다(2017도19025 전원합의체, 2016도8040, 2021도10903). -/
  | commercialLinking : PrincipalInfringementOngoing w → w.knewInfringementWhileLinking →
      w.postedInfringingLinksForProfit → w.linkGaveEasyAccess → AidingByLink w

/-- 설계계약이 해소되어도 건축주에게 설계도서 이용권이 남는 경우(99마7466). 다섯 요건이 모두 필요하다. -/
inductive LicenseRetained (w : World) : Prop
  | buildingDesign : w.designsDelivered → w.designFeeLargelyPaid → w.constructionAdvanced →
      w.stoppingCausesGreatLoss → w.completedPartBenefitsOwner → LicenseRetained w

/-- 배포권이 소진되지 않은 경우. 외국에서 거래에 제공되지 않고 곧바로 수입되었고, 판 사람의 허락 범위가 외국에 한정된다
    (저작권법 제20조 단서, 2020도17863). -/
inductive NotExhausted (w : World) : Prop
  | beyondTerritory : w.sellerLicensedOnlyAbroad → w.soldIntoKoreaDirectly → NotExhausted w

/-- 공표 동의를 철회할 수 없는 경우. [법리 publish_consent_irrevocable] 미공표 저작물의 저작재산권을 양도하면 공표에 동의한 것으로
추정되고(저작권법 제11조 제2항), 동의한 것으로 추정되는 이상 철회할 수 없다(99마7466). -/
inductive ConsentNotRevocable (w : World) : Prop
  | assignedUnpublished : w.rightsAssignedBeforePublication → ConsentNotRevocable w

/-! ## 죄수, 옛 음반의 권리, 디지털화한 음반 (2027-01 추가) -/

/-- 저작재산권 침해(방조)의 전부가 하나의 포괄일죄로 되지는 않는다. 상상적 경합 여부와 개별 저작물 안의 죄수는 말하지 않는다. -/
inductive NotSingleOffense (w : World) : Prop
  /-- [법리 offense_per_work] 저작재산권 침해는 저작물별로 침해되는 법익이 달라 각각의 저작물에 대한 침해가 별개의 죄다. 상습으로 제136조 제1항의
  죄를 범한 것을 가중처벌하는 규정이 없어(제140조 단서 제1호는 고소 요건만 말한다) 상습성이 있어도 같다
  (2011도1957 s12~s15, 2011도12131 s7~s11). 포괄일죄가 될 수 있는 것은 단일한 범의로 **동일한** 저작물을 반복해 침해한
  경우뿐이므로(2011도1957 s16) 서로 다른 저작물일 때만 선다. -/
  | differentWorks : w.infringedWorksDiffer → NotSingleOffense w

/-- 1957년 저작권법 아래에서 저작물이던 음반의 저작권이 날짜 `t`에 존속한다. -/
inductive OldRecordSubsists (w : World) (t : Date) : Prop
  /-- 1987. 7. 1. 전에 공표된 저작물은 종전의 보호기간이 더 길면 그에 따르고(법률 제3916호 부칙 제3조), 1957년 저작권법의 기간은
  저작자의 생존간과 사후 30년(제30조 제1항), 사망한 다음 해부터 센다(제39조). 저작자가 `y`년이나 그 뒤에 사망했으면 적어도
  `y + 30`년 말까지 존속한다. -/
  | lifePlus30 (y : Nat) : w.plannerIsRecordAuthor → w.recordPlannerDiedInOrAfter = some y → t ≤ (y + 30) * 10000 + 1231 →
      OldRecordSubsists w t

/-- 그 음반의 저작권자에게 날짜 `t`의 전송에 대한 전송권이 있다. -/
inductive OldRecordTransmissionRight (w : World) (t : Date) : Prop
  /-- 1987. 7. 1. 전에 공표된 음반은 종전의 규정에 따라 저작물이다(1957년 저작권법 제2조, 법률 제3916호 부칙 제2조
  제2항 제1호). [법리 old_work_transmission] 법률 제6134호(2000. 7. 1. 시행) 제18조의2는 저작자에게 '그 저작물'의 전송권을
  주었고 소급효를 제한하는 규정이 없으므로, 음반의 성격상 전송권이 인정될 여지가 없는 특별한 사정이 없으면 그 음반에도
  전송권이 인정된다(2013다56167 s36. 실연에 관해 2022도2827). -/
  | before1987 (d : Date) : w.recordReleasedBefore = some d → d ≤ 19870701 → OldRecordSubsists w t → 20000701 ≤ t →
      ¬ w.transmissionUnsuitable → OldRecordTransmissionRight w t

/-- 판매용 음반의 저작권자에게 대여권이 없다. -/
inductive NoRentalRight (w : World) : Prop
  /-- 판매용 음반의 대여권은 법률 제4717호(1994. 7. 1. 시행) 제43조 제2항이 신설했고, 부칙 제2항은 시행 전에 발행된 저작물이
  수록된 판매용 음반의 대여를 종전의 규정(대여권 없음)에 따르게 한다. 이 부칙은 전부개정 뒤에도 적용된다(법률 제8101호
  부칙 제2조 제3항). -/
  | releasedBefore1994 (d : Date) : w.recordSoldCommercially → w.recordReleasedBefore = some d → d ≤ 19940701 →
      NoRentalRight w

/-- 원래의 음반과 별개인 2차적저작물이 아니다. -/
inductive NotNewDerivativeRecord (w : World) : Prop
  /-- [법리 digitized_record] 아날로그 음반을 디지털 샘플링으로 디지털화한 것이 2차적저작물이 되려면, 부호화하면서 잡음을 제거하는 등으로 실제
  연주에 가깝게 한 정도로는 부족하고 재구성하거나 새로운 내용을 첨삭하는 등 독자적인 표현을 부가해야 한다(2003다41555 s9).
  작업이 소리를 깨끗하게 한 것에 그치고 연주 내용은 바꾸지 않은 경우에만 선다. -/
  | digitizedOnly : w.digitizedFromAnalog → w.digitizingOnlyCleanedSound → NotNewDerivativeRecord w

/-! ## 결론 -/

/-- 행위 `a`에 의한 침해의 본문 요건: 보호 대상, 그 행위에 대한 권리, 그 행위, 무권한. -/
def Infringes (w : World) (a : Act) : Prop := Protected w ∧ HasRight w a ∧ Uses w a ∧ Unpermitted w a

/-- 형사 사건의 침해행위(범의·고소 요건은 말하지 않는다). `Infringes`와 같다. 약한 목표. -/
def UnlawfulAct (w : World) (a : Act) : Prop := Infringes w a

/-- 간접정범. 공연을 직접 하지 않았지만 공연권 침해의 정범으로 책임진다. 고의·공모는 말하지 않는다. -/
inductive IndirectPrincipal (w : World) : Prop
  /-- 죄의 성립요소인 사실을 알지 못한 행위는 벌하지 않고(형법 제13조), 처벌되지 않는 사람을 교사·방조해 범죄행위의 결과를
  발생하게 한 사람은 간접정범이다([법리 indirect_principal] 형법 제34조 제1항). 무력화 장치를 공급해, 그 사정을 모르는 영업자가
  허락 없는 공연을 하게 한 경우다(2015도3352 s24). -/
  | unawarePerformers : Infringes w .performance → w.suppliedCircumventionDevice → w.performersUnawareOfDevice →
      IndirectPrincipal w

/-- 행위 `a`가 **직접** 침해가 아니라고 볼 적극적 근거(방조 책임은 말하지 않는다). 대상·권리에 관한 근거는 행위를 가리지 않는다. -/
inductive NotInfringes (w : World) : Act → Prop
  /-- [법리 uncreative_part] 창작성이 없는 표현 부분에는 복제권 등의 효력이 미치지 않는다(2010다70520, 2013다14828). -/
  | noWork {a} : Unprotected w → NotInfringes w a
  | noRight {a} : NoRight w → NotInfringes w a
  | noReproduction : NoReproduction w → NotInfringes w .reproduction
  | notSimilar {a} : NotSimilar w → NotInfringes w a
  | noUse {a} : NoUse w a → NotInfringes w a
  /-- 직접 이용도 없고 방조의 전제인 삭제·차단의무도 없다. -/
  | noUseNoDuty {a} : NoUse w a → NoTakedownDuty w → NotInfringes w a
  /-- [법리 joint_author_use] 공동저작자가 합의 없이 공동저작물을 이용해도 행사방법 위반일 뿐 저작재산권 침해가 아니다
  (2012도16066, 구 저작권법 제48조 제1항). -/
  | jointAuthor {a} : JointAuthors w → NotInfringes w a
  /-- 외국인 실연자의 국적국에서 보호기간이 만료되면 국내 보호를 인정하지 않는다(저작권법 제64조 제2항,
  법률 제11110호 부칙 제1조 단서에 따라 2013. 8. 1. 시행). -/
  | expiredAbroad {a} (d : Date) : w.protectionExpiredInPerformerCountry → w.actDate = some d → 20130801 ≤ d →
      NotInfringes w a

/-- 복제권 침해가 아니다. 복제에 관한 법리만 둔다. 같은 저작물의 공연·전송 같은 다른 이용은 말하지 않는다. -/
inductive ReproductionRightNotInfringed (w : World) : Prop
  /-- [법리 terms_breach] 허락받아 복제한 사람이 사용 방법·조건을 어긴 것은 채무불이행일 뿐 복제권 침해가 아니다(2015다1017, 제46조 제2항). -/
  | termsBreachOnly : w.copyMadeWithHolderPermission → w.usedBeyondUseTerms → ReproductionRightNotInfringed w
  /-- [법리 temporary_copy] 실행에 불가피하게 따르고 독립한 경제적 가치가 없는 일시적 복제는 침해가 아니다. 이용 자체가
  침해이면 그렇지 않다(2015다1017, 2016다20916, 제35조의2). -/
  | temporaryCopy : w.ramCopyInNormalRun → ¬ w.ramCopyHasOwnEconomicValue → w.copyMadeWithHolderPermission →
      ReproductionRightNotInfringed w

/-- 편집저작물 작성권 침해가 아니다(권리가 넘어가지 않았다). -/
inductive CompilationRightNotInfringed (w : World) : Prop
  /-- 저작재산권 전부를 양도해도 특약이 없으면 2차적저작물·편집저작물 작성권(구법 제21조)은 넘어가지 않은 것으로 추정한다
  (구법 제41조 제2항). 넘겨받은 사람은 특약이 인정되지 않으면 그 권리를 가진 자(구법 제91조 제1항)가 아니어서 침해를 주장할 수
  없다. 법률 제8101호(2007. 6. 29. 시행) 뒤의 제45조 제2항에는 '편집저작물'이 없으므로 구법 사건에만 쓴다. -/
  | notTransferred : w.claimsCompilationRight → w.economicRightsAssigned → ¬ w.compilationRightTransferred →
      w.lawBefore8101 → CompilationRightNotInfringed w

/-- 권리를 침해자에게 주장할 수 있다. -/
inductive CanAssert (w : World) (a : Act) : Prop
  /-- [법리 registration_third] 저작재산권 침해자는 양도등록 흠결을 주장할 정당한 이익이 있는 제3자가 아니다
  (구법 제52조, 2002도4849·2004다10756). -/
  | againstInfringer : Infringes w a → CanAssert w a

end VJK.Copyright.Ledger
