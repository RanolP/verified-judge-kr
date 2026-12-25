# 독립 검토: copyright 이용 종류 한정 (2026-12-25)

검토 대상: `6399877d`, `fed3c504`(끝 `d03fe0a5`), 덧붙여 `53fef9d4`. 검토자는 규칙을 옮긴 작업과 다른 작업이다. 판정은 에이전트의 것이고 사람 검토 전이다. copyright 규칙·대장·증명은 바꾸지 않았고, merge하지 않고 `git show`·`git diff`로 읽었다. 아래 줄 번호와 `sNN`은 해당 커밋의 파일 기준이다.

판정 뜻: **맞음** = 근거를 조문·판결 문장에서 확인. **틀림** = 근거가 없거나 반례가 컴파일됨. **확인 못 함**.

## 1. 다섯 규칙의 한정 근거 (`VerifiedJudgeKr/Copyright/Rules.lean`, d03fe0a5)

| 규칙 (줄) | 한정 | 판정 | 근거 |
|---|---|---|---|
| `termsBreachOnly` (750) | 복제권 | 맞음 | 2015다1017 s12(이용 허락은 개별 권리에 대한 것)·s14(사용 방법·조건 위반은 복제권 침해가 아니다)는 결론(s25)과 따로 된 일반 법리다. 저작권법 제46조 제2항(구 제42조 제2항)은 이용 전반의 조항이라 그것만으로는 한정 근거가 아니다 |
| `temporaryCopy` (753) | 복제권 | 맞음 | 제35조의2(제11110호, 2012. 3. 15.)는 '일시적으로 복제'만 허용한다. 제2조 제22호 |
| `notTransferred` (761) | 편집저작물 작성권 | 맞음 | 구 제41조 제2항(제3916호·제6134호·제6881호 판)이 '2차적 저작물 또는 편집저작물을 작성할 권리'를 말한다. 2006다21002 s19. 2차적저작물 쪽은 담지 않아 조문보다 좁다 |
| `beyondCount` (509) | 복제 | 맞음 | 2015다1017 s12(개별 권리별 허락), 제46조 제2항. 복제 수 초과는 복제의 문제다 |
| `beyondCount` | 그중 **일시적** 복제만 | **틀림**(뒷받침 없음) | 제46조 제2항은 영구·일시를 가리지 않고 제2조 제22호는 둘 다 복제다. 일시적으로 좁힌 근거는 2016다20916의 사안과 결론(s38 '일시적 복제권')뿐이다. 잘못 서는 결론은 없고 좁다 |
| `phonogramProducer` (446) | 공연·방송 제외 | 맞음 | 2007. 6. 29. 시행 제78~81조는 복제·배포·대여·전송권, 제82·83조는 보상금 청구권이다. 구 제67조는 복제·배포권 |
| `phonogramProducer` | 내려받기·복제·배포만 | 맞음(좁음) | 내려받기는 복제(제2조 제22호). 전송(제81조)·대여(제80조)는 조문이 권리를 주는데도 뺐다. 전송은 주석이 시행일 조건 때문이라고 밝힌다. 음반제작자의 전송권은 제7233호(2005. 1. 17.)부터다(후속 확인 2) |

## 2. 번짐과 잃은 결론

| 항목 | 판정 | 근거 |
|---|---|---|
| 복제 법리·작성권 법리가 `NotInfringes`(이용 전부)로 번지는가 | 맞음(닫힘) | 술어가 갈렸다. `docs/copyright/use_kind_reproductions.lean` 6정리가 컴파일된다 |
| 복제권 안에서 번지는가 | **틀림**(남음) | 약관 위반 복제 전제와 초과 복제 전제가 함께 있으면 `ReproductionRightNotInfringed ∧ Infringes`가 선다(반례 2-a). 술어가 어느 복제인지 말하지 않는다 |
| `phonogramProducer`가 공연 침해로 번지는가 | **틀림**(남음) | 내려받기 사실이 하나 있으면 매장 재생을 `Uses`로 잡아 `Infringes`가 선다(반례 2-c). 조건이 세계 단위라는 점은 `rules_notes.md`가 밝힌다 |
| (기존 문제) 일시적 복제의 경제적 가치 | 확인: 모순 가능 | `ramCopyHasOwnEconomicValue`와 `ramCopyHasIndependentValueHere`가 따로라 비침해와 침해가 함께 선다(2-b). 이번 고침이 만든 것은 아니다 |
| 좁혀서 잃은 **증명** | 맞음(0건) | 규칙을 쓰는 사건 4개가 d03fe0a5에서 컴파일된다. 2015다1017의 법원 결론은 '복제권'(s25)·'일시적 복제권'(s37), 2006다21002는 '편집저작물 작성권'(s19)이라 새 술어가 결론과 맞다 |
| 좁혀서 못 서게 된 맞는 결론(사건 없음) | 있음 | 음반제작자의 전송, 일시적이 아닌 초과 복제(2-d) |

