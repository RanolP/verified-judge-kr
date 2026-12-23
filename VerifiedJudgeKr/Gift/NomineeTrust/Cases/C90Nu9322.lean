import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1991-03-27 선고 90누9322 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-03-27_90누9322.md` (sha256 `81f89a3de91a4f95…`).
문장 대장: `docs/gift45/ledger/90누9322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu9322

namespace I1

/-!
## 쟁점 90누9322-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s9] 원문: "구 상속세법 제32조의2의 증여의제 규정이 적용될 수는 없다고 할 것이어서 같은 취지의 원심판단은 옳고"

**미증명** (no_facts): 법원의 결론은 증여세 회피 목적 없는 명의신탁에는 증여의제 규정이 적용될 수 없다는 것이다(Excepted w, 1990. 12. 31. 개정 전 법리). 규칙의 NoAvoidance는 적용 법률이 제3474호 이후·제4283호 전이라는 것을 요구하는데, 원고 명의로 소유권이전등기를 한 날이 판결문에 없다. 공포번호 표기는 s8에 '1990.12.31. 법률 제3474호로 개정되기 전의 것'으로 적혀 있으나 날짜(1990. 12. 31.)와 번호(제3474호는 1981. 12. 31. 개정)가 서로 맞지 않고, 적힌 번호 그대로 옮기면 Has w 3474가 거짓이 되어 법원의 법리와 반대가 된다. 고쳐 읽을 수 없으므로 lawBefore를 전제로 옮기지 않았다(s8은 법리 문장이어서 인정사실의 출처도 될 수 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 대지와 건물을 매수하였으나" -/
  f1 : w.asset = .land ∨ w.asset = .building
  /-- [s9] 원문: "원고명의의 소유권이전등기를 경료하였다는 것인 바" -/
  f2 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "실질소유자인 위 소외회사가 원고에게 이 사건 부동산에 대한 명의신탁을 한 것" -/
  a1 : w.ownerDiffers
  /-- [s9] 원문: "증여세를 회피하고자 함이 아니었음이 명백하므로" -/
  a2 : ¬ w.giftTaxAvoidance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers ∧ (¬ w.giftTaxAvoidance ∨ ¬ w.avoidance) := by
  refine ⟨?_, ha.a1, Or.inl ha.a2⟩
  simp [Recorded, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu9322
