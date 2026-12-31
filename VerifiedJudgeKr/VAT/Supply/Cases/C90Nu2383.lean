import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1990-10-12 선고 90누2383 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-12_90누2383.md` (sha256 `80a57016a73ffeea…`).
문장 대장: `docs/vat6/ledger/90누2383.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu2383

namespace I4

/-!
## 쟁점 90누2383-4 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s20] 원문: "자기 사업을 위하여 직접 사용소비하는 경우에 해당한다고 할 수 없다"

**미증명** (rule_gap): 다툼은 분양 목적 주택의 일시 임대가 면세사업에 직접 사용·소비인지다. 일시·잠정 임대를 빼는 규칙(leasedPendingSale)은 2026-12-25에 넣었다. 그 평가가 곧 결론이라 전제로 옮기지 않았다. 옮길지는 사람이 정할 일이다. 2027-01 규칙 추가에서 증명했다가 검토에서 내렸다: 임대 중에도 팔 수 있게 해 두면 일시적·잠정적 임대라는 규칙은 83누30(s18)과 이 판결(s20)의 사건 적용 문장에서 만든 것이고, 일반 법리로 말한 판결을 찾지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "분양목적으로 건축한 오륜빌라 4세대" -/
  f1 : w.object = some .building

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.Supply.Cases.C90Nu2383
