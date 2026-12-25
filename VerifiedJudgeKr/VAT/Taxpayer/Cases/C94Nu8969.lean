import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1994-12-09 선고 94누8969 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-12-09_94누8969.md` (sha256 `cb40669ab3d75b64…`).
문장 대장: `docs/vat3/ledger/94누8969.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C94Nu8969

namespace I1

/-!
## 쟁점 94누8969-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s11] 원문: "이는 당초부터 수익을 목적으로 하여 계속적, 반복적으로 행하여진 것으로 인정하기에 충분하다"

**미증명** (other): 법원의 요건 판단이 곧 결론(사업자 정의의 적용)이라 전제로 받아 증명하면 순환이다. 과세기간별 판매 횟수가 없고 6동 신축·처분에서 계속성을 끌어내는 수량 기준이 없다. 부가가치세 부분의 파기는 국민주택 면제 때문으로 이 쟁점(사업자 해당)과 다르다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "1989년과 1990년에 걸쳐 그 판시와 같은 대금으로 모두 처분한" -/
  f1 : w.supplier = some .subject
  /-- [s11] 원문: "그 지상에 이 사건 주택 6동을 신축한" -/
  f2 : w.realEstate = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "수익을 목적으로 하여 계속적, 반복적으로 행하여진" -/
  a1 : w.continuingIntent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    realEstate := true
    continuingIntent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C94Nu8969
