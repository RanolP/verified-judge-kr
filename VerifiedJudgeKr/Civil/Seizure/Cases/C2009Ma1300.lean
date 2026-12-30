import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2009-09-24 선고 2009마1300 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2009-09-24_2009마1300.md` (sha256 `d1b17088dc33223c…`).
문장 대장: `docs/seiz246/ledger/2009마1300.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2009Ma1300

namespace I1

/-!
## 쟁점 2009마1300-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 이 영역의 결론이 아니다
[s12] 원문: "위 2009개회11018호 개인회생절차의 채권자목록에 기재된 개인회생채권이라면, 이 사건 항고에 관한 재판을 정지하였다가"

**미증명** (court_undetermined): 정지의 요건인 "집행채권이 채권자목록에 기재된 개인회생채권인지"를 심리하라며 파기환송했고, 정지·취소해야 하는지의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2009. 6. 30. 재항고인의 항고를 기각하였는바" -/
  f1 : w.final = some false
  /-- [s11] 원문: "2009. 5. 28. 위 법원으로부터 개인회생절차 개시결정을 받은 사실" -/
  f2 : w.ground = some .rehabOpened
  /-- [s12] 원문: "이 사건 채권압류 및 전부명령의 청구채권이" -/
  f3 : w.order = some .transfer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    final := some false
    ground := some .rehabOpened
    order := some .transfer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2009Ma1300
