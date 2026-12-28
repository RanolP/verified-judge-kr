import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 2000-09-08 선고 98두5903 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-09-08_98두5903.md` (sha256 `222198c4eeb724b7…`).
문장 대장: `docs/devcharge5/ledger/98두5903.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C98Du5903

namespace I1

/-!
## 쟁점 98두5903-1 — 검증용(사후 검증)

법원의 결론: 개발부담금 부과 대상 사업의 요건을 갖췄다(또는 다툰 요건을 갖췄다)
[s12] 원문: "대지조성사업에 해당한다고 판단한 원심의 조치는 옳고"

**미증명** (no_facts): 굴착·성토 공사를 한 사실은 있으나 원고가 주택건설사업계획 승인을 받았다는 구절이 없어 종류 요건을 끝까지 끌어낼 수 없다(승인을 전제로 한 종류 요건만 부분 증명). 면적·승인일도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "건축물의 높이를 맞추어 주택건축공사를 한 다음" -/
  f1 : w.kind = some .housing
  /-- [s12] 원문: "외부에서 대부분의 토석을 반입하여 건축물 주변의 토지를 1m 높게 성토한 것" -/
  f2 : w.landWork = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.planApproved = some true → KindMet w := by
  intro h
  simp [KindMet, hf.f1, hf.f2, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .housing
    landWork := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두5903-2 — 검증용(사후 검증)

법원의 결론: 처분(또는 원심)이 삼은 부과 종료 시점이 옳다
[s15] 원문: "성토작업을 마친 때에 이 사건 토지 전부에 대한 대지조성사업이 사실상 완료되었다고 본 조치는 위와 같은 견해에 따른 것으로 정당하고"

**미증명** (no_facts): 순환: 착공 때 대지조성이 끝나지 않았다는 것(developedThen의 부정)은 다툰 완료시점의 평가 그 자체다. 또 성토를 마친 때가 준공인가(사용검사)보다 먼저였다는 구절도, 부과 대상이 토지만의 개발이었다는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "토지 부분에 대한 성토작업을 마친 때에" -/
  f1 : w.assumedEnd = some .workDone
  /-- [s12] 원문: "주택건축공사를 한 다음 외부에서 대부분의 토석을 반입하여 건축물 주변의 토지를 1m 높게 성토한 것" -/
  f2 : w.startEarlier = some true
  /-- [m1] 원문: "구 개발이익환수에관한법률(1993. 6. 11. 법률 제4563호로 개정되기 전의 것) 제5조, 제9조 제3항 제2호" -/
  f3 : w.oldActApplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assumedEnd := some .workDone
    startEarlier := some true
    oldActApplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.DevCharge.Cases.C98Du5903
