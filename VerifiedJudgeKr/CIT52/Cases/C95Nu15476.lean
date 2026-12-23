import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1997-06-13 선고 95누15476 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_95누15476.md` (sha256 `5411353c26e025f4…`).
문장 대장: `docs/cit52/ledger/95누15476.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C95Nu15476

namespace I3

/-!
## 쟁점 95누15476-3 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s50] 원문: "원심의 이러한 사실인정과 판단도 수긍할 수 있다고 할 것이고"

**미증명** (vocab_gap): 인정사실(외국은행 국내지점이 본점·런던지점과 커버거래를 했고 신고 스왑이익률이 0.038%·0.046%로, 독립기업 간 통화스왑 18건의 평균이익률 0.11%보다 낮다)은 있으나, 본점·지점 사이의 거래와 스왑이익률(이전가격) 비교를 World의 거래 형태·거래가액·비교가격 어휘로 옮길 수 없다. 또 판결문에 이익 분여(제9호)나 경제적 합리성 결여를 직접 말하는 구절이 없어 유형 해당과 부당성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m13] 원문: "구 법인세법(1994. 12. 22. 법률 제4804호로 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 4804
  /-- [m17] 원문: "구 법인세법시행령(1994. 12. 31. 대통령령 제12565호로 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 12565

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "원고지점이 한 위 스왑거래의 커버거래는 원고은행 타지점 또는 본점 등 특수관계자와의 거래로서" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4804
    decreeBefore := some 12565
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C95Nu15476
