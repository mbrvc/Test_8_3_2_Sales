namespace Terrasoft.Configuration.WebFormRateLimiterEnabled
{
	using Creatio.FeatureToggling;

	internal class WebFormRateLimiterEnabled : FeatureMetadata
	{
		public WebFormRateLimiterEnabled() {
			Description = "Turns on the default rate limiter for Web Form";
			IsEnabled = true;
		}
	}
}