import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2017-04-20 선고 2015두45700 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-20_2015두45700.md` (sha256 `7b39d9c80ce058ca…`).
문장 대장: `docs/gift38/ledger/2015두45700.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2015Du45700

namespace I1

/-!
## 쟁점 2015두45700-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s25] 원문: "무효인 이 사건 시행령 조항에 근거하여 이루어진 것으로서 위법"

이 판결이 스스로 세운 법리로 증명함: void_decree
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "결손금이 있는 하이메트 주식회사에 이 사건 주식을 증여" -/
  f1 : w.basis = some .specificCorp
  /-- [s24] 원문: "이 사건 시행령 조항에 따라 이 사건 주식의 가액에 각자의 보유주식 비율을 곱하여" -/
  f2 : w.decree316 = some 18177

theorem holding (w : World) (hf : Findings w) : ¬ Lawful w := by
  intro h
  exact h.decree hf.f1 18177 hf.f2 (Or.inl rfl)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    decree316 := some 18177 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2015Du45700
