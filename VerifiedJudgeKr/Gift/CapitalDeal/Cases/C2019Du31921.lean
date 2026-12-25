import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2023-06-01 선고 2019두31921 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-06-01_2019두31921.md` (sha256 `2a91796ceab57e1f…`).
문장 대장: `docs/gift38/ledger/2019두31921.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2019Du31921

namespace I1

/-!
## 쟁점 2019두31921-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s47] 원문: "이 사건 공장의 완공이 구 상증세법 제42조 제4항의 재산가치증가사유에 해당하지 않는다는 원심의 결론은 정당"

**미증명** (other): 규칙은 재산가치증가사유(`valueIncreaseCause`)를 요구한다. 법원이 그 요건을 부정한 구절(s43·s45·s47)은 쟁점의 결론이거나 결론을 그대로 말하는 유사성 판단이어서 전제로 받지 않았다. 요건 판단 하나(s45·s46)를 전제로 받은 증명을 셀지는 사람이 정한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 상증세법’이라 한다) 제42조 제4항이 정한 재산가치증가사유인 ‘개발사업의 시행’" -/
  f1 : w.basis = some .valueIncrease

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .valueIncrease }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2019Du31921
