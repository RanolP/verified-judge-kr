import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2001-10-30 선고 99두4310 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-30_99두4310.md` (sha256 `b8d798f5f261b65a…`).
원심: 서울고등법원 1999-01-26 선고 95구7927, precedent-kr `일반행정/하급심/서울고등법원_1999-01-26_95구7927.md` (sha256 `0e211a7bf1febddf…`).
문장 대장: `docs/cit28/ledger/99두4310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C99Du4310

namespace I1

/-!
## 쟁점 99두4310-1 — 보정용

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s22] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 임대아파트 실제 부지가 아닌 나머지 토지가 어느 호의 비업무용 부동산인지, 그 용도·취득일·사업연도를 말하는 문장이 판결문에 없다(s14의 사업연도는 건설자금이자 쟁점, s27의 사업연도·취득일은 (주소 5) 토지의 것이다).
-/

end I1

namespace I2

/-!
## 쟁점 99두4310-2 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s28] 원문: "원고의 비업무용 부동산에 해당하지 아니한다고 본 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: settlement_acquisition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "1996. 5. 9. 그 대금을 완납" -/
  f1 : w.settled = some 19960509
  /-- [s27] 원문: "1991년 및 1992년 사업연도" -/
  f2 : w.fiscalYear = some 1992
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.specialAcquisition = none

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.1 ⟨19960509, Or.inr ⟨hf.f1, hf.f3⟩, Or.inr ⟨1992, hf.f2, by decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    settled := some 19960509
    fiscalYear := some 1992 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 99두4310-3 — 보정용

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s32] 원문: "같은 취지의 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: admin_restriction, restriction_after_release
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울고등법원 1999-01-26 선고 95구7927 · a152] 원문: "서울 성동구자양동 680의 68,69대지 1,058.1㎡를 1990. 12. 18. 매입하였는데"
  상급심이 수긍함: [s32] "같은 취지의 원심의 판단은 정당하고" -/
  f1 : w.acquired = some 19901218
  /-- [원심 서울고등법원 1999-01-26 선고 95구7927 · a153] 원문: "다시 제6차 건축제한조치에 의하여"
  상급심이 수긍함: [s32] "같은 취지의 원심의 판단은 정당하고" -/
  f2 : w.restriction = some .administrative
  /-- [원심 서울고등법원 1999-01-26 선고 95구7927 · a164] 원문: "1991. 5. 6.부터 다시 건축제한조치가 내려져 1992. 12. 31.까지 계속되었음"
  상급심이 수긍함: [s32] "같은 취지의 원심의 판단은 정당하고" -/
  f3 : w.restrictedFrom = some 19910506
  /-- [원심 서울고등법원 1999-01-26 선고 95구7927 · a164] 원문: "위 토지도 1990년 내지 1992년 사업연도 동안"
  상급심이 수긍함: [s32] "같은 취지의 원심의 판단은 정당하고" -/
  f4 : w.fiscalYear = some 1992
  /-- [원심 서울고등법원 1999-01-26 선고 95구7927 · a152] 원문: "원고는 사옥신축을 위하여"
  상급심이 수긍함: [s32] "같은 취지의 원심의 판단은 정당하고" -/
  f5 : w.boughtToBuild = true
  /-- [원심 서울고등법원 1999-01-26 선고 95구7927 · a153] 원문: "원고가 1991. 5.경 사옥신축을 위한 건축허가를 신청하였으나 다시 제6차 건축제한조치에 의하여 같은 해 5. 6.부터 같은 해 9. 30.까지 연면적 5,000㎡ 이상 또는 6층 이상의 일반업무시설건물에 대한 건축제한이 이루어짐에 따라 같은 해 8. 28. 불허처분이 내려졌고"
  상급심이 수긍함: [s32] "같은 취지의 원심의 판단은 정당하고" -/
  f6 : w.plannedBuildRefused = some true
  /-- [원심 서울고등법원 1999-01-26 선고 95구7927 · a153] 원문: "이러한 일반업무시설에 대한 건축제한은 예정대로 1990. 12. 31. 해제되어"
  상급심이 수긍함: [s32] "같은 취지의 원심의 판단은 정당하고" -/
  f7 : w.priorRestrictionUntil = some 19901231

theorem holding (w : World) (hf : Findings w) : ¬ RealtyTarget w := by
  intro h
  exact h.2.2.2.1 ⟨by simp [hf.f2], Or.inr ⟨hf.f5, hf.f6⟩, 19901218, 19910506, 1992, hf.f1, hf.f3, hf.f4, by decide, by simp [hf.f7], by decide, Or.inr (Or.inl ⟨by decide, by decide, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19901218
    restriction := some .administrative
    restrictedFrom := some 19910506
    fiscalYear := some 1992
    boughtToBuild := true
    plannedBuildRefused := some true
    priorRestrictionUntil := some 19901231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Interest.Cases.C99Du4310
