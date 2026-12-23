import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2012-07-12 선고 2012두6551 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-07-12_2012두6551.md` (sha256 `274b9e530db102b1…`).
문장 대장: `docs/metro13/ledger/2012두6551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2012Du6551

namespace I1

/-!
## 쟁점 2012두6551-1 — 보정용

법원의 결론: 중과한다(중과 처분이 적법하다)
[s11] 원문: "그것이 구 지방세법 제112조 제3항에 의한 취득세 중과대상에 해당하지 아니한다고 판단하였으니, 이러한 원심판단에는 구 지방세법 제112조 제3항에 관한 법리를 오해하여 판결결과에 영향을 미친 위법이 있다"

**미증명** (vocab_gap): HeadOfficeHeavy는 법률 제4415호(1992. 1. 1.)의 적용을 취득일로 가른다(LawOn). 판결문에는 취득일이 없고, 적용 법률을 "1998. 12. 31. 법률 제5615호로 개정되어 … 전부 개정되기 전의 것"이라고 적은 표기(s7)를 옮길 어휘(적용 법률의 개정 번호)가 World에 없다. 나머지 요건(세목, 소재지, 본점 사무소용, 신축)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제112조 제1항" -/
  f1 : w.lawBefore = some 10221
  /-- [s11] 원문: "구 지방세법 제112조 제3항에 의한 취득세 중과대상" -/
  f2 : w.basis = .headOffice
  /-- [s11] 원문: "구 지방세법 제112조 제3항에 의한 취득세 중과대상" -/
  f3 : w.tax = .acquisition
  /-- [s8] 원문: "구의동 사옥과 이 사건 신축건물은 동일한 과밀억제권역(서울특별시) 안에 있는 점" -/
  f4 : w.propPlace = some .seoul
  /-- [s11] 원문: "원고가 이 사건 신축건물을 취득한 것은" -/
  f5 : w.newBuild = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 이 사건 신축건물을 취득한 것은 동일한 과밀억제권역 안에서 본점 또는 주사무소를 이전하기 위함이었다" -/
  a1 : w.hqOfficeUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.tax = .acquisition ∧ (w.propPlace = some .seoul ∨ w.propPlace = some .capital) ∧ w.hqOfficeUse ∧ (LawOff w 5615 19990101 ∨ w.newBuild = some true) := by
  exact ⟨hf.f3, Or.inl hf.f4, ha.a1, Or.inr hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    basis := .headOffice
    tax := .acquisition
    propPlace := some .seoul
    newBuild := some true
    hqOfficeUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2012Du6551
