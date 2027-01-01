import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1998-01-23 선고 97다44539 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_1998-01-23_97다44539.md` (sha256 `579a69f3e7369019…`).
문장 대장: `docs/tort766/ledger/97다44539.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C97Da44539

namespace I1

/-!
## 쟁점 97다44539-1 — hold-out(사후 검증)

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s8] 원문: "소멸시효 완성으로 소멸하였다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: replot_loss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 그 소유권을 상실하게 되었음을 원인으로 구하는 손해배상청구권은 환지처분의 공고일 다음날부터 민법 제766조 제2항에서 정한 소멸시효가 진행된다고 할 것인바" -/
  f1 : w.basis = .tort
  /-- [s8] 원문: "1994. 11. 22.에 제기되어" -/
  f2 : w.claimDate = some 19941122
  /-- [s8] 원문: "그 판시 환지처분 공고일인 1976. 9. 28." -/
  f3 : w.replottedOn = some 19760928

theorem holding (w : World) (hf : Findings w) : RealizedLapsed w := by
  exact realized_lapsed_of_ten w 19760928 19941122 hf.f1 (.replotted hf.f3) hf.f2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 19941122
    replottedOn := some 19760928 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C97Da44539
