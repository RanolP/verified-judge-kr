import VerifiedJudgeKr.Design.Rules

/-!
# 대법원 1995-03-10 선고 94후1091 (권리범위확인)

원문: precedent-kr `특허/대법원/대법원_1995-03-10_94후1091.md` (sha256 `1c4846b0f0bfecc8…`).
문장 대장: `docs/design33/ledger/94후1091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Design.Cases.C94Hu1091

namespace I1

/-!
## 쟁점 94후1091-1 — hold-out(사후 검증)

법원의 결론: 권리범위확인심판의 확인의 이익이 없다
[s9] 원문: "심판청구인은 더이상 이 사건 권리범위확인을 구할 여지가 없게 되었다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: scope_alive
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "권리범위에 속하지 않는다는 소극적 확인을 구하는 것" -/
  f1 : w.scopeKind = some .negative
  /-- [s9] 원문: "1993. 7. 20. 기간만료로 인하여 소멸함으로써 유사의장인 이 사건 등록의장도 합체의 효과로서 같은 날 소멸되었다" -/
  f2 : w.aliveAtDecision = some false

theorem holding (w : World) (hf : Findings w) : NoScopeInterest w := by
  exact ⟨by simp [hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scopeKind := some .negative
    aliveAtDecision := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Design.Cases.C94Hu1091
