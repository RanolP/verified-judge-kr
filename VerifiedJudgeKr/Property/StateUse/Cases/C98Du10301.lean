import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1998-10-13 선고 98두10301 (하천사용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-10-13_98두10301.md` (sha256 `674c0adbb75f65b2…`).
문장 대장: `docs/stateprop72/ledger/98두10301.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C98Du10301

namespace I1

/-!
## 쟁점 98두10301-1 — 검증용(사후 검증)

법원의 결론: 그 토지를 점용료의 기준 토지로 삼을 수 있다
[s10] 원문: "앞서 본 법리 및 기록에 의하면 원심의 이러한 조치는 정당하고"

**미증명** (rule_gap): 하천점용료 조례의 단서(별표 기준을 적용하기 곤란하면 인근 유사토지의 가격 등을 감안해 결정)에 관한 규칙이 없다. RefRule의 두 규칙은 도로점용료의 기준 토지에 관한 것이어서 이 조례를 그 값으로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "하천법 제25조 제1항" -/
  f1 : w.regime = .river
  /-- [s10] 원문: "이 사건 하천부속물에 관한 1997년도 정기분 점용료를 산정함에 있어서" -/
  f2 : w.act = some .levyFee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .river
    act := some .levyFee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C98Du10301
