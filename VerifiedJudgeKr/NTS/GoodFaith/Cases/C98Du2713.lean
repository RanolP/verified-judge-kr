import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2000-08-18 선고 98두2713 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-08-18_98두2713.md` (sha256 `5bc6a0dff6cc2578…`).
문장 대장: `docs/nts15/ledger/98두2713.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C98Du2713

namespace I1

/-!
## 쟁점 98두2713-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s13] 원문: "신의성실의 원칙에 위배된다고 할 수 없다고 판단하였는바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건과 직접적 관련이 없는 사례에 관하여 질의하고 이에 대하여 국세청장이 이 사건 과세처분 이후인 1996. 4. 30. 기술사업용역의 부가가치세 면제에 관한 일반적인 법규해석을 회신한 사실을 인정" -/
  f1 : w.reliedActs = [.generalReply]

theorem holding (w : World) (hf : Findings w) : ¬ AuthorityBreach w := by
  exact no_authority_of_ministerial w (by simp [hf.f1, Act.ministerial])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reliedActs := [.generalReply] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C98Du2713
