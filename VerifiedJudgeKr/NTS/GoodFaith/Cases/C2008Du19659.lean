import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2011-05-13 선고 2008두19659 (조세 감면거부 처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-13_2008두19659.md` (sha256 `69eff5ad866ca92f…`).
문장 대장: `docs/nts15/ledger/2008두19659.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2008Du19659

namespace I1

/-!
## 쟁점 2008두19659-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s31] 원문: "신의성실의 원칙에 위반된다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: changed_circumstances
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2000. 12. 28. 이 사건 기술을 수반하는 사업이" -/
  f1 : w.statementDate = some 20001228

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "해당하지 않게 된 이후에 이루어진 이 사건 투자" -/
  a1 : w.circumstancesChanged

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ AuthorityBreach w := by
  intro ⟨_, _, _, _, h, _⟩
  exact h ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statementDate := some 20001228
    circumstancesChanged := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2008Du19659
