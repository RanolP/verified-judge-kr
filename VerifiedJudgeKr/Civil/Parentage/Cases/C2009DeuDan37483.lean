import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울가법 2009-08-12 선고 2009드단37483 (인지)

원문: precedent-kr `가사/하급심/서울가법_2009-08-12_2009드단37483.md` (sha256 `be2ec9bc4e40dfaa…`).
문장 대장: `docs/parent847/ledger/2009드단37483.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2009DeuDan37483

namespace I1

/-!
## 쟁점 2009드단37483-1 — 보정용

법원의 결론: 제소기간을 지켰거나 기간 제한이 없다
[s33] 원문: "직계비속인 원고가 제기한 이 사건 인지청구는 이유 있다"

**미증명** (no_facts): 소를 낸 날의 상한을 옮길 수 있는 문장이 없다. 변론종결일(2009. 7. 15.)은 당사자 표시와 함께 적힌 절차 문장(s3)에만 있어 인정사실의 출처로 쓸 수 없다. 법원도 기간 준수를 따로 판단하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "그 가족관계를 등재하기 위하여 직계비속인 원고가 제기한 이 사건 인지청구" -/
  f1 : w.suit = some .recognitionPatriot
  /-- [s27] 원문: "원고는 망 신채호의 손자이자" -/
  f2 : w.plaintiff = some .lineal
  /-- [s21] 원문: "2009. 3. 19. 그들에 대한 가족관계등록부가 창설되었다" -/
  f3 : w.eventOn = some 20090319

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : clockOf w = some .patriot ∧ StartNotBefore w 20090319 := by
  exact ⟨by simp [clockOf, hf.f1], Or.inr (Or.inl hf.f3)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognitionPatriot
    plaintiff := some .lineal
    eventOn := some 20090319 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2009DeuDan37483
