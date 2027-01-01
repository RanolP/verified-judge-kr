import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2017-04-13 선고 2013다207941 (건물명도)

원문: precedent-kr `민사/대법원/대법원_2017-04-13_2013다207941.md` (sha256 `7047a443811b816f…`).
문장 대장: `docs/stateprop72/ledger/2013다207941.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2013Da207941

namespace I1

/-!
## 쟁점 2013다207941-1 — 검증용(사후 검증)

법원의 결론: 민사소송으로 구할 수 없다
[s22] 원문: "원심의 위와 같은 판단에 권리보호의 이익에 관한 법리를 오해한 잘못이 있다는 상고이유 주장은 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: rent_collection_local
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "공유 일반재산인 이 사건 제1 부동산의 소유자인 원고" -/
  f1 : w.regime = .localGov
  /-- [s21] 원문: "민사소송의 방법으로 그 대부료 등의 지급을 구하는 부분" -/
  f2 : w.civilSuit = some true
  /-- [s21] 원문: "이 사건 대부계약에 따른 대부료와 연체료" -/
  f3 : w.claim = some .rent

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → CivilBarred w := by
  intro hs
  exact ⟨hf.f2, Or.inr (Or.inr ⟨hf.f1, hf.f3, hs⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    civilSuit := some true
    claim := some .rent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2013Da207941
