import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1995-09-29 선고 95누7376 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-09-29_95누7376.md` (sha256 `9039b18872ac7ed2…`).
문장 대장: `docs/nts15/ledger/95누7376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C95Nu7376

namespace I1

/-!
## 쟁점 95누7376-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s12] 원문: "신의성실의 원칙에 반한다고 볼 수 없다는 원심의 판단은 그 결론에 있어서 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "면세사업자용 사업자등록신청을 하여 피고로부터 그 사업자등록증을 교부받은 것임이 기록상 명백하고" -/
  f1 : w.reliedActs = [.bizRegistration]

theorem holding (w : World) (hf : Findings w) : ¬ AuthorityBreach w := by
  exact no_authority_of_ministerial w (by simp [hf.f1, Act.ministerial])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.bizRegistration] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C95Nu7376
