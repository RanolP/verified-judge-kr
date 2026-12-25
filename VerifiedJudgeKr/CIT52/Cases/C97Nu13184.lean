import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2000-02-11 선고 97누13184 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-11_97누13184.md` (sha256 `c31fc8ee4f6b909c…`).
문장 대장: `docs/cit52/ledger/97누13184.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C97Nu13184

namespace I1

/-!
## 쟁점 97누13184-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s10] 원문: "원고 법인의 조세부담을 부당히 감소시키는 행위라고 보아야 할 것이다"

**미증명** (rule_gap): 판례내용 s10에 원고가 국내지점 영업을 한국뷔르만에게 넘긴 것이 '지점의 자회사승격'이라는 문장이 있어 원고의 자회사임은 읽힌다. 그러나 출자비율이 없고, 구 시행령 체계에서는 납세의무자 자신의 출자(investee의 byBase)를 TieQualifies가 받지 않아 Related w가 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s10] 원문: "원고가 국내지점의 영업 일체를 한국뷔르만에게 양도함에 있어" -/
  f3 : w.form = .transfer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그 대가를 지급받음이 없이 이를 한국뷔르만에 귀속시킴으로서 그 대가만큼 저가로 영업을 양도한 것" -/
  a1 : Below w
  /-- [s10] 원문: "경제적으로 합리성을 결여한 행위" -/
  a2 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w ∧ ¬ w.rational := by
  refine ⟨?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  exact ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer
    price := 0
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inl (by simp [decreeLacks, model]))⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C97Nu13184
