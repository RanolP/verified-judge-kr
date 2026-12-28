import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 1977-06-28 선고 76다1522 (부동산가압류집행취소)

원문: precedent-kr `민사/대법원/대법원_1977-06-28_76다1522.md` (sha256 `e1407be5690c3025…`).
문장 대장: `docs/prov288/ledger/76다1522.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C76Da1522

namespace I1

/-!
## 쟁점 76다1522-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 파기환송, 규칙 밖의 이유 등)
[s7] 원문: "원심으로서는 마땅히 그 말소된 여부를 직권으로 가려본 뒤에 소송을 진행하였어야 할 것이어늘"

**미증명** (court_undetermined): 가압류등기가 경매신청 취하와 가압류 해제신청으로 이미 말소됐는지에 따라 권리보호의 이익이 갈리는데, 원심이 직권으로 심리하지 않았다고 파기환송했다(s7). 말소됐다는 것은 피신청인 주장일 뿐이다(s6).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "신청인이 부동산 가압류 집행취소를 구하는 대상인 가압류등기" -/
  f1 : w.measure = some .attachment
  /-- [s7] 원문: "위 부동산 가압류 집행의 취소를 구하는 이 사건" -/
  f2 : w.remedy = some .cancel

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := some .attachment
    remedy := some .cancel }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C76Da1522
