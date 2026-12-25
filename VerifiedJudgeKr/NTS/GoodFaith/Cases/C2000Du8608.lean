import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2001-11-09 선고 2000두8608 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-11-09_2000두8608.md` (sha256 `5e81a16bbd4a32ff…`).
문장 대장: `docs/nts15/ledger/2000두8608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2000Du8608

namespace I1

/-!
## 쟁점 2000두8608-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s18] 원문: "소급과세금지 내지 조세법률주의에 관한 헌법규정에 위반된다고 할 수 없으므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "소득세의 과세요건은 과세기간의 개시와 더불어 생성되어 과세기간 종료시에 완성되고" -/
  f1 : w.taxKind = some .period
  /-- [s17] 원문: "원고가 1993년 및 1994년 귀속 종합소득세" -/
  f2 : w.periodEnd = some 19931231
  /-- [s18] 원문: "1993. 12. 31. 대통령령 제14083호로 개정·공포된" -/
  f3 : w.effectiveFrom = some 19931231

theorem holding (w : World) (hf : Findings w) : ¬ RetroBreach w := by
  exact no_retro_of_dates w 19931231 19931231 (by simp [completion, hf.f1, hf.f2]) hf.f3 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxKind := some .period
    periodEnd := some 19931231
    effectiveFrom := some 19931231 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2000Du8608
