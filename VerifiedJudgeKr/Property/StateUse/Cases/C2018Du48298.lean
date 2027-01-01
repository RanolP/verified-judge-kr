import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2019-09-09 선고 2018두48298 (시유재산변상금부과처분취소청구)

원문: precedent-kr `일반행정/대법원/대법원_2019-09-09_2018두48298.md` (sha256 `a1caffc9d1c3caca…`).
문장 대장: `docs/stateprop72/ledger/2018두48298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2018Du48298

namespace I1

/-!
## 쟁점 2018두48298-1 — 보정용

법원의 결론: 부과 대상이고, 다툰 제외 사유에 해당하지 않는다
[s27] 원문: "공유재산법 제81조 제1항에서 정한 변상금 부과대상인 무단점유에 해당한다고 봄이 타당하다"

**미증명** (vocab_gap): 순환: 다툰 점이 시위용품과 텐트를 두고 한 1인 시위·취침이 유형적·고정적 사용(점유)인지이다. fixedUse를 법원 판단으로 받으면 그 답을 전제로 받는 것이 된다. 바탕 사실(상당한 기간 특정 공간을 물리적으로 차지했고 그 공간을 남이 쓰거나 지나갈 수 없었음)에서 fixedUse를 끌어내는 규칙이 없다. 집회의 자유나 공익 목적이 점유를 정당화하지 않는다는 판단(¬ otherJustified)도 다툰 점이다. 부분 증명은 서울광장이 공유재산이고 허가가 없었다는, 다투지 않은 부분만 말한다. 다툰 점(1인 시위·취침이 점유·사용인지, 정당화되는지)은 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공유재산 및 물품관리법(이하 ‘공유재산법’이라 한다) 제81조에 의한 변상금 부과처분을 하였다" -/
  f1 : w.regime = .localGov ∧ w.act = some .levySurcharge
  /-- [s23] 원문: "행정재산인 서울광장을 공유재산법 제20조 제2항에서 정한 바에 따라" -/
  f2 : w.property = some .localOwned
  /-- [s9] 원문: "광장동편에 대형 천막이 설치된 자전거를 세워놓고 1인 시위를 하였고" -/
  f3 : w.use = some .contested
  /-- [s27] 원문: "피고의 사용·수익허가 또는 광장사용신고 수리 없이" -/
  f4 : w.permit = some .never

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ Unpermitted w := by
  exact ⟨by simp [Covered, hf.f1.1, hf.f2], by simp [Unpermitted, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    act := some .levySurcharge
    property := some .localOwned
    use := some .contested
    permit := some .never }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2018두48298-2 — 보정용

법원의 결론: 실제 무단점유면적보다 넓은 면적과 허가를 전제로 한 사용요율로 변상금을 산정하여 그르다
[s79] 원문: "서울광장 사용료 기준을 그대로 적용하여 최소 사용면적 500㎡를 무단점유면적으로 의제하고 거기에 서울광장 사용료 기준에서 정한 사용요율과 변상금 부과요율 120%를 곱하는 방식으로 변상금을 산정·부과하여서는 아니 된다"

이 판결이 스스로 세운 법리로 증명함: actual_area, permit_rate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "공유재산 및 물품관리법(이하 ‘공유재산법’이라 한다) 제81조에 의한 변상금 부과처분을 하였다" -/
  f1 : w.regime = .localGov ∧ w.act = some .levySurcharge
  /-- [s10] 원문: "이 사건 시위용품이 차지한 공간의 면적은 1.76㎡(= 1.6㎡ × 1.1㎡)이고" -/
  f2 : w.occupiedArea = some 176
  /-- [s11] 원문: "‘서울광장의 최소 사용면적 500㎡’에 관한 사용료를 먼저 산정한 다음 거기에 변상금 부과요율 120%를 곱하는 방식으로 산정하였다" -/
  f3 : w.chargedArea = some 50000
  /-- [s11] 원문: "서울광장조례 제10조 제1항 [별표] ‘광장사용료 기준’에 따라 납부하여야 하는 ‘서울광장의 최소 사용면적 500㎡’에 관한 사용료를 먼저 산정한 다음 거기에 변상금 부과요율 120%를 곱하는 방식으로 산정하였다" -/
  f4 : w.permitTableRate = some true

theorem holding (w : World) (hf : Findings w) : AreaOvercharged w ∧ PermitRateMisused w := by
  exact ⟨⟨hf.f1.1, hf.f1.2, 176, 50000, hf.f2, hf.f3, by decide⟩, hf.f1.1, hf.f1.2, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    act := some .levySurcharge
    occupiedArea := some 176
    chargedArea := some 50000
    permitTableRate := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C2018Du48298