## 3. 증명별 전제

| 증명 | 전제 | 판정 | 비고 |
|---|---|---|---|
| 2015다1017-1 | `usedBeyondUseTerms` s24(사실), `copyMadeWithHolderPermission` s25(평가) | 맞음 | s24 인용 '업무용으로 사용하였다'가 조건 위반인 것은 s17·s22·s23과 함께 읽어야 한다. s25 구절은 결론과 같은 문장이지만 결론은 아니다 |
| 2015다1017-2 | `ramCopyInNormalRun` s34, `¬ HasOwnEconomicValue` s34(평가), 허락 s35(평가) | 맞음 | 당사자 주장·결론 문장 아님 |
| 2006다21002-4 | `claimsCompilationRight` s19 | **틀림**(형식) | 당사자 주장의 종류이고 결론 문장(s19 '…침해당하였음을 이유로 … 구할 수는 없다') 안의 구절이다. 실체 사실로 쓰이지 않고 어느 권리인지를 정할 뿐이다. 이번에 새로 더한 전제는 아니다 |
| 2006다21002-4 | `¬ compilationRightTransferred` s19 | 맞음 | '인정할 만한 자료가 없으므로'지만 구 제41조 제2항이 미양도를 추정한다 |
| 2016다20916-1 | `ramCopyMadeByRunning` s25(새로 `beyondCount`에 씀), `copiesExceed…` s26, `licenseSilentOnExcess` s29, 평가 s37, 권리·저작물 s19 | 맞음 | 원문 49~53행 '다음과 같은 사실을 알 수 있다' 아래. s26은 '만일 …하게 되면 …복제되게 된다'는 프로그램의 작동 설명이지 초과가 실제로 일어난 일의 인정은 아니다 |
| 2020다244672-1(부분) | `claimantProducedRecording` s10, `downloadedRecording` s14(새로 씀) | 맞음 | s9 '알 수 있다' 아래 사실. s10은 '이 사건 각 음반', s14는 'MR파일'이고 둘을 잇는 것은 s16의 판단이다(전제에 없음, 부분 증명) |

## 4. 이용 종류·날짜가 `none`일 때

| 항목 | 판정 | 근거 |
|---|---|---|
| 이용 종류 전제가 비어 있을 때 부정이 서는가 | 맞음(서지 않음) | 두 비침해 술어와 `HasRight`가 `World.base`에서 거짓(반례 파일 끝). 증명에 `¬ Infringes`류 목표는 없다 |
| 날짜 `none`에서 부정이 거꾸로 서는가 | 맞음(긍정 전제가 있어야 섬) | 새 조건은 날짜를 읽지 않는다 |
| 날짜 조건이 없는 것 | **틀림**(기존) | `notTransferred`는 제8101호(2007. 6. 29.) 뒤 편집저작물이 조문에서 빠졌는데도 선다. `rules_notes.md`가 적고 있다. `temporaryCopy`의 2012. 3. 15. 전 적용은 후속 확인 1 |

## 53fef9d4 검토

