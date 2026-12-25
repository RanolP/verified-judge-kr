# 독립 검토: gift38 · cit41 고침 T1~T3 (`da60d942`)

`ad8cfd3e`를 병합한 `14b371ae`에서 확인했다. gift38·cit41의 규칙·대장·Lean은 고치지 않았다. 아래 "의심"과 제안은 사람이 정한다.

## 판정

| 항목 | 판정 | 요약 |
|---|---|---|
| T1 `mergerListing` 미상 | 맞음 (의심 1) | 2003년 취득분의 3년 뒤 상장은 가려진 값과 동치여서 어느 쪽도 증명되지 않는다 |
| T2 cit41 `era` 미상 | 맞음 (의심 2) | 네 방법 모두 `undeterminedMeasure`를 돌려주고 `OfficeRight`·`OfficeWrong`이 함께 서지 않는다 |
| T3 `SpecificLossCorp` 2015년 말 상한 | 맞음 (의심 1, 새 겹침) | 조문·부칙과 맞다. 상한 뒤의 세계에서 `Lawful`이 여전히 선다 |

## T1. 상장 종류를 모를 때

근거(`legalize-kr` `kr/상속세및증여세법/법률.md`):
- 제6780호(`501aae4d3d3`, 2003. 1. 1. 시행): 제41조의3 제1항 "5년 이내", 제41조의5 제1항 "3년 이내" 합병. 부칙 제6조: 두 개정규정은 시행 후 최초 취득분부터.
- 제7010호(`1105c0ff3be`, 2004. 1. 1. 시행): 제41조의5 제1항 "5년 이내". 부칙 제7조: 시행 후 취득분부터.

따라서 3년 제한은 2003년 취득분의 합병 상장에만 있고 규칙과 맞다.

| 경계 | 결론 |
|---|---|
| 2003. 3. 15. 취득, 2006. 3. 15. 상장, 종류 미상 | 선다 |
| 같은 취득, 2006. 3. 16. 상장 | 미상: 가려진 값 `P`와 동치. 합병: 서지 않음. 직접: 선다 |
| 2002. 12. 31. / 2003. 1. 1. 취득 | 서지 않음 / 선다 |
| 2003. 12. 31. / 2004. 1. 1. 취득, 3년 뒤 상장 | 미상이면 `P`와 동치 / 종류와 무관하게 선다 |
| 2008. 3. 15. / 3. 16. 상장 | 선다 / 서지 않음 |

- 남은 "미상이 부정" 갈래(이번 고침 전부터): `acquireDate`·`listDate`·`shareOrigin`이 `none`이면 `¬ ListingNewShare`가 증명된다.
- **의심:** `undeterminedListing`은 보통의 `World` 필드여서 판례 파일이 값을 적으면 어느 쪽 결론도 만들 수 있다. 검사 스크립트가 이를 막는 것은 보지 못했다(`scripts/ledger/*.py`에 `undetermined` 검사 없음).

## T2. 시기(`era`)를 모를 때

- `basis`의 네 방법(`contributedAsset`·`mergedAsset`·`mergerShare`·`contributionShare`)이 `era = none`에서 `some w.undeterminedMeasure`를 돌려준다. 그 전의 `none`은 `¬ OfficeRight ∧ ¬ OfficeWrong`를 모두 증명하게 했다.
- 지금은 `OfficeRight ↔ m = undeterminedMeasure`, `OfficeWrong ↔ m ≠ undeterminedMeasure`로 환원된다. 기본값 `unknownMeasure`는 `opaque`라 어느 쪽도 증명되지 않고, 두 결론이 함께 서지 않는다.
- 시기 경계의 부칙(`kr/법인세법/시행령.md`): 제17457호 부칙 제11조(공포일 2001. 12. 31.이 속하는 사업연도의 합병·분할분), 제22184호(2010. 7. 1. 시행, 부칙 제2조: 시행 후 합병·분할·현물출자분), 제25194호 부칙 제2조(2014. 1. 1. 이후 개시 사업연도분). `eraOfDate`의 1998/1999, 2010. 6. 30./7. 1. 경계는 하루 앞뒤를 `decide`로 확인했다.
- **의심 1:** 제15970호 부칙 제1조는 제72조를 **공포일(1998. 12. 31.)** 부터 시행하고 제3조는 "시행 후 최초 합병"부터 제72조 제1항 제3호·제4호를 적용한다. `eraOfDate 19981231 = .old`는 합병이면 하루 어긋날 수 있다. 이번 고침의 대상은 아니다.
- **의심 2:** `undeterminedMeasure`도 판례 파일이 값을 적을 수 있다. 또 `method`의 기본값 `.other`는 시가로 정해지므로, 방법을 모르는 경우는 미정이 아니다.
- `officeBasis = none`이면 `¬ OfficeRight ∧ ¬ OfficeWrong`이다(이번 고침 전부터).

