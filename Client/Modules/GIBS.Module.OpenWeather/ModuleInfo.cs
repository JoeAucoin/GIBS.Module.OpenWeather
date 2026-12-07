using Oqtane.Models;
using Oqtane.Modules;

namespace GIBS.Module.OpenWeather
{
    public class ModuleInfo : IModule
    {
        public ModuleDefinition ModuleDefinition => new ModuleDefinition
        {
            Name = "OpenWeather",
            Description = "Weather data provided by OpenWeatherMap.org",
            Version = "11.0.1",
            ServerManagerType = "GIBS.Module.OpenWeather.Manager.OpenWeatherManager, GIBS.Module.OpenWeather.Server.Oqtane",
            ReleaseVersions = "1.0.3,10.0.4,10.2.6,11.0.0,11.0.1",
            Dependencies = "GIBS.Module.OpenWeather.Shared.Oqtane, Oqtane.Licensing.Client.Oqtane, Oqtane.Licensing.Shared.Oqtane",
            PackageName = "GIBS.Module.OpenWeather" 

        };
    }
}
