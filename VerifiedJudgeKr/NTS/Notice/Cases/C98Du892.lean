import VerifiedJudgeKr.NTS.Notice.Rules

/-!
# 대법원 2001-11-09 선고 98두892 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-09_98두892.md` (sha256 `f01b99348b13b9d6…`).
문장 대장: `docs/ntc9/ledger/98두892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Notice.Cases.C98Du892

namespace I2

/-!
## 쟁점 98두892-2 — 보정용

법원의 결론: 그 고지 하자를 이유로는 처분이 취소·무효가 되지 않는다
[s14] 원문: "위와 같은 방식에 의한 부과고지가 적법하다고 본 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들이 납부할 상속세 총액" -/
  f1 : w.tax = some .inheritance
  /-- [s8] 원문: "공동상속인들인 원고들" -/
  f2 : w.coHeirs = true
  /-- [s8] 원문: "원고들 각자가 납부할 상속세액(원고 2는 7억 81,943,838원, 원고 3은 1억 73,765,297원, 원고 4, 원고 5, 원고 6은 각 1억 15,843,531원, 나머지 원고들은 각 5억 21,295,892원) 등을 기재한 연대납세의무자별 고지세액 명세서를 첨부하여 이로써 원고들 각자에게 납세고지를 하였음" -/
  f3 : .heirList true true ∈ w.cureFacts

theorem holding (w : World) (hf : Findings w) : (∀ i, Lacks w i → i = .perPerson) → ¬ Unlawful w := by
  rintro h ⟨i, _, hl, hn⟩
  have hi := h i hl
  subst hi
  exact hn ⟨_, hf.f3, rfl, rfl, rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .inheritance
    coHeirs := true
    cureFacts := [.heirList true true] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Notice.Cases.C98Du892
