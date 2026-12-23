import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2002-07-26 선고 2001두5521 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-07-26_2001두5521.md` (sha256 `da1dba79d48d9d5c…`).
문장 대장: `docs/acq10/ledger/2001두5521.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2001Du5521

namespace I1

/-!
## 쟁점 2001두5521-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 판결문에 처분이 과세표준으로 삼은 가액의 종류(신고가액인지 시가표준액인지)를 말하는 문장이 없다. 재판상 화해라서 제5항 제3호 사유가 충족되지 않는다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "원고가 2000. 5.경 서울 서초구 (주소 생략) 대 1645.8㎡ 중 1645.8분의 30지분을 취득한 사실을 인정한 다음" -/
  f3 : 20000501 ≤ w.acqDate ∧ w.acqDate ≤ 20000531
  /-- [s9] 원문: "이 사건과 같은 재판상 화해의 경우" -/
  f4 : w.judgmentKind = some .settlement

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ GroundMet w .judgment := by
  apply judgment_unmet_of_settlement w hf.f4
  simp [decOn, hf.f2]
  exact hf.f3.1 |> Nat.le_trans (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 20000515
    judgmentKind := some .settlement }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2001Du5521
