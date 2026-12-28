import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2017-01-12 선고 2014후1341 (등록무효(디))

원문: precedent-kr `특허/대법원/대법원_2017-01-12_2014후1341.md` (sha256 `ffa32028792a1b97…`).
문장 대장: `docs/design33/ledger/2014후1341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2014Hu1341

namespace I1

/-!
## 쟁점 2014후1341-1 — 보정용

법원의 결론: 신규성 상실의 예외가 적용되지 않는다
[s14] 원문: "비교대상디자인 1에 대해서는 신규성 상실의 예외 규정이 적용될 수 없다고 판단하고"

**미증명** (vocab_gap): 순환: 비교대상디자인 1과 10이 동일하지 않다(¬ sameAsClaimed)는 다툰 평가를 받아야만 선다. 판결문에 출원일도 없다. 출원일이 2023. 12. 21. 전이면 예외가 미치는지는 오직 그 동일성에 달린다는 것만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원심 판시 비교대상디자인 10에 관한 사항만을 기재하고" -/
  f1 : w.claimedThis = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∃ f, w.filed = some f ∧ f < 20231221) → GraceApplies w → w.sameAsClaimed := by
  rintro ⟨f, h0, hlt⟩ ⟨_, _, _, _, _, _, hc, _⟩
  rcases hc with ⟨g, hg, hge⟩ | hc | hc
  · rw [h0] at hg
    cases hg
    exact absurd hlt (Nat.not_lt.mpr hge)
  · simp [hf.f1] at hc
  · exact hc

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimedThis := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014후1341-2 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s14] 원문: "이 사건 등록디자인은 그 출원 전에 공지된 비교대상디자인 1과 동일·유사하므로, 디자인보호법 제5조 제1항 제1호에 해당한다고 판단하였다"

**미증명** (vocab_gap): 순환: 비교대상디자인 1에 예외가 미치지 않는다는 결론이 다툰 평가(비교대상디자인 1과 10의 동일성)에 달려 있다. 공지의 방식·장소와 출원일도 판결문에 없다. 출원 전의 일이라는 점만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.priority = none
  /-- [s14] 원문: "그 출원 전에 공지된 비교대상디자인 1" -/
  f2 : w.priorBeforeFiling = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BeforeFiling w := by
  simp [BeforeFiling, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorBeforeFiling := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Design.Cases.C2014Hu1341
