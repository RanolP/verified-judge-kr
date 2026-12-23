import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2004-11-12 선고 2004도5257 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2004-11-12_2004도5257.md` (sha256 `496410e1a31ac15d…`).
문장 대장: `docs/dui44/ledger/2004도5257.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2004Do5257

namespace I1

/-!
## 쟁점 2004도5257-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s13] 원문: "주취운전과 음주측정거부의 각 도로교통법위반죄는 실체적 경합관계에 있는 것으로 보아야 함에도 불구하고 원심은 위 두 죄의 죄수관계에 관한 법리를 오해하여"

**미증명** (no_facts): 법원이 운전 당시의 혈중알코올농도로 인정한 값이 없다. 원심 인정사실에는 운전 약 1시간 47분 뒤(23:02경) 채혈한 혈액의 농도 0.130%만 있고, 이를 운전 당시(21:15경) 농도로 인정한 구절이 없어 OverLimit w를 끌어낼 수 없다. 대법원이 파기한 이유는 주취운전과 측정거부의 죄수관계(실체적 경합)인데 이 법리는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "피고인이 2003. 7. 3. 21:15경 (차량등록번호 생략) 스타렉스 승합차를 운전하여" -/
  f1 : w.actDate = some 20030703
  /-- [m1] 원문: "제107조의2 제1호, 제2호" -/
  f2 : w.penalty = some .art107_2
  /-- [s6] 원문: "스타렉스 승합차를 운전하여" -/
  f3 : w.vehicle = some .automobile
  /-- [s6] 원문: "○○공업사 앞길에서 같은 군 구지면 고봉리 소재 고봉네거리 앞길까지 2㎞ 가량 진행하다가" -/
  f4 : w.operation = some .drove
  /-- [s6] 원문: "○○공업사 앞길에서 같은 군 구지면 고봉리 소재 고봉네거리 앞길까지 2㎞ 가량 진행하다가" -/
  f5 : w.place = some .road

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Driver w := by
  exact ⟨Or.inl hf.f3, Or.inl hf.f4, Or.inr (Or.inl hf.f5)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20030703
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    place := some .road }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도5257-2 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s6] 원문: "이 사건 공소사실 중 음주측정거부의 점만을 유죄로 처단하고"

**미증명** (court_undetermined): 음주측정거부 유죄 부분은 상고 대상이 아니어서(검사가 무죄 부분만 상고) 대법원이 그 성립을 판단하지 않았다. 판결문에는 '술에 취한 상태에 있다고 인정할 만한 상당한 이유'가 있었다는 판단 구절이 없고(음주감지기 반응, 붉은 혈색, 술 냄새라는 사실만 있다), 요구된 측정이 호흡측정기에 의한 것이라는 인정사실 구절도 없다('음주측정 고지'라고만 적혀 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "피고인이 2003. 7. 3. 21:15경 (차량등록번호 생략) 스타렉스 승합차를 운전하여" -/
  f1 : w.actDate = some 20030703
  /-- [m1] 원문: "제107조의2 제1호, 제2호" -/
  f2 : w.penalty = some .art107_2
  /-- [s6] 원문: "스타렉스 승합차를 운전하여" -/
  f3 : w.vehicle = some .automobile
  /-- [s6] 원문: "○○공업사 앞길에서 같은 군 구지면 고봉리 소재 고봉네거리 앞길까지 2㎞ 가량 진행하다가" -/
  f4 : w.operation = some .drove
  /-- [s6] 원문: "○○공업사 앞길에서 같은 군 구지면 고봉리 소재 고봉네거리 앞길까지 2㎞ 가량 진행하다가" -/
  f5 : w.place = some .road
  /-- [s6] 원문: "21:35경, 21:47경 및 21:57경 총 3차에 걸쳐 음주 측정을 거부한 사실" -/
  f6 : w.response = some .refused

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Driver w ∧ w.response = some .refused := by
  exact ⟨⟨Or.inl hf.f3, Or.inl hf.f4, Or.inr (Or.inl hf.f5)⟩, hf.f6⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20030703
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    place := some .road
    response := some .refused }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DrunkDriving.Cases.C2004Do5257
