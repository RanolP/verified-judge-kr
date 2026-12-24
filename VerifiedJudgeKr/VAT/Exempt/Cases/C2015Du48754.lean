import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2017-07-11 선고 2015두48754 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2015두48754.md` (sha256 `499f3e144e24429c…`).
문장 대장: `docs/vat26/ledger/2015두48754.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2015Du48754

namespace I2

/-!
## 쟁점 2015두48754-2 — 검증용(사후 검증)

법원의 결론: 면세 대상이 아니다
[s34] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이"

이 판결이 스스로 세운 법리로 증명함: entrustmentIsLease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "이 사건 노인복지시설’이라 한다)의 수탁운영자로 결정하였다" -/
  f1 : w.facilityEntrusted = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "이 사건 의료재단은 자기의 책임과 계산으로 이 사건 노인복지시설을 독립적으로 운영하여 왔고" -/
  a1 : w.operatorOwnAccount = true

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ GovernmentSupply w := by
  simp [GovernmentSupply, hf.f1, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    facilityEntrusted := true
    operatorOwnAccount := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C2015Du48754
