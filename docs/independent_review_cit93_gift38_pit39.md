# cit93·gift38·pit39 규칙 변경 독립 검토와 proved 쟁점 점검 (2026-12-25)

기준 커밋 2fc51815. 검토 대상 변경은 `8a268bc5..2fc51815`, 앞 기록은 `opposite_fix_cit93_gift38_pit39.md`.

## 결론

- 내린 증명 없음. Lean 규칙과 대장은 고치지 않았다. 증명 수는 cit93 28, gift38 35, pit39 4, pit127 36, cit41 11로 전후가 같다(합 114).
- R1·R4·R6은 원문과 맞는다. R6은 판결의 법리보다 좁게 구현했고, R1·R4에는 아래의 한계가 있다.
- 새로 적은 공백 3건(gift38, cit93, cit41 `ledger_gaps.txt`).

## (가) 규칙 변경

### R1 cit93 차목 기타소득 — 맞음, 한 판결 맞춤 아님

- 근거: LEGALIZE_KR의 법인세법 §93 제10호 차목을 00b1688a603(2010-12-30), 8ec642c0186(2014-12-23), 937ced1fc7f(2015-12-15) 판에서 확인. 국내 사업·인적용역·자산 관련 이익 또는 대통령령의 유사 소득이라는 두 갈래가 `OtherSource`와 같다.
- 앞 작업이 못 본 것: 시행령 §132(b936bc31b1f 2013-11-05, 84ffbeda93e 2015-02-03)의 ①~⑯에 차목 유사 소득을 정한 항목이 없다. 그 두 판에서 `similarDecreeIncome` 갈래는 내용이 비어 있다.
- 부칙: 법률 제13555호(2015-12-15)는 2016 사업연도부터 적용한다. 2019두47100은 2013, 2019두50946은 2012~2015 사업연도라 구법이 맞다.
- 갈래 겹침: 같은 사실에서 `Source`·`¬Source`가 둘 다 서지는 않는다. 요건을 비우면 어느 쪽도 정해지지 않는다(`src_yes`, `src_no`).
- 한계: `inEarlierItem`이 앞 호의 사실과 이어져 있지 않아, 이를 거짓으로 두면 `.other`와 `.royalty`의 결론이 갈린다(`cross`). `.other`를 쓰는 proved 쟁점은 없다. `.other`에 조약 감면 갈래가 없는 것은 R1 이전부터다.

### R4 gift38 §42④ — 맞음, 한 판결 맞춤 아님

- 근거: 재산가치 증가 이익의 요건(§42④)을 1105c0ff3be(2003-12-30), 5c5172752e4·e13d28f7f98(2010-01-01), 0fa95382a39(2013-01-01) 판에서 확인. 2019두31921 대법원 판결(2010. 1. 1. 전 법, 개발사업 시행·유사성 배척)과 맞는다.
- 갈래 겹침: `basis = valueIncrease`에서 약한 적법 목표 셋은 설 수 없고(`weak_excluded`), 사유가 없으면 `¬Lawful`(`lawful_needs`). `NegativePartExcluded`는 근거 규정과 무관하게 선다(`neg_any_basis`, R4 이전부터).
- 한계: 옮기지 않은 근거로 과세가 적법할 가능성은 `¬Lawful`이 다루지 않는다(사람이 정할 일, 상태 유지).

### R6 pit39 `¬ Disputed` — 맞음. 법리보다 좁음

- 근거: 96누2200 대법원 판결의 법리는 일반적이다(채권의 존부·범위에 다툼이 있어 소송으로 간 경우 등, 87누407·91누8180 인용). 한 판결 맞춤이 아니다. 구 소득세법 시행령(aa4b351913b, 1992-12-31) §57④의 제7호(인적용역)·제8호(도급 등)도 대조했다.
- 갈래 겹침: 인적용역·채권에서 분쟁이 있고 `uncollectible`이 아니면 `Upheld ∧ Struck`는 불가능(`no_both`).
- 남은 겹침: 96누2200 사실에서 `item`만 `.service`로 바꾸면 양쪽이 선다(`both_if_service`, 앞 작업이 적은 공백의 재현). `uncollectible`이면 인적용역에서도 양쪽이 설 수 있다(`both_if_uncollectible`, R6 이전부터).
- 사람이 정할 것: 분쟁 법리를 다른 소득 갈래에도 넓힐지, `personalDone`과의 우선순위. 넓히면 법리 문언과 맞고 겹침이 준다. 좁게 두면 판결이 직접 다룬 유형만 말한다.

