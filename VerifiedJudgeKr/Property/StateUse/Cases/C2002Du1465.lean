import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2002-04-26 선고 2002두1465 (변상금부과처분무효확인)

원문: precedent-kr `일반행정/대법원/대법원_2002-04-26_2002두1465.md` (sha256 `4ef24ca0eecc0cf0…`).
문장 대장: `docs/stateprop72/ledger/2002두1465.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2002Du1465

namespace I1

/-!
## 쟁점 2002두1465-1 — 검증용(사후 검증)

법원의 결론: 다툰 예외 사유에 해당하지 않는다
[s10] 원문: "원심의 위 판단은 원고들이 지방자치단체 외의 자 명의로 등기 또는 등록되어 있었던 각 해당 무단점용부분을 그 등기 또는 등록 명의인으로부터 취득하였음을 인정할 수 없다는 취지로서 정당한 것으로 수긍할 수 있고"

**미증명** (vocab_gap): 순환: 원고들이 담장 안의 공유재산 부분을 명의인에게서 취득했는지가 바로 다툰 점이고, 법원은 매매 목적물이 지적공부의 경계로 정해진다는 법리로 취득을 부정했다. 그 답을 boughtFromRegistered = some false로 받을 수 없다. 밑에 있는 사실(담장이 잘못 설치됨, 제1·2토지의 매수, 경계 오인)을 옮길 어휘와 매매 범위에 관한 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "지방재정법 제87조 제1항 제1호" -/
  f1 : w.regime = .localGov
  /-- [s9] 원문: "이 사건 제3토지의 일부인 공유재산" -/
  f2 : w.property = some .localOwned

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .localGov
    property := some .localOwned }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2002Du1465