| 항목 | 판정 | 근거 |
|---|---|---|
| `circumvented`를 공연에 한정한 근거 | 맞음 | 2015도3352 s19는 '공연행위에 대하여 허락'이 인증을 전제로 한다고 본다. 구 제46조 제2항·제17조. s11은 개별 권리별로 판단한다(보호조치 분류 맥락) |
| 일반 법리를 공연**만**으로 좁힌 것 | **틀림**(좁음) | 제46조 제2항은 이용 종류를 가리지 않는다. 보호조치를 전제로 한 복제 허락을 무력화한 경우가 서지 않는다(반례 A) |
| 공연 가운데 `karaokeRoomPlayed`·`playedMusicInStore`만 | **틀림**(좁음) | 영업장 상영(`Uses.shopScreening`)도 재생 공연인데 빠진다(반례 B). '곡'에 한정한 것은 `usedCircumventionDevice`의 정의와 맞다 |
| 증명 2015도3352-2 | 맞음 | 새로 쓰는 전제 `karaokeRoomPlayed`(s23)는 '실제로 공연행위를 한 사람은 … 영업주들'이라는 법원의 판단 문장이다. 당사자 주장도 결론(s26)도 아니다. 컴파일됨 |
| `retainedLicense` 삭제 이유 | 맞음 | 설계도서에 따른 시공은 복제의 하나(구 제2조 제14호, 현행 제22호)라 이용권 유보는 다른 이용의 비침해를 말하지 않는다 |
| 삭제로 못 서게 된 결론 | **틀림**(좁음) | 복제권 비침해로 옮기지 않아, 요건이 모두 있어도 `ReproductionRightNotInfringed`·`NotInfringes`가 서지 않는다(반례 C). `LicenseRetained`는 `rules.json`의 noInfringe 목표가 아니다. 99마7466-1은 요건 사실이 없어 미증명이었으므로 내려간 증명은 0건 |

## 컴파일 (임시 폴더, 전체 빌드 안 함)

```
d03fe0a5: Basic, Copyright/Rules, C2015Da1017, C2006Da21002, C2016Da20916, C2020Da244672, use_kind_reproductions, 아래 첫 파일 — 모두 exit 0
53fef9d4: Basic, Copyright/Rules, C2015Do3352, use_kind_extra_reproductions, 아래 둘째 파일 — 모두 exit 0
```

## 후속 확인 (53fef9d4)

결론이 법원과 어긋나거나 시기 때문에 틀렸다고 확인한 증명: **없음**(내려갈 수 0). 판결문에 행위일이 없는 것은 '확인 못 함'이다.

### 1. `temporaryCopy`·`temporaryRam`·`independentValue`의 시기
제35조의2와 제2조 제22호의 '일시적'은 둘 다 제11110호(2012. 3. 15. 시행)에서 들어왔고, 부칙 적용례에 제35조의2의 소급은 없다.

| 항목 | 판정 | 근거 |
|---|---|---|
| 규칙에 날짜 조건이 있는가 | 없음(확인) | 세 생성자 모두 `actDate`를 읽지 않는다 |
| 2015다1017-2 | 맞음(법원을 따름) | 유료버전은 2012. 2. 5.부터(s17), 뒤 버전은 2012. 8. 23.~2014. 1. 13.(s18)이다. 직원의 이용일은 적혀 있지 않아 3. 15. 전 이용이 섞일 수 있다. 판결은 시기를 나누지 않고 스스로 제35조의2를 적용했다. 그 전이라면 일시적 저장이 복제 정의에 명시되기 전이므로 비침해라는 결론은 바뀌지 않는다고 본다(추론) |
| 2016다20916-1 | 확인 못 함(시기) | 대법원 판결문에 계약·판매·실행 날짜가 없고, 원심(2014나27205) 원문은 원문 저장소에서 찾지 못했다. 판결은 스스로 제2조 제22호의 '일시적'과 제35조의2를 적용해 침해를 인정했고 증명은 그 결론과 같다 |

날짜 조건을 새로 넣으면 2016다20916-1은 행위일 전제가 없어 내려간다(1건).

### 2. 전송권의 시행일
저작자는 제6134호(2000. 7. 1.), 실연자·음반제작자는 제7233호(2005. 1. 17.)부터다.

| 증명 | 판정 | 근거 |
|---|---|---|
| 2002다66946-1 (`internetBroadcast`) | 맞음 | 판결이 스스로 2000. 1. 12. 개정 전 법의 '방송'을 적용했다 |
| 2005도7673-2 (`posted`) | 확인 못 함(시기) | 홈페이지 게시일이 대법원 판결문에 없다. 법원은 침해를 인정했고 게시는 복제이기도 하다 |
| 2006도4334-2 (`transmission`) | 맞음 | 판결이 스스로 구법의 '전송' 정의를 적용해 '공연·방송'이 아니라고 했다. 행위일 자체는 없다 |
| 2010다57497-1 (`toBuyers`) | 맞음(법원을 따름) | 판결이 스스로 전송권과 제2조 제32호를 적용했다. 행위일은 확인 못 함('특정 다수인' 정의는 2007. 6. 29.부터, L5) |
| 2016다271608-1 (`posted`) | 맞음 | 원심이 전송권 침해를 인정했고 대법원이 유지했다 |
| 음반제작자의 전송 | 해당 증명 없음 | `phonogramProducer`는 전송을 담지 않는다 |

