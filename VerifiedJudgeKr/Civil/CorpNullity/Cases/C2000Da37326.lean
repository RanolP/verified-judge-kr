import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2004-06-25 선고 2000다37326 (전환사채발행무효)

원문: precedent-kr `민사/대법원/대법원_2004-06-25_2000다37326.md` (sha256 `e7dda5284d641162…`).
문장 대장: `docs/corpnull429/ledger/2000다37326.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2000Da37326

namespace I1

/-!
## 쟁점 2000다37326-1 — 보정용

법원의 결론: 그 무효사유는 이 소에서 주장할 수 없다
[s17] 원문: "이처럼 전환사채발행무효의 소의 출소기간이 경과한 후에 새로운 무효사유를 추가하여 주장하는 것은 허용되지 않는다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: bond_analogy, new_ground_barred
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 전환사채에 관하여" -/
  f1 : w.act = some .bond
  /-- [s17] 원문: "전환사채발행무효의 소" -/
  f2 : w.form = some .nullity
  /-- [s17] 원문: "1997. 3. 24. 발행된 이 사건 전환사채" -/
  f3 : w.actOn = some 19970324
  /-- [s17] 원문: "1998. 4. 16. 자 항소이유서에서 비로소 이 사건 전환사채의 발행을 위한 이사회 결의에 흠이 있다는 주장을 새로 추가하였음" -/
  f4 : w.groundOn = some 19980416

theorem holding (w : World) (hf : Findings w) : GroundBarred w := by
  exact Or.inl ⟨Or.inr (Or.inl hf.f1), hf.f2, _, hf.f4, Or.inl ⟨_, hf.f3, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    form := some .nullity
    actOn := some 19970324
    groundOn := some 19980416 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다37326-2 — 보정용

법원의 결론: 그 무효사유는 이 소에서 주장할 수 없다
[s21] 원문: "전환사채발행무효의 소의 출소기간이 경과한 후에 새로운 무효사유를 추가하여 주장하는 것인 점에서도 더 나아가 살펴볼 필요 없이 받아들일 수 없다"

**미증명** (vocab_gap): 이 무효사유를 "상고심에서 비로소" 주장했다는 사실은 있으나 주장한 날짜는 적혀 있지 않다. groundOn은 구체적인 날짜만 담아 어느 심급에서 처음 주장했는지를 옮길 수 없다. 출소기간이 경과한 후라는 구절은 법원의 결론이라 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 전환사채에 관하여" -/
  f1 : w.act = some .bond
  /-- [s17] 원문: "전환사채발행무효의 소" -/
  f2 : w.form = some .nullity
  /-- [s17] 원문: "1997. 3. 24. 발행된 이 사건 전환사채" -/
  f3 : w.actOn = some 19970324
  /-- [s17] 원문: "1997. 3. 24. 발행된 이 사건 전환사채에 관하여 같은 해 6. 24. 이 사건 소를 제기한" -/
  f4 : w.filedOn = some 19970624

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IssuanceAct w ∧ w.form = some .nullity := by
  exact ⟨Or.inr (Or.inl hf.f1), hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    form := some .nullity
    actOn := some 19970324
    filedOn := some 19970624 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2000다37326-3 — 보정용

법원의 결론: 주주의 신주인수권을 침해하지 않았다
[s23] 원문: "주주평등권이 침해되었다고 볼 수는 없다고 판단하였다"

**미증명** (no_facts): 순환: 주주 외의 자에게 전환사채를 배정할 근거가 정관에 있는지(정관 규정이 구 상법 제513조 제3항의 요건을 채우는지)가 다툰 점이다. 침해가 아니라는 결론에는 articlesBasis가 필요한데 이는 법원이 다툼을 정리한 결론이라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 전환사채에 관하여" -/
  f1 : w.act = some .bond
  /-- [s17] 원문: "1997. 3. 24. 발행된 이 사건 전환사채" -/
  f2 : w.actOn = some 19970324

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    actOn := some 19970324 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2000다37326-4 — 보정용

법원의 결론: 무효사유가 없다(본안)
[s33] 원문: "이 사건 전환사채의 발행에 무효원인이 있다고 볼 수는 없다"

**미증명** (no_facts): 순환: 전환가액이 다소 낮은 점, 지배권 이양 목적이라는 의심 등이 발행을 무효로 할 만큼 묵과할 수 없는 정도인지가 다툰 점이다. 규칙의 unfair·gross·otherBreach는 그 평가 자체라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "이 사건 전환사채에 관하여" -/
  f1 : w.act = some .bond
  /-- [s17] 원문: "1997. 3. 24. 발행된 이 사건 전환사채" -/
  f2 : w.actOn = some 19970324

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .bond
    actOn := some 19970324 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.CorpNullity.Cases.C2000Da37326
