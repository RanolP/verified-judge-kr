import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1988-02-09 선고 87다카2540 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_1988-02-09_87다카2540.md` (sha256 `901348fe793f7991…`).
문장 대장: `docs/seiz246/ledger/87다카2540.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C87DaKa2540

namespace I1

/-!
## 쟁점 87다카2540-1 — 검증용(사후 검증)

법원의 결론: 압류금지채권이 아니다
[s17] 원문: "자동차손해배상보장법 제19조 등에 의하여 압류가 금지된 채권에 해당된다 할 수는 없는 것이다"

**미증명** (vocab_gap): 순환: 다툰 점이 피해자의 가해차량 소유자에 대한 손해배상청구권이 압류금지채권에 드는가이고, kind = ordinary는 들지 않는다는 결론을 되풀이한다. 가해자에 대한 손해배상청구권을 사실 그대로 적을 어휘가 없고, 자동차손해배상보장법 제19조의 금지가 직접청구권·가불금청구권에 한정된다는 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "위 약속어음금상당액 부분의 채권압류 및 전부명령을 받았다는 것인바" -/
  f1 : w.order = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C87DaKa2540
