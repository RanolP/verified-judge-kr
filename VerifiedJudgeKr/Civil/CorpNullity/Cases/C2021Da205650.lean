import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2022-11-17 선고 2021다205650 (신주발행무효확인)

원문: precedent-kr `민사/대법원/대법원_2022-11-17_2021다205650.md` (sha256 `03720e56bbf0b38d…`).
문장 대장: `docs/corpnull429/ledger/2021다205650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2021Da205650

namespace I1

/-!
## 쟁점 2021다205650-1 — 보정용

법원의 결론: 그 무효사유는 이 소에서 주장할 수 없다
[s26] 원문: "전환사채발행무효의 소로써 다투어야 하고 이 사건과 같은 신주발행무효의 소로써는 다툴 수 없다"

**미증명** (no_facts): 순환: 원고들은 전환권 행사에 따른 신주도 경영권 방어 목적으로 발행되어 무효라고 주장했으므로, 그 주장이 "전환사채 발행과 관련한 무효 사유에 대한 것일 뿐"(bondGroundOnly)인지가 바로 다툰 점이다. 이 말은 s26의 법원 평가에만 있고, 주장 내용을 적은 s25는 당사자 주장이어서 전제로 쓸 수 없다. 나머지 요건만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "전환권을 행사하였고, 피고는 그에 따라 액면금 500원의 보통주식 합계 574,712주(이하 ‘이 사건 신주’라 한다)를 발행하였다" -/
  f1 : w.act = some .exercise
  /-- [s22] 원문: "이 사건 신주발행무효의 소를 제기하였다" -/
  f2 : w.form = some .nullity
  /-- [s22] 원문: "2019. 5. 22. 이 사건 신주발행무효의 소를 제기하였다" -/
  f3 : w.filedOn = some 20190522
  /-- [s26] 원문: "주주 아닌 회사들이 이 사건 전환사채를 인수한 후 그중 일부가 전환권을 행사하여 신주를 발행받은" -/
  f4 : w.exercisedByController = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.act = some .exercise ∧ w.form = some .nullity ∧ w.exercisedByController = some false := by
  exact ⟨hf.f1, hf.f2, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .exercise
    form := some .nullity
    filedOn := some 20190522
    exercisedByController := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다205650-2 — 보정용

법원의 결론: 무효사유가 없다(본안)
[s30] 원문: "이러한 원심 판단에는 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 신의칙이나 금반언 원칙, 자본충실 원칙 또는 자기주식 취득 금지의 원칙에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 순환: 그 밖의 법령 위반(otherBreach)이 있는지가 다툰 점이고, 판결문은 이를 인정할 증거가 없다는 원심 판단을 수긍했을 뿐이다. 신주인수권 침해와 불공정은 이 소에서 주장할 수 없다고 보아 있는지 없는지를 판단하지 않았으므로 무효가 아니라는 결론 전체도 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "전환권을 행사하였고, 피고는 그에 따라 액면금 500원의 보통주식 합계 574,712주(이하 ‘이 사건 신주’라 한다)를 발행하였다" -/
  f1 : w.act = some .exercise
  /-- [s22] 원문: "이 사건 신주발행무효의 소를 제기하였다" -/
  f2 : w.form = some .nullity
  /-- [s22] 원문: "2019. 5. 22. 이 사건 신주발행무효의 소를 제기하였다" -/
  f3 : w.filedOn = some 20190522

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .exercise
    form := some .nullity
    filedOn := some 20190522 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2021Da205650
