import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1981-06-09 선고 80누545 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-06-09_80누545.md` (sha256 `e7754f769bc6da4e…`).
문장 대장: `docs/nts14/ledger/80누545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C80Nu545

namespace I1

/-!
## 쟁점 80누545-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s14] 원문: "명의수탁자인 원고가 아니라 위 종중"

이 판결이 스스로 세운 법리로 증명함: truster_own_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고 명의로 등기부상 등재되었던" -/
  f1 : .holder ∈ w.titled
  /-- [s8] 원문: "종중결의를 거쳐 위 각 임야를 매각하게 된" -/
  f2 : .behind ∈ w.disposed
  /-- [s8] 원문: "위 종중의 소유인데 1972.4.12 그 소유권보존등기를 함에 있어서 편의상 위 종중 대표자인 원고 명의로 등기부상 등재되었던" -/
  f3 : w.nameAgreement = true
  /-- [s8] 원문: "1977.9.5" -/
  f4 : w.date = some 19770905
  /-- [s15] 원문: "양도소득세를 원고에 부과한 피고의 본건 처분" -/
  f5 : w.taxed = some .holder

theorem holding (w : World) (hf : Findings w) : TitledNonSellerNotTransferor w := by
  exact ⟨hf.f1, .truster hf.f3 hf.f2, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    disposed := [.behind],
    date := some 19770905,
    taxed := some .holder,
    nameAgreement := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C80Nu545