규칙 수준에서는 `posted`·`toBuyers`·`transmission`에 날짜 조건이 없다. `period_reproductions.lean`의 L4·`counter_conclusions.lean`의 `time_transmission`이 1999년 게시에도 `.transmission`이 서는 것을 보인다(기존).

### 3. 편집저작물 비침해의 시기
**맞음**(틀린 증명 없음). `.notTransferred`를 쓰는 증명은 2006다21002-4 하나이고, 행위는 1997~2001년(s13)으로 2007. 6. 29. 전이다. 규칙에 날짜 조건이 없는 것은 §4 그대로다.

### 4. 음반제작자 내려받기 → 매장 재생 침해
**없음**. `.phonogramProducer`를 쓰는 증명은 2020다244672-1(부분) 하나이고 `HasRight ∧ Uses(.downloaded)`까지만 말한다. 매장 재생이나 `Infringes`를 말하지 않고, 복제권 침해를 본 판결(s18)과 맞는다. 2023다290386-1·2023다300443-1의 매장 재생은 `.managed`(신탁관리)로 서며 음반제작자 길이 아니다. 규칙 수준의 번짐(§2)은 그대로다.

### 5. 함께 갱신한 문서

| 문서 | 판정 | 근거 |
|---|---|---|
| `docs/copyright/counter_conclusions.lean` | 맞음 | 새 술어 이름과 `beyondCount` 인자 셋을 쓴다. exit 0, 출력 없음 |
| `docs/copyright/period_reproductions.lean` | 맞음 | `CompilationRightNotInfringed.notTransferred`로 갱신. exit 0, 출력 없음 |
| `docs/statute_version_copyright_ltx106.md` | **틀림**(이름만, 증명 0건) | 53fef9d4에서는 갱신되지 않은 상태다(영역 밖 수정을 `d03fe0a5`가 되돌림). L2 행과 2006다21002-4 행이 없어진 `NoRight.compilationNotTransferred`(L2는 결론도 `NotInfringes`)를 쓴다. `rules_notes.md`가 옛 상태라고 적었다. 고칠 방법: `CompilationRightNotInfringed.notTransferred`로 바꾼다 |

## 못 봄
- copyright의 나머지 사건 파일 컴파일(내려가는 증명 0건이라는 커밋의 주장 전체).
- `53fef9d4`가 적은 `NoUse` 계열의 '고치면 15건' 수, `rules_notes.md`의 '28건' 수.
- 2016다20916의 원심 원문, 2005도7673의 게시일, 2010다57497의 전송 시기.

## 사람이 정할 것
- `beyondCount`의 '일시적', `circumvented`의 '공연' 한정을 조문 범위로 넓힐지(종류별 술어로).
- 비침해 술어가 어느 복제·어느 이용인지 말하게 할지(2-a, 2-c).
- `claimsCompilationRight`처럼 주장의 종류를 인정사실 칸에 두는 것.

## 반례 (d03fe0a5)

