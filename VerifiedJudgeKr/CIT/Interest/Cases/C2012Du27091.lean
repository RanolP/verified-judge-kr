import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2013-05-09 선고 2012두27091 (법인세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-05-09_2012두27091.md` (sha256 `f5fb8169071a8d1c…`).
문장 대장: `docs/cit28/ledger/2012두27091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2012Du27091

namespace I1

/-!
## 쟁점 2012두27091-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s42] 원문: "필요한 심리를 다하지 아니함으로써 판결 결과에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 주식소각 목적의 취득으로 볼 여지가 있다며 취득의 유효 여부를 더 심리하라고 파기환송했다. 가지급금 해당 여부의 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "대금 합계 1,000,005,872원(이하 ‘이 사건 주식대금’이라 한다)에 취득한 사실" -/
  f1 : w.pay = .price

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .price }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2012Du27091
