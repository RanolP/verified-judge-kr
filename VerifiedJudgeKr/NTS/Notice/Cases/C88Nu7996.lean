import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1989-11-10 선고 88누7996 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-10_88누7996.md` (sha256 `5229bc4219500db3…`).
문장 대장: `docs/ntc9/ledger/88누7996.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C88Nu7996

namespace I1

/-!
## 쟁점 88누7996-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s98] 원문: "원고 오직택에 대한 이 사건 과세처분이 위법하다고 본 원심의 위와 같은 판단은 결론이 정당하고"

이 판결이 스스로 세운 법리로 증명함: per_person_heirs
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "산출된 상속세 금 233,515,620원" -/
  f1 : w.tax = some .inheritance
  /-- [s13] 원문: "원고 오직택, 김형숙, 오영순, 오영진, 오영제 등 5인이 위 망인의 유산을 상속하였다" -/
  f2 : w.coHeirs = true
  /-- [s18] 원문: "상속인들 5인 각자가 납부할 세액과 그 계산의 명세를 기재하지 않은" -/
  f3 : .perPerson ∈ w.missing

theorem holding (w : World) (hf : Findings w) : NoCure w → Unlawful w := by
  intro h
  exact ⟨.perPerson, .heirs hf.f1 hf.f2, Or.inl hf.f3, h .perPerson⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    coHeirs := true
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 88누7996-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s144] 원문: "심리를 제대로 하지 아니하였거나"

**미증명** (court_undetermined): 1인 통지의 효력은 오직택이 시행령 제19조 제2항 각 호의 자일 때에만 모두에게 미친다(s138). 그 지위를 심리하지 않았다며 파기환송했다. 예전 값 lawful과 달리 결론 없음으로 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "상속인들 5인 각자가 납부할 세액과 그 계산의 명세를 기재하지 않은" -/
  f1 : .perPerson ∈ w.missing

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C88Nu7996