## T3. 특정법인의 2015년 말 상한

근거: 제13557호(`f03ba58ebfd`)는 2016. 1. 1. 시행이고 제41조는 "삭제 <2015.12.15>"다. 부칙 제10조는 시행 전에 거래한 경우만 종전 제41조에 따른다. 규칙의 `d < 20160101`과 맞다.

- 2015. 12. 31. 증여: `SpecificLossCorp`가 선다. 2016. 1. 1.: `¬ SpecificLossCorp`. 2002. 12. 31.(`continuousLoss`)과 2003. 1. 1.(`LossCorp`)도 선다.
- `giftDate = none`이면 `¬ SpecificLossCorp`다(이번 고침 전부터).
- **의심(새 겹침):** `Lawful`은 `SpecificLossCorp`를 요구하지 않는다. `basis = specificCorp`, 증여일 2017. 1. 1.인 세계에서 `Lawful w ∧ ¬ SpecificLossCorp w`가 함께 증명된다. 삭제된 조항에 근거한 과세를 `Lawful`이 막지 않는다. 고친다면 `Lawful`에 이 basis의 시점 요건을 넣는 것을 제안한다.
- 2016. 1. 1.~2. 4.의 제45조의5 의제는 `DeemedDecreeOk`가 서지 않는다(영 제34조의4 시행 전이라는 규칙의 설계).

## 새 반대 결론

`da60d942`를 포함한 `VerifiedJudgeKr.Gift.CapitalDeal.Cases`와 `VerifiedJudgeKr.CIT.AssetCost.Cases`가 모두 빌드되어 기존 증명은 유지된다. 이번 고침이 더 증명되게 하는 것은 2016년 이후의 `¬ SpecificLossCorp`와 `era` 미상의 `∃ m, basis w = some m`뿐이다. 판례 전제마다 반대 결론을 전수 시험하지는 않았다.

## 명령과 종료 코드

| 명령 | 종료 |
|---|---|
| `lake build VerifiedJudgeKr.Gift.CapitalDeal.Cases VerifiedJudgeKr.CIT.AssetCost.Cases` | 0 |
| `lake env lean t.lean`(아래 전문) | 0 |

```lean
import VerifiedJudgeKr.Gift.CapitalDeal.Rules
import VerifiedJudgeKr.CIT.AssetCost.Rules

section T1
open VJK.Gift.CapitalDeal
/-- 상장 신주의 다른 요건은 채우고 취득일·상장일·상장 종류만 바꾸는 세계. -/
def wl (a l : Nat) (m : Option Bool) (P : Prop) : World :=
  { basis := some .listing, shareOrigin := some .newOnAcquired, related := True,
    acquireDate := some a, listDate := some l, mergerListing := m, undeterminedListing := P }
macro "ln" : tactic => `(tactic| simp [ListingNewShare, wl, VJK.Date])
-- 종류 미상: 2003년 취득, 3년째 날까지는 섬 / 하루 뒤는 가려진 값 P와 동치
example (P : Prop) : ListingNewShare (wl 20030315 20060315 none P) := by ln
example (P : Prop) : ListingNewShare (wl 20030315 20060316 none P) ↔ P := by ln
example : ListingNewShare (wl 20030315 20060316 none unknownListing) ↔ unknownListing := by ln
-- 합병 상장은 3년 뒤 하루에 서지 않고, 직접 상장은 선다
example (P : Prop) : ¬ ListingNewShare (wl 20030315 20060316 (some true) P) := by ln
example (P : Prop) : ListingNewShare (wl 20030315 20060316 (some false) P) := by ln
-- 취득일 경계 2002.12.31 / 2003.1.1, 2003.12.31 / 2004.1.1
example (P : Prop) : ¬ ListingNewShare (wl 20021231 20040101 (some false) P) := by ln
example (P : Prop) : ListingNewShare (wl 20030101 20040101 (some false) P) := by ln
example (P : Prop) : ListingNewShare (wl 20031231 20070101 none P) ↔ P := by ln
example (P : Prop) : ListingNewShare (wl 20040101 20070102 none P) := by ln
example (P : Prop) : ListingNewShare (wl 20040101 20070102 (some true) P) := by ln
-- 5년째 날 / 하루 뒤
example (P : Prop) : ListingNewShare (wl 20030315 20080315 (some false) P) := by ln
example (P : Prop) : ¬ ListingNewShare (wl 20030315 20080316 none P) := by ln
-- 남은 갈래: 취득일·상장일·출처가 미상이면 부정이 증명됨
example (w : World) (h : w.acquireDate = none) : ¬ ListingNewShare w := by simp [ListingNewShare, h]
example (w : World) (h : w.listDate = none) : ¬ ListingNewShare w := by simp [ListingNewShare, h]
example (w : World) (h : w.shareOrigin = none) : ¬ ListingNewShare w := by simp [ListingNewShare, h]
end T1

