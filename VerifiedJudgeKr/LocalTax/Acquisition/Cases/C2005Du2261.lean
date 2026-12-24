import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2006-11-09 선고 2005두2261 (재산세부과처분취소·취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-11-09_2005두2261.md` (sha256 `b1da6eee20f61213…`).
문장 대장: `docs/acq7/ledger/2005두2261.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2005Du2261

namespace I1

/-!
## 쟁점 2005두2261-1 — 보정용

법원의 결론: 성립하지 않는다
[s20] 원문: "이와 같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 원고가 승계취득의 대가를 지급했는지와 지분 등기를 마쳤는지가 인정사실에 없다. "원시취득자는 종전 건축주"는 다툼의 결론이라 전제로 받지 않았다. 공정률에 따른 원시취득자 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "건축주 명의가 변경될 당시 이 사건 건물의 신축공사 공정률이 이미 98% 정도에 이르렀다" -/
  f1 : w.subject = .newBuilding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .newBuilding }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2005Du2261