## (나) proved 쟁점 판정

읽은 범위: 114건의 **대법원 판결문**과 대장의 전제. 하급심 판결문은 읽지 않았으므로 하급심에서만 다툰 예외는 확인하지 못했다. 반대 사정을 Lean으로 바꿔 본 것은 아래 시험에 있는 경우뿐이고, 114건 전수 시험은 하지 않았다.

표기: 약 = 목표가 다툼의 일부만 말함(다른 다툼은 규칙·목표에 없음). 표시 = 판단 하나가 사실상 결론이거나 다른 쟁점과 전제가 같음. 애매 = 전제의 인용 근거가 약함. 셋 다 지시에 따라 유지했다.

### pit39 (4건)

- 2016두49525-2: 유지. 시기만 다툼. 의제배당 유형은 법원이 수긍한 성격 규정(원고는 다툼)
- 2017두56575-2: 유지·표시(판단 1개: disputeReasonable). item=.claim이 근로소득을 대신함
- 96누19154-1: 유지·표시(판단 1개)
- 96누2200-2: 유지·표시(판단 1개). item=personal은 참조조문에서 옴. .service면 양쪽이 섬

### cit93 (28건)

- 2005두8641-1: 유지
- 2010두11948-1: 유지·약(조약 배제만. 무차별·시행령 위임 항변 없음)
- 2010두25466-1: 유지·약(CVC의 외국법인 해당 다툼 없음)
- 2010두5950-1: 유지(분배 사실은 "가사" 문단에 있으나 단정형)
- 2010두7208-1: 유지·약(Source만. 합병=양도는 이 판결 법리)
- 2011두12917-1: 유지·약
- 2011두7311-1: 유지·약(소외10 몫만. 무차별 없음)
- 2012두18356-1: 유지
- 2013두10267-1: 유지·약
- 2013두9670-1: 유지
- 2014두39784-1: 유지·약(자기 판결 법리)
- 2015두1984-1: 유지·애매(marketTrade=거짓의 인용문보다 말하는 것이 많음. 장외거래 조문 적용이 뒷받침)
- 2015두2611-1: 유지·약(한·벨 배제만)
- 2015두50085-2: 유지
- 2015두55134-2: 유지(론스타 US 몫)
- 2016두35854-1: 유지(거주자·수익적 소유자·제28조 포함)
- 2016두42883-1: 유지
- 2016두42883-2: 유지
- 2017두33008-1: 유지·애매(수익적 소유자 문장이 "볼 여지가 충분", 파기환송)
- 2017두59253-1: 유지·약
- 2017두59253-2: 유지
- 2018두36592-1: 유지(특허 몫만)
- 2018두38376-1: 유지·애매(같은 "볼 여지가 충분")
- 2019두50946-2: 유지(특허 몫만)
- 2022두33507-1: 유지
- 91누6887-1: 유지(원심 사실, "인정대로라면")
- 97누4005-1: 유지(자기 판결 법리)
- 97누966-1: 유지(자산 손해배상 갈래만)

### gift38 (35건)

