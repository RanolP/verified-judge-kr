import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2009-06-25 선고 2009도3387 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2009-06-25_2009도3387.md` (sha256 `85d9861c4a5d364a…`).
문장 대장: `docs/mil88/ledger/2009도3387.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2009Do3387

namespace I1

/-!
## 쟁점 2009도3387-1 — 보정용

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s18] 원문: "이 사건 주위적 공소사실에 대하여는 그 범죄의 증명이 없는 때에 해당한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: actual_receipt
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "현역입영통지서의 수령을 거부하였다고 인정" -/
  f1 : w.receiver = some .refused

theorem holding (w : World) (hf : Findings w) : ¬ Evasion w := by
  refine not_evasion_of_not_received w ?_
  simp [Received, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receiver := some .refused }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009도3387-2 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s9] 원문: "이 사건 예비적 공소사실을 유죄로 판단한 것은 정당하고"

**미증명** (no_facts): 수령 거부는 인정되었으나 "정당한 사유 없이"는 다툰 점에 대한 평가이고, 어떤 이유로 거부했는지는 판결문에 없다. 평가를 전제로 받으면 순환이므로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "현역입영통지서의 수령을 거부하였다고 인정" -/
  f1 : w.receiver = some .refused

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : RefusedReceipt w := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    receiver := some .refused }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MilitaryService.Cases.C2009Do3387
