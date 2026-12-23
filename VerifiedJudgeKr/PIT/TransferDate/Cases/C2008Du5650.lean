import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2011-07-28 선고 2008두5650 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-28_2008두5650.md` (sha256 `16fd55498ebd0a3b…`).
문장 대장: `docs/pit98/ledger/2008두5650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2008Du5650

namespace I1

/-!
## 쟁점 2008두5650-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s16] 원문: "이 사건 주식의 양도금액은 이 사건 주식의 양도대가로 받은 현금 128,402,163,332원과 에스케이텔레콤 주식 811,731주의 취득 당시인 2000. 7. 26.의 시가를 합산하여 산정하여야 한다고 한 결론에 있어서는 정당하고"

**미증명** (no_facts): 교환으로 취득하는 자산의 취득시기는 실질적인 처분권을 취득한 때라는 법리(s12)를 적용하려면 '2000. 7. 26. 실질적인 처분권을 취득했다'는 판단 구절이 있어야 하는데, 판결문에는 주권을 교부받은 사실(s13)과 '취득 당시인 2000. 7. 26.'이라는 결론 구절(s16)만 있다. 결론 구절을 판단 전제 disposalPower로 받으면 결론을 되풀이하게 되어 받지 않았다. 처분이 2000. 7. 25.을 시기로 보았다는 것도 원심 판단의 소개('2000. 7. 25.이 아닌 2000. 7. 26.')에서 짐작될 뿐 처분의 전제를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2010. 12. 27. 법률 제10408호로 개정되기 전의 것) 제98조" -/
  f1 : w.lawBefore = some 10408
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s16] 원문: "에스케이텔레콤 주식 811,731주의 취득 당시" -/
  f3 : w.acquisition = true
  /-- [s13] 원문: "이 사건 주식의 주권을 케이티에 교부하고 케이티로부터 위 현금과 에스케이텔레콤 주식의 주권을 교부받은 사실" -/
  f4 : w.kind = .exchange
  /-- [s13] 원문: "2000. 6. 15. 이 사건 양도인들 소유의 주식을 케이티에 양도하고 그 대가로" -/
  f5 : w.contract = some 20000615
  /-- [s13] 원문: "원고는 2000. 7. 26. 이 사건 주식의 주권을 케이티에 교부하고 케이티로부터 위 현금과 에스케이텔레콤 주식의 주권을 교부받은 사실" -/
  f6 : w.delivery = some 20000726

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10408
    acquisition := true
    kind := .exchange
    contract := some 20000615
    delivery := some 20000726 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2008Du5650
