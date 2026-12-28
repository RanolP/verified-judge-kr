import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1992-04-10 선고 91후905 (의장등록무효)

원문: precedent-kr `특허/대법원/대법원_1992-04-10_91후905.md` (sha256 `f8e249dab2f9a848…`).
문장 대장: `docs/design33/ledger/91후905.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C91Hu905

namespace I1

/-!
## 쟁점 91후905-1 — 보정용

법원의 결론: 신규성 상실의 예외가 적용되지 않는다
[s9] 원문: "이를 인정할 자료가 없다는 이유로 이를 배척하였는 바, 원심의 위 인정은 정당하고"

**미증명** (rule_gap): 법원은 의사에 반한 공개를 '인정할 자료가 없다'고 하여 증명책임으로 배척했다(s8). 규칙에는 증명책임이 없고, 의사에 반하지 않았다고 인정한 문장이 아니어서 againstWill = some false로 옮길 수 없다. 출원일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "신규성이 인정되어야 한다는 피심판청구인의 주장" -/
  f1 : w.graceInvoked = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    graceInvoked := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91후905-2 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s9] 원문: "인용의장과 극히 유사한 것이라고 인정한 다음"

**미증명** (vocab_gap): 순환: 인용의장과 극히 유사하다는 평가(다툼이 없었다는 말이 없다)를 받아야만 선다. 예외가 적용되지 않는다는 점도 증명책임으로 정해져 규칙으로 나오지 않는다. 출원 전에 발간된 일간신문에 실렸다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.priority = none
  /-- [s9] 원문: "등록출원 전에 발간된 일간신문에 게재되어 있는 인용의장" -/
  f2 : w.priorBeforeFiling = some true
  /-- [s9] 원문: "일간신문에 게재되어 있는" -/
  f3 : w.channel = some .printed
  /-- [s9] 원문: "발간된 일간신문에 게재되어" -/
  f4 : w.publiclyIssued = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w ∧ Public w := by
  exact ⟨by simp [BeforeFiling, hf.f1, hf.f2], Or.inr (Or.inr (Or.inl ⟨hf.f3, Or.inr hf.f4⟩))⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true
    channel := some .printed
    publiclyIssued := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C91Hu905
