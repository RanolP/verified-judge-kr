import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 수원고등법원 2022-09-22 선고 2021나16092 (신주발행무효의소)

원문: precedent-kr `민사/하급심/수원고등법원_2022-09-22_2021나16092.md` (sha256 `6cd79d4f92a6f394…`).
문장 대장: `docs/corpnull429/ledger/2021나16092.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2021Na16092

namespace I1

/-!
## 쟁점 2021나16092-1 — hold-out(사후 검증)

법원의 결론: 원고적격이 있다
[s33] 원문: "피고의 본안전 항변은 이유 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고는 2020. 3. 7. 보통주식 4,260,000주를 1주당 액면가 500원에 발행하였다" -/
  f1 : w.act = some .shares
  /-- [s31] 원문: "원고는 명의개서를 마친 주주" -/
  f2 : w.plaintiff = some .shareholder

theorem holding (w : World) (hf : Findings w) : Standing w := by
  exact ⟨Or.inl (Or.inl hf.f1), Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    plaintiff := some .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021나16092-2 — hold-out(사후 검증)

법원의 결론: 주주의 신주인수권을 침해하지 않았다
[s46] 원문: "원고의 신주인수권을 침해하였다고 보기 어렵다"

**미증명** (rule_gap): 법원은 매매예약이 완결될 때까지 원고 스스로 신주인수권을 행사하지 않을 의사를 표시했다고 보아 침해가 아니라고 했다. 규칙의 InfringesPreemption은 주주의 의사나 양도인과의 약정을 보지 않으므로 이 이유로 침해를 부정하는 길이 없다. 정관의 근거와 경영상 필요는 판결문이 판단하지 않아 규칙이 어느 쪽으로도 결론을 내지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고는 2020. 3. 7. 보통주식 4,260,000주를 1주당 액면가 500원에 발행하였다" -/
  f1 : w.act = some .shares
  /-- [s20] 원문: "피고는 2020. 3. 7. 보통주식 4,260,000주를 1주당 액면가 500원에 발행하였다" -/
  f2 : w.actOn = some 20200307
  /-- [s44] 원문: "나머지 주주들에 대한 통지 및 공고가 이루어지지 않은 것으로 보인다" -/
  f3 : w.offeredProRata = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 20200307
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021나16092-3 — hold-out(사후 검증)

법원의 결론: 무효사유가 없다(본안)
[s51] 원문: "무효라고 할 수 없다"

**미증명** (no_facts): 순환: 무효가 아니라는 결론에는 흠이 묵과할 수 없는 정도가 아니라는 평가(¬ gross) 또는 위반·불공정이 전혀 없다는 평가가 필요한데, 바로 그것이 다툰 점이고 그에 대한 법원의 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "피고는 2020. 3. 7. 보통주식 4,260,000주를 1주당 액면가 500원에 발행하였다" -/
  f1 : w.act = some .shares
  /-- [s44] 원문: "나머지 주주들에 대한 통지 및 공고가 이루어지지 않은 것으로 보인다" -/
  f2 : w.offeredProRata = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.CorpNullity.Cases.C2021Na16092
