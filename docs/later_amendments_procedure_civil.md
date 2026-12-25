# 마지막 시기 경계 뒤의 개정·삭제: 국세기본법·절차·지방세·민형사 영역

비교 기준 커밋 64133463a39b93e976ec5a55a6472b58738c4fd2. 읽기와 저장소 밖 임시 파일 컴파일만 했다. 규칙·대장·다른 문서는
고치지 않았다. 법령 판과 부칙은 LEGALIZE_KR(읽기 전용)에서, 조문 판 목록은 `data/statutes/*/index.tsv`에서 읽었다.
에이전트 검토이며 사람 검토 전이다.

## 요약

**지금 있는 사건의 증명·부분 증명 가운데 아래 틀림에 걸리는 것은 찾지 못했다** (확인 방법은 각 절의 "사건").

"틀림"은 그 시기의 사실을 넣으면 법과 반대인 결론이 컴파일되는 것이다. 몇 건은 법이 결론을 뒤집는 사실(소명안내, 형의 확정 등)을
`World`에 적을 칸이 없어서 생긴다.

| # | 영역 | 규칙 | 놓친 개정 (시행일) | 법과 반대로 서는 결론 |
|---|---|---|---|---|
| T1 | wage36 | `ListedException` | 근로기준법 제20520호(2025-10-23), 퇴직급여법 제21135호(2025-11-11) 명단 공개 사업주 단서 | 반의사불벌이 아닌데 `Barred`·`Exempt` |
| T2 | dui44 | `RepeatSubject` | 도로교통법 제19158호(2023-04-04) 10년 내 재범 가중 | 가중 대상인데 `¬ Repeat` (고침: 2023-04-04 이후 미정) |
| T3 | nts22 | `claimDeadline` | 국세기본법 제12848호(2015-01-01) 경정청구기간 5년 | 청구할 수 있는데 `OriginalClosed` |
| T4 | nts47 | `NoReturnBreach`, `PriorGiftOmitted` | 상속세및증여세법 제9269호(2009-01-01) 신고기한 "속하는 달의 말일부터" | 기한 안인데 무신고·`Lawful`, 미달신고 |
| T5 | nts47 | `NoFilingAmount` (시기 조건 없음) | 현행 국세기본법 제47조의2(100분의 20) | 2020년 무신고에 100분의 10 |
| T6 | nts81 | `NoticeDefect` | 국세기본법 제16097호(2019-01-01) 감사원 시정요구·소명안내 제외 | 통지 의무가 없는데 `NoticeDefect` |

## 영역별

