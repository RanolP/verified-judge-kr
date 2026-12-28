import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1995-04-21 선고 94도3155 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1995-04-21_94도3155.md` (sha256 `067cd6789da427cc…`).
문장 대장: `docs/badcheck2/ledger/94도3155.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C94Do3155

namespace I1

/-!
## 쟁점 94도3155-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "필요한 심리를 다하지 아니하였거나 채증법칙에 위반하여 사실을 오인함으로써 판결에 영향을 미친 위법을 저지른 것"

**미증명** (court_undetermined): 제시 당시 발행일이 적혀 있었다고 볼 여지가 있다며 그 기재 여부와 삭제 경위를 더 심리하라고 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "위 수표가 지급을 위하여 제시된 1992.12.3. 당시에" -/
  f2 : w.presentDate = some 19921203

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    presentDate := some 19921203 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C94Do3155
