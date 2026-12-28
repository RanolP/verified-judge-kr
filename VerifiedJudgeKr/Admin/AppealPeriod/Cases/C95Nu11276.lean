import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1996-07-30 선고 95누11276 (개별공시지가결정처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-07-30_95누11276.md` (sha256 `2e4f0cdfbfef6f11…`).
문장 대장: `docs/admappeal27/ledger/95누11276.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C95Nu11276

namespace I1

/-!
## 쟁점 95누11276-1 — 검증용(사후 검증)

법원의 결론: 그 서면은 행정심판청구다
[s10] 원문: "원고들이 한 위 청원은 조사지침에 따른 전치절차로서의 재조사청구로 보아야 할 것이고, 이와 같은 재조사청구에 대한 기각결정은 특별법상의 행정심판(재결)으로서 취소소송의 대상이 되는 것이다"

이 판결이 스스로 세운 법리로 증명함: form_free
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고들은 1993. 9. 14. 이 사건 토지에 관한 1990년의 개별지가에 대하여 재조사청구(청원)를 하였으나" -/
  f1 : w.docOn = some 19930914
  /-- [s7] 원문: "위 개별지가를 상향조정하여 달라는 취지의 청원서를 제출하였으나" -/
  f2 : w.docAsksReview = some true
  /-- [s10] 원문: "위 청원의 상대방 역시 피고이고" -/
  f3 : w.docToAgency = some true

theorem holding (w : World) (hf : Findings w) : ∃ f, FiledOn w f := by
  exact ⟨19930914, Or.inr (Or.inl ⟨hf.f1, hf.f2, Or.inl hf.f3⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docOn := some 19930914
    docAsksReview := some true
    docToAgency := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누11276-2 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s12] 원문: "위 재조사청구는 조사지침 제12조의2 제1항 소정의 기간 내에 제기된 것으로 보아야 하는 것이다"

**미증명** (vocab_gap): 법원은 청구일부터 소급하여 60일 이전에 처분을 알았다고 인정할 자료가 없다는 이유로 기간 안이라고 했다. 안 날을 정하지 않고 "어느 날 전에는 알지 못했다"고만 한 이 사실을 담을 known의 값이 없다. 또 처분일부터 180일이 지난 데 대하여는 별도의 고지절차가 없었던 개별토지가격결정이면 특별한 사정이 없는 한 정당한 사유가 있다는 법리(s11)를 들었는데 규칙에는 제3자에 관한 법리만 있다. justCause를 판단 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고들은 1993. 9. 14. 이 사건 토지에 관한 1990년의 개별지가에 대하여 재조사청구(청원)를 하였으나" -/
  f1 : w.docOn = some 19930914
  /-- [s7] 원문: "위 개별지가를 상향조정하여 달라는 취지의 청원서를 제출하였으나" -/
  f2 : w.docAsksReview = some true
  /-- [s10] 원문: "위 청원의 상대방 역시 피고이고" -/
  f3 : w.docToAgency = some true
  /-- [s7] 원문: "피고가 1990. 8. 30. 원고들 소유의 이 사건 토지에 관하여 1990. 1. 1. 현재의 개별토지가격을 ㎡당 금 350원으로 결정하여 이를 공고한 사실" -/
  f4 : w.acted = some 19900830

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docOn := some 19930914
    docAsksReview := some true
    docToAgency := some true
    acted := some 19900830 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.AppealPeriod.Cases.C95Nu11276