| 영역 (규칙 파일) | 마지막 경계 | 뒤의 개정 | 판정 |
|---|---|---|---|
| tort766 (`Civil/TortLimitation`) | 2020-10-20 (민법 제766조③) | 민법 제766조는 제17503호가 마지막, 제166·168조는 1960년 판 그대로 | 맞음 |
| nts39 (`NTS/SecondaryLiability`) | 2025-01-01 (제39조 제3호, 제20611호) | 제20774호(2025-03-14)는 제3호 단서의 한도. 제20611호의 손익분배비율 단서는 규칙에 없음(제3호 본문만) | 의심 (S5) |
| lease3 (`Civil/Lease`) | 2023-02-21 (시행령 제33254호) | 시행령 제10·11조, 법 제8조(2009 뒤)에 바뀐 것 없음. 법 제3조·제3조의2의 뒤 개정(제12043·12989·14242호)은 문언을 대조하지 않음 | 맞음 (제8조·시행령) |
| metro13 (`LocalTax/Metro`) | 2011-01-01 (법 전부개정) | 법 제13조①② 의 뒤 개정(제17473·17651호 등)에서 반대 결론이 되는 것을 찾지 못함. 시행령 제26조 업종 추가는 평가 전제(`exemptIndustry`)로 받음. 시행령 제27조는 확인 못 함 | 맞음 (법 제13조) |
| nts26 (`NTS/Limitation`) | 2019-01-01 (제16097호), 2027-01-01 (제22143호) | 제26조의2에 특례가 더해짐(③ 이월결손금등, ⑤·⑥의 새 사유). 파일 머리에 담지 않는다고 적힘 | 의심 (S4) |
| dui44 (`Crim/DrunkDriving`) | 2023-04-04 (`Era17371` 끝) | 제19158호 재범 10년, 제20544호(2025-06-04) 측정방해 신설(규칙이 결론을 내지 않음) | 틀림 (T2) |
| nts55 (`NTS/Appeal`) | 2021-01-01 | 제61조②(제19189호, 2023-01-01) 재조사 결정 뒤 청구기간의 새 기산 | 의심 (S3) |
| traffic3 (`Crim/TrafficAccident`) | 2025-06-04 (특례법 제20634호) | 특례법 제3조에 그 뒤 바뀐 것 없음 | 맞음 |
| wage36 (`Labor/WageSettlement`) | 2026-10-08 (제21533호) | 단서의 실제 시작은 2025-10-23·2025-11-11 | 틀림 (T1) |
| nts45 (`NTS/Refund`) | 2025-01-01 | 경정청구 5년은 `limit2000`이 반영. 제45조의2의 다른 뒤 개정은 항목별로 대조하지 않음 | 맞음 (기간) |
| nts15 (`NTS/GoodFaith`) | 시기 조건 없음 | 제15·18조는 표현 정비 | 맞음 |
| nts48 (`NTS/Penalty`) | 시기 조건 없음 | 정당한 사유는 평가 전제. 뒤 개정에서 반대 결론을 찾지 못함 | 맞음 (제48조① 사유) |
| nts14 (`NTS/Substance`) | 시기 조건 없음 | 제14조는 제17339호(2020) 표현 정비 | 맞음 |
| nts47 (`NTS/PenaltyKind`) | 시기 조건 없음(일부 1977) | 신고기한, 무신고가산세율 | 틀림 (T4, T5) |
| nts22 (`NTS/Correction`) | 2005-07-13 | 경정청구 5년 | 틀림 (T3) |
| nts81 (`NTS/Audit`) | 2015-02-03 (통지 하한) | 제81조의4② 예외 사유는 규칙에 모두 있음. 제81조의15① 제외 사유가 빠짐 | 틀림 (T6) |
| adm19 (`Admin/TaxAction`) | 2002-12-18, 2000-01-01 | 행정소송법 제1·2·18~20조는 2002년 뒤 그대로. `Barred`는 행위 종류만 보고 기간·전치를 보지 않음 | 맞음 |
| lux13 (`LocalTax/Luxury`) | 2023-03-14 (별장 삭제) | 시행령 제28조④(2020-12-31 뒤 개정 표기 없음)·⑥ 3억 원이 규칙과 같음. 골프장 승계취득 문언(제21308호)·시행령 제28조⑤·법 제16조는 대조하지 않음 | 맞음 (주택·선박·별장) |
| prop107 (`LocalTax/PropertyTaxpayer`) | 2021-01-01 (제17769호) | 제107조②8호 파산재단(제18655호, 2022-01-01) 추가 | 의심 (S2) |
| ltx106 (`LocalTax/PropertyClass`) | 2010-06-01 (비율 2%) | 법 제106조③ 단서·시행령 제105조의2(2022-01-01) 공부상 현황 부과 | 의심 (S1) |
| defamation (`Crim/Defamation`) | 2001-07-01 | 정통망법 제70조 제21305호(2026-07-07)는 ② 벌금액과 ④ 몰수, 요건 그대로. 형법 제307~311조의 구성요건 그대로 | 맞음 |

## 틀림

### T1. wage36: 명단 공개 체불사업주 단서가 1년 가까이 늦게 시작한다
- 근거: 근로기준법 제20520호(2024-10-22 공포, 2025-10-23 시행) 제109조② 단서, **부칙 제8조**(시행 이후 발생한 위반행위부터).
  제21533호(2026-10-08)는 이를 제107조②로 옮긴 것이다. 퇴직급여법 제21135호(2025-11-11 시행) 제44조 단서, **부칙 제2조**(같은 적용례).
- 규칙: `.lsa`는 `AccruedOnOrAfter w 20261008`, `.rba`는 `20260917`.
- 반례(`c5`): 2025-11-01 퇴직(근로기준법), 2025-12-01 퇴직(퇴직급여법), 명단 공개, 처벌불원 → `Barred`.
- 사건: wage36 대장에 `listed = some true`인 전제가 없고 `endDate`는 2021-05-28이 가장 늦다. 영향 없음.
- `docs/wage36/rules.json`에는 제20520호 판이 목록에 있으나 단서의 시작으로 쓰이지 않았다.

