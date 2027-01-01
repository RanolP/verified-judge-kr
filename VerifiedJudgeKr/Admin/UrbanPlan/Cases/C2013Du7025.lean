import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2014-07-10 선고 2013두7025 (도시계획시설사업시행자지정및실시계획인가취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2014-07-10_2013두7025.md` (sha256 `5e0c03fffde4a520…`).
원심: 서울고등법원 2013-03-14 선고 2012누10040, precedent-kr `일반행정/하급심/서울고등법원_2013-03-14_2012누10040.md` (sha256 `588cb3cfe18c5af5…`).
문장 대장: `docs/plan48/ledger/2013두7025.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2013Du7025

namespace I1

/-!
## 쟁점 2013두7025-1 — 보정용

법원의 결론: 시행자 지정의 소유·동의 요건을 갖추지 못했다
[s11] 원문: "원심의 위와 같은 판단은 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "국토계획법 시행령 제96조 제2항에 의한 사업시행자 지정 요건의 미충족" -/
  f1 : w.law = some .land
  /-- [원심 서울고등법원 2013-03-14 선고 2012누10040 · a40] 원문: "원고 앞으로는 전혀 그 소유권이전 등기가 마쳐지지 않았고, 단지 이 사건 토지들에 관하여 원고의 대표자 소외 1 등 원고가 아닌 제3자가 모두 소유하고 있었음"
  상급심이 수긍함: [s11] "원심의 위와 같은 판단은 수긍할 수 있고" -/
  f3 : ∃ b, 0 < b ∧ w.ownShare 20091209 = some (0, b)
  /-- [s22] 원문: "피고는 2009. 12. 9. 이 사건 사업에 관하여 원고를 사업시행자로 지정함과 동시에 그 실시계획을 인가" -/
  f4 : w.displayedOn = some 20091209

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고에 대하여 도시계획시설사업의 시행자 지정 및 실시계획 인가처분을 할 당시에는 위 규정에 따른 소유요건" -/
  a1 : w.applicant = some .priv

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DesignationDefect w := by
  obtain ⟨b, hb, hs⟩ := hf.f3
  exact ⟨hf.f1, ha.a1, Or.inl ⟨_, 0, b, hf.f4, hs, by omega⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    applicant := some .priv
    displayedOn := some 20091209
    ownShare := fun _ => some (0, 6257) }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨by simp [model, World.base], ⟨6257, by decide, rfl⟩, by simp [model, World.base]⟩, ⟨by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두7025-2 — 보정용

법원의 결론: 시행자 지정의 소유·동의 요건을 갖추지 못했다
[s16] 원문: "공유자들 각각을 토지 소유자로 산정하여 동의요건 충족 여부를 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: consent_count
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "국토계획법 시행령 제96조 제2항에 의한 사업시행자 지정 요건의 미충족" -/
  f1 : w.law = some .land
  /-- [s10] 원문: "원고에 대하여 도시계획시설사업의 시행자 지정 및 실시계획 인가처분을 할 당시에는 위 규정에 따른 소유요건" -/
  f2 : w.applicant = some .priv
  /-- [원심 서울고등법원 2013-03-14 선고 2012누10040 · a42] 원문: "8명(소외 1, 재단법인 분당메모리얼파크, 소외 3, 4, 5, 6, 7, 8)의 동의를 받았던 것으로 보이는데, 이 사건 제1 내지 12토지의 경우는 이 사건 도시계획 결정 이후 이 사건 원처분 당시까지 그 소유자의 변동이 없었지만, 이 사건 제13, 14토지의 경우는 이 사건 도시계획 결정 시에는 그 소유자가 ‘소외 9, 10, 11, 12, 13’ 5명이었다가 이 사건 원처분이 있기 전인 2009. 12. 1.자로 그 소유자에 ‘소외 14, 15’가 추가되어 총 7명으로 변경됨에 따라 이 사건 제1 내지 14토지의 소유자 총수도 17명으로 변경된 사실, 그럼에도 원고가 이 사건 원처분 이전에 위 소외 1 등 8명 이외에는 이 사건 토지들의 소유자들로부터 추가로 동의를 받지 아니한 사실을 인정할 수 있고"
  상급심이 수긍함: [s16] "원심이 사업시행자 지정 처분 시를 기준으로 공유자들 각각을 토지 소유자로 산정하여 동의요건 충족 여부를 판단한 것은 정당하고" -/
  f3 : w.consent = some (8, 17)

theorem holding (w : World) (hf : Findings w) : DesignationDefect w := by
  exact ⟨hf.f1, hf.f2, Or.inr ⟨8, 17, hf.f3, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    applicant := some .priv
    consent := some (8, 17) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C2013Du7025
