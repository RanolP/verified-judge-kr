import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 1982-09-14 선고 80누514 (의사면허취소처분등취소)

원문: precedent-kr `일반행정/대법원/대법원_1982-09-14_80누514.md` (sha256 `e08231f2f52e3c0c…`).
문장 대장: `docs/med66/ledger/80누514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C80Nu514

namespace I1

/-!
## 쟁점 80누514-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 없다
[s10] 원문: "원고가 위 국가고시에서 시험부정을 하였음을 전제로 한 위 의사면허취소 처분은 위법하다"

**미증명** (vocab_gap): 순환: 다툰 점이 시험 부정행위가 있었는지(examFraud의 값) 그 자체다. 법원은 증거를 배척하고 성적(205.45점, 합격점 168점)·문제 유형 분리·좌석 배치 등에서 '부정을 하였다고 보기 어렵다'고 평가했는데, 이 사정들은 어휘에 없고 결론 구절만으로 examFraud = some false를 두면 순환이다. 또 ¬ RevokeGround는 처분이 들지 않은 다른 취소사유가 모두 없다는 사실까지 요구하는데 판결문은 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1976.2.14자로 원고에 대한 의사면허취소 처분한 사실" -/
  f1 : w.dispDate = some 19760214

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19760214 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 80누514-2 — 보정용

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s12] 원문: "의사면허를 취소하는 처분에 법률상의 하자가 있는지의 여부는 사법심사의 범위에 속하는 것"

**미증명** (rule_gap): 사법심사의 범위에 관한 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1976.2.14자로 원고에 대한 의사면허취소 처분한 사실" -/
  f1 : w.dispDate = some 19760214

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19760214 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C80Nu514
