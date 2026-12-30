import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2007-02-22 선고 2005다77060 (이사회결의무효확인등·손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2007-02-22_2005다77060.md` (sha256 `12fc4ff670e2a65c…`).
문장 대장: `docs/corpnull429/ledger/2005다77060.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2005Da77060

namespace I1

/-!
## 쟁점 2005다77060-1 — 검증용(사후 검증)

법원의 결론: 무효사유가 없다(본안)
[s12] 원문: "신주발행의 효력을 부인할 수 없다고 판단한 것은 결론에 있어서 정당하고"

**미증명** (rule_gap): 법원은 대표이사가 권한에 기하여 신주를 발행한 이상 이사회 결의가 없거나 흠이 있어도 신주발행의 효력에 영향이 없다는 법리로 결론을 냈다. 규칙에는 이 법리가 없고, 이사회 결의의 흠은 평가 술어 otherBreach·gross로만 다룰 수 있는데 무효 여부가 다툰 점이라 그 평가를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 회사의 2001. 2. 28.자 신주발행" -/
  f1 : w.act = some .shares
  /-- [s12] 원문: "피고 회사의 2001. 2. 28.자 신주발행" -/
  f2 : w.actOn = some 20010228

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 20010228 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005다77060-2 — 검증용(사후 검증)

법원의 결론: 그 무효사유는 이 소에서 주장할 수 없다
[s15] 원문: "신주발행무효의 소의 출소기간이 경과한 후에 위와 같이 새로운 무효사유를 추가하여 주장하는 것은 허용되지 않는다"

**미증명** (vocab_gap): 주식평등 원칙 위배 주장이 "상고심에 이르러 제기한 새로운 주장"이라는 사실은 있으나 주장한 날짜는 적혀 있지 않다. groundOn은 구체적인 날짜만 담아 어느 심급에서 처음 주장했는지를 옮길 수 없다. 출소기간이 경과한 후라는 구절은 법원의 결론이라 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고 회사의 2001. 2. 28.자 신주발행" -/
  f1 : w.act = some .shares
  /-- [s15] 원문: "신주발행무효의 소" -/
  f2 : w.form = some .nullity
  /-- [s12] 원문: "피고 회사의 2001. 2. 28.자 신주발행" -/
  f3 : w.actOn = some 20010228

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IssuanceAct w ∧ w.form = some .nullity := by
  exact ⟨Or.inl hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    form := some .nullity
    actOn := some 20010228 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2005Da77060
