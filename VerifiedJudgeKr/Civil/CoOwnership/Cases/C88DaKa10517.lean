import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 1989-09-12 선고 88다카10517 (공유물분할)

원문: precedent-kr `민사/대법원/대법원_1989-09-12_88다카10517.md` (sha256 `70691c434a11454b…`).
문장 대장: `docs/coown265/ledger/88다카10517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C88DaKa10517

namespace I1

/-!
## 쟁점 88다카10517-1 — 검증용(사후 검증)

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "공유물분할청구를 할 수 없는 것이라는 원심의 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: specific_part
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "그 지분권자로서 공유물분할청구를 함을 주장하지 아니함에도" -/
  f1 : w.claimsAsCoOwner = some false

theorem holding (w : World) (hf : Findings w) : PartitionBarred w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimsAsCoOwner := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CoOwnership.Cases.C88DaKa10517