### T2. dui44: 2023-04-04 뒤의 재범
- 고침(2026-12-25): `RepeatSubject`의 16037·17371 갈래에 `Since19158 ∧ TenYearPrior`(`opaque`)를 넣어 2023-04-04 이후를 미정으로 두었다. 아래 설명은 고치기 전 상태다.
- 근거: 도로교통법 제19158호 제148조의2①, **부칙 제1조 단서**(①②항은 공포 3개월 뒤)·**제2조**(시행 전 확정 전과에도 적용).
- 규칙: `Era17371`이 `d < 20230404`에서 끝나고 뒤의 갈래가 없다. 주석에 "다루지 않는다"고 적혀 있지만 `¬ Repeat`는 증명된다.
  새 요건(벌금 이상 형 확정일부터 10년 내)을 적을 칸도 없다.
- 반례(`c1`): 2024-01-01, 0.1%, 음주운전 전력 1회 → `DrunkDriving ∧ ¬ Repeat`. 법은 그 전력이 10년 내 확정된 벌금 이상이면 가중한다.
- 사건: 2023-04-04 뒤 행위는 2024도11906-1(`¬ DrunkDriving`), 2025도8137-1(`DrunkDriving`)뿐이고 재범 결론이 없다. 영향 없음.

### T3. nts22: 경정청구기간 3년에서 멈춘다
- 근거: 국세기본법 제12848호(2015-01-01) 제45조의2① "5년 이내", **부칙 제7조①②**(시행 전에 3년이 지난 분만 종전).
- 규칙: `claimDeadline f`는 2005-07-13 뒤로 항상 3년. 같은 저장소의 `NTS/Refund`(`limit2000`)는 5년을 반영한다.
- 반례(`c2`): 신고기한 2013-05-31, 2017-06-01 증액경정 → `OriginalClosed`. 청구기간은 2018-05-31까지다.
- 사건: `filingDeadline` 전제는 2003-03-31·2005-03-31(2011두4855)뿐이다. 영향 없음.

### T4. nts47: 증여세 신고기한
- 근거: 상속세및증여세법 제9269호(2009-01-01) 제68조① "증여받은 날이 속하는 달의 말일부터 3월", **부칙 제2조**(시행 뒤 증여분부터).
  제13557호 뒤에도 "말일부터 3개월"이다.
- 규칙: `addMonths g 3 < f`(무신고), `addMonths p 3 < r`(합의해제가 신고기한 뒤).
- 반례(`c4`): 2020-01-05 증여, 2020-04-20 신고 → `NoReturnBreach ∧ Lawful`. `c6`: 2019-01-05 증여를 2019-04-20 합의해제 → `Imposable`(미달신고).
- 사건: `NoReturnBreach` 관련 `giftOn` 전제는 2007-12-29가 가장 늦다. 영향 없음.

### T5. nts47: `NoFilingAmount`에 끝이 없다
- 근거: 규칙은 구 소득세법 제121조①(제4281호 판). 현행 국세기본법 제47조의2①2호는 100분의 20이다.
  10%가 언제 끝났는지(1995년 전부개정 등)는 확인 못 함.
- 반례(`c4`의 `counter10`): 2020년 증여 사실을 둔 무신고 세계에서 산출세액의 10% 금액이 증명된다.
- 사건: 95누14602-2(1997년 선고) 하나가 이 술어를 쓴다. 판결이 "소득세법(1994. 12. 22. 법률 제4803호로 전부 개정되기 전의 것)"을 적용한 사건이다. 영향 없음.

### T6. nts81: 과세예고통지 제외 사유
- 정정(2026-12-25): 이 제외는 2019-01-01이 아니라 2017-02-07부터다(국세기본법 시행령 제63조의14 제2항 제3호 단서, 대통령령 제27833호, 부칙 제1조 공포일 시행). 아래 2019-01-01은 법률로 옮긴 날이다. 규칙은 2017-02-07부터 이 사유를 미정으로 두게 고쳤다.
- 근거: 국세기본법 제16097호(2019-01-01)부터 제81조의15①(100만 원 이상)은 감사원 시정요구에 따른 처분에서 시정요구 전에 소명안내를
  받은 경우를 제외한다. 제20611호(2025-01-01)는 기한후신고와 같은 과세표준의 고지도 제외한다(**부칙 제9조**: 시행 뒤 납부고지부터).
