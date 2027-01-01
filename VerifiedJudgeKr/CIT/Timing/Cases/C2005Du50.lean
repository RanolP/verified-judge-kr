import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2006-09-08 선고 2005두50 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-08_2005두50.md` (sha256 `fefb4fc43494e3c9…`).
원심: 부산고등법원 2004-12-03 선고 2004누305, precedent-kr `일반행정/하급심/부산고등법원_2004-12-03_2004누305.md` (sha256 `d12de01965319dd6…`).
문장 대장: `docs/cit40/ledger/2005두50.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2005Du50

namespace I3

/-!
## 쟁점 2005두50-3 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s33] 원문: "법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: interestOffset
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이 사건 선납금이자를 1997 사업연도의 익금에 산입한 피고의 처분" -/
  f1 : w.disp = true
  /-- [s32] 원문: "비영업대금의 이익인 그 때까지의 선납금이자를 택지공급대금으로 대체하는 방법으로 부산직할시와 정산할 수 있을 뿐" -/
  f2 : w.item = .interest
  /-- [원심 부산고등법원 2004-12-03 선고 2004누305 · a10] 원문: "사업연도를 매년 1. 1.부터 같은 해 12. 31.까지로 정하고 있다"
  상급심에서 파기·배척되지 않음: 원고의 사업연도 기간은 다툼 없는 사실(a32)이고 상고이유(소급과세, 가산세, 선납금이자의 익금산입시기)로 다투어지지 않았다. 대법원이 파기한 것은 이자의 익금산입시기에 관한 법리 판단이다(s33). -/
  f3 : w.yEnd = some 19971231
  /-- [s32] 원문: "정산 전인 1997 사업연도" -/
  f4 : ∃ d, w.offsetOn = some d ∧ 19971231 < d
  /-- [s25] 원문: "택지공급대금으로 대체하고, 그 과부족액은 공급계약체결 즉시 환급 또는 납부하도록 되어 있는바" -/
  f5 : w.interestOffset = true

theorem holding (w : World) (hf : Findings w) : Struck w := by
  obtain ⟨d, hd, hlt⟩ := hf.f4
  exact Or.inl ⟨hf.f1, Or.inl ⟨d, .interestSettled d hf.f2 hf.f5 hd, Or.inr ⟨19971231, hf.f3, hlt⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yEnd := some 19971231
    disp := true
    item := .interest
    offsetOn := some 19980101
    interestOffset := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Timing.Cases.C2005Du50
