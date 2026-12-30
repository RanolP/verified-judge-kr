import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2015-05-28 선고 2013마301 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2015-05-28_2013마301.md` (sha256 `b822003fdb080826…`).
문장 대장: `docs/seiz246/ledger/2013마301.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2013Ma301

namespace I1

/-!
## 쟁점 2013마301-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s11] 원문: "채권자목록에 기재된 개인회생채권에 포함된다고 볼 수 있는지를 판단하였어야 한다"

**미증명** (court_undetermined): 정지의 요건인 "집행채권이 채권자목록에 기재된 개인회생채권인지"를 심리하라며 파기환송했고, 정지·취소해야 하는지의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "재항고인의 항고를 기각하였으니" -/
  f1 : w.final = some false
  /-- [s9] 원문: "위 법원으로부터 개인회생절차개시결정은 물론 변제계획인가결정까지 받았으나" -/
  f2 : w.ground = some .rehabOpened
  /-- [s9] 원문: "이 사건 채권압류 및 전부명령에 대한 중지명령을 받은 사실" -/
  f3 : w.order = some .transfer
  /-- [s9] 원문: "변제계획인가결정까지 받았으나" -/
  f4 : w.planApproved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    final := some false
    ground := some .rehabOpened
    order := some .transfer
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2013Ma301
