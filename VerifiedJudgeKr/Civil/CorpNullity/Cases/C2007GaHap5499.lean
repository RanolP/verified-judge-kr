import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 수원지방법원 2007-09-21 선고 2007가합5499 (신주발행무효)

원문: precedent-kr `민사/하급심/수원지방법원_2007-09-21_2007가합5499.md` (sha256 `5022e29269df674e…`).
문장 대장: `docs/corpnull429/ledger/2007가합5499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2007GaHap5499

namespace I1

/-!
## 쟁점 2007가합5499-1 — hold-out(사후 검증)

법원의 결론: 주주의 신주인수권을 침해하지 않았다
[s32] 원문: "이 사건 신주발행은 피고의 경영상 목적 달성을 위하여 적정하고 비례적인 조치로서 적법하다고 할 것이다"

**미증명** (no_facts): 순환: 제3자배정이므로 침해가 아니라는 결론에는 정관의 사유에 해당하고(articlesBasis) 경영상 목적에 필요하다(businessNeed)는 평가가 필요한데, 그것이 다툰 점에 대한 법원의 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 신주발행" -/
  f1 : w.act = some .shares
  /-- [s11] 원문: "제3자배정 방식으로" -/
  f2 : w.offeredProRata = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007가합5499-2 — hold-out(사후 검증)

법원의 결론: 무효사유가 없다(본안)
[s34] 원문: "원고의 청구는 이유 없어 이를 기각"

**미증명** (no_facts): 순환: 무효가 아니라는 결론은 경영상 필요가 있어 침해가 아니라는, 다툰 점에 대한 법원의 결론에 기댄다. 그 밖의 위반이나 현저한 불공정이 없다는 구절, 흠이 묵과할 수 없는 정도가 아니라는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 신주발행" -/
  f1 : w.act = some .shares
  /-- [s11] 원문: "제3자배정 방식으로" -/
  f2 : w.offeredProRata = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shares
    offeredProRata := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CorpNullity.Cases.C2007GaHap5499
