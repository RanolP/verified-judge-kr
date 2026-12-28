import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 수원지방법원 1996-10-24 선고 95가합17789 (손해배상(기))

원문: precedent-kr `민사/하급심/수원지방법원_1996-10-24_95가합17789.md` (sha256 `0305098fcb03e22e…`).
문장 대장: `docs/sale573/ledger/95가합17789.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C95GaHap17789

namespace I1

/-!
## 쟁점 95가합17789-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s24] 원문: "피고들의 위 항변 역시 이유 없다"

**미증명** (no_facts): 하자를 안 날의 인정이 없다. 주된 이유는 1994. 12. 29.에 알았다는 피고 주장의 증명 부족이고, 그날 알았더라도 6월 안에 청구했다는 부분은 "설사"로 시작하는 가정적 판단이라 안 날을 전제로 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건 토지는 위 매매의 목적물로서 하자를 가진 것이라 봄이 상당하므로" -/
  f1 : w.basis = some .saleDefect
  /-- [s24] 원문: "1995. 5. 17.과 같은 해 6. 17. 피고 1에게, 같은 해 5. 17.과 같은 해 6. 15. 피고 2에게 각 2차례씩에 걸쳐 이 사건 토지의 지하 부분에 위와 같은 일반폐기물이 매립되어 있음을 이유로 그 처리비용 상당의 손해배상을 청구한 사실" -/
  f2 : w.demanded.by_ = some 19950517

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ExercisedBy w 19950517 ∧ (StartFrom w 19941229 → Timely w) := by
  refine ⟨Or.inl hf.f2, fun hs => ⟨by simp [NoRuin, hf.f1], 19941229, 19950517, 6, hs, by decide, Or.inl hf.f2, ?_, by decide⟩⟩
  exact Or.inr (Or.inl ⟨Or.inl hf.f1, by decide⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect
    demanded := ⟨none, some 19950517⟩ }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C95GaHap17789
