import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 1998-08-21 선고 97누13115 (관세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-08-21_97누13115.md` (sha256 `909d958dd41dd0d2…`).
문장 대장: `docs/nts15/ledger/97누13115.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C97Nu13115

namespace I1

/-!
## 쟁점 97누13115-1 — hold-out(사후 검증)

법원의 결론: 원칙 위반이 아니다
[s17] 원문: "신의성실의 원칙에 위배되거나 이미 성립한 비과세 관행에 저촉된다고 볼 수 없다고 판단한 것은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고 회사가 전달매체만의 가격으로 수입신고를 한 데 대하여 아무런 조치를 취하지 않았다는" -/
  f1 : w.practiceGrounds = [.nonTaxation]
  /-- [s17] 원문: "원고 회사가 전달매체만의 가격으로 수입신고를 한 데 대하여 아무런 조치를 취하지 않았다는 사정만으로는" -/
  f2 : w.reliedActs = [.omission]

theorem holding (w : World) (hf : Findings w) : ¬ AuthorityBreach w ∧ ¬ PracticeBreach w := by
  exact ⟨no_authority_of_ministerial w (by simp [hf.f2, Act.ministerial]), no_practice_of_omission w (by simp [hf.f1])⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.nonTaxation]
    reliedActs := [.omission] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C97Nu13115
