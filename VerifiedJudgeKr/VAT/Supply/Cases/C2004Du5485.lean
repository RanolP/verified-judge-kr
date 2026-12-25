import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2005-07-28 선고 2004두5485 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-07-28_2004두5485.md` (sha256 `350946851da682f8…`).
문장 대장: `docs/vat6/ledger/2004두5485.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2004Du5485

namespace I1

/-!
## 쟁점 2004두5485-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s12] 원문: "이 사건 골프회원권의 양도가 부가가치세법 소정의 재화의 공급에 해당하지 않는다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원은 원고들이 담보 목적으로 영수증을 받아 담보권자로서 환가를 의뢰했다고 보아 원고들의 공급이 아니라고 했다. 규칙의 담보 제외(시행령 제17조①)는 담보를 제공하는 쪽의 것이고, 담보권자의 환가 처분이 누구의 공급인지는 조문·일반 법리가 없다. '원고들의 공급이 아니다'를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "매원개발로부터 그가 운영하는 골프장의 골프회원권을 지급받되" -/
  f1 : w.object = some .facilityRight

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .facilityRight }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2004Du5485
