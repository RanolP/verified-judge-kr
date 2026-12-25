import VerifiedJudgeKr.Gift.Presumption.Rules

/-!
# 대법원 1987-07-07 선고 87누95 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-07_87누95.md` (sha256 `90d5ddbc17da0ab1…`).
문장 대장: `docs/gift44/ledger/87누95.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Presumption.Cases.C87Nu95

namespace I1

/-!
## 쟁점 87누95-1 — hold-out(사후 검증)

법원의 결론: 증여로 추정할 수 없다(요건이 없거나 양도가 없거나 적용 제외에 해당한다)
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: trust_return, void_cause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "상속세법 제34조 제1항" -/
  f1 : w.statute = .inheritanceTaxAct
  /-- [s10] 원문: "전업사를 경영하던 원고의 남편인 위 강대석" -/
  f2 : w.transferee = .spouse
  /-- [s10] 원문: "1984.9.28 의정부시의 승인을 받은 다음 말소되지 아니한 채 남아 있는 위 강대석명의의 제2등기에 터잡아 같은해 10.2, 같은해 9.29자 매매를 원인으로 하여 원고명의의 소유권이전등기를 경료하자" -/
  f3 : w.transferDate = 19841002
  /-- [s10] 원문: "위 강대석명의의 제2등기에 터잡아 같은해 10.2, 같은해 9.29자 매매를 원인으로 하여 원고명의의 소유권이전등기를 경료하자" -/
  f4 : w.conveyed = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "제2등기에 터잡아 이루어진 원고명의의 소유권이전등기 역시 그 효력이 없다 할 것이니" -/
  a1 : w.transferVoid
  /-- [s10] 원문: "이는 원고가 분양명의를 위 강대석에게 신탁하였다가 이를 해지하여 원고앞으로 되돌려 놓은 것에 불과하다고 보아야 할 것이므로" -/
  a2 : w.trustReturn

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoTransfer w := by
  exact noTransfer_of_void w (Or.inl ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statute := .inheritanceTaxAct
    transferee := .spouse
    transferDate := 19841002
    conveyed := true
    transferVoid := True
    trustReturn := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Presumption.Cases.C87Nu95