- 2003두11872-1: 유지(과세에서 빠지는 4,569,815주 부분에 대한 것)
- 2003두4249-1: 유지
- 2004두4727-3: 유지
- 2004두4734-3: 유지
- 2006두19693-1: 유지
- 2007두5110-1: 유지
- 2008두6813-1: 유지·약(SpecificLossCorp만)
- 2008두747-1: 유지
- 2008두747-2: 유지·표시(-1과 전제 동일. 부칙·시점 구분 없음)
- 2011두18427-1: 유지(소외3 몫)
- 2011두18458-1: 유지
- 2011두23047-1: 유지
- 2012두27787-1: 유지(원고2 몫)
- 2012두6797-1: 유지
- 2013두13266-1: 유지
- 2013두14559-1: 유지·약(가산세 정당사유 다툼 없음)
- 2013두15224-1: 유지
- 2013두25177-1: 유지
- 2014두14976-1: 유지·약(위헌·시가·미실현·비과세관행·가산세 없음)
- 2014두37924-1: 유지
- 2015두40941-1: 유지
- 2015두41821-1: 유지
- 2015두45700-1: 유지
- 2016두55926-1: 유지
- 2017두57899-2: 유지·표시(정당한 사유 판단이 사실상 결론)
- 2019두35695-1: 유지·표시(증명 경로가 법원 근거와 다름. 아래 공백)
- 2019두35695-2: 유지
- 2019두39635-1: 유지
- 2019두39635-2: 유지
- 2020두52405-1: 유지·약(자기증여분 공제 다툼 없음)
- 2020두53224-1: 유지
- 2021두33937-1: 유지
- 2021두44951-1: 유지
- 2022두62208-1: 유지
- 2025두34494-1: 유지·표시(claimExtinct 판단이 사실상 결론)

### cit41 (11건)

- 2005두1022-1: 유지
- 2006두18270-1: 유지
- 2008두18939-1: 유지
- 2008두2330-1: 유지·약(기업회계·가산세 다툼 없음. 합병 대체 사실 1개)
- 2011두20369-1: 유지
- 2016두64722-1: 유지·약(평가증 사실 없이도 성립. Lean 확인)
- 2017두51983-1: 유지
- 2017두52719-1: 유지
- 2018두39027-1: 유지
- 2018두54323-2: 유지·애매(qualified의 인용문은 신고 사실)
- 2024두56436-2: 유지

### pit127 (36건)

- 2000두3726-1: 유지
- 2006두7904-3: 유지
- 2008두9959-2: 유지(¬증명됨 = 증거 없음. 반대 사실로 바꾼 것 아님)
- 2009두14439-1: 유지·표시(당연무효 아님 판단 1개)
- 2011두8246-1: 유지
- 2013두10267-1: 유지
- 2015두2710-2: 유지
- 2015두55134-3: 유지(론스타 US 몫)
- 2016두35854-1: 유지·약(과세 납세의무만으로 거주자)
- 2016두35854-3: 유지
- 2016두42883-2: 유지(선고 당시 법리. 2025 전합으로 변경됨)
- 2016두841-1: 유지·약(제27조 제2항 15% 부분 다툼 없음)
- 2016두865-1: 유지·약(같음)
- 2017두38645-1: 유지
- 2017두48543-1: 유지·약(제73조 제5항 "대리" 다툼 없음)
- 2017두59253-4: 유지
- 2019두47100-1: 유지·약(기타소득 차목 항변 없음)
- 2022두31112-1: 유지
- 2022두33507-1: 유지·표시(조건부 대가 아님 판단 1개)
- 2022두33507-2: 유지
- 2026두30733-1: 유지
- 80누192-1: 유지
- 83누686-2: 유지·표시(-3과 전제 동일)
- 83누686-3: 유지·표시(-2와 전제 동일)
- 84누267-3: 유지
- 85누451-1: 유지
- 85누451-2: 유지
- 85누451-3: 유지·애매(처분 후 납부의 인용문이 "납부받거나 납부받지 못하여"라는 선택형)
- 86누323-1: 유지
- 86누33-3: 유지·애매("원심이 인정하는 바와 같이 … 하였다면"이라는 가정형 형식)
- 87누102-1: 유지
- 87누407-1: 유지
- 98두16682-1: 유지·애매(전제 인용문이 결론 문장 안에 있음. 전제 자체는 사실 요소)
- 98두16682-2: 유지
- 98두16682-3: 유지
- 99두3324-2: 유지

