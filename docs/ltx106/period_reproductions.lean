import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-! 시기 조건이 없는 규칙: 조문이 그 문언을 두기 전의 과세기준일에도 결론이 선다(L6, L7).
`lake env lean docs/ltx106/period_reproductions.lean`. 설명은 `docs/statute_version_copyright_ltx106.md`. -/

namespace VJK.LocalTax.PropertyClass

/-- L6: 취득일 뒤 기간 제한은 2021. 1. 1.(영 제31343호)부터다. -/
example : SepIndustrialWindow { World.base with taxDate := 20150601 } := by
  simp [SepIndustrialWindow, World.base]

/-- L7: 허가·착공 문언은 2019. 1. 1.(영 제29437호)부터다. -/
example : PermittedConstruction { World.base with taxDate := 20150601, permitDate := some 20150101, commencedDate := some 20150201 } := by
  simp [PermittedConstruction, World.base]

end VJK.LocalTax.PropertyClass
