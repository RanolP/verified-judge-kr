import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1989-12-22 선고 88누5464 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-22_88누5464.md` (sha256 `1c304416aafa6201…`).
문장 대장: `docs/gift45/ledger/88누5464.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C88Nu5464

namespace I1

/-!
## 쟁점 88누5464-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s11] 원문: "원고의 이 사건 등기취득은 매도인이 법인 앞으로 등기이전을 하여 주지 아니하기 때문에 이루어진 것으로 추인되고 원고에게 조세회피의 목적이 있었다고 보기도 어려울 것이다"

**미증명** (no_facts): 조세회피 목적이 없어 적용이 배제된다는 결론(Excepted w)을 규칙으로 끌어내려면 적용 법률이 제3474호 이후·제4283호 전이라는 것이 필요한데, 판결문에 원고 명의 소유권이전등기를 한 날도 공포번호 표기도 없다. 이 두 가지를 가정하면 닫힌다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s7] 원문: "이 사건에서 증여의 대상이 된 토지는" -/
  f3 : w.asset = .land
  /-- [s7] 원문: "원고 개인에게 명의신탁하여 소유권이전등기를 받었다가" -/
  f4 : w.record = .landRegistry
  /-- [s7] 원문: "다시 실질소유자인 회사 앞으로 이전등기를 경료하였다는 사실" -/
  f5 : w.returnKind = .assetToTrustor

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "회사의 대표이사인 원고 개인에게 명의신탁하여" -/
  a1 : w.ownerDiffers
  /-- [s11] 원문: "원고에게 조세회피의 목적이 있었다고 보기도 어려울 것이다" -/
  a2 : ¬ w.avoidance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Has w 3474 19820101 → Lacks w 4283 19910101 → Excepted w := by
  intro h1 h2
  exact Or.inl (Or.inr ⟨h1, h2, Or.inr ha.a2⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    returnKind := .assetToTrustor
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C88Nu5464
