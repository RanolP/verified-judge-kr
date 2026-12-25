import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2014-05-16 선고 2011두9935 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-05-16_2011두9935.md` (sha256 `73b0db1233ba9857…`).
문장 대장: `docs/nts14/ledger/2011두9935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2011Du9935

namespace I1

/-!
## 쟁점 2011두9935-1 — 보정용

법원의 결론: 과세처분이 위법하다
[s19] 원문: "원심이 위와 같이 사실인정을 한 것은 결과적으로 옳고"

**미증명** (rule_gap): 실사업자가 누구인지가 다툼이다. 약정·계좌·비용 부담 사실은 있으나 판결은 "종합적으로 고려"하라고만 해 귀속을 끌어내는 규칙이 없고, "실질적으로 소외 1에게 귀속" 판단은 결론 자체다. 마진 공급·과태료 부담 약정은 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고가 생산한 정제유를 원고 명의로 판매하고" -/
  f1 : .holder ∈ w.titled
  /-- [s15] 원문: "원고 명의로 판매하고" -/
  f2 : .behind ∈ w.operated
  /-- [s16] 원문: "직불카드를 독자적으로 관리·사용하면서" -/
  f3 : .behind ∈ w.managed
  /-- [s16] 원문: "임차한 건물의 차임을 소외 1이 부담하였고" -/
  f4 : .behind ∈ w.funded
  /-- [s16] 원문: "원고 명의를 사용하게 되었던" -/
  f5 : w.nameAgreement = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.behind],
    managed := [.behind],
    funded := [.behind],
    nameAgreement := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두9935-2 — 보정용

법원의 결론: 과세처분이 위법하다
[s18] 원문: "판결 결과에 영향을 미치지는 않았다고 할 것이다"

**미증명** (rule_gap): 증명책임 법리(과세관청이 궁극적 증명책임을 진다)의 다툼인데 규칙에 증명책임이 없다. 처분 결론은 실질 귀속 판단에 달려 있어 쟁점 1과 같은 이유로 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고 명의로 판매하고" -/
  f1 : .holder ∈ w.titled
  /-- [s16] 원문: "직불카드를 독자적으로 관리·사용하면서" -/
  f2 : .behind ∈ w.managed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    managed := [.behind] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Substance.Cases.C2011Du9935
