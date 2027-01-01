import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2003-09-26 선고 2002두240 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-26_2002두240.md` (sha256 `47fcb15b98d117b5…`).
문장 대장: `docs/acq10/ledger/2002두240.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2002Du240

namespace I1

/-!
## 쟁점 2002두240-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s9] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: gratuitous_standard
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2000. 2. 3. 법률 제6260호로 개정되기 전의 것) 제111조" -/
  f1 : w.lawBefore = some 6260
  /-- [s8] 원문: "원고가 1998. 6. 29. 금융부채 상환을 목적으로 주주인 소외인으로부터 서울 강서구 (주소 생략) 토지 및 그 지상건물(다음부터는 ‘이 사건 부동산’이라 한다)을 증여받으면서" -/
  f2 : w.cause = some .gift ∧ w.acqDate = 19980629
  /-- [s8] 원문: "원고가 지방세감면신청서에 기재한 이 사건 부동산의 가액(장부가액)을 과세표준으로 삼아 이 사건 취득세 및 등록세 등을 부과한 사실" -/
  f3 : w.basis = some .actual ∨ w.basis = some .reported

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고가 지방세감면신청서에 기재한 가액은 취득세 및 등록세의 과세표준이 되는 신고가액이 될 수 없으므로" -/
  a1 : w.basis ≠ some .reported

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ActualBaseBarred w := by
  have hb : w.basis = some .actual := hf.f3.resolve_right ha.a1
  exact actualBaseBarred_of_excluded w (by simp [OldRegime, lawOff, hf.f1]) hb (Or.inl ⟨by simp [lawOn, hf.f1], Or.inl hf.f2.1⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6260
    cause := some .gift
    acqDate := 19980629
    basis := some .actual }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2002Du240