- 규칙: `NoticeExcuse .auditBoardDirective = False`(2015두52326의 옛 법 법리). 기한후신고 사유는 없다.
- 반례(`c3`): 2022-03-01 처분, 500만 원, 감사원 지시 사정을 다툼 → `NoticeDefect`. 소명안내를 받았으면 통지 의무가 없다.
- 사건: 2019년 뒤 `NoticeDefect` 증명은 2023두41659-1(처분 2019-05-21, 다툰 사유 `.limitation`)이다. 감사원 지시 사건이 아니다. 영향 없음.

## 의심 (컴파일로 확인하지 않음)

- **S1 ltx106**: 2022-01-01부터 허가 없이 이용해 세 부담이 낮아지면 공부상 현황으로 과세한다(법 제106조③, 시행령 제105조의2).
  `SepFarm` 등은 사실상 현황만 본다. 구 시행령 제194조의15의 분리과세 항목이 뒤에 삭제·축소됐는지는 확인 못 함.
- **S2 prop107**: 2022-01-01부터 파산재단 재산은 공부상 소유자가 납세의무자다. 규칙에 그 갈래와 사실 칸이 없다.
- **S3 nts55**: 2023-01-01부터 이의신청 재조사 결정 뒤 처분 결과 통지가 없으면 처분기간 만료일부터 90일이다(제61조②2호).
- **S4 nts26**: `Expired`는 제1항 기간만 말한다. 제26조의2③(이월결손금등을 공제하면 그 신고기한부터 1년) 등 특례에 해당하는
  사실에서도 `Expired`가 선다. 파일 머리가 담지 않는다고 적은 범위다.
- **S5 nts39**: 2025-01-01부터 영농·영어조합법인은 손익분배비율이 출자비율과 다르면 손익분배비율로 과점조합원을 정한다(제39조 제3호 단서).
  규칙은 출자액 기준 본문만 있다.

의심 항목의 사건: 각 대장의 날짜 전제(`YYYYMMDD`)를 훑었다. ltx106에서 2022-01-01 뒤 과세기준일은 2026두30417-2
(2022-06-01, `¬ PermittedConstruction`)이고 S1의 현황 부과 갈래가 아니다. prop107(가장 늦게 2021-06-01),
nts55(2020-07-29), nts39(2023-07-31), nts26(2021-09-06)의 날짜는 S2~S5의 시행일 전이다. 날짜 전제가 없는 사건은 따지지 않았다.

## 못 본 것

- 건너뛴 영역은 없다. 다만 영역마다 위 표에 적은 조문을 대조한 것이고, 규칙의 모든 인용 조문을 대조하지는 않았다.
- 시행령·시행규칙의 뒤 개정은 대부분 보지 않았다: metro13(시행령 제27조), lux13(시행령 제28조⑤), ltx106(시행령 제101~103·105·106조),
  nts39(국세기본법 시행령), nts81(시행령 제63조의14·15).
- 위 영역의 대장이 함께 쓰는 다른 규칙 파일(CIT, PIT, VAT, Gift 등)은 대상이 아니라 보지 않았다.

## 반례 파일

저장소 밖 임시 폴더에서 `lake build <해당 Rules 모듈>` 뒤 `lake env lean <파일>`로 컴파일했다(`LEAN_NUM_THREADS=2`). 모두 통과했다.

`c1`:

```lean
import VerifiedJudgeKr.Crim.DrunkDriving.Rules
open VJK.Crim.DrunkDriving

def w1 : World :=
  { World.base with
    actDate := some 20240101
    vehicle := some Vehicle.automobile
    operation := some Operation.drove
    place := some Place.road
    bac := some 100
    priorDrunk := some 1 }

/-- 2024-01-01 음주운전 0.1%, 음주운전 전력 1회: 재범 가중의 부정이 증명된다. -/
theorem counter : DrunkDriving w1 ∧ ¬ Repeat w1 := by
  refine ⟨?_, ?_⟩
  · simp [DrunkDriving, Driver, CoveredVehicle, Driving, PlaceOk, OnRoad, OverLimit, Std05, Std03, byVersion, w1, World.base]
  · simp [Repeat, RepeatSubject, Era2011, Era16037, Era17371, byVersion, w1, World.base]
```

`c2`:

```lean
import VerifiedJudgeKr.NTS.Correction.Rules
open VJK.NTS.Correction

/-- 법정신고기한 2013-05-31 신고분, 2017-06-01 증액경정. -/
def w2 : World :=
  { World.base with
    originalForm := some .taxReturn
    filingDeadline := some 20130531
    increaseOn := some 20170601 }

theorem counter : OriginalClosed w2 :=
  .returned 20130531 20170601 rfl rfl (by decide) rfl (by decide)
```