## 반대 사정 시험(N.lean)

- `no_decree_is_lawful`: 2019두35695-1의 법원 근거(적용 시행령 없음)대로 `decree316`을 비우면 규칙은 `Lawful`을 증명한다. 대장의 전제(과세관청이 제25195호를 적용)는 판결문에 있고 그 영을 무효로 본 것도 같은 판결이라 `¬Lawful` 증명은 유지했다.
- `reval_any`: 2016두64722-1의 목표는 평가증 사실 없이도 선다.

## 실행과 출력

시험 코드는 아래 "시험 코드"의 네 블록이다. 저장소 루트에서 다음처럼 뽑아 실행한다(R1, R4, R6은 (가)의 갈래 겹침 시험).

```
$ source "$HOME/Library/Application Support/rhobot/code/cache/vjk/env.sh"; export LEAN_NUM_THREADS=2
$ D=$(mktemp -d "$TMPDIR/vjk.XXXXXX")
$ python3 -I -c 'import re,sys; s=open("docs/independent_review_cit93_gift38_pit39.md").read(); [open(sys.argv[1]+"/"+n+".lean","w").write(c) for n,c in re.findall(r"### (\w+)\.lean\n\n```lean\n(.*?)```",s,re.S)]' "$D"
$ for n in R1 R4 R6 N; do lake env lean $D/$n.lean; echo "$n exit=$?"; done
```

출력(2026-12-25 10:25 KST 재실행):

```
'VJK.CIT.DomesticSource.src_yes' depends on axioms: [propext]
'VJK.CIT.DomesticSource.cross' depends on axioms: [propext]
'VJK.CIT.DomesticSource.earlier' depends on axioms: [propext]
R1 exit=0
'VJK.Gift.CapitalDeal.weak_excluded' does not depend on any axioms
'VJK.Gift.CapitalDeal.lawful_needs' does not depend on any axioms
'VJK.Gift.CapitalDeal.neg_any_basis' does not depend on any axioms
R4 exit=0
'VJK.PIT.TimingTransfer.no_both' depends on axioms: [propext]
'VJK.PIT.TimingTransfer.both_if_service' does not depend on any axioms
'VJK.PIT.TimingTransfer.both_if_uncollectible' does not depend on any axioms
R6 exit=0
'VJK.Gift.CapitalDeal.no_decree_is_lawful' depends on axioms: [propext, Quot.sound]
'VJK.CIT.AssetCost.reval_any' depends on axioms: [propext]
N exit=0
```

다섯 영역 전체 컴파일(파일별, 동시 2개):

```
$ A=VerifiedJudgeKr/{CIT/DomesticSource,Gift/CapitalDeal,PIT/TimingTransfer,PIT/Withholding,CIT/AssetCost}
$ eval "ls $A/Cases/*.lean $A/Rules.lean" | xargs -P2 -I{} sh -c 'lake env lean "$1" >/dev/null 2>&1 && echo OK || echo "FAIL $1"' _ {} | sort | uniq -c
 243 OK
```

사건 파일 238개와 `Rules.lean` 5개다. import만 있는 `Cases.lean` 색인 5개는 사건 olean을 만들지 않아 확인하지 않았다(첫 오류가 olean 없음).

## 시험 코드

### R1.lean

