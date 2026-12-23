import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 2015-03-12 선고 2014두12529 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-03-12_2014두12529.md` (sha256 `30ec488e3b447b0b…`).
문장 대장: `docs/lux13/ledger/2014두12529.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C2014Du12529

namespace I1

/-!
## 쟁점 2014두12529-1 — 검증용(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s12] 원문: "이 사건 부동산이 취득세 중과세 대상인 별장에 해당한다고 본 결론은 정당하고"

**미증명** (no_facts): Villa는 w.residedIn = false(사용주체나 그 가족이 상시 거주하지 않는다)를 요구한다. 판결문은 소외 2의 주거지가 다른 곳(주소 2)이고 이 사건 부동산이 그곳에서 멀지 않다는 사실(s10 ⑤)만 적었고, 이 사건 부동산에 아무도 상시 거주하지 않는다고 인정한 구절이 없다. 그것은 '별장에 해당한다'는 결론(s11)에 들어 있을 뿐이어서 전제로 받지 않았다. 나머지 요건(규정의 시기, 건축물, 주거용으로 쓸 수 있는 시설, 휴양 등 용도)은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 22395
  /-- [s10] 원문: "원고가 2009. 6. 18. 소외 1 회사로부터 △△△골프빌리지□□□ 콘도미니엄(주소 1 생략)(이하 ‘이 사건 부동산’이라 한다)를 취득한 사실" -/
  f3 : w.date = some 20090618
  /-- [s12] 원문: "이 사건 부동산이 취득세 중과세 대상인 별장에 해당한다고 본 결론은 정당하고" -/
  f4 : w.tax = .acquisition
  /-- [s12] 원문: "이 사건 부동산이 취득세 중과세 대상인 별장에 해당한다고 본 결론은 정당하고" -/
  f5 : w.ground = .villa
  /-- [s10] 원문: "△△△골프빌리지□□□ 콘도미니엄(주소 1 생략)(이하 ‘이 사건 부동산’이라 한다)를 취득한 사실" -/
  f6 : w.object = .building
  /-- [s10] 원문: "침실, 주방, 거실, 욕실 등의 시설도 모두 갖추고 있는 사실" -/
  f7 : w.habitable = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "소외 2를 비롯한 원고 임·직원의 휴양·피서·위락 등의 용도로 사용하기 위하여 취득한" -/
  a1 : w.leisureUse

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : VillaInForce w ∧ Attached w ∧ PropLandOk w ∧ DecreeV w 12783 99999 19900101 99991231 ∧ w.habitable = true ∧ w.leisureUse := by
  refine ⟨?_, Or.inl ?_, Or.inl hf.f4, ?_, hf.f7, ha.a1⟩
  · simp [VillaInForce, hf.f1]
  · simp [hf.f6]
  · simp [DecreeV, inForce, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    date := some 20090618
    ground := .villa
    habitable := true
    leisureUse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C2014Du12529
