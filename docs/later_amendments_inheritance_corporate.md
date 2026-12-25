# 마지막 시기 경계 뒤의 개정: 상속·증여세와 법인세

2026-12-25. 비교 기준 `9cd8e3f3a1f0cc506bd334a087a2a66cc4b7b179`. 규칙·대장은 고치지 않았다.

질문: 규칙이 마지막 시기 경계 뒤의 개정·삭제를 놓쳐, 우리 사건에 없는 시기의 사실을 넣으면 법과 반대인 결론이 증명되는가.

## 영향받는 사건

아래 틀림의 영향을 받는 기존 증명·부분 증명은 **찾지 못했다**. 해당 근거(Ground)를 쓰는 사건 파일만 대조했다.

| 규칙 | 그 근거를 쓰는 사건 | 왜 영향이 없는가 |
|---|---|---|
| cit28 `.trading` | 97누2641 (미증명) | 1988년 취득, 1998년 선고. 증명이 없다 |
| cit34 `.taxDeficit` | 2005두4731-2 (증명) | 2006년 선고. 삭제(2013년 이후 개시 사업연도) 전이다 |
| gift2 `.capitalTxn` | 2018두65538-1 (증명) | 2013년 전환 |
| gift2 `.publicCharity` | 2019두56418-2 (부분) | 2015. 11. 17. 거래. 20%·10% 개정 전이다 |
| gift2 `.useOfService` (근거 목록에 `.loan`도 있음) | 2014두37924, 2014두40722 (¬ `.useOfService` 증명) | `.loan`에 관한 증명이 아니고, 용역 요건은 이번에 확인한 개정과 관계없다 |
| gift2 `.capitalTxn` | 2017두57899 (¬ 부분) | 2016년 전 거래의 사건이다 |

## 틀림

반례는 모두 레포 밖 임시 폴더에서 `lake env lean`으로 컴파일했다(exit 0, `#print axioms`를 찍은 a1·a5·c1·b2는 공리 없음).

### 1. cit28: 매매용 부동산 2년 유예에 연도 상한이 없다

- 규칙: `TradingWithinTwoYears`(취득 후 24개월). `RealtyBody .trading`은 그 부정이다. 시기 조건이 없다. 근거는 구 규칙 제18조 제3항 제12호 단서.
- 뒤의 개정: 법인세법 시행규칙 제26조 제1항의 주업 법인 매매용부동산 유예기간은 1999년 판이 3년, **2000. 12. 30.(제173호)부터 5년**, 2001. 3. 28.(제183호) 이후 현행까지 5년이다.
- 부칙: 제173호 ③은 공포일이 속하는 사업연도 개시일에 종전 기간이 이미 지난 부동산만 종전대로 한다. `docs/cit28/versions.md`도 같은 표를 적고 있으나 규칙에는 반영되지 않았다.
- 결과: 2012년 취득, 2014 사업연도는 5년 안인데 `RealtyTarget`(손금불산입 대상)이 증명된다.

```lean
import VerifiedJudgeKr.CIT.Interest.Rules
open VJK VJK.CIT.Interest
def w : World := { World.base with ground := .trading, acquired := some 20120101, fiscalYear := some 2014, totalRevenue3y := some 100, landSales3y := some 100 }
theorem b1 : RealtyBody w := by
  rintro ⟨_, a, y, ha, hy, h⟩
  rcases ha with ha | ha
  · have e1 : (20120101 : Nat) = a := Option.some.inj ha
    have e2 : (2014 : Nat) = y := Option.some.inj hy
    subst e1 e2; exact absurd h (by decide)
  · cases ha
theorem b2 : RealtyTarget w := by
  refine ⟨trivial, ?_, b1, ?_, ?_, ?_, rfl, ?_, ?_⟩
  · rintro ⟨a, ha, h⟩
    rcases ha with ha | ha
    · have e1 : (20120101 : Nat) = a := Option.some.inj ha
      subst e1
      rcases h with ⟨e, he, _⟩ | ⟨y, hy, h⟩
      · cases he
      · have e2 : (2014 : Nat) = y := Option.some.inj hy
        subst e2; exact absurd h (by decide)
    · cases ha
  · rintro ⟨h, _⟩; cases h
  · rintro ⟨h, _⟩; cases h
  · rintro ⟨_, h⟩; exact h
  · rintro ⟨h, _⟩; cases h
  · rintro ⟨h, _⟩; cases h
```

### 2. cit34: 국세결손처분 대손사유에 삭제 시점이 없다