```lean
import VerifiedJudgeKr.CIT.DomesticSource.Rules
namespace VJK.CIT.DomesticSource
-- 같은 World에서 `.other`의 양쪽 결론은 동시에 서지 않는다
example (v) (w : World) : ¬ (Taxable v w ∧ ¬ Taxable v w) := fun h => h.2 h.1
-- 2019두47100·50946 꼴(.other): 요건 판단을 비우면 Source도 ¬Source도 정해지지 않는다
def base : World := { World.base with asserted := .other, object := .patent, usedInKR := true, patentUnregisteredInKR := true, claimed := some .us }
theorem src_yes : Source .territorial { base with domesticBenefit := True } := by
  simp [Source, OtherSource, base, World.base]
theorem src_no : ¬ Source .territorial base := by simp [Source, OtherSource, base, World.base]
-- 갈래 사이: 같은 사용료 사실에서 구분만 바꾸면 (inEarlierItem을 거짓으로 둘 때) 결론이 갈린다
theorem cross : Source .territorial { base with domesticBenefit := True } ∧
    ¬ Source .territorial { base with domesticBenefit := True, asserted := .royalty } := by
  refine ⟨src_yes, ?_⟩
  simp [Source, RoyaltySource, RoyaltyObject, UsedInKorea, UsePlaceTreaty, base, World.base]
-- inEarlierItem을 인정하면 `.other`는 설 수 없다
theorem earlier (w : World) (h : w.asserted = .other) (he : w.inEarlierItem) : ¬ Source .territorial w := by
  simp [Source, h, OtherSource, he]
#print axioms src_yes
#print axioms cross
#print axioms earlier
end VJK.CIT.DomesticSource
```

### R4.lean

```lean
import VerifiedJudgeKr.Gift.CapitalDeal.Rules
namespace VJK.Gift.CapitalDeal
-- valueIncrease 근거에서 적법(약한) 목표 셋은 설 수 없다
theorem weak_excluded (w : World) (h : w.basis = some .valueIncrease) :
    ¬ ListingNewShare w ∧ ¬ SpecificLossCorp w ∧ ¬ NotExemptOffering w := by
  refine ⟨?_, ?_, ?_⟩ <;> intro x
  · exact absurd (h.symm.trans x.1) (by decide)
  · exact absurd (h.symm.trans x.1) (by decide)
  · exact absurd (h.symm.trans x.1) (by decide)
theorem lawful_needs (w : World) (h : w.basis = some .valueIncrease) (hc : ¬ w.valueIncreaseCause) : ¬ Lawful w :=
  fun l => hc (l.valueIncrease h).1
-- 남은 겹침 시험: 부수(-)분 제외(위법 목표)는 근거 규정과 무관하게 선다
theorem neg_any_basis (w : World) (b : Option Basis) (h : NegativePartExcluded w) :
    NegativePartExcluded { w with basis := b } := by
  obtain ⟨g, h1, h2⟩ := h
  exact ⟨g, h1, h2⟩
#print axioms weak_excluded
#print axioms lawful_needs
#print axioms neg_any_basis
end VJK.Gift.CapitalDeal
```

### R6.lean

```lean
import VerifiedJudgeKr.PIT.TimingTransfer.Rules
namespace VJK.PIT.TimingTransfer
-- 분쟁이 선 인적용역·채권: 기준일은 확정일 하나뿐
theorem only_final (w : World) (hi : w.item = .personal ∨ w.item = .claim) (hd : Disputed w) (d : Date)
    (r : Ref w d) : w.litigationFinal = some d := by
  cases r <;> first | assumption | (exact absurd hd (by assumption)) | (rcases hi with h | h <;> simp_all)
theorem no_both (w : World) (hi : w.item = .personal ∨ w.item = .claim) (hd : Disputed w)
    (hu : ¬ w.uncollectible) : ¬ (Upheld w ∧ Struck w) := by
  have key : ¬ (Attributed w ∧ NotAttributed w) := by
    rintro ⟨⟨d, r, hin⟩, hn⟩
    rcases hn with ⟨e, r', y, hy, hne⟩ | h
    · have := (only_final w hi hd d r).symm.trans (only_final w hi hd e r')
      cases this; unfold InYear at hin; rw [hy] at hin; exact hne (Option.some.inj hin).symm
    · exact hu h
  rintro ⟨hU, hS⟩
  rcases hU with ⟨a, b⟩ | ⟨a, b⟩ <;> rcases hS with ⟨c, e⟩ | ⟨c, e⟩
  · exact key ⟨b, e⟩
  · simp [a] at c
  · simp [a] at c
  · exact key ⟨e, b⟩
-- 96누2200의 사실에서 유형만 사업 용역으로 바꾸면 양쪽이 선다(규칙 공백)
def w96 (i : Item) : World := { World.base with item := i, completed := some 19900531, litigationFinal := some 19921009, year := some 1990, disp := true }
theorem both_if_service : Upheld (w96 .service) ∧ Struck (w96 .service) :=
  ⟨Or.inl ⟨rfl, 19900531, Ref.service _ rfl rfl, rfl⟩,
   Or.inl ⟨rfl, Or.inl ⟨19921009, Ref.disputed _ rfl trivial, 1990, rfl, by decide⟩⟩⟩
-- uncollectible이면 인적용역에서도 (다른 사실로) 양쪽이 선다
theorem both_if_uncollectible : Upheld { w96 .personal with year := some 1992 } ∧
    Struck { w96 .personal with year := some 1992 } :=
  ⟨Or.inl ⟨rfl, 19921009, Ref.disputed _ rfl trivial, rfl⟩, Or.inl ⟨rfl, Or.inr trivial⟩⟩
#print axioms no_both
#print axioms both_if_service
#print axioms both_if_uncollectible
end VJK.PIT.TimingTransfer
```

