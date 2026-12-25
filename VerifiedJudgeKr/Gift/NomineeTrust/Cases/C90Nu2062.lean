import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-06-26 선고 90누2062 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-26_90누2062.md` (sha256 `5ea271cac949ea70…`).
문장 대장: `docs/gift45/ledger/90누2062.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu2062

namespace I1

/-!
## 쟁점 90누2062-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "원고의 주장을 배척한 것은 수긍이 되는 판단이며"

**미증명** (no_facts): Deemed w(NameLent)에는 1982년 시행법(제3474호) 이후라는 것과, 부동산이 대상 재산이라는 것(1997년 전 법)이 필요하다. 판결문에는 상속세법의 공포번호 표기가 없고(lawBefore·lawAs = none) 명의자 앞으로 등기한 날도 적혀 있지 않다. 규칙은 적용 법률의 판을 공포번호 표기나 등기일로만 고르므로(선고일은 쓰지 않는다) Has w 3474 19820101과 Target w(Lacks w 5193 19970101)를 끌어낼 수 없다. 조세회피 목적은 법원이 '목적 없이 이루어졌음을 인정할 만한 증거가 없다'고 했다(s12). 지금 규칙(NoAvoidance)은 증명 부족 판단을 w.avoidance·w.giftTaxAvoidance로 받는다. 이 쟁점에는 아직 그 전제를 옮기지 않았다. 판을 정하지 못하므로 둘 다 받아야 ¬ NoAvoidance w가 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s12] 원문: "이 사건 부동산에 관한 원고 명의의 소유권이전등기" -/
  f3 : w.asset = .land ∨ w.asset = .building
  /-- [s12] 원문: "이 사건 부동산에 관한 원고 명의의 소유권이전등기" -/
  f4 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 부동산의 명의자일 뿐 그 실질소유자는 소외인이라고 판단한 것은 옳고" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers := by
  exact ⟨by simp [Recorded, hf.f4], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, Or.inl rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu2062