- 규칙: `GroundMet .taxDeficit`이 무조건 `True`. 근거는 구 영 제62조 제1항 제10호.
- 개정: 1998. 12. 31. 영 제62조에 신설, 2009. 2. 4. 영 제19조의2로 이동, **2013. 2. 15.(제24357호) 삭제**.
- 부칙: 제24357호 제2조, 2013. 1. 1. 이후 개시 사업연도분부터. 그 부칙에서 대손에 관한 경과조치는 찾지 못했다.
- 결과: 2022 사업연도에 국세결손처분만으로 `LossDeductible`이 증명된다.

```lean
import VerifiedJudgeKr.CIT.BadDebt.Rules
open VJK VJK.CIT.BadDebt
theorem c1 : LossDeductible { World.base with periodEnd := some 20221231, ground := .taxDeficit, booked := true, related := False } := by
  refine ⟨rfl, ?_, ?_, ?_, by decide, trivial, Or.inr rfl⟩
  · rintro ⟨h, _⟩; cases h
  · rintro ⟨_, _, _, d, h, _⟩; cases h
  · rintro ⟨d, h, _⟩; cases h
```

### 3. gift2: 네 곳

```lean
import VerifiedJudgeKr.Gift.Scope.Rules
open VJK VJK.Gift.ScopeLedger
theorem a1 : Holds { World.base with taxDate := 20170301, lenderRelated := True, loanAmount := some 1000 } .loan :=
  ⟨trivial, fun h => absurd h (by decide)⟩
theorem a2 : Holds { World.base with taxDate := 20220301, sincereCharity := False, contributedBp := 800 } .publicCharity :=
  Or.inl ⟨id, by decide⟩
theorem a3 : Holds { World.base with taxDate := 20190301, sincereCharity := True, contributedBp := 1500 } .publicCharity :=
  Or.inr ⟨trivial, by decide⟩
theorem a4 : Holds { World.base with taxDate := 20170301, deficit := some 100000000 } .specificCorp :=
  Or.inr ⟨100000000, rfl, by decide⟩
```

| 반례 | 규칙과 마지막 경계 | 뒤의 개정과 부칙 | 법의 결론 |
|---|---|---|---|
| a1 대출 1,000원, 2017 | `LoanLargeEnough`: 2016. 1. 1. 전만 1억 요건, 뒤에는 요건 없음 | 상증법 §41의4① 단서, 영 §31의4② 1천만원(<신설 2016. 2. 5.>), 법 제13557호(2016. 1. 1. 시행), 부칙 제8조는 1억 미만 기존 대출의 특례 | 이익이 1천만원 미만이라 과세 제외 |
| a2 일반 공익법인 8%, 2022 | `OverCharityLimit` 일반 5%, 경계 없음 | §16②2: 원칙 10%. 제17654호(2020. 12. 22.), 2021. 1. 1. 이후 개시 과세기간·사업연도 | 한도 안. 단, 상호출자제한기업집단 특수관계(5%)·§48⑪ 미이행(5%)이 아닌 경우이며 World에 그 사실 칸이 없다 |
| a3 성실 공익법인 15%, 2019 | 성실 10%, 경계 없음 | 제15224호(2017. 12. 19.)에서 20% 도입(부칙 제9·11조 경과조치) | 20% 요건을 갖춘 법인이면 한도 안. 그 요건의 사실 칸은 없다 |
| a4 결손 1억, 2017 | `SpecificCorpOk`(구 §41①), 경계 없음 | §41은 제13557호에서 삭제, 부칙 제10조는 시행 전 거래에만 구 §41. 현행 §45의5는 지분 30% 이상 법인이 요건 | 결손만으로는 과세 근거가 없다 |

## 의심

| 곳 | 내용 | 왜 틀림이 아닌가 |
|---|---|---|
| gift2 `.capitalTxn` | 전환이익 1억 이상(구 영 §31의9②4호)에 경계 없음. 현행 §42의2① 단서·영 §32의2②의 기준금액은 "변동 전 재산가액의 30%"와 3억원 중 적은 금액 | `gain 1.5억, 2017`로 `Holds`는 컴파일됐다(아래 a5). 하지만 World에 변동 전 가액이 없어 가액이 5억 미만이면 법도 과세한다. 현행 §42의2의 적용 대상이 이 Ground와 같은지도 확인하지 못했다 |
| inh60 감정기관 수 | `KindOk`는 감정 2곳 이상을 요구. 법 §60⑤는 2018. 4. 1. 이후 의뢰분부터 일정 금액 이하 부동산에 1곳을 허용(제15224호 부칙 §6) | `¬ KindOk`가 반대 결론이 되는지 컴파일하지 않았다. `MarketValue`에는 `KindOk`를 거치지 않는 경로가 있어 `¬ MarketValue`는 이것만으로 서지 않는다 |
| cit34 신설 사유 | 현행 영 §19의2①에는 규칙 어휘에 없는 사유(5의2, 9의2, 11호 등)가 있다 | `¬` 결론이 반대가 되는지 컴파일하지 않았다. 신설 시점도 확인하지 않았다 |

