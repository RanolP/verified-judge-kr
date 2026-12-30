import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 2016-06-09 선고 2014후614 (등록무효(디))

원문: precedent-kr `특허/대법원/대법원_2016-06-09_2014후614.md` (sha256 `0f453bc7b4e53c25…`).
문장 대장: `docs/design33/ledger/2014후614.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C2014Hu614

namespace I1

/-!
## 쟁점 2014후614-1 — 보정용

법원의 결론: 등록요건을 갖추지 못했다(거절·무효 사유가 있다)
[s13] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (vocab_gap): 순환: 다툰 쟁점이 주지형태에서 쉽게 창작할 수 있는지이고, 그 판단(w.easy)을 전제로 받아야만 결론이 선다. 또 구 의장법이 적용된 출원이라는 것만 나오고 출원일이 없어 바탕의 시기 요건(BasisCounts)도 증명되지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "주지형태인 자연물로서의 화강암 무늬 등에 의하여" -/
  f1 : w.basis = some .wellKnownDomestic

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .wellKnownDomestic }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C2014Hu614
