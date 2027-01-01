import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2020-01-16 선고 2016두35854 (법인세부과처분취소·지방소득세부과처분취소·지방소득세부과처분취소·지방소득세부과처분취소·지방소득세부과처분취소·지방소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2020-01-16_2016두35854_35861_35878_35885_35892_35908.md` (sha256 `04bd1697d6547d3f…`).
문장 대장: `docs/pit127/ledger/2016두35854.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2016Du35854

namespace I1

/-!
## 쟁점 2016두35854-1 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s28] 원문: "이 사건 SICAV가 룩셈부르크의 거주자가 아님을 전제로 한 이 사건 처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: exempt_still_resident
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이 사건 SICAV는 룩셈부르크의 법인세 납세의무자이나" -/
  f1 : w.luxTaxpayer = true
  /-- [s23] 원문: "룩셈부르크의 집합투자기구에 관한 법에 의하여 법인세가 면제된다" -/
  f2 : w.luxExemptByFundLaw = true
  /-- [s10] 원문: "룩셈부르크의 집합투자기구에 관한 법에 의하여 설립된 회사 형태의 집합투자기구들인" -/
  f3 : w.luxIncorporated = true
  /-- [s15] 원문: "이 사건 SICAV가 한·룩 조세조약 제4조에서 정한 룩셈부르크의 거주자나" -/
  f4 : DenialReason.notResident ∈ w.denialReasons

theorem holding (w : World) (hf : Findings w) : DenialReasonFails w .notResident := by
  exact ⟨hf.f4, hf.f3, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    luxTaxpayer := true
    luxExemptByFundLaw := true
    luxIncorporated := true
    denialReasons := [.notResident] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016두35854-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s44] 원문: "이 사건 SICAV가 이 사건 배당 등의 수익적 소유자가 아님을 전제로 한 이 사건 처분은 위법하다"

**미증명** (rule_gap): 쟁점은 배당·이자를 받은 자가 조약상 수익적 소유자인지다. 법원 스스로 "제반 사정을 종합하여" 판단하는 것이 곧 다툼이어서, 그 판단을 전제로 받으면 결론을 받는 것이 된다. 규칙을 만들지 않았다.
-/

end I2

namespace I3

/-!
## 쟁점 2016두35854-3 — 검증용(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s65] 원문: "지주회사임을 전제로 한 이 사건 처분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: art28_holding
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s35] 원문: "투자자들이 투자이익을 누릴 수 있도록 하는 것을 유일한 사업목적으로 하는" -/
  f1 : w.solePurpose = some .investmentReturns
  /-- [s57] 원문: "이 사건 SICAV에 대하여 법인세를 면제하였는데" -/
  f2 : w.luxExemptByFundLaw = true
  /-- [s15] 원문: "같은 조약 제28조에서 정한 지주회사에 해당한다는 이유로" -/
  f3 : DenialReason.art28Holding ∈ w.denialReasons

theorem holding (w : World) (hf : Findings w) : DenialReasonFails w .art28Holding := by
  refine ⟨hf.f3, ?_⟩
  rintro ⟨h, _⟩
  rw [hf.f1] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    solePurpose := some .investmentReturns
    luxExemptByFundLaw := true
    denialReasons := [.art28Holding] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C2016Du35854
