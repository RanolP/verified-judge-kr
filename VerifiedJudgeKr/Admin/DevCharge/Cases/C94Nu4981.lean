import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1995-03-14 선고 94누4981 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-03-14_94누4981.md` (sha256 `dc93fe8ff174cc2f…`).
문장 대장: `docs/devcharge5/ledger/94누4981.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C94Nu4981

namespace I1

/-!
## 쟁점 94누4981-1 — 검증용(사후 검증)

법원의 결론: 개발비용으로 공제한다
[s10] 원문: "타인 소유의 위 7필지에 지출한 진입로 개설비용도 개발비용으로 보아야 할 것이다"

**미증명** (rule_gap): 순환: 다툰 것은 타인 소유 토지에 진입로를 개설한 비용이 개발비용인가인데, 규칙은 공사비·그 밖의 비용을 평가 술어 related로만 정한다. 이 평가를 s10에서 전제로 받으면 결론을 되풀이한다. 타인 소유 토지에 지출했어도 부과대상토지의 편익이 증진되면 개발비용으로 본다는 법리(s9)는 규칙에 없다. 비용 항목(제1호인지 제3호인지)도 판결문이 말하지 않아 costKind는 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 자기의 비용으로 이 사건 개발사업구역 내에 있는 타인 소유의 7필지에 진입로를 개설하고" -/
  f1 : w.spent = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    spent := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C94Nu4981