### N.lean

```lean
import VerifiedJudgeKr.Gift.CapitalDeal.Rules
import VerifiedJudgeKr.CIT.AssetCost.Rules

namespace VJK.Gift.CapitalDeal
/-- 2019두35695-1(2014. 1. 1. 증여): 적용 시행령이 없다고만 두면 규칙은 '적법'도 증명한다. -/
theorem no_decree_is_lawful : Lawful { World.base with basis := some .specificCorp, giftDate := some 20140101 } := by
  constructor <;> simp [World.base, CalcOk, GainExists, BeforeValueOk, DecreeOk, DeemedDecreeOk, LoanClaimOk, LossCorpOk,
    ExchangeFormOk, ReorgFormOk, CauseOk, ServiceNotLoan, ConvertibleRouteOk, ListingOriginOk, MergerThresholdOk,
    ServiceValuationOk, ValueIncreaseOk]
#print axioms no_decree_is_lawful
end VJK.Gift.CapitalDeal

namespace VJK.CIT.AssetCost
/-- 2016두64722-1: 매입 자산이면 평가증 여부와 무관하게 목표가 성립한다. -/
theorem reval_any (w : World) (h : w.method = .purchase) : RevaluationIgnored w := by
  intro _; simp [basis, h]
#print axioms reval_any
end VJK.CIT.AssetCost
```

## 후속 규칙 변경 뒤 재확인

위 검토 뒤에 `statute_version_gift38_pit127_cit41.md` 작업이 gift38·pit127·cit41의 규칙을 고쳤다. 위 "결론"의 "고치지 않았다"는 검토 당시의 말이다.
증명이 바뀐 것과 고친 경계에 걸리는 것을 다시 판정했다. 나머지 판정은 위 그대로다.

- 2008두6813-1: 유지·약. 증여일 조건(2003년 이후)을 기존 전제 2003-12-29로 채운다.
- 2011두18427-1: 유지·표시(소외3 몫). 증여일 전제 2003-12-30은 "2003. 12. 30.경 분할합병" 문장에서 온 근삿값이다.
- 2013두14559-1: 유지·약. 2004년 취득이라 3년 제한 갈래에 걸리지 않는다.
- 2020두52405-1: 유지·약. 2005년 취득.
- 2015두2710-2: 유지. 과세연도 전제 2010은 사실 문장에서 온다.
- 2012두4111-1(부분 증명): 2003년 합병이라 결론이 같다.
- 2024두56436-2: 유지. 2016년 출자라 결론이 같다.

R1·R4·R6 판정은 그대로다. 같은 시험 코드(R1·R4·R6·N)는 고친 규칙에서도 모두 exit=0이고, 다섯 영역의 243개 파일은 컴파일 실패가 없다.
