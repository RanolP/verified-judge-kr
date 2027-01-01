import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1995-09-05 선고 95누5653 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-09-05_95누5653.md` (sha256 `c0a730dba7323541…`).
문장 대장: `docs/pit88/ledger/95누5653.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C95Nu5653

namespace I1

/-!
## 쟁점 95누5653-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 아니다
[s9] 원문: "그 판단도 앞서 본 취지와 같은 것으로 정당"

이 판결이 스스로 세운 법리로 증명함: partition, partition_bulk
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "제1부동산과 영업허가권에 대하여는 원고지분을 위 소외 1측에 이전하고, 제2의 가,나 부동산은 위 소외 1측의 지분을 원고에게 이전하는 방법으로 각 공유물을 분할하기로 하는 것" -/
  f1 : w.form = some .coOwnedPartition
  /-- [s9] 원문: "별도의 대가지급은 없이" -/
  f2 : w.excessSettled = false

theorem holding (w : World) (hf : Findings w) : ¬ Transfer w := by
  intro h; have h1 := h.1.2; simp [Onerous, hf.f1, hf.f2] at h1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := some .coOwnedPartition
    excessSettled := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C95Nu5653
