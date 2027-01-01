import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2008-09-25 선고 2006도4652 (뇌물공여·약사법위반·사기·의료법위반)

원문: precedent-kr `형사/대법원/대법원_2008-09-25_2006도4652.md` (sha256 `409f08235f287476…`).
문장 대장: `docs/med66/ledger/2006도4652.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2006Do4652

namespace I1

/-!
## 쟁점 2006도4652-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s12] 원문: "위 의료법 위반죄의 죄책을 면할 수 없다고 본 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: dup_open, dup_same_place
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고인 1이 같은 장소에서 자신의 명의 및 피고인이 고용한 다른 2명의 의사 명의로 모두 3개의 의원 개설 신고를 한" -/
  f1 : w.ownClinic = some true
  /-- [s12] 원문: "피고인 1이 같은 장소에서 자신의 명의 및 피고인이 고용한 다른 2명의 의사 명의로 모두 3개의 의원 개설 신고를 한" -/
  f2 : w.openedSecond = some true
  /-- [s12] 원문: "사실상 하나의 의원처럼 직접 운영하면서 그 환자들에 대한 의료행위를 한" -/
  f3 : w.practicedSecond = some true
  /-- [s12] 원문: "다른 2명의 의사 명의로" -/
  f4 : w.secondCorp = some false

theorem holding (w : World) (hf : Findings w) : DupClinic w := by
  exact Or.inl ⟨hf.f1, hf.f2, hf.f4, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownClinic := some true
    openedSecond := some true
    practicedSecond := some true
    secondCorp := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2006Do4652
