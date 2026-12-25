import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1983-04-26 선고 83누91 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-26_83누91.md` (sha256 `dfe12f09a97816e9…`).
문장 대장: `docs/nts14/ledger/83누91.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C83Nu91

namespace I1

/-!
## 쟁점 83누91-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s9] 원문: "양도소득세 부과처분은 위법하다고 판단"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고 명의의 소유권이 전등기를 경료" -/
  f1 : .holder ∈ w.titled
  /-- [s9] 원문: "위 대지와 건물을 소외 이 철수에게 대금 2,500만원에 매도" -/
  f2 : .behind ∈ w.disposed
  /-- [s9] 원문: "대금 2,500만원에 매도" -/
  f3 : .behind ∈ w.received
  /-- [s9] 원문: "1980.4.13" -/
  f4 : w.date = some 19800413
  /-- [s9] 원문: "원고가 이 사건 대지와 건물을 취득하여 양도한 것으로는 볼 수 없다 하여 이 사건 양도소득세 부과처분" -/
  f5 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : TitledNonSellerNotTransferor w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    disposed := [.behind],
    received := [.behind],
    date := some 19800413,
    taxed := some .holder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C83Nu91
