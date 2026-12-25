import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2011-07-14 선고 2009두5008 (재산세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-14_2009두5008.md` (sha256 `245c1f3797f01f34…`).
문장 대장: `docs/ltx106/ledger/2009두5008.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2009Du5008

namespace I1

/-!
## 쟁점 2009두5008-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 위법하다(파기환송은 그 방향)
[s10] 원문: "‘발전시설 또는 송전·변전시설에 직접 사용하고 있는 토지’에 해당한다고 본 원심의 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: direct_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "경계구역 내의 토지는 원자력 발전시설 그 자체가 들어서 있고" -/
  f1 : w.facilityOnLand = true

theorem holding (w : World) (hf : Findings w) : DirectUse w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    facilityOnLand := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009두5008-2 — 보정용

법원의 결론: 과세관청이 적용한 구분이 위법하다(파기환송은 그 방향)
[s10] 원문: "‘발전시설 또는 송전·변전시설에 직접 사용하고 있는 토지’에 해당한다고 본 원심의 판단은 정당"

**미증명** (rule_gap): 제한구역 토지는 시설이 들어선 토지가 아니어서 "가동·운영에 필수불가결" 여부만 남는다. 확보 강제·허가취소 사유에서 필수불가결을 끌어내는 일반 법리는 판결에 없고, 필수불가결 판단을 전제로 받으면 곧 결론이라 순환이다.
-/

end I2

namespace I3

/-!
## 쟁점 2009두5008-3 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s11] 원문: "필수불가결한 토지라고 보기는 어렵고"

**미증명** (rule_gap): 시설이 들어서 있지 않다는 사실은 옮겼으나, 필수불가결하지 않다는 것은 다툼의 판단 그 자체라 전제로 받지 않았다. 원자 사실에서 끌어내는 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그 외의 토지는 나대지, 보안유지를 위한 임야, 공원용지 등으로 이용되고 있을 뿐" -/
  f1 : w.facilityOnLand = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    facilityOnLand := false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.LocalTax.PropertyClass.Cases.C2009Du5008
