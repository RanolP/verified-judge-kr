import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 1988-11-22 선고 87누545 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-11-22_87누545.md` (sha256 `2837d21f565ddd50…`).
문장 대장: `docs/ntc9/ledger/87누545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C87Nu545

namespace I1

/-!
## 쟁점 87누545-1 — hold-out(사후 검증)

법원의 결론: 고지의 하자 때문에 처분이 위법하다
[s16] 원문: "원고 강덕성을 제외한 나머지 원고들에 대한 위와 같은 원심판단은 앞에서 설시한 바에 따른 것으로"

이 판결이 스스로 세운 법리로 증명함: per_person_heirs
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이 사건 상속세를 부과함에 있어" -/
  f1 : w.tax = some .inheritance
  /-- [s17] 원문: "공동상속인인 원고들" -/
  f2 : w.coHeirs = true
  /-- [s16] 원문: "납세의무자별로 부담할 세액과 그 계산내역을 기재하지 않은 내용의 고지서" -/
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
## 쟁점 87누545-2 — hold-out(사후 검증)

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s17] 원문: "원심이 같은 원고에 대한 이 사건 부과처분을 당연무효라고 판단한 것은 행정처분의 무효에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: omission_voidable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "납세의무자별로 부담할 세액과 그 계산내역을 기재하지 않은 내용의 고지서" -/
  f1 : .perPerson ∈ w.missing

theorem holding (w : World) (hf : Findings w) : OmissionNotVoid w .perPerson := by
  exact ⟨hf.f1, Or.inl rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C87Nu545
