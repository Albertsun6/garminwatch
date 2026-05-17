using Toybox.Application;
using Toybox.WatchUi;

class CalmMetricsApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        return [ new CalmMetricsView() ];
    }
}
