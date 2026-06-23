import Toybox.Application;
import Toybox.WatchUi;
import Toybox.Graphics;
import Toybox.Activity;
import Toybox.Lang;

class EmptyFieldView extends WatchUi.DataField {

    function initialize() {
        DataField.initialize();
    }

    function onLayout(dc as Dc) as Void {}

    function compute(info as Activity.Info) as Void {
        return;
    }

    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, getBackgroundColor());
        dc.clear();
    }
}

class EmptyFieldApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Lang.Dictionary?) as Void {}

    function onStop(state as Lang.Dictionary?) as Void {}

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new EmptyFieldView() ];
    }
}

