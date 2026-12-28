import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 대법원 1991-08-13 선고 91다14970 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1991-08-13_91다14970.md` (sha256 `e3a2f6624506c406…`).
문장 대장: `docs/sale573/ledger/91다14970.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C91Da14970

namespace I1

/-!
## 쟁점 91다14970-1 — 보정용

법원의 결론: 담보책임을 물을 권리가 기간의 도과나 검사·통지의 해태로 막힌다
[s8] 원문: "원고는 피고에게 위 하자로 인한 손해배상을 청구할 수 없게 되었다고 판시하고"

**미증명** (rule_gap): 법원은 상법 제69조가 아니라 농수산물유통및가격안정에관한법률과 이에 따른 공판사업규정 제19조(경매현장에서 즉시 이의)를 어겼다는 이유로 청구를 막았고, 6월 안에 발견·통지했으니 제69조에 따라 청구할 수 있다는 주장은 위 법률이 상법의 특별법이라는 이유로 배척했다. 규칙은 이 특별법과 공판규정을 담고 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 1987.11.4. 피고의 야적위판장에서 피고로부터 새우젓 103드럼을 경락받아" -/
  f1 : w.contracted = onDay 19871104
  /-- [s8] 원문: "원고는 같은 달 9. 이러한 사실을 피고에게 통지하고" -/
  f2 : w.noticedIn6 = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contracted := onDay 19871104
    noticedIn6 := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C91Da14970
