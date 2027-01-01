import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1989-04-11 선고 86누33 (소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-04-11_86누33.md` (sha256 `f49bb91688f5a311…`).
문장 대장: `docs/pit127/ledger/86누33.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C86Nu33

namespace I1

/-!
## 쟁점 86누33-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "증거없이 사실을 인정하였거나 심리를 다하지 아니한 위법을 저지른 것이라 할 것이므로"

**미증명** (court_undetermined): 어음할인 이자를 현실로 지급했다고 인정할 자료가 없다며 원심의 사실인정을 깨고 환송했다. 지급 여부를 법원이 확정하지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 86누33-2 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s12] 원문: "원심의 위와 같은 잘못은 판결결과에 아무런 영향이 없으므로"

**미증명** (rule_gap): 다툼은 수령자가 전달자에 불과하고 실지소득자가 따로 있어도 지급자에게 원천징수의무가 있는지다. 규칙의 지급자 요건(PayerOfIncome)은 수령자를 보지 않으므로 그것만 증명하면 어느 쪽이 이겨도 서는 약한 목표가 된다. 판결은 이 점을 이 사건에 한정한 문장으로만 적었다.
-/

end I2

namespace I3

/-!
## 쟁점 86누33-3 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s14] 원문: "공동사업자에 해당하므로 이 사건 세금을 연대하여 납부할 의무가 있고"

이 판결이 스스로 세운 법리로 증명함: joint_undertaking
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고들이 부부로서 대외합작은행의 설립을 공동으로 추진하면서" -/
  f1 : w.jointlyConducted = true
  /-- [s13] 원문: "그 소요자금을 마련하고자 원심판시와 같은 어음거래를 하였다면" -/
  f2 : w.taxFromJointFunding = true

theorem holding (w : World) (hf : Findings w) : JointLiability w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointlyConducted := true
    taxFromJointFunding := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C86Nu33