`c3`:

```lean
import VerifiedJudgeKr.NTS.Audit.Rules
open VJK.NTS81

/-- 2022-03-01 처분, 감사원 시정요구에 따른 과세(시정요구 전 소명안내를 받은 사안), 500만 원. -/
def w3 : World :=
  { World.base with
    disposition := .assessment
    noticeAmount := some 5000000
    dispDate := some 20220301
    noPreNotice := true
    noticeRaised := some [.auditBoardDirective] }

theorem counter : NoticeDefect w3 := by
  refine ⟨Or.inl ⟨20220301, rfl, by decide⟩, rfl, ⟨rfl, Or.inl ⟨5000000, 20220301, rfl, rfl, by decide, by decide⟩⟩, ?_⟩
  intro g hg
  simp [w3, World.base] at hg
  subst hg
  exact id
```

`c4`:

```lean
import VerifiedJudgeKr.NTS.PenaltyKind.Rules
open VJK.NTS.PenaltyKind

/-- 2020-01-05 증여, 2020-04-20 신고(법정기한 2020-04-30). -/
def w4 : World :=
  { World.base with
    kind := some .noReturn
    giftOn := some 20200105
    filing := .on 20200420 }

theorem counter : NoReturnBreach w4 ∧ Lawful w4 := by
  have h : NoReturnBreach w4 := ⟨20200105, rfl, by decide⟩
  refine ⟨h, ⟨h, ?_⟩, ?_, ?_, ?_, ?_⟩
  · simp [w4, World.base]
  · simp [BaseDue, w4, World.base]
  · simp [NoticeValid, w4, World.base]
  · simp [MethodCorrect, w4, World.base]
  · simp [w4, World.base]

/-- 2020년 무신고에 1990년 판의 100분의 10이 증명된다(현행 국세기본법 제47조의2는 100분의 20). -/
def w5 : World :=
  { World.base with
    filing := .missed
    giftOn := some 20200105
    computedTax := some 1000000 }

theorem counter10 : NoFilingAmount w5 100000 := ⟨rfl, 1000000, rfl, by decide⟩
```

`c5`:

```lean
import VerifiedJudgeKr.Labor.WageSettlement.Rules
open VJK.Labor.WageSettlement

/-- 2025-11-01 퇴직(위반행위는 2025-11-16 무렵), 명단 공개 기간 중, 제1심 전 처벌불원. -/
def w6 : World :=
  { World.base with
    charge := .lsa
    endDate := some 20251101
    listed := some true
    noPunishWish := true
    wishTiming := some .beforeFirstJudgment }

/-- 같은 사정의 2025-12-01 퇴직 퇴직금. -/
def w7 : World := { w6 with charge := .rba, endDate := some 20251201 }

theorem counter : Barred w6 ∧ Exempt w6 := by
  have h : Barred w6 := by
    refine ⟨?_, Or.inl rfl, Or.inr rfl, ?_⟩
    · simp [BarRegime, AccruedOnOrAfter, w6, World.base]; decide
    · simp [ListedException, AccruedOnOrAfter, w6, World.base]; decide
  exact ⟨h, Or.inr (Or.inr (Or.inr (Or.inr h)))⟩

theorem counter_rba : Barred w7 := by
  refine ⟨?_, Or.inl rfl, Or.inr rfl, ?_⟩
  · simp [BarRegime, AccruedOnOrAfter, w7, w6, World.base]; decide
  · simp [ListedException, AccruedOnOrAfter, w7, w6, World.base]; decide
```

`c6`:

```lean
import VerifiedJudgeKr.NTS.PenaltyKind.Rules
open VJK.NTS.PenaltyKind

/-- 2019-01-05 증여를 2019-04-20 합의해제(신고기한 2019-04-30 안). 2019-06-01 증여에 더하지 않으면 미달신고라고 증명된다. -/
def w8 : World :=
  { World.base with
    kind := some .underReport
    giftOn := some 20190601
    priorGiftOn := some 20190105
    priorGiftRescindedOn := some 20190420
    priorGiftAdded := some false
    priorGiftValue := some 20000000 }

theorem counter : Imposable w8 :=
  Or.inr (Or.inr (Or.inr ⟨20190601, rfl, 20190105, 20190420, rfl, rfl, by decide, by decide, rfl,
    Or.inl ⟨20000000, rfl, by decide⟩⟩))
```
