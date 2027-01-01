import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1986-08-19 선고 85누415 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-08-19_85누415.md` (sha256 `ce1088be59124ae3…`).
문장 대장: `docs/nts14/ledger/85누415.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C85Nu415

namespace I1

/-!
## 쟁점 85누415-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s9] 원문: "이 사건 처분은 위법한 것이라고 판단"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 명의를 빌려 이 사건 임야에 관한 소유권이전등기를 경료" -/
  f1 : .holder ∈ w.titled
  /-- [s9] 원문: "소유권이전등기를 경료하여 두었다가 이를 전매한" -/
  f2 : .behind ∈ w.disposed
  /-- [s9] 원문: "원고의 명의를 빌려 이 사건 임야에 관한 소유권이전등기를 경료하여 두었다가" -/
  f3 : w.nameAgreement = true
  /-- [s9] 원문: "원고에 대하여 양도소득세등을 부과한 피고의 이 사건 처분" -/
  f4 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : TitledNonSellerNotTransferor w := by
  exact ⟨hf.f1, .truster hf.f3 hf.f2, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    disposed := [.behind],
    taxed := some .holder,
    nameAgreement := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C85Nu415
