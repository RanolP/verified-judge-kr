import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2007-07-12 선고 2005두10002 (가산세부과처분취소처분)

원문: precedent-kr `세무/대법원/대법원_2007-07-12_2005두10002.md` (sha256 `362a395a76919c27…`).
문장 대장: `docs/vat6/ledger/2005두10002.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2005Du10002

namespace I1

/-!
## 쟁점 2005두10002-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s15] 원문: "예식장건물의 매매가 사업양도에 해당하는 이상, 이는 부가가치세 과세대상이 아니므로"

**미증명** (rule_gap): 법원은 원심의 사업양도 인정을 받아들였을 뿐이다. 승계하지 않은 권리·의무의 전부(excluded)를 말하는 문장이 없어 문언 요건을 확인할 수 없고, '포괄 승계'라는 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "단일 사업장인 예식장건물을 현일개발에 매도" -/
  f1 : w.cause = some .sale
  /-- [s13] 원문: "예식장건물" -/
  f2 : w.object = some .building
  /-- [s13] 원문: "더 이상 부동산임대업을 영위하지 아니하였고" -/
  f3 : w.business = some .rental
  /-- [s13] 원문: "예식장건물에 관한 임대업을 영위하였음" -/
  f4 : w.transfereeSameBusiness = some true
  /-- [s13] 원문: "2002. 5. 15. 원고가 운영하던 부동산임대업을 실질적으로 폐업" -/
  f5 : w.date = 20020515

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .sale
    object := some .building
    business := some .rental
    transfereeSameBusiness := some true
    date := 20020515 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2005Du10002
