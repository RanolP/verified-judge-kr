import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2000-11-28 선고 99두3089 (상속세등부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_2000-11-28_99두3089.md` (sha256 `289bbfbd2a291d5c…`).
문장 대장: `docs/ntc9/ledger/99두3089.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C99Du3089

namespace I1

/-!
## 쟁점 99두3089-1 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s9] 원문: "과세처분의 고지절차 및 과세처분의 부존재 또는 무효사유 등에 관한 법리오해의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: rep_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법" -/
  f1 : w.tax = some .inheritance
  /-- [s8] 원문: "피고가 1995. 1. 4. 이 사건 과세처분을 함에 있어" -/
  f2 : w.noticeDate = some 19950104
  /-- [s8] 원문: "호주상속인인 위 소외 1" -/
  f3 : w.servedRep = some .headSuccessor
  /-- [s8] 원문: "각 상속인별로 부담할 구체적 세액을 납세고지서에 기재하거나 그것이 기재된 계산명세서를 첨부하지 아니함으로써" -/
  f4 : .perPerson ∈ w.missing

theorem holding (w : World) (hf : Findings w) : EffectiveToAll w ∧ OmissionNotVoid w .perPerson := by
  exact ⟨⟨hf.f1, Or.inl ⟨19950104, hf.f2, by decide, by decide⟩, _, hf.f3⟩, hf.f4, Or.inl rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    noticeDate := some 19950104
    servedRep := some .headSuccessor
    missing := [.perPerson] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Notice.Cases.C99Du3089
