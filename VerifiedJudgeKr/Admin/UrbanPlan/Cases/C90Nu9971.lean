import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1991-11-26 선고 90누9971 (토지수용재결처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1991-11-26_90누9971.md` (sha256 `f7c55b758d26be86…`).
문장 대장: `docs/plan48/ledger/90누9971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C90Nu9971

namespace I1

/-!
## 쟁점 90누9971-1 — 검증용(사후 검증)

법원의 결론: 시행기간 안에 재결신청이 없어 당초 실시계획 인가가 실효했다
[s11] 원문: "효력을 상실하게 되었다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: expiry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제25조" -/
  f1 : w.law = some .old
  /-- [s11] 원문: "1986.6.부터 1987.12.20.까지로 한 도시계획사업실시계획인가 고시" -/
  f2 : w.periodEnd = some 19871220
  /-- [s11] 원문: "수용재결신청은 1988.5.6.에 하였다" -/
  f3 : w.appliedOn = some 19880506

theorem holding (w : World) (hf : Findings w) : PlanExpired w := by
  exact Or.inr ⟨19871220, 19880506, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    periodEnd := some 19871220
    appliedOn := some 19880506 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누9971-2 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 당연무효는 아니다
[s16] 원문: "중대하고 명백한 것이라고 볼 수 없어 이는 취소사유에 지나지 아니한다"

**미증명** (rule_gap): 순환: 고시 사항을 빠뜨린 변경인가가 새 인가의 요건을 갖췄는지(reapprovalMeets), 그 흠이 중대·명백한지가 다툰 점이라 전제로 받지 않았다. 87누1141은 토지세목의 누락만 말하고, 소유자·관계인까지 빠진 흠을 취소사유로 본 것은 당초 고시와 같다는 취지로 생략했다는 이 사건 사정에 대한 적용 문장(s16)뿐이라 규칙으로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제25조" -/
  f1 : w.law = some .old
  /-- [s11] 원문: "1988.4.20. 인천직할시고시 제1302호로" -/
  f3 : w.reapprovedOn = some 19880420
  /-- [s11] 원문: "1988.9.30.까지로 변경고시하였고" -/
  f4 : w.reapprovedEnd = some 19880930

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    reapprovedOn := some 19880420
    reapprovedEnd := some 19880930 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 90누9971-3 — 검증용(사후 검증)

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s17] 원문: "이 사건 수용재결처분의 취소를 구할 수는 없다"

**미증명** (rule_gap): 순환: 기간이 끝난 뒤의 변경인가(1988. 4. 20.)가 새 인가로서 효력이 있는지가 원심과 갈린 점이라 reapprovalMeets를 전제로 받지 않았다. 고시 누락이 취소사유에 그친다는 규칙은 이 사건 적용 문장(s16)뿐이고, 불가쟁력이 생긴 인가의 흠은 재결 단계에서 다툴 수 없다는 법리(s17)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제25조" -/
  f1 : w.law = some .old
  /-- [s11] 원문: "수용재결신청은 1988.5.6.에 하였다" -/
  f2 : w.appliedOn = some 19880506
  /-- [s11] 원문: "1988.4.20. 인천직할시고시 제1302호로" -/
  f3 : w.reapprovedOn = some 19880420
  /-- [s11] 원문: "1988.9.30.까지로 변경고시하였고" -/
  f4 : w.reapprovedEnd = some 19880930
  /-- [s11] 원문: "1986.6.부터 1987.12.20.까지로 한 도시계획사업실시계획인가 고시" -/
  f5 : w.periodEnd = some 19871220

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    appliedOn := some 19880506
    reapprovedOn := some 19880420
    reapprovedEnd := some 19880930
    periodEnd := some 19871220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.UrbanPlan.Cases.C90Nu9971
