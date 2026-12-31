import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1991-11-26 선고 90누9971 (토지수용재결처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1991-11-26_90누9971.md` (sha256 `f7c55b758d26be86…`).
문장 대장: `docs/plan48/ledger/90누9971.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C90Nu9971

namespace I1

/-!
## 쟁점 90누9971-1 — 검증용(사후 검증)

법원의 결론: 시행기간 안에 재결신청이 없어 당초 실시계획 인가가 실효했다
[s11] 원문: "효력을 상실하게 되었다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: expiry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제25조" -/
  f1 : w.law = some .old
  /-- [s11] 원문: "1986.6.부터 1987.12.20.까지로 한 도시계획사업실시계획인가 고시" -/
  f2 : w.periodEnd = some 19871220
  /-- [s11] 원문: "수용재결신청은 1988.5.6.에 하였다" -/
  f3 : w.appliedOn = some 19880506

theorem holding (w : World) (hf : Findings w) : PlanExpired w := by
  exact Or.inr ⟨19871220, 19880506, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    periodEnd := some 19871220
    appliedOn := some 19880506 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 90누9971-2 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 당연무효는 아니다
[s16] 원문: "중대하고 명백한 것이라고 볼 수 없어 이는 취소사유에 지나지 아니한다"

이 판결이 스스로 세운 법리로 증명함: notice_omission
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제25조" -/
  f1 : w.law = some .old
  /-- [s16] 원문: "(5) 사업시행기간을 제외한 나머지 (6), (7)의 사항은 위 제983호의 고시와 같다는 취지에서 그 기재를 생략한 것임을 알 수 있으므로" -/
  f2 : w.omittedItems = some [.landSchedule, .owners]
  /-- [s11] 원문: "1988.4.20. 인천직할시고시 제1302호로" -/
  f3 : w.reapprovedOn = some 19880420
  /-- [s11] 원문: "1988.9.30.까지로 변경고시하였고" -/
  f4 : w.reapprovedEnd = some 19880930

theorem holding (w : World) (hf : Findings w) : OmissionOnlyVoidable w := by
  refine ⟨hf.f1, _, hf.f2, by simp, ?_⟩
  intro i hi
  simpa using hi

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    omittedItems := some [.landSchedule, .owners]
    reapprovedOn := some 19880420
    reapprovedEnd := some 19880930 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 90누9971-3 — 검증용(사후 검증)

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s17] 원문: "이 사건 수용재결처분의 취소를 구할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: notice_omission, renewal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제25조" -/
  f1 : w.law = some .old
  /-- [s11] 원문: "수용재결신청은 1988.5.6.에 하였다" -/
  f2 : w.appliedOn = some 19880506
  /-- [s11] 원문: "1988.4.20. 인천직할시고시 제1302호로" -/
  f3 : w.reapprovedOn = some 19880420
  /-- [s11] 원문: "1988.9.30.까지로 변경고시하였고" -/
  f4 : w.reapprovedEnd = some 19880930
  /-- [s11] 원문: "1986.6.부터 1987.12.20.까지로 한 도시계획사업실시계획인가 고시" -/
  f5 : w.periodEnd = some 19871220
  /-- [s16] 원문: "(5) 사업시행기간을 제외한 나머지 (6), (7)의 사항은 위 제983호의 고시와 같다는 취지에서 그 기재를 생략한 것임을 알 수 있으므로" -/
  f6 : w.omittedItems = some [.landSchedule, .owners]

theorem holding (w : World) (hf : Findings w) : TimelyByRenewal w := by
  refine ⟨⟨hf.f1, _, hf.f6, by simp, ?_⟩, 19880420, 19880930, 19880506, hf.f3, hf.f4, hf.f2, by decide, by decide⟩
  intro i hi
  simpa using hi

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    omittedItems := some [.landSchedule, .owners]
    reapprovedOn := some 19880420
    reapprovedEnd := some 19880930
    appliedOn := some 19880506
    periodEnd := some 19871220 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.UrbanPlan.Cases.C90Nu9971
