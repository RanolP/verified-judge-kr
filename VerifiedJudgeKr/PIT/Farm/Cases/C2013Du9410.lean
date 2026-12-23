import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 2015-05-29 선고 2013두9410 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-05-29_2013두9410.md` (sha256 `258795177c6bd32c…`).
문장 대장: `docs/farm69/ledger/2013두9410.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C2013Du9410

namespace I1

/-!
## 쟁점 2013두9410-1 — 검증용(사후 검증)

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s11] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 조세특례제한법(2010. 1. 1. 법률 제9921호로 개정되기 전의 것) 제69조 제1항" -/
  f1 : w.basis = .stta69
  /-- [m1] 원문: "구 조세특례제한법 시행령(2009. 6. 26. 대통령령 제21565호로 개정되기 전의 것) 제66조 제4항 제1호 (나)목" -/
  f2 : w.decreeBefore = some 21565
  /-- [s10] 원문: "이 사건 토지가 2005. 6. 27. 국토계획법에 의하여 제1종 일반주거지역으로 편입되었고" -/
  f3 : w.zonedOn = some 20050627
  /-- [s10] 원문: "원고는 그로부터 3년이 지난 2009. 3. 6. 이 사건 토지를 양도한 사실" -/
  f4 : w.transferDate = some 20090306
  /-- [s10] 원문: "이 사건 토지가 속한 성남시 수정구" -/
  f5 : w.locale = some .city

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "개발사업의 시행으로 인하여 주거지역에 편입된 농지에 해당하지 아니하므로" -/
  a1 : ¬ w.zonedByProject

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded w := by
  refine Or.inl ⟨⟨20050627, 20090306, hf.f3, hf.f4, ?_⟩, not_relieved_of_not_by_project w ha.a1 ⟨_, hf.f4, by decide⟩⟩
  simp [hf.f1, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .stta69
    decreeBefore := some 21565
    zonedOn := some 20050627
    transferDate := some 20090306
    locale := some .city }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C2013Du9410
