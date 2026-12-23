import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1991-03-27 선고 90누8329 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-27_90누8329.md` (sha256 `61399b1af844cb39…`).
문장 대장: `docs/gift45/ledger/90누8329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu8329

namespace I1

/-!
## 쟁점 90누8329-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s8] 원문: "구 상속세법 제32조의2를 적용하여 증여한 것으로 의제할 수는 없는 것이라고 판단하였는바, 관계증거 및 기록과 관계법령의 규정내용에 비추어 볼 때, 원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): 법원의 결론은 증여세 회피 목적이 없는 명의신탁이어서 증여로 의제할 수 없다는 것이다(Excepted w, 1990. 12. 31. 개정 전 법리). 규칙의 NoAvoidance는 적용 법률이 제3474호 이후·제4283호 전이라는 것을 요구하는데, 판결문은 '구 상속세법 제32조의2'라고만 하고 공포번호를 적지 않았고 명의개서일도 없다. 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "소외 한호항공주식회사의 이 사건 주식" -/
  f3 : w.asset = .share
  /-- [s8] 원문: "원고 앞으로 양도를 원인으로 한 명의개서가 된 것" -/
  f4 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고는 그 주식의 소유자 명의만을 보유한데 지나지 않고 실질적으로는 아무런 권리도 취득하지 못한 것이므로" -/
  a1 : w.ownerDiffers
  /-- [s8] 원문: "이 사건 주식에 관한 위 명의신탁은 증여세 회피의 목적이 없이 이루어진 진정한 의미의 명의신탁" -/
  a2 : ¬ w.giftTaxAvoidance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Target w ∧ Recorded w ∧ w.ownerDiffers ∧ (¬ w.giftTaxAvoidance ∨ ¬ w.avoidance) := by
  refine ⟨?_, ?_, ha.a1, Or.inl ha.a2⟩
  · simp [Target, hf.f3]
  · simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .share
    record := .shareRegister
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu8329
