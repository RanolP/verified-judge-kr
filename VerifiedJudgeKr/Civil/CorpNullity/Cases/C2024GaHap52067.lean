import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 서울중앙지방법원 2025-06-27 선고 2024가합52067 (신주발행무효의소)

원문: precedent-kr `민사/하급심/서울중앙지방법원_2025-06-27_2024가합52067.md` (sha256 `cb74082e88e8fdee…`).
문장 대장: `docs/corpnull429/ledger/2024가합52067.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2024GaHap52067

namespace I1

/-!
## 쟁점 2024가합52067-1 — hold-out(사후 검증)

법원의 결론: 주주의 신주인수권을 침해했다
[s95] 원문: "피고 정관을 중대하게 위반하여 기존 주주의 신주인수권을 침해하는 것"

**미증명** (no_facts): 순환: 침해라는 결론은 인수인이 정관의 "외국의 합작법인"이 아니라는 것(¬ articlesBasis)에 달렸는데, 그 정관 해석과 해당 여부가 이 사건에서 다툰 점이고 그에 대한 법원의 결론이다. 2001. 7. 24. 뒤의 제3자배정이라는 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2023. 9. 13. 별지 기재와 같은 신주발행의 효력이 발생하였다" -/
  f1 : w.act = some .shares
  /-- [s22] 원문: "2023. 9. 13. 별지 기재와 같은 신주발행의 효력이 발생하였다" -/
  f2 : w.actOn = some 20230913
  /-- [s22] 원문: "제3자 배정 유상증자" -/
  f3 : w.offeredProRata = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ThirdParty w ∧ ∃ a, w.actOn = some a ∧ 20010724 ≤ a := by
  exact ⟨hf.f3, _, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 20230913
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024가합52067-2 — hold-out(사후 검증)

법원의 결론: 무효사유가 있다(본안)
[s95] 원문: "기존 주주의 신주인수권을 침해하는 것으로서 무효이다"

**미증명** (no_facts): 순환: 무효에는 신주인수권 침해 등의 위반과 그 흠이 묵과할 수 없는 정도라는 평가(gross)가 필요한데, 둘 다 다툰 점에 대한 법원의 결론이다. 신주발행이고 제3자배정이라는 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2023. 9. 13. 별지 기재와 같은 신주발행의 효력이 발생하였다" -/
  f1 : w.act = some .shares
  /-- [s22] 원문: "2023. 9. 13. 별지 기재와 같은 신주발행의 효력이 발생하였다" -/
  f2 : w.actOn = some 20230913
  /-- [s22] 원문: "제3자 배정 유상증자" -/
  f3 : w.offeredProRata = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IssuanceAct w ∧ ThirdParty w := by
  exact ⟨Or.inl hf.f1, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    actOn := some 20230913
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2024GaHap52067