```lean
import VerifiedJudgeKr.Copyright.Rules
namespace VJK.Copyright.Ledger

/- 2-a. 복제권 안에서의 번짐: 약관 위반 복제 + 같은 세계의 초과 일시적 복제(침해) -/
def a : World := { World.base with
  copyMadeWithHolderPermission := True, usedBeyondUseTerms := True, ramCopyMadeByRunning := True,
  copiesExceedLicensedMaximum := True, licenseSilentOnExcess := True, holderUndisputed := True, workUndisputed := True }
example : ReproductionRightNotInfringed a ∧ Infringes a :=
  ⟨.termsBreachOnly trivial trivial, .undisputed trivial, .undisputed trivial, .temporaryRam trivial,
    .beyondCount trivial trivial trivial⟩

/- 2-b. 일시적 복제의 경제적 가치를 두 필드가 따로 말한다 -/
def b : World := { a with ramCopyInNormalRun := True, ramCopyHasIndependentValueHere := True }
example : ReproductionRightNotInfringed b ∧ Infringes b ∧ TemporaryCopyExemptionInapplicable b :=
  ⟨.temporaryCopy trivial (by simp [b, a, World.base]) trivial,
    ⟨.undisputed trivial, .undisputed trivial, .temporaryRam trivial, .beyondCount trivial trivial trivial⟩,
    .independentValue trivial⟩

/- 2-c. 음반제작자: 내려받기 사실이 하나 있으면 매장 재생(공연)을 이용으로 잡아 침해가 선다 -/
def c : World := { World.base with
  claimantProducedRecording := True, downloadedRecording := True, playedMusicInStore := True,
  holderLicense := False, workUndisputed := True }
example : Infringes c :=
  ⟨.undisputed trivial, .phonogramProducer trivial (Or.inl trivial), .storeMusic trivial,
    .noLicense (by simp [c, World.base])⟩

/- 2-d. 좁혀서 잃는 것: 전송(제81조), 일시적이 아닌 초과 복제 -/
example : ¬ HasRight { World.base with claimantProducedRecording := True, postedOnline := True } := by
  intro h; cases h <;> simp_all [World.base]
example : ¬ Unpermitted { World.base with
    holderLicense := True, copiedAndDistributed := True, copiesExceedLicensedMaximum := True,
    licenseSilentOnExcess := True } := by
  intro h; cases h <;> simp_all [World.base]

/- 4. 날짜가 none이어도 긍정 전제가 있으면 부정이 선다(날짜 조건 없음) -/
example : CompilationRightNotInfringed { World.base with claimsCompilationRight := True } :=
  .notTransferred trivial (by simp [World.base])
example : ReproductionRightNotInfringed
    { World.base with copyMadeWithHolderPermission := True, usedBeyondUseTerms := True } :=
  .termsBreachOnly trivial trivial
/- 4. 이용 종류 전제가 모두 비면 부정도 권리·무허락도 서지 않는다 -/
example : ¬ ReproductionRightNotInfringed World.base := by intro h; cases h <;> simp_all [World.base]
example : ¬ CompilationRightNotInfringed World.base := by intro h; cases h; simp_all [World.base]
example : ¬ HasRight World.base := by intro h; cases h <;> simp_all [World.base]

end VJK.Copyright.Ledger
```

## 반례 (53fef9d4; A, B, C 순)

```lean
import VerifiedJudgeKr.Copyright.Rules
namespace VJK.Copyright.Ledger

/- circumvented: 좁혀서 서지 않는 것 (1) 복제 허락이 보호조치 인증을 전제로 한 경우 -/
example : ¬ Unpermitted { World.base with
    holderLicense := True, copiedAndDistributed := True,
    licensePremisedOnProtection := True, usedCircumventionDevice := True } := by
  intro h; cases h <;> simp_all [World.base]
/- (2) 영업장 상영(공연의 한 가지, `Uses.shopScreening`) -/
example : ¬ Unpermitted { World.base with
    holderLicense := True, playedToCustomersInShop := True,
    licensePremisedOnProtection := True, usedCircumventionDevice := True } := by
  intro h; cases h <;> simp_all [World.base]

/- retainedLicense 삭제: 이용권 유보 요건이 다 있어도 복제권 비침해는 더는 서지 않는다 -/
def r : World := { World.base with
  designsDelivered := True, designFeeLargelyPaid := True, constructionAdvanced := True,
  stoppingCausesGreatLoss := True, completedPartBenefitsOwner := True }
example : LicenseRetained r := .buildingDesign trivial trivial trivial trivial trivial
example : ¬ ReproductionRightNotInfringed r := by intro h; cases h <;> simp_all [r, World.base]
example : ¬ NotInfringes r := by
  intro h
  cases h with
  | noWork h => cases h <;> simp_all [r, World.base]
  | noRight h => cases h <;> simp_all [r, World.base]
  | noReproduction h => cases h
  | notSimilar h => cases h <;> simp_all [r, World.base]
  | noUse h => cases h <;> simp_all [r, World.base]
  | noUseNoDuty h _ => cases h <;> simp_all [r, World.base]
  | jointAuthor h => cases h; simp_all [r, World.base]
  | expiredAbroad d h _ _ => simp_all [r, World.base]

end VJK.Copyright.Ledger
```
