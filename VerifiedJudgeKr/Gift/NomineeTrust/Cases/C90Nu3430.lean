import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-08-28 선고 90누3430 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-08-28_90누3430.md` (sha256 `ed78614ad75faf05…`).
문장 대장: `docs/gift45/ledger/90누3430.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu3430

namespace I1

/-!
## 쟁점 90누3430-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s10] 원문: "증여로 의제하여 한 피고의 이사건 과세처분이 적법하다고 판단한 원심의 조처에 증여의제에 관한 상속세법의 해석과 적용을 잘못한 위법이 있다고 할 수 없다"

**미증명** (no_facts): Deemed w(NameLent)에는 1982년 시행법(제3474호) 이후라는 것, 토지가 대상 재산이라는 것(1997년 전 법), 실제소유자가 명의자와 다르다는 판단이 필요하다. 판결문에는 상속세법의 공포번호 표기가 없고(lawBefore·lawAs = none) 명의자 앞으로 등기한 날도 적혀 있지 않다. 규칙은 적용 법률의 버전(제3474호 시행 1982. 1. 1. 이후, 제4283호 시행 1991. 1. 1. 전)을 공포번호 표기나 등기일로만 고르므로(선고일은 쓰지 않는다) Has w 3474 19820101과 Target w(Lacks w 5193 19970101)을 끌어낼 수 없다. 실제소유자에 관해서도 '남편이 임야를 매수하여 처인 원고 명의로 등기했다'는 구절(s10)만 있고 실질소유자가 남편이라거나 명의신탁이라는 판단 구절이 없어 w.ownerDiffers를 받지 않았다. 조세회피 목적은 법원이 증명책임 법리만 말했다(s14-s15).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s10] 원문: "이 사건에서 문제가 된 임야를 매수하여 그의 처인 원고 명의로 소유권이전등기를 한 것" -/
  f3 : w.asset = .land
  /-- [s10] 원문: "그의 처인 원고 명의로 소유권이전등기를 한 것" -/
  f4 : w.record = .landRegistry
  /-- [s9] 원문: "원고와의 합의 또는 의사소통 없이 그의 남편인 소외인에 의하여 일방적으로 이루어진 것이라고 인정할 수는 없는 것일 것이므로" -/
  f5 : w.consent ≠ some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Recorded w ∧ ¬ Unilateral w := by
  exact ⟨by simp [Recorded, hf.f4], hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu3430
