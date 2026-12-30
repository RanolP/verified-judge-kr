import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2000-11-24 선고 2000다28568 (변상금)

원문: precedent-kr `민사/대법원/대법원_2000-11-24_2000다28568.md` (sha256 `de132206e13a8a95…`).
문장 대장: `docs/stateprop72/ledger/2000다28568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2000Da28568

namespace I1

/-!
## 쟁점 2000다28568-1 — 검증용(사후 검증)

법원의 결론: 민사소송으로 구할 수 없다
[s12] 원문: "원고의 이 사건 주위적 청구는 부적법하고"

이 판결이 스스로 세운 법리로 증명함: special_collection
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "국유재산법 제51조 제1항에 의한 변상금 부과처분권자도 그 관리청이다(대법원 1988. 2. 23. 선고 87누1046, 1047 판결, 1992. 4. 14. 선고 91다42197 판결 등 참조). 따라서 이 사건 무환화물창고 건물의 관리청인" -/
  f1 : w.regime = .state
  /-- [s8] 원문: "원고의 이 사건 주위적 청구인 국유재산법 제51조 제1항의 변상금청구" -/
  f2 : w.claim = some .surcharge
  /-- [s8] 원문: "변상금청구 및 이 사건 예비적 청구인 부당이득금반환청구를 모두 기각한 제1심판결을 유지하였다" -/
  f3 : w.civilSuit = some true

theorem holding (w : World) (hf : Findings w) : CivilBarred w := by
  exact ⟨Or.inl hf.f1, hf.f3, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .state
    claim := some .surcharge
    civilSuit := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2000Da28568
