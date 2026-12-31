import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 1998-09-08 선고 97누3736 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-09-08_97누3736.md` (sha256 `78631c97cf702b04…`).
문장 대장: `docs/cit28/ledger/97누3736.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C97Nu3736

namespace I2

/-!
## 쟁점 97누3736-2 — hold-out(사후 검증)

법원의 결론: 손금불산입 대상 자산(차입금)에 해당한다
[s12] 원문: "부칙 규정을 적용하지 아니한 원심의 조치는 정당하고"

이 판결이 스스로 세운 법리로 증명함: transition_listed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고가 1989. 12. 27. 취득하였으나" -/
  f1 : w.acquired = some 19891227
  /-- [s12] 원문: "1991. 9. 3. 법 제18조의3 제2항 제3호의 규정에 의한 부동산으로 된 이 사건 부동산" -/
  f2 : w.listedSince = some 19910903

theorem holding (w : World) (hf : Findings w) : ¬ Transition1991 w := by
  rintro ⟨a, l, h1, h2, h3, h4, _⟩
  rw [hf.f1] at h1
  rw [hf.f2] at h2
  cases h1
  cases h2
  exact absurd h4 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquired := some 19891227
    listedSince := some 19910903 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Interest.Cases.C97Nu3736
