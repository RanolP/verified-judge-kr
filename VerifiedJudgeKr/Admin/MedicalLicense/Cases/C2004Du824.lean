import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2004-07-22 선고 2004두824 (의사면허자격정지처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2004-07-22_2004두824.md` (sha256 `21b4a18dd6a1749a…`).
문장 대장: `docs/med66/ledger/2004두824.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2004Du824

namespace I1

/-!
## 쟁점 2004두824-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 없다
[s8] 원문: "이는 법 제53조 제1항 제6호에 정한 의사면허 자격정지처분의 사유가 된다고 할 수 없다"

**미증명** (vocab_gap): 순환: 원고가 알고도 묵인한 것이 사주인지도 다투어졌다. 규칙으로 사유가 없다고 하려면 원고가 시키지 않았다는 사실(ordered = some false)이 필요한데, 판결문에는 사주라고 볼 수 없다는 결론만 있고 시킨 일이 없다는 인정이 따로 없다. 묵인을 옮길 어휘도 없다. 원고가 시킨 경우가 아니면 사유가 설 수 없다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고의 사용인인 소외인이 영리를 목적으로 환자를 소개·알선하는 행위를 하였고" -/
  f1 : w.actor = some .employee

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SuspGroundMet w → w.ordered = some true := by
  rintro ⟨h, _⟩
  rcases h with h | h
  · rw [hf.f1] at h; cases h
  · exact h.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .employee }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2004Du824
