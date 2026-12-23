import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-11-13 선고 90누240 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-13_90누240.md` (sha256 `1261ce0291093557…`).
문장 대장: `docs/gift45/ledger/90누240.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu240

namespace I1

/-!
## 쟁점 90누240-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s9] 원문: "상속세법 제34조의2 제1항을 적용하여 증여로 볼 수는 없는 것이므로"

**미증명** (no_facts): Excepted w(NoAvoidance의 1990. 12. 31. 개정 전 갈래)에는 증여세 회피 목적이 없다는 판단(a1) 말고도 적용 법률이 제3474호 이후·제4283호 전이라는 것이 필요하다. 판결문에는 상속세법의 공포번호 표기가 없고(lawBefore·lawAs = none) 명의자 앞으로 등기한 날도 적혀 있지 않다. 규칙은 적용 법률의 버전(제3474호 시행 1982. 1. 1. 이후, 제4283호 시행 1991. 1. 1. 전)을 공포번호 표기나 등기일로만 고르므로(선고일은 쓰지 않는다) Has w 3474 19820101, Lacks w 4283 19910101을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s9] 원문: "이 사건 농지들에 대한 원고명의의 소유권이전등기가 이루어지게 된 사정" -/
  f3 : w.asset = .land
  /-- [s9] 원문: "이 사건 농지들에 대한 원고명의의 소유권이전등기가 이루어지게 된 사정" -/
  f4 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "실정법적인 제약 때문에 증여세회피의 목적없이 명의신탁이 이루어진 경우임이 명백하여" -/
  a1 : ¬ w.giftTaxAvoidance
  /-- [s9] 원문: "실질매수인들로서는 농지매매증명을 얻기 힘들어농지에 대한 소유권이전등기를 할 수 없기 때문에 중개인인 원고명의로 일단 명의를 신탁하기로 하여" -/
  a2 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers ∧ ¬ w.giftTaxAvoidance := by
  exact ⟨by simp [Recorded, hf.f4], ha.a2, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨fun h => h, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu240
