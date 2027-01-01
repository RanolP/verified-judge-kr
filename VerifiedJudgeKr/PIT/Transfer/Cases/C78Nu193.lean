import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1978-09-12 선고 78누193 (수시분양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1978-09-12_78누193.md` (sha256 `1c7eea94178240a0…`).
문장 대장: `docs/pit88/ledger/78누193.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C78Nu193

namespace I1

/-!
## 쟁점 78누193-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s10] 원문: "원심의 위와같은 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: security_return
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "대여금채권의 담보를 위하여 같은 소외인 소유이었던 이 사건 부동산에 관하여 원고명의로 형식상 매매계약을 원인으로 한 가등기를 하였다가 채무자인 위 이종도가 도주하자 위 금원대여시 소개행위를 한 소외 노인범이 위 부동산을 소외 김준희에게 매도하고 그 대금 중 일부로서 이종도의 원고에 대한 위 대여금채무원리금을 전액 변제하면서 원고로부터 위 부동산에관한 모든 서류와 인감증명을 교부받아" -/
  f1 : w.form = some .securityReturn

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .securityReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C78Nu193
