import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 2008-07-10 선고 2006두1098 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-07-10_2006두1098.md` (sha256 `9b2c6ec91442be57…`).
문장 대장: `docs/vat21/ledger/2006두1098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C2006Du1098

namespace I5

/-!
## 쟁점 2006두1098-5 — 보정용

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s50] 원문: "영세율 적용대상 거래에 해당한다고 판단한 것은 정당하고"

**미증명** (rule_gap): 다툼은 광고대행사가 원고의 준위탁매매인인지(그래서 대행사가 받은 외화를 원고가 받은 것으로 보는지)다. 자기 명의·원고의 계산·영업성에서 준위탁매매인을 끌어내는 요건이 규칙에 없어 그 성격 판단을 전제로 받았는데, 증명하던 목표는 그 전제와 수령 사실을 묶은 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s47] 원문: "광고대행사가 외국법인 광고주로부터 외국환은행을 통하여 원화로 받은 광고료" -/
  f1 : w.payment = some .agentFxBank

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s46] 원문: "이 사건 광고대행사는 자기 명의로 원고의 계산에 의하여 광고용역을 제공하는 것을 영업으로 하는 준위탁매매인에 해당하고" -/
  a1 : w.quasiAgent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payment := some .agentFxBank
    quasiAgent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.VAT.ZeroRate.Cases.C2006Du1098
