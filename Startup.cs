using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(MES_M4.Startup))]
namespace MES_M4
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
