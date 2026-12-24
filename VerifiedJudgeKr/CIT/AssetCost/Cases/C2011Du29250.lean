import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2013-06-14 선고 2011두29250 (법인세등 부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-06-14_2011두29250.md` (sha256 `b2892da63457a077…`).
문장 대장: `docs/cit41/ledger/2011두29250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2011Du29250

namespace I1

/-!
## 쟁점 2011두29250-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s17] 원문: "시가로 볼 수 없다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "교환거래에 의하여 주식회사 오리온시네마네트워크에 캐치원 사업부를 양도하고 이 사건 주식을 취득한" -/
  f1 : w.method = .exchange
  /-- [s15] 원문: "이 사건 주식의 취득 당시 시가가 캐치원 사업부의 장부가액과 같다는 전제에서" -/
  f2 : w.officeBasis = some .givenBookValue

theorem holding (w : World) (hf : Findings w) : OfficeWrong w := by
  exact ⟨.givenBookValue, .marketValue, hf.f2, by simp [basis, hf.f1], by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    method := .exchange
    officeBasis := some .givenBookValue }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2011Du29250