```lean
theorem a5 : Holds { World.base with taxDate := 20170301, capitalChange := True, gain := some 150000000, relatedToCounterparty := True } .capitalTxn :=
  ⟨trivial, ⟨150000000, rfl, by decide⟩, fun h => h.1 trivial⟩
```

## 영역별 판정

"맞음"은 적은 범위에서 어긋남을 못 찾았다는 뜻이고 영역 전체의 보증이 아니다.

| 영역 | 본 규칙·마지막 경계 | 근거 조문·부칙 | 뒤의 개정 | 판정 |
|---|---|---|---|---|
| gift2 | 위 표 | 상증법 §41·§41의4·§48①·§16②·§45의5, 제13557·15224·17654호 | 위 표 | 틀림 4, 의심 1. `.useOfService`와 나머지 Ground는 대조하지 않음 |
| cit28 | 매매용 유예 2년, 경계 없음 | 구 규칙 §18③12, 규칙 §26①, 제173호 부칙 ③·제183호 부칙 §6 | 3년 → 5년 | 틀림 1. 다른 호(임야·골프장 등)는 확인 못 함 |
| cit34 | 국세결손, 경계 없음 | 구 영 §62①10, 영 §19의2, 제24357호 부칙 §2 | 2013 삭제 | 틀림 1, 의심 1 |
| gift35 | §35 요건(30%·1억·3억)과 §35③, 마지막 2021. 2. 17. | 상증법 §35①~③, 영 §26, 제18591호 부칙 §4, 제22150호 부칙 §3 | §35③2호 신설은 2028. 1. 1. 이후 양도분부터 | 맞음(§35③의 2028년 전 시점). 2028년 이후 상장주식은 그때 틀려진다. 나머지 항은 대략 비교만 함 |
| gift45 | §45의2 제외사유, 경계 제5193·5582호 등 | 상증법 §45의2①·③, §4의2② | 현행 §45의2①3·4호에 두 예외가 남아 있음. 2019 개정의 납세의무자 변경은 규칙에 납세의무자 술어가 없어 결론에 닿지 않음 | 맞음(제외사유만) |
| inh60 | 감정 2곳 이상(`KindOk`), 1999. 12. 31. 등. 1곳 허용은 옮기지 않았다고 주석(`Gift/Valuation/Rules.lean` 286행)에 적힘 | 상증법 §60⑤, 제15224호 부칙 §1·§6(2018. 4. 1. 이후 감정 의뢰분) | 일정 금액 이하 부동산은 1곳 허용 | 의심(위 표). 평가기간·유사매매는 대략 비교 |
| inh13 | 2년 2억·5억, 장례비, 가산 10·5년. 마지막 2013. 1. 1.(제11609호) | 상증법 §13·§14·§15, 영 §9②·§11 | §13·§15는 2013. 1. 1. 뒤의 개정 표기가 없음. §14는 2013년 이후 표기 없음. 영 §9·§11은 2025. 12. 30. 표기가 있고 장례비 금액은 규칙과 같음 | 대략 비교에서 맞음. 영 §11의 2025년 개정 내용은 확인 못 함 |
| cit93 | 사용료·장비(2004)·주식 25%·부동산 50% | 법 §93 8호, 영 §132 | §93 8호의 국내 미등록 특허 문언은 규칙이 `PatentView`로 견해를 나눠 둠 | 확인 못 함(그 문언의 신설 부칙을 보지 않음) |

## 못 본 영역

경계 상수만 뽑았거나 현행 조문과 대조하지 않았다: **cit52**(증명·부분 80·44), **cit19**(30·15), **cit67**(29·2), **cit25**(10·10), **cit40**(3·10), **gift44**(11·2), **gift48**(8·3). cit93·inh13은 위처럼 일부만 봤다.

## 방법과 한계

- 개정 시점은 legalize-kr의 법령 판을 `git cat-file --batch`로 읽고 부칙은 현행 파일의 부칙에서 확인했다. 공유 캐시는 고치지 않았다.
- 틀림 1·2번의 시점은 판별 추적으로 확인했다. gift2의 개정 연혁은 현행 조문, 개정 표기, 부칙으로 확인했고 판별 추적은 하지 않았다.
- 고치는 방법(경계를 넣을지, 연도 밖을 비울지)은 정하지 않았다.
