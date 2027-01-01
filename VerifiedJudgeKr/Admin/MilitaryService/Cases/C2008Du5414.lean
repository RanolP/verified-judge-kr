import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2008-08-21 선고 2008두5414 (산업기능요원복무만료처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_2008-08-21_2008두5414.md` (sha256 `f3279510fcfc73ef…`).
원심: 서울고등법원 2008-03-18 선고 2008누329, precedent-kr `일반행정/하급심/서울고등법원_2008-03-18_2008누329.md` (sha256 `288ca777a3138cac…`).
제1심: 서울행정법원 2007-12-12 선고 2007구합27424, precedent-kr `일반행정/하급심/서울행정법원_2007-12-12_2007구합27424.md` (sha256 `7fab9812ee9b0189…`).
문장 대장: `docs/mil88/ledger/2008두5414.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2008Du5414

namespace I1

/-!
## 쟁점 2008두5414-1 — 보정용

법원의 결론: 처분의 사유나 면제 연령에 관한 행정청의 판단이 맞다
[s10] 원문: "원심의 판단은 위 규정의 취지와 기록에 비추어 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 출근만으로는 부족하고 실질적으로 일해야 종사한 것이라는 평가가 다툰 점 그 자체다. 이를 전제로 받으면 순환이고, 근무 실태에서 끌어내는 규칙은 없다.
-/

end I1

namespace I2

/-!
## 쟁점 2008두5414-2 — 보정용

법원의 결론: 처분의 사유나 면제 연령에 관한 행정청의 판단이 맞다
[s15] 원문: "복무만료처분 및 산업기능요원편입처분을 취소할 수 있다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: cancel_after_completion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "해당 분야에 종사하지 않았다는 이 사건 처분사유" -/
  f1 : w.basis = some .outOfField
  /-- [제1심 서울행정법원 2007-12-12 선고 2007구합27424 · b31] 원문: "산업기능요원 편입을 취소"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했다(a11-a13). 처분의 경위로서 다툼 없는 사실(b32)이고 상고이유는 미종사 여부, 복무만료 뒤의 취소 가능성, 신뢰보호만 다투었다. -/
  f2 : w.isCancellation = some true
  /-- [제1심 서울행정법원 2007-12-12 선고 2007구합27424 · b12] 원문: "피고는 2005. 11. 1. 원고에게"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했다(a11-a13). 처분의 경위로서 다툼 없는 사실(b32)이고 상고이유는 미종사 여부, 복무만료 뒤의 취소 가능성, 신뢰보호만 다투었다. -/
  f3 : w.completedOn = some 20051101
  /-- [제1심 서울행정법원 2007-12-12 선고 2007구합27424 · b31] 원문: "피고는 2007. 7. 13. 원고에 대한 이 사건 복무만료처분을 취소함과 동시에"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했다(a11-a13). 처분의 경위로서 다툼 없는 사실(b32)이고 상고이유는 미종사 여부, 복무만료 뒤의 취소 가능성, 신뢰보호만 다투었다. -/
  f4 : w.disposedOn = some 20070713
  /-- [제1심 서울행정법원 2007-12-12 선고 2007구합27424 · b9] 원문: "원고는 1977. 12. 31.생으로"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했다(a11-a13). 처분의 경위로서 다툼 없는 사실(b32)이고 상고이유는 미종사 여부, 복무만료 뒤의 취소 가능성, 신뢰보호만 다투었다. -/
  f5 : w.birthOn = some 19771231
  /-- [제1심 서울행정법원 2007-12-12 선고 2007구합27424 · b31] 원문: "이 사건 복무만료처분을 취소함과 동시에"
  상급심에서 파기·배척되지 않음: 원심이 제1심 이유를 그대로 인용했다(a11-a13). 처분의 경위로서 다툼 없는 사실(b32)이고 상고이유는 미종사 여부, 복무만료 뒤의 취소 가능성, 신뢰보호만 다투었다. -/
  f6 : w.completionCancelled = some true

theorem holding (w : World) (hf : Findings w) : CancelAfterCompletion w := by
  exact ⟨hf.f1, hf.f2, hf.f6, 20051101, 20070713, 19771231, hf.f3, hf.f4, hf.f5, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .outOfField
    isCancellation := some true
    completedOn := some 20051101
    disposedOn := some 20070713
    birthOn := some 19771231
    completionCancelled := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MilitaryService.Cases.C2008Du5414
