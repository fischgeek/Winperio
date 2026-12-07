class Window {
	SequenceID:=
	Name:=
	Profile:=
	Pattern:=
	Title:=
	Class:=
	Process:=
	XCoord:=
	YCoord:=
	Width:=
	Height:=
	MoveID:=
	AlwaysOnTop:=
	IsPaused:=
	IgnoreBlankTitles:=
	UseTitle:=
	UseClass:=
	UseProcess:=

	__New(s, pro, name, pat, t, c, p, x, y, w, h, m, aot, ispaused, ignoreBlankTitles, useTitle=1, useClass=1, useProcess=1) {
		this.SequenceID := s
		this.Profile := pro
		this.Name := name
		this.Pattern := pat
		this.Title := t
		this.Class := c
		this.Process := p
		this.XCoord := x
		this.YCoord := y
		this.Width := w
		this.Height := h
		this.MoveID := m
		this.AlwaysOnTop := aot
		this.IsPaused := ispaused
		this.IgnoreBlankTitles := ignoreBlankTitles
		this.UseTitle := useTitle
		this.UseClass := useClass
		this.UseProcess := useProcess
	}
}