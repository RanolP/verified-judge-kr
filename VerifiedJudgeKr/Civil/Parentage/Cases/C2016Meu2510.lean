import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2019-10-23 선고 2016므2510 (친생자관계부존재확인(아내가 혼인 중 제3자의 정자를 제공받아 인공수정으로 임신하여 출산한 자녀와 남편과 혈연관계가 없는 자녀에 대해서 친생추정이 미치는지 여부가 문제된 사건))

원문: precedent-kr `가사/대법원/대법원_2019-10-23_2016므2510.md` (sha256 `1f6faff0fbe2a0e2…`).
문장 대장: `docs/parent847/ledger/2016므2510.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2016Meu2510

namespace I1

/-!
## 쟁점 2016므2510-1 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s126] 원문: "친생자관계의 부존재확인을 구하는 것은 부적법하다는 원심판단은 위에서 본 법리에 기초한 것으로 정당하다"

**미증명** (no_facts): 추정의 요건을 갖추었다는 것까지는 서지만(부분 증명), 소가 허용되지 않는다는 결론에는 추정을 깨뜨린 확정판결·확정심판이 없고 허가로 풀리지도 않았다는 사실이 있어야 한다. 판결문에 피고 1에 관해 그런 재판·허가가 없다는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s126] 원문: "민법 제865조에서 정하는 친생자관계부존재확인의 소로써 친생자관계의 부존재확인을 구하는 것" -/
  f1 : w.suit = some .nonParentage
  /-- [s101] 원문: "원고는 소외인과 1985. 8. 2. 혼인신고를 마친 부부였다" -/
  f2 : w.plaintiff = some .husband
  /-- [s126] 원문: "피고 1을 상대로" -/
  f3 : w.defendant = some .livingParty
  /-- [s101] 원문: "1985. 8. 2. 혼인신고를 마친" -/
  f4 : w.marriedOn = some 19850802
  /-- [s114] 원문: "소외인이 원고와 혼인 중 인공수정으로 출생한 자녀인 피고 1" -/
  f5 : w.conception = some .donorInMarriage
  /-- [s103] 원문: "소외인은 원고의 동의를 얻어 제3자로부터 정자를 제공받아 시험관시술을 통한 인공수정 방법으로 임신한 다음" -/
  f9 : w.donorConsent = some true
  /-- [s103] 원문: "위 병원에서 피고 1을 출산하였다" -/
  f6 : w.bornByWife = true
  /-- [s108] 원문: "원고와 소외인은 혼인 이후 이 사건 소 제기 무렵까지 피고 1과 함께 동거해 왔다" -/
  f7 : w.living = some .together
  /-- [s103] 원문: "제3자로부터 정자를 제공받아" -/
  f8 : w.geneticallyUnrelated = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Presumed w := by
  exact presumed_of_donor w hf.f5 (Or.inl hf.f7) hf.f9

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage,
    plaintiff := some .husband,
    defendant := some .livingParty,
    marriedOn := some 19850802,
    conception := some .donorInMarriage,
    donorConsent := some true,
    bornByWife := true,
    living := some .together,
    geneticallyUnrelated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2016므2510-2 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s204] 원문: "친생자관계존부확인의 소로써 친생자관계의 부존재확인을 구하는 것은 부적법하다"

**미증명** (no_facts): 추정의 요건을 갖추었다는 것까지는 서지만(부분 증명), 소가 허용되지 않는다는 결론에는 추정을 깨뜨린 확정판결·확정심판이 없고 허가로 풀리지도 않았다는 사실이 있어야 한다. 판결문은 친생부인의 판결을 받지 않은 이상 부적법하다고 했을 뿐(s204) 확정된 부존재확인 심판이나 허가가 없다고 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s204] 원문: "친생자관계존부확인의 소로써 친생자관계의 부존재확인을 구하는 것" -/
  f1 : w.suit = some .nonParentage
  /-- [s101] 원문: "원고는 소외인과 1985. 8. 2. 혼인신고를 마친 부부였다" -/
  f2 : w.plaintiff = some .husband
  /-- [s202] 원문: "원고의 피고 2에 대한 친생자관계의 부존재확인을 구하는 이 사건 소" -/
  f3 : w.defendant = some .livingParty
  /-- [s101] 원문: "1985. 8. 2. 혼인신고를 마친" -/
  f4 : w.marriedOn = some 19850802
  /-- [s195] 원문: "2015. 10. 30. 이혼하기로 하는 내용으로 조정이 성립하였다" -/
  f5 : w.marriageEnded = some 20151030
  /-- [s203] 원문: "소외인이 원고와 혼인 중에 피고 2를 임신하여 출산한 이상" -/
  f6 : w.conception = some .inMarriage
  /-- [s189] 원문: "피고 2를 출산하였다" -/
  f7 : w.bornByWife = true
  /-- [s108] 원문: "원고와 소외인은 혼인 이후 이 사건 소 제기 무렵까지 피고 1과 함께 동거해 왔다" -/
  f8 : w.living = some .together
  /-- [s189] 원문: "소외인은 혼외 관계를 통해 피고 2를 임신하여" -/
  f9 : w.geneticallyUnrelated = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Presumed w := by
  exact presumed_of w hf.f6 (Or.inl hf.f8)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage,
    plaintiff := some .husband,
    defendant := some .livingParty,
    marriedOn := some 19850802,
    marriageEnded := some 20151030,
    conception := some .inMarriage,
    bornByWife := true,
    living := some .together,
    geneticallyUnrelated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Parentage.Cases.C2016Meu2510
