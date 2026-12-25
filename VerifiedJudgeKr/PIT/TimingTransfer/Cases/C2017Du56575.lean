import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 2018-09-13 선고 2017두56575 (종합소득세경정청구거부처분취소청구의소)

원문: precedent-kr `세무/대법원/대법원_2018-09-13_2017두56575.md` (sha256 `265365d378e2cf81…`).
문장 대장: `docs/pit39/ledger/2017두56575.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C2017Du56575

namespace I2

/-!
## 쟁점 2017두56575-2 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s24] 원문: "이 사건 처분은 적법하다"

이 판결이 스스로 세운 법리로 증명함: disputedClaim
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "쟁점금액을 2012년 귀속 근로소득에 포함" -/
  f1 : w.item = Item.claim
  /-- [s21] 원문: "경정청구를 거부하는 이 사건 처분" -/
  f2 : w.disp = true
  /-- [s21] 원문: "2012년도 귀속 종합소득세 신고" -/
  f3 : w.year = some 2012
  /-- [s19] 원문: "2012. 4. 20. △△△가 원고를 비롯하여 소외 1, 소외 2에게 총 30억 4,000만 원을 지급하되, 위 금원 중 원고는 8억 4,000만 원의 쟁점금액을 안분하여 보유하는 것으로 이 사건 조정이 성립되었다" -/
  f4 : w.litigationFinal = some 20120420

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "이러한 분쟁이 그 경위나 사안의 성질 등에 비추어 명백히 부당하다고 볼 수 없는" -/
  a1 : w.disputeReasonable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Upheld w := by
  exact Or.inl ⟨hf.f2, 20120420, Ref.disputed _ hf.f4 ha.a1, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.claim
    disp := true
    year := some 2012
    litigationFinal := some 20120420 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.TimingTransfer.Cases.C2017Du56575
