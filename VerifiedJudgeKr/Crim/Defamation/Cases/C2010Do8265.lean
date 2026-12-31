import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2010-11-11 선고 2010도8265 (형의실효등에관한법률위반·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2010-11-11_2010도8265.md` (sha256 `d8e3cee9bf243900…`).
원심: 부산지방법원 2010-06-11 선고 2009노4409, precedent-kr `형사/하급심/부산지방법원_2010-06-11_2009노4409.md` (sha256 `57a1c4b56abb1c28…`).
문장 대장: `docs/defamation/ledger/2010도8265.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2010Do8265

namespace I1

/-!
## 쟁점 2010도8265-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s15] 원문: "피고인이 유포한 사실이 불특정 또는 다수인에게 전파될 가능성이 없다는 이유로 이 사건 명예훼손의 공소사실에 대하여 무죄라고 판단한 것은 정당하고"

**미증명** (other): 순환: 검사의 상고이유는 전파가능성(공연성)뿐이고, 그것을 부정한 판단 a1이 곧 결론이다(s14, s15). 말을 들은 사람이 한 사람이라는 사실(a67)은 채웠으나, 원심이 든 사정(이미 난 소문, 듣는 사람이 피해자 쪽에 가까움 등, a68~a94)에서 전파가능성이 없다는 것을 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [원심 부산지방법원 2010-06-11 선고 2009노4409 · a67] 원문: "공소외 3에게 보여주면서 “전과자고 나쁜 년”이라고 말한 사실이 인정되기는 하지만"
  상급심이 수긍함: [s15] "원심이 그 채용 증거들에 의하여 판시와 같은 사실들을 인정한 다음, 피고인이 유포한 사실이 불특정 또는 다수인에게 전파될 가능성이 없다는 이유로 이 사건 명예훼손의 공소사실에 대하여 무죄라고 판단한 것은 정당하고" -/
  f1 : w.reach = some .few

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "불특정 또는 다수인에게 전파될 가능성이 없다" -/
  a1 : ¬ w.spreadLikely

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reach := some .few
    spreadLikely := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2010Do8265