section T3
open VJK.Gift.CapitalDeal
def ws (d : Option Nat) : World :=
  { basis := some .specificCorp, giftDate := d, carriedLoss := some true, continuousLoss := some true }
example : SpecificLossCorp (ws (some 20151231)) := by
  refine ⟨rfl, _, rfl, by decide, ?_⟩; rw [if_pos (by decide)]; exact Or.inl rfl
example : ¬ SpecificLossCorp (ws (some 20160101)) := by
  rintro ⟨_, d, hd, h, _⟩; cases hd; exact absurd h (by decide)
example : SpecificLossCorp (ws (some 20021231)) := by
  refine ⟨rfl, _, rfl, by decide, ?_⟩; rw [if_neg (by decide)]; rfl
example : SpecificLossCorp (ws (some 20030101)) := by
  refine ⟨rfl, _, rfl, by decide, ?_⟩; rw [if_pos (by decide)]; exact Or.inl rfl
-- 증여일 미상이면 부정이 증명됨(이번 고침 전부터)
example : ¬ SpecificLossCorp (ws none) := by rintro ⟨_, _, h, _⟩; cases h
-- 2016.1.1 ~ 2.4: 제45조의5 의제는 영 시행 전이라 DeemedDecreeOk가 서지 않음
example : ¬ DeemedDecreeOk { basis := some .specificCorpDeemed, giftDate := some 20160101 } := by
  intro h; exact absurd (h rfl _ rfl) (by decide)
-- 새 겹침: 2016년 뒤의 특정법인 세계에서 ¬ SpecificLossCorp 와 Lawful 이 함께 선다
example : ∃ w : World, w.basis = some .specificCorp ∧ Lawful w ∧ ¬ SpecificLossCorp w := by
  refine ⟨{ basis := some .specificCorp, giftDate := some 20170101, carriedLoss := some true }, rfl, ?_, ?_⟩
  · constructor <;> simp [CalcOk, GainExists, BeforeValueOk, DecreeOk, DeemedDecreeOk, LoanClaimOk, LossCorpOk, ExchangeFormOk,
      ReorgFormOk, CauseOk, ServiceNotLoan, ConvertibleRouteOk, ListingOriginOk, MergerThresholdOk, ServiceValuationOk, ValueIncreaseOk]
  · rintro ⟨_, d, hd, h, _⟩; cases hd; exact absurd h (by decide)
end T3

section T2
open VJK.CIT.AssetCost
-- era 미상: 네 방법 모두 가려진 값
example (w : World) (he : w.era = none)
    (hm : w.method = .contributedAsset ∨ w.method = .mergedAsset ∨ w.method = .mergerShare ∨ w.method = .contributionShare) :
    basis w = some w.undeterminedMeasure := by
  rcases hm with h | h | h | h <;> simp [basis, h, he]
-- 맞음·틀림은 가려진 값과의 비교로 환원된다
example (w : World) (he : w.era = none) (hm : w.method = .mergerShare) (m : Measure) (ho : w.officeBasis = some m) :
    (OfficeRight w ↔ m = w.undeterminedMeasure) ∧ (OfficeWrong w ↔ m ≠ w.undeterminedMeasure) := by
  simp [OfficeRight, OfficeWrong, RentSettled, basis, hm, he, ho, eq_comm]
example (w : World) : ¬ (OfficeRight w ∧ OfficeWrong w) := by
  rintro ⟨⟨_, m, ho, hb⟩, ⟨_, n, n', ho', hb', hne⟩⟩
  rw [ho] at ho'; rw [hb] at hb'; cases ho'; cases hb'; exact hne rfl
-- 남은 갈래: 처분의 측정치가 미상이면 둘 다 부정, 방법 기본값(.other)은 시가로 정해짐
example (w : World) (h : w.officeBasis = none) : ¬ OfficeRight w ∧ ¬ OfficeWrong w := by
  simp [OfficeRight, OfficeWrong, h]
example (w : World) (h : w.method = .other) : basis w = some .marketValue := by simp [basis, h]
-- eraOfDate 경계 하루
example : eraOfDate 19981231 = .old ∧ eraOfDate 19990101 = .r1999 ∧ eraOfDate 20100630 = .r1999 ∧ eraOfDate 20100701 = .r2010 := by decide
end T2
```
