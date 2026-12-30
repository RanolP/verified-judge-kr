import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1996-09-06 선고 95누16233 (농지매매증명발급처분무효확인등)

원문: precedent-kr `일반행정/대법원/대법원_1996-09-06_95누16233.md` (sha256 `706bb6f9d6a2d9d5…`).
문장 대장: `docs/admappeal27/ledger/95누16233.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C95Nu16233

namespace I1

/-!
## 쟁점 95누16233-1 — 검증용(사후 검증)

법원의 결론: 심판청구가 청구기간을 지나 부적법하다
[s10] 원문: "위 심판청구는 행정심판법 제18조 제1항 소정의 청구기간을 도과한 것으로서 부적법하다고 할 것이다"

**미증명** (other): 순환: 제3자인 원고가 언제 처분을 알았거나 쉽게 알 수 있었는지가 쟁점이다. 법원은 증명서가 증거로 제출된 사실과 1993. 12. 14. 판결 선고에서 '알았거나 쉽게 알 수 있었다'고 평가했는데, 그 평가(w.couldKnow)를 전제로 받으면 다툰 점의 결론을 받는 것이 된다. 그 근거 사실(소송에 증거로 제출됨, 판결문 송달)을 옮길 어휘도 없다. 있은 날부터 180일이 지난 것은 사실에서 나오지만 법원의 이유가 아니어서 PastPeriod의 증명으로 세지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1994. 6. 8.에 이르러 비로소 이 사건 처분의 취소를 구하는 행정심판을 제기하였음이 기록상 명백하므로" -/
  f1 : w.filed = some 19940608
  /-- [s10] 원문: "이 사건 처분의 취소를 구하는 행정심판을 제기하였음" -/
  f2 : w.kind = some .revoke
  /-- [s8] 원문: "피고가 1993. 10. 6. 소외인에 대하여 한" -/
  f3 : w.thirdParty = some true
  /-- [s8] 원문: "피고가 1993. 10. 6. 소외인에 대하여 한 이 사건 농지에 관한 농지매매증명발급처분" -/
  f4 : w.acted = some 19931006
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.actedMonths = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.special = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∀ d, w.known ≠ some (.general d)) → w.couldKnow 19931214 → PastPeriod w := by
  intro hg h
  exact ⟨⟨19940608, Or.inl hf.f1, Or.inl ⟨19931214, 60, Or.inr ⟨hf.f3, hg, h⟩, baseDays_60 w hf.f6 (by decide) (by decide), not_within_of w (by decide)⟩⟩,
    not_noPeriod_of_revoke w hf.f2, not_notRunning_of_third w hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filed := some 19940608
    kind := some .revoke
    thirdParty := some true
    acted := some 19931006 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.AppealPeriod.Cases.C95Nu16233
