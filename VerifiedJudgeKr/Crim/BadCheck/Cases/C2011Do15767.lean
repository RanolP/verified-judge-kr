import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2014-02-13 선고 2011도15767 (무고·부정수표단속법위반·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2014-02-13_2011도15767.md` (sha256 `4dbf6369add21a75…`).
문장 대장: `docs/badcheck2/ledger/2011도15767.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2011Do15767

namespace I1

/-!
## 쟁점 2011도15767-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s26] 원문: "객관적 사실에 반하는 허위임이 합리적 의심 없이 증명되었다고 단정하기 어렵다"

**미증명** (other): 순환: 신고가 허위인지가 다툰 점이고, 판결문은 허위임이 증명되지 않았다고만 한다. 증명 부족을 신고가 진실이었다는 사실로 옮기면 구절보다 더 말하게 되고 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표 단속법 제4조" -/
  f1 : w.charge = .falseReport
  /-- [s24] 원문: "대표이사인 피고인의 결재 없이" -/
  f2 : w.reporter = some .drawerCorpRep

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ReportSubject w := by
  exact Or.inr (Or.inl hf.f2)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport
    reporter := some .drawerCorpRep }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2011Do15767
