import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2022-08-11 선고 2017다256668 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2022-08-11_2017다256668.md` (sha256 `86a878d97aec3ca9…`).
문장 대장: `docs/seiz246/ledger/2017다256668.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2017Da256668

namespace I1

/-!
## 쟁점 2017다256668-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s32] 원문: "원래 우선변제권을 행사할 수 있는 범위 내에서 원고가 구하는 바에 따라 우선배당을 받을 수 있다"

**미증명** (rule_gap): 영역 밖: 다툰 것은 물상대위권을 행사한 저당권자가 배당기일까지의 부대채권을 우선배당받을 수 있는지다. 규칙은 배당을 다루지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "원고는 2014. 11. 18. 이 사건 제2순위 근저당권에 기한 물상대위권을 행사하여" -/
  f1 : w.filed = some 20141118
  /-- [s21] 원문: "2014. 12. 4. 그 압류 및 추심명령을 받았다" -/
  f2 : w.ordered = some 20141204
  /-- [s21] 원문: "그 압류 및 추심명령을 받았다" -/
  f3 : w.order = some .collect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .collect
    filed := some 20141118
    ordered := some 20141204 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2017Da256668
