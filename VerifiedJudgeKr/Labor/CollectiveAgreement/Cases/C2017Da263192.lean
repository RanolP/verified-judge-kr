import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2020-10-29 선고 2017다263192 (단체협약무효확인및손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2020-10-29_2017다263192.md` (sha256 `50a9220ca7b39cac…`).
문장 대장: `docs/cba32/ledger/2017다263192.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2017Da263192

namespace I1

/-!
## 쟁점 2017다263192-1 — 보정용

법원의 결론: 문제 된 일은 공정대표의무 위반이 아니다
[s28] 원문: "절차적 공정대표의무를 위반하는 정도에 이르렀다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: ratification_vote
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "잠정합의안에 대한 조합원 찬반투표에 원고 지회 조합원의 참여가 배제된 것" -/
  f1 : w.treatment = some .ratificationVote
  /-- [s26] 원문: "잠정합의안에 대한 조합원 찬반투표에 원고 지회 조합원의 참여가 배제된 것" -/
  f9 : w.differed = some true

theorem holding (w : World) (hf : Findings w) : RatificationOnly w := by
  exact ⟨hf.f1, hf.f9, fun h => by obtain ⟨_, _, _, k, hk, hn⟩ := h; rw [hf.f1] at hk; cases hk; exact hn rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    treatment := some .ratificationVote
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다263192-2 — 보정용

법원의 결론: 문제 된 일은 공정대표의무 위반이 아니다
[s27] 원문: "원고 지회를 합리적 이유 없이 차별하였다고 평가하기 어렵다"

**미증명** (rule_gap): 법원은 단체교섭의 전 과정을 종합해 기본적이고 중요한 사항의 정보제공·의견수렴을 누락하지 않아 재량권을 일탈·남용하지 않았다고 보았다. 규칙(FairKept)에는 절차적 공정대표의무의 이 판단 기준이 없다. 요구안 설명, 대표자회의, 소식지 비치, 회의록 전달 같은 사실(s32-s61)을 담을 어휘도 없다. 다르게 대하지 않았다(differed = false)고 인정한 구절은 없고, 합리적 이유의 유무(justified)는 다툰 점이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "소수노동조합인 원고 지회" -/
  f1 : w.participated = some true
  /-- [s25] 원문: "원고 지회에 대한 정보제공 및 의견수렴의무 위반 여부" -/
  f2 : w.treatment = some .information

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    participated := some true
    treatment := some .information }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017다263192-3 — 보정용

법원의 결론: 공정대표의무를 위반했다
[s66] 원문: "공정대표의무 위반에 해당하고"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다. 두 조항이 무엇을 어떻게 다르게 정했는지 이 판결문은 말하지 않는다(differed를 옮길 사실 구절 없음. "차별하는 내용"은 평가와 묶여 있다). 또 이 판결문의 인정·판단 구절은 그 다른 노동조합이 교섭창구 단일화 절차에 참여했다고 직접 말하지 않는다(participated 없음).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s66] 원문: "2014년 단체협약 제103조 및 단체협약 세부지침 제48조를 추가한 것" -/
  f1 : w.treatment = some .other

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    treatment := some .other }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2017다263192-4 — 보정용

법원의 결론: 공정대표의무를 위반했다
[s66] 원문: "공정대표의무 위반에 해당하고"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다. 규칙에 절차적 공정대표의무(기본적이고 중요한 사항의 정보제공·의견수렴 누락)의 기준도 없다. 교섭대표노동조합 쪽과 다르게 대했다는 사실 구절이 없다. 또 이 판결문의 인정·판단 구절은 그 다른 노동조합이 교섭창구 단일화 절차에 참여했다고 직접 말하지 않는다(participated 없음).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s66] 원문: "원고 지회에 대한 정보제공 및 의견수렴 절차를 제대로 거치지 않은 것" -/
  f1 : w.treatment = some .information

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    treatment := some .information }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2017다263192-5 — 보정용

법원의 결론: 공정대표의무를 위반했다
[s71] 원문: "공정대표의무 위반으로 인한 불법행위를 구성한다"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다. 규칙에 절차적 공정대표의무(정보제공·의견수렴을 전혀 하지 않으면 위반)의 기준이 없고, 교섭대표노동조합 쪽과 다르게 대했다는 사실 구절(differed)도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s71] 원문: "교섭창구 단일화 절차에 참여한 원고 지회" -/
  f1 : w.participated = some true
  /-- [s71] 원문: "단체협약과 관련한 정보제공이나 의견수렴 절차를 전혀 이행하지 않았고" -/
  f2 : w.treatment = some .information

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    participated := some true
    treatment := some .information }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.Labor.CollectiveAgreement.Cases.C2017Da263192
