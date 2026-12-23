import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 1995-06-29 선고 94누13213 (방위세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-06-29_94누13213.md` (sha256 `1fde6f2d5fec7df8…`).
문장 대장: `docs/farm69/ledger/94누13213.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C94Nu13213

namespace I1

/-!
## 쟁점 94누13213-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "경험법칙에 반하는 채증법칙 위배의 증거판단을 함으로써 판결결과에 영향을 미친 위법을 저지른 것이라 아니할 수 없으므로"

**미증명** (court_undetermined): 대법원은 종중원이 위토를 경작했다는 증언을 원심이 가볍게 배척한 것이 채증법칙 위배라고 하여 파기환송했다. 종중원이 8년 이상 경작했는지는 "만약 위 증인의 증언만 신빙성이 있다고 한다면"이라는 가정 아래에서만 말했고 사실로 확정하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 제5조 제6호 (라)목" -/
  f1 : w.basis = .pit5d
  /-- [s8] 원문: "같은법 시행령 제14조 제3항(1990. 12.31. 대통령령 제13194호로 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 13194
  /-- [s7] 원문: "1990.11.22. 서울특별시에 공공용지의취득및손실보상에관한특례법에 의하여 협의양도한 사실" -/
  f3 : w.transferDate = some 19901122
  /-- [s7] 원문: "이 사건 토지가 양도 당시 자연녹지지역에 있는 농지로서 8년 이상 농작물을 경작하여 온 토지인 사실은 인정되나" -/
  f4 : w.tilledAtTransfer = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FarmlandAt w ∧ ResidenceOff w ∧ TillerOk w .clanMember := by
  refine ⟨Or.inl hf.f4, ?_, hf.f1⟩
  simp [ResidenceOff, VersionOff, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .pit5d
    decreeBefore := some 13194
    transferDate := some 19901122
    tilledAtTransfer := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C94Nu13213
