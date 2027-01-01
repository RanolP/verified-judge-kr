import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2013-10-11 선고 2013두10687 (재산세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-10-11_2013두10687.md` (sha256 `8d10b5ae93c980e0…`).
문장 대장: `docs/ltx106/ledger/2013두10687.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2013Du10687

namespace I1

/-!
## 쟁점 2013두10687-1 — 보정용

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s12] 원문: "이 사건 처분은 적법하다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: lease_not_supply
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "한국토지공사가 외국인투자유치시설 용지로 보유한 토지" -/
  f1 : w.ownerKlc = true
  /-- [s11] 원문: "각 임대기간 20년으로 정하여 임대하되" -/
  f2 : w.leased = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "한국토지공사가 이 사건 토지를 임대한 후 매각할 예정이었다고 할 수 없어" -/
  a1 : ¬ w.saleAfterLease

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.otherClass → GeneralAgg [.klcSupply] w := by
  refine generalAgg_one ?_
  intro ⟨_, h⟩
  exact ha.a1 (h hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownerKlc := true
    leased := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2013Du10687
