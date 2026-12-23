import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2018-03-29 선고 2014두46935 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-29_2014두46935.md` (sha256 `55a2097596d1f05a…`).
문장 대장: `docs/acq10/ledger/2014두46935.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2014Du46935

namespace I1

/-!
## 쟁점 2014두46935-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "원심으로서는 원고가 차입한 자금들의 성격과 그 사용내역 등을 추가로 심리하여 이 사건 지급이자를 이 사건 부동산의 취득세 과세표준에 합산할 수 있는지와 그에 따른 산정 방식의 적법 여부를 판단하여야 한다"

**미증명** (court_undetermined): 대법원은 차입금이 이 사건 부동산의 취득을 위하여 직접 차입되었거나 실질적으로 투자되었다는 점이 충분히 증명되지 않았다고 하면서(s14), 차입금의 성격과 사용내역을 더 심리하여 지급이자를 과세표준에 합산할 수 있는지 판단하라고 파기환송했다(s15). 처분의 적법 여부에 관한 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2010. 3. 31. 법률 제10221호로 전부 개정되기 전의 것) 제111조 제5항" -/
  f1 : w.lawBefore = some 10221
  /-- [m1] 원문: "구 지방세법 시행령(2010. 9. 20. 대통령령 제22395호로 전부 개정되기 전의 것) 제82조의2 제1항 제1호" -/
  f2 : w.decreeBefore = some 22395
  /-- [s11] 원문: "건물 1,766.22㎡(이하 ‘이 사건 부동산’이라 한다)를 매수하고" -/
  f3 : w.cause = some .sale
  /-- [s12] 원문: "위 기간 동안 발생한 여러 차입금에 대한 지급이자 합계 14,088,712,259원(이하 ‘이 사건 지급이자’라 한다)" -/
  f4 : w.costKind = some .constructionInterest
  /-- [s13] 원문: "이 사건 지급이자 및 처분신탁보수료 등이 과세표준에 포함되어야 한다는 이유로 취득세 485,861,270원, 농어촌특별세 36,941,510원, 등록세 447,519,260원, 지방교육세 89,502,600원(각 가산세 포함)을 각 부과하였다" -/
  f5 : w.costInBase = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10221
    decreeBefore := some 22395
    cause := some .sale
    costKind := some .constructionInterest
    costInBase := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2014Du46935
